/* pm2.js - runs pm2.wasm in a page: WASI file calls on a small file store (kept in IndexedDB), the Asyncify suspend/resume that lets the
 * game's blocking loops share the browser thread, canvas, keyboard / mouse / touch / gamepad, audio. No libraries; works from any static
 * host (GitHub Pages): no special headers, no service worker. See README.md. */
'use strict';
(function () {
  var W = 640, H = 400;
  var $ = function (id) { return document.getElementById(id); };
  var td = new TextDecoder(), te = new TextEncoder();

  /* ---------------------------------------------------------------- file store */
  var files = new Map();                 /* path -> { d: Uint8Array (capacity), n: length } ; the game's working folder is the root */
  var db = null, STORE = 'files';
  var NOPERSIST = /^pm2_log\.txt$/i;     /* the log is not kept */

  function idbOpen() {
    return new Promise(function (res) {
      try {
        var r = indexedDB.open('pm2', 1);
        r.onupgradeneeded = function () { r.result.createObjectStore(STORE); };
        r.onsuccess = function () { res(r.result); };
        r.onerror = function () { res(null); };
      } catch (e) { res(null); }
    });
  }
  function idbLoadAll() {
    return new Promise(function (res) {
      if (!db) return res();
      var tx = db.transaction(STORE, 'readonly'), cur = tx.objectStore(STORE).openCursor();
      cur.onsuccess = function () {
        var c = cur.result;
        if (!c) return res();
        var v = c.value;
        if (v instanceof ArrayBuffer) v = new Uint8Array(v);
        files.set(c.key, { d: v, n: v.length });
        c.continue();
      };
      cur.onerror = function () { res(); };
    });
  }
  function idbPut(path, f) {
    if (!db || NOPERSIST.test(path)) return Promise.resolve();
    return new Promise(function (res) {
      try {
        var tx = db.transaction(STORE, 'readwrite');
        tx.objectStore(STORE).put(f.d.slice(0, f.n), path);
        tx.oncomplete = tx.onerror = tx.onabort = function () { res(); };
      } catch (e) { res(); }
    });
  }
  function idbDel(path) {
    if (!db) return;
    try { db.transaction(STORE, 'readwrite').objectStore(STORE).delete(path); } catch (e) {}
  }
  function idbClear() {
    return new Promise(function (res) {
      if (!db) return res();
      try {
        var tx = db.transaction(STORE, 'readwrite');
        tx.objectStore(STORE).clear();
        tx.oncomplete = tx.onerror = tx.onabort = function () { res(); };
      } catch (e) { res(); }
    });
  }

  function norm(p) {
    var out = [];
    p.split('/').forEach(function (s) {
      if (!s || s === '.') return;
      if (s === '..') out.pop(); else out.push(s);
    });
    return out.join('/');
  }
  function isDir(p) {
    var k, pre = p ? p + '/' : '';
    if (p === '') return true;
    for (k of files.keys()) if (k.indexOf(pre) === 0) return true;
    return false;
  }

  /* ---------------------------------------------------------------- WASI (only what the game's libc calls use) */
  var E = { OK: 0, BADF: 8, EXIST: 20, INVAL: 28, ISDIR: 31, NOENT: 44, NOSYS: 52, NOTDIR: 54 };
  var ex = null, memory = null, rewinding = false, yieldMs = 0, exited = false;
  var fds = new Map(), nextFd = 4, outBuf = '';
  function Exit(code) { this.code = code; }

  function dv() { return new DataView(memory.buffer); }
  function rdPath(ptr, len) { return norm(td.decode(new Uint8Array(memory.buffer, ptr, len))); }
  function putStat(ptr, type, size) {
    var v = dv(), i;
    for (i = 0; i < 64; i += 8) v.setBigUint64(ptr + i, 0n, true);
    v.setUint8(ptr + 16, type);
    v.setBigUint64(ptr + 24, 1n, true);
    v.setBigUint64(ptr + 32, BigInt(size), true);
  }
  function stdout(fd, text) {
    outBuf += text;
    var i;
    while ((i = outBuf.indexOf('\n')) >= 0) { (fd === 2 ? console.warn : console.log)(outBuf.slice(0, i)); outBuf = outBuf.slice(i + 1); }
  }
  function ensure(f, n) {
    if (n <= f.d.length) return;
    var nd = new Uint8Array(Math.max(n, f.d.length * 2, 4096));
    nd.set(f.d.subarray(0, f.n));
    f.d = nd;
  }
  function flushFile(o) {
    if (o.w && o.dirty) { o.dirty = false; idbPut(o.path, o.f); }
  }

  var wasi = {
    args_sizes_get: function (a, b) { var v = dv(); v.setUint32(a, 0, true); v.setUint32(b, 0, true); return 0; },
    args_get: function () { return 0; },
    environ_sizes_get: function (a, b) { var v = dv(); v.setUint32(a, 0, true); v.setUint32(b, 0, true); return 0; },
    environ_get: function () { return 0; },
    clock_res_get: function (id, p) { dv().setBigUint64(p, 1000n, true); return 0; },
    clock_time_get: function (id, prec, p) {
      var ns = id === 0 ? Date.now() * 1e6 : performance.now() * 1e6;
      dv().setBigUint64(p, BigInt(Math.floor(ns)), true);
      return 0;
    },
    random_get: function (p, n) {
      var a = new Uint8Array(memory.buffer, p, n), i;
      for (i = 0; i < n; i += 65536) crypto.getRandomValues(a.subarray(i, Math.min(n, i + 65536)));
      return 0;
    },
    sched_yield: function () { return 0; },
    proc_exit: function (code) { throw new Exit(code); },
    poll_oneoff: function () { return E.NOSYS; },

    fd_prestat_get: function (fd, p) {
      if (fd !== 3) return E.BADF;
      var v = dv(); v.setUint32(p, 0, true); v.setUint32(p + 4, 1, true);
      return 0;
    },
    fd_prestat_dir_name: function (fd, p, len) { new Uint8Array(memory.buffer, p, len)[0] = 0x2F; return 0; },
    fd_fdstat_get: function (fd, p) {
      var v = dv(), type, i;
      if (fd <= 2) type = 2; else if (fd === 3) type = 3; else {
        var o = fds.get(fd); if (!o) return E.BADF;
        type = o.dir ? 3 : 4;
      }
      for (i = 0; i < 24; i += 8) v.setBigUint64(p + i, 0n, true);
      v.setUint8(p, type);
      v.setBigUint64(p + 8, 0xFFFFFFFFFFFFFFFFn, true);
      v.setBigUint64(p + 16, 0xFFFFFFFFFFFFFFFFn, true);
      return 0;
    },
    fd_fdstat_set_flags: function () { return 0; },
    fd_advise: function () { return 0; },
    fd_allocate: function () { return 0; },
    fd_sync: function (fd) { var o = fds.get(fd); if (o && o.f) flushFile(o); return 0; },
    fd_datasync: function (fd) { var o = fds.get(fd); if (o && o.f) flushFile(o); return 0; },
    fd_filestat_get: function (fd, p) {
      var o = fds.get(fd);
      if (fd === 3) { putStat(p, 3, 0); return 0; }
      if (!o) return E.BADF;
      putStat(p, o.dir ? 3 : 4, o.f ? o.f.n : 0);
      return 0;
    },
    fd_filestat_set_size: function (fd, size) {
      var o = fds.get(fd); if (!o || !o.f) return E.BADF;
      size = Number(size); ensure(o.f, size); o.f.n = size; o.dirty = true; return 0;
    },
    fd_close: function (fd) {
      var o = fds.get(fd);
      if (!o) return fd <= 3 ? 0 : E.BADF;
      flushFile(o); fds.delete(fd);
      return 0;
    },
    fd_read: function (fd, iov, cnt, outp) {
      var o = fds.get(fd), v = dv(), i, total = 0;
      if (fd === 0) { v.setUint32(outp, 0, true); return 0; }
      if (!o || !o.f) return o ? E.ISDIR : E.BADF;
      for (i = 0; i < cnt; i++) {
        var ptr = v.getUint32(iov + i * 8, true), len = v.getUint32(iov + i * 8 + 4, true);
        var n = Math.min(len, o.f.n - o.pos);
        if (n <= 0) break;
        new Uint8Array(memory.buffer, ptr, n).set(o.f.d.subarray(o.pos, o.pos + n));
        o.pos += n; total += n;
        if (n < len) break;
      }
      v.setUint32(outp, total, true);
      return 0;
    },
    fd_write: function (fd, iov, cnt, outp) {
      var v = dv(), i, total = 0, o;
      if (fd === 1 || fd === 2) {
        for (i = 0; i < cnt; i++) {
          var p = v.getUint32(iov + i * 8, true), l = v.getUint32(iov + i * 8 + 4, true);
          stdout(fd, td.decode(new Uint8Array(memory.buffer, p, l)));
          total += l;
        }
        v.setUint32(outp, total, true);
        return 0;
      }
      o = fds.get(fd);
      if (!o || !o.f || !o.w) return E.BADF;
      for (i = 0; i < cnt; i++) {
        var ptr = v.getUint32(iov + i * 8, true), len = v.getUint32(iov + i * 8 + 4, true);
        if (o.append) o.pos = o.f.n;
        ensure(o.f, o.pos + len);
        o.f.d.set(new Uint8Array(memory.buffer, ptr, len), o.pos);
        o.pos += len; if (o.pos > o.f.n) o.f.n = o.pos;
        total += len;
      }
      o.dirty = true;
      v.setUint32(outp, total, true);
      return 0;
    },
    fd_seek: function (fd, off, whence, outp) {
      var o = fds.get(fd), np;
      if (fd <= 2) return 70;                       /* ESPIPE */
      if (!o || !o.f) return E.BADF;
      off = Number(off);
      np = whence === 0 ? off : whence === 1 ? o.pos + off : o.f.n + off;
      if (np < 0) return E.INVAL;
      o.pos = np;
      dv().setBigUint64(outp, BigInt(np), true);
      return 0;
    },
    fd_tell: function (fd, outp) {
      var o = fds.get(fd); if (!o) return E.BADF;
      dv().setBigUint64(outp, BigInt(o.pos || 0), true);
      return 0;
    },
    path_open: function (dirfd, dflags, pp, pl, oflags, rbase, rinh, fdflags, outp) {
      var path = rdPath(pp, pl), f = files.get(path), want_w = (BigInt(rbase) & 0x40n) !== 0n, fd;
      if (oflags & 2) {                             /* O_DIRECTORY */
        if (!isDir(path)) return f ? E.NOTDIR : E.NOENT;
        fd = nextFd++; fds.set(fd, { dir: true, path: path });
        dv().setUint32(outp, fd, true); return 0;
      }
      if (!f) {
        if (!(oflags & 1)) return isDir(path) ? E.ISDIR : E.NOENT;
        f = { d: new Uint8Array(0), n: 0 };
        files.set(path, f);
      } else if (oflags & 4 && oflags & 1) return E.EXIST;
      if (oflags & 8) { f.n = 0; }
      fd = nextFd++;
      fds.set(fd, { f: f, path: path, pos: 0, w: want_w || !!(oflags & 1), append: !!(fdflags & 1), dirty: !!(oflags & (1 | 8)) && want_w });
      dv().setUint32(outp, fd, true);
      return 0;
    },
    path_filestat_get: function (fd, flags, pp, pl, outp) {
      var path = rdPath(pp, pl), f = files.get(path);
      if (f) { putStat(outp, 4, f.n); return 0; }
      if (isDir(path)) { putStat(outp, 3, 0); return 0; }
      return E.NOENT;
    },
    path_create_directory: function () { return 0; },
    path_remove_directory: function () { return 0; },
    path_unlink_file: function (fd, pp, pl) {
      var path = rdPath(pp, pl);
      if (!files.delete(path)) return E.NOENT;
      idbDel(path);
      return 0;
    },
    path_rename: function (fd, pp, pl, fd2, qp, ql) {
      var a = rdPath(pp, pl), b = rdPath(qp, ql), f = files.get(a);
      if (!f) return E.NOENT;
      files.delete(a); files.set(b, f); idbDel(a); idbPut(b, f);
      return 0;
    }
  };

  /* env: what platform_web.c imports */
  var canvas = $('canvas'), ctx = canvas.getContext('2d', { alpha: false }), img = null;
  var env = {
    js_present: function () {
      var px = ex.web_pix();
      if (!img || img.data.buffer !== memory.buffer || img.data.byteLength === 0)
        img = new ImageData(new Uint8ClampedArray(memory.buffer, px, W * H * 4), W, H);
      ctx.putImageData(img, 0, 0);
    },
    js_filter: function (linear) { canvas.style.imageRendering = linear ? 'auto' : 'pixelated'; },
    js_exit: function () { throw new Exit(0); },
    js_list_dir: function (pp, buf, cap) {
      var path = norm(td.decode(readCStr(pp))), pre = path ? path + '/' : '', seen = new Set(), k, s = '', out;
      if (!isDir(path)) return -1;
      for (k of files.keys()) {
        if (k.indexOf(pre) !== 0) continue;
        var rest = k.slice(pre.length), i = rest.indexOf('/');
        seen.add(i < 0 ? rest : rest.slice(0, i + 1));
      }
      seen.forEach(function (n) { s += n + '\n'; });
      out = te.encode(s);
      if (out.length > cap) out = out.subarray(0, cap);
      new Uint8Array(memory.buffer, buf, out.length).set(out);
      return out.length;
    },
    js_yield: function (ms) {
      if (rewinding) { ex.asyncify_stop_rewind(); rewinding = false; return; }
      yieldMs = ms;
      var p = ex.web_async_buf(), sz = ex.web_async_size(), v = dv();
      v.setInt32(p, p + 8, true); v.setInt32(p + 4, p + sz, true);
      ex.asyncify_start_unwind(p);
    }
  };
  function readCStr(p) {
    var u = new Uint8Array(memory.buffer), e = p;
    while (u[e]) e++;
    return u.subarray(p, e);
  }

  /* ---------------------------------------------------------------- run loop (Asyncify) */
  var chan = new MessageChannel(), chanRes = null;
  chan.port1.onmessage = function () { var r = chanRes; chanRes = null; if (r) r(); };
  function wait(ms) {
    return new Promise(function (res) {
      if (ms > 0) setTimeout(res, ms); else { chanRes = res; chan.port2.postMessage(0); }
    });
  }

  var padLast = 0;
  var PAD = { 12: 0x10, 13: 0x40, 14: 0x80, 15: 0x20, 0: 0x4000, 1: 0x2000, 2: 0x8000, 3: 0x1000, 4: 0x100, 5: 0x200, 8: 0x1, 9: 0x8 };   /* PM2_BTN_* (platform.h) */
  function pollPad() {
    if (!navigator.getGamepads) return;
    var gps = navigator.getGamepads(), i, bits = 0, gp = null;
    for (i = 0; i < gps.length; i++) if (gps[i] && gps[i].connected) { gp = gps[i]; break; }
    if (gp) for (var b in PAD) if (gp.buttons[b] && gp.buttons[b].pressed) bits |= PAD[b];
    if (bits !== padLast) { padLast = bits; ex.web_pad(bits >>> 0); }
  }

  function fail(msg, e) {
    console.error(msg, e);
    var m = $('msg'); $('setup').style.display = ''; canvas.style.display = 'none';
    m.textContent = msg + (e && e.message ? ': ' + e.message : '');
    m.style.color = '#e88';
  }

  async function runGame() {
    var buf = ex.web_async_buf();
    for (;;) {
      try { ex._start(); }
      catch (e) {
        if (e instanceof Exit) { exited = true; flushAll(); $('msg').textContent = 'The game has ended. Reload the page to start again.'; $('setup').style.display = ''; $('start').style.display = 'none'; return; }
        fail('The game stopped', e); return;
      }
      if (ex.asyncify_get_state() === 1) {
        ex.asyncify_stop_unwind();
        await wait(yieldMs);
        pollPad();
        ex.asyncify_start_rewind(buf);
        rewinding = true;
        continue;
      }
      break;
    }
  }
  function flushAll() { fds.forEach(function (o) { if (o.f) flushFile(o); }); }

  /* ---------------------------------------------------------------- input */
  var KEYS = { ArrowUp: 1, Numpad8: 1, ArrowDown: 2, Numpad2: 2, ArrowLeft: 3, Numpad4: 3, ArrowRight: 4, Numpad6: 4, Enter: 5, NumpadEnter: 5,
               KeyZ: 6, Space: 7, Delete: 8, KeyX: 9, PageDown: 10, NumpadAdd: 11, Semicolon: 11, Escape: 12, F1: 13, Backspace: 14 };   /* ids of platform_web.c */
  /* Tab = fast forward, only when the wasm was built with PM2_FASTFWD (src/fastfwd.h) */
  function keyId(code) { return KEYS[code] || (code === 'Tab' && ex.web_fastfwd() ? 15 : 0); }
  var running = false;
  function key(id, down) { if (running) ex.web_key(id, down ? 1 : 0); }
  window.addEventListener('keydown', function (e) {
    if (!running || e.ctrlKey || e.metaKey) return;
    var id = keyId(e.code);
    if (id) { e.preventDefault(); if (!e.repeat) key(id, true); }
    if (e.key && e.key.length === 1 && !e.altKey) ex.web_text(e.key.charCodeAt(0));
  });
  window.addEventListener('keyup', function (e) {
    var id = keyId(e.code);
    if (id) { e.preventDefault(); key(id, false); }
  });
  window.addEventListener('blur', function () { if (running) Object.keys(KEYS).forEach(function (c) { ex.web_key(KEYS[c], 0); }); ex.web_key(15, 0); });

  function mouse(e) {
    if (!running) return;
    var r = canvas.getBoundingClientRect();
    var x = Math.max(0, Math.min(W - 1, Math.floor((e.clientX - r.left) * W / r.width)));
    var y = Math.max(0, Math.min(H - 1, Math.floor((e.clientY - r.top) * H / r.height)));
    ex.web_mouse(x, y, e.type === 'pointerup' || e.type === 'pointercancel' ? 0 : (e.buttons & 3));
  }
  ['pointerdown', 'pointermove', 'pointerup', 'pointercancel'].forEach(function (t) {
    canvas.addEventListener(t, function (e) {
      e.preventDefault();
      if (t === 'pointerdown') try { canvas.setPointerCapture(e.pointerId); } catch (x) {}
      mouse(e);
    });
  });
  canvas.addEventListener('contextmenu', function (e) { e.preventDefault(); });

  /* touch pad: the same key ids */
  var PADKEYS = [
    { l: '▲', id: 1, p: 'left:64px;bottom:116px' }, { l: '▼', id: 2, p: 'left:64px;bottom:12px' },
    { l: '◀', id: 3, p: 'left:12px;bottom:64px' }, { l: '▶', id: 4, p: 'left:116px;bottom:64px' },
    { l: 'OK', id: 6, p: 'right:12px;bottom:64px' }, { l: 'X', id: 9, p: 'right:64px;bottom:12px' },
    { l: 'Skip', id: 11, p: 'right:12px;bottom:130px' }
  ];
  PADKEYS.forEach(function (k) {
    var b = document.createElement('div');
    b.className = 'k'; b.textContent = k.l; b.style.cssText = k.p;
    b.addEventListener('pointerdown', function (e) { e.preventDefault(); b.setPointerCapture(e.pointerId); b.classList.add('on'); key(k.id, true); });
    var up = function (e) { e.preventDefault(); b.classList.remove('on'); key(k.id, false); };
    b.addEventListener('pointerup', up); b.addEventListener('pointercancel', up);
    $('pad').appendChild(b);
  });
  var padOn = ('ontouchstart' in window) || navigator.maxTouchPoints > 0;
  /* the canvas is 640 x 400 pixels; its displayed size is the largest 16:10 rectangle that fits the stage (scales up and down) */
  function fitCanvas() {
    var r = $('stage').getBoundingClientRect(), s = Math.min(r.width / 640, r.height / 400);
    if (!(s > 0)) return;
    canvas.style.width = Math.floor(640 * s) + 'px';
    canvas.style.height = Math.floor(400 * s) + 'px';
  }
  function applyPad() { $('pad').style.display = (running && padOn) ? 'block' : 'none'; }
  $('padtoggle').onclick = function () { padOn = !padOn; applyPad(); };
  $('fs').onclick = function () {
    var el = document.documentElement;
    if (document.fullscreenElement) document.exitFullscreen();
    else if (el.requestFullscreen) el.requestFullscreen(); else if (el.webkitRequestFullscreen) el.webkitRequestFullscreen();
  };

  /* ---------------------------------------------------------------- audio */
  var actx = null;
  function startAudio() {
    var AC = window.AudioContext || window.webkitAudioContext;
    if (!AC) return;
    var rate = ex.web_audio_rate();
    try { actx = new AC({ sampleRate: rate }); } catch (e) { actx = new AC(); }
    var node = actx.createScriptProcessor(2048, 0, 2), step = rate / actx.sampleRate;
    var q = null, qi = 1024, pl = 0, pr = 0, cl = 0, cr = 0, frac = 1;
    function pull() {
      if (qi >= 1024) { ex.web_audio_mix(1024); q = new Int16Array(memory.buffer, ex.web_audio_buf(), 2048); qi = 0; }
      pl = cl; pr = cr; cl = q[qi * 2] / 32768; cr = q[qi * 2 + 1] / 32768; qi++;
    }
    node.onaudioprocess = function (e) {
      var L = e.outputBuffer.getChannelData(0), R = e.outputBuffer.getChannelData(1), n = L.length, i;
      if (!running || exited) { L.fill(0); R.fill(0); return; }
      for (i = 0; i < n; i++) {
        while (frac >= 1) { pull(); frac -= 1; }
        L[i] = pl + (cl - pl) * frac; R[i] = pr + (cr - pr) * frac;
        frac += step;
      }
    };
    node.connect(actx.destination);
    if (actx.state === 'suspended') actx.resume();
  }

  /* ---------------------------------------------------------------- game files: picker / drop into data/ */
  function haveData() { return files.has('data/LIBINDEX.DIR'); }
  function showStart() {
    var has = haveData();
    $('start').style.display = has ? '' : 'none';
    $('forget').style.display = has ? '' : 'none';
    $('intro').style.display = has ? 'none' : '';
    $('msg').style.color = '#9c9';
    $('msg').textContent = has ? 'Game files found.' : 'Waiting for the game files.';
  }
  async function addFiles(list) {
    var arr = Array.prototype.slice.call(list), i;
    for (i = 0; i < arr.length; i++) {
      var f = arr[i], rel = (f.webkitRelativePath || f.name).split('/');
      if (rel.length > 1) rel.shift();               /* the chosen folder's own name */
      rel[rel.length - 1] = rel[rel.length - 1].toUpperCase();
      var path = norm('data/' + rel.join('/'));
      $('msg').textContent = 'Copying ' + (i + 1) + ' / ' + arr.length + ': ' + f.name;
      var d = new Uint8Array(await f.arrayBuffer()), rec = { d: d, n: d.length };
      files.set(path, rec);
      await idbPut(path, rec);
    }
    showStart();
    if (!haveData()) { $('msg').style.color = '#e88'; $('msg').textContent = 'LIBINDEX.DIR is not among the files you chose.'; }
  }
  $('dirpick').onchange = function (e) { addFiles(e.target.files); };
  $('filepick').onchange = function (e) { addFiles(e.target.files); };
  window.addEventListener('dragover', function (e) { e.preventDefault(); });
  window.addEventListener('drop', function (e) { if (!running && e.dataTransfer && e.dataTransfer.files.length) { e.preventDefault(); addFiles(e.dataTransfer.files); } });
  $('forget').onclick = async function () {
    if (!confirm('Delete the game files and all saves stored in this browser?')) return;
    files.clear(); await idbClear(); showStart();
  };

  /* ---------------------------------------------------------------- start */
  var wasmMod = null;
  async function boot() {
    try {
      db = await idbOpen();
      await idbLoadAll();
      var resp = await fetch('pm2.wasm');
      if (!resp.ok) throw new Error('pm2.wasm: HTTP ' + resp.status);
      wasmMod = await WebAssembly.compile(await resp.arrayBuffer());
    } catch (e) { return fail('Cannot load the game', e); }
    showStart();
    if (navigator.storage && navigator.storage.persist) navigator.storage.persist().catch(function () {});
  }
  $('start').onclick = async function () {
    if (running) return;
    var imports = { env: env, wasi_snapshot_preview1: {} }, i, name;
    WebAssembly.Module.imports(wasmMod).forEach(function (im) {
      if (im.module === 'wasi_snapshot_preview1' && !wasi[im.name]) wasi[im.name] = function () { return E.NOSYS; };
    });
    for (name in wasi) imports.wasi_snapshot_preview1[name] = wasi[name];
    try {
      var inst = await WebAssembly.instantiate(wasmMod, imports);
      ex = inst.exports; memory = ex.memory;
    } catch (e) { return fail('Cannot start the game', e); }
    running = true;
    $('setup').style.display = 'none'; canvas.style.display = 'block'; $('bar').style.display = 'flex';
    fitCanvas();
    window.addEventListener('resize', fitCanvas);
    window.addEventListener('orientationchange', fitCanvas);
    document.addEventListener('fullscreenchange', fitCanvas);
    if (window.ResizeObserver) new ResizeObserver(fitCanvas).observe($('stage'));
    applyPad();
    startAudio();                                    /* inside the click: the browser allows sound */
    window.addEventListener('pagehide', flushAll);
    document.addEventListener('visibilitychange', function () { if (document.hidden) flushAll(); });
    setInterval(flushAll, 10000);
    runGame();
  };
  boot();
})();
