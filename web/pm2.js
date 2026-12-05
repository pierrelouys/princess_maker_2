/* pm2.js - runs pm2.wasm in a page: WASI file calls on a small file store (kept in IndexedDB), the Asyncify suspend/resume that lets the
 * game's blocking loops share the browser thread, canvas, keyboard / mouse / touch / gamepad, audio. No libraries; works from any static
 * host (GitHub Pages): no special headers, no service worker. See README.md. */
'use strict';
(function () {
  var W = 640, H = 400;
  var $ = function (id) { return document.getElementById(id); };
  var td = new TextDecoder(), te = new TextEncoder();

  /* ---------------------------------------------------------------- diagnostic log (shown on the setup page, kept across page reloads) */
  /* diagnostic log: owned by the inline script in index.html (window.__plog), so it also works if this file fails half way */
  function L(m) { if (window.__plog) window.__plog(m); else { try { console.log(m); } catch (e) {} } }
  function Lerr(e) { return e ? (e.name ? e.name + ': ' : '') + (e.message || e) : String(e); }
  window.__pm2build = '20261205-2120';
  L('pm2.js started');
  L('UA: ' + navigator.userAgent);
  L('href: ' + location.href + ' secureContext=' + window.isSecureContext);
  L('features: indexedDB=' + (typeof indexedDB) + ' DecompressionStream=' + (typeof DecompressionStream) + ' Blob.arrayBuffer=' + (typeof Blob.prototype.arrayBuffer) + ' WebAssembly=' + (typeof WebAssembly) + ' storage.persist=' + !!(navigator.storage && navigator.storage.persist));
  try { navigator.storage.estimate().then(function (q) { L('storage estimate: usage=' + q.usage + ' quota=' + q.quota); }, function (e) { L('storage estimate failed: ' + Lerr(e)); }); } catch (e) { L('storage estimate unavailable'); }
  try { navigator.storage.persisted().then(function (p) { L('storage persisted=' + p); }, function () {}); } catch (e) {}

  /* ---------------------------------------------------------------- file store */
  var files = new Map();                 /* path -> { d: Uint8Array (capacity), n: length } ; the game's working folder is the root */
  var db = null, STORE = 'files';
  var NOPERSIST = /^pm2_log\.txt$/i;     /* the log is not kept */

  function idbOpen() {
    return new Promise(function (res) {
      try {
        var r = indexedDB.open('pm2', 1);
        r.onupgradeneeded = function () { r.result.createObjectStore(STORE); };
        r.onsuccess = function () { L('idb: opened database pm2'); res(r.result); };
        r.onerror = function () { L('idb: OPEN FAILED: ' + Lerr(r.error) + ' (files will NOT be kept across reloads)'); res(null); };
        r.onblocked = function () { L('idb: open BLOCKED'); };
      } catch (e) { L('idb: open threw: ' + Lerr(e)); res(null); }
    });
  }
  function idbLoadAll() {
    return new Promise(function (res) {
      if (!db) return res();
      var tx = db.transaction(STORE, 'readonly'), cur = tx.objectStore(STORE).openCursor();
      cur.onsuccess = function () {
        var c = cur.result;
        if (!c) { L('idb: loaded stored files, store now holds ' + files.size + ' file(s)'); return res(); }
        var v = c.value;
        if (v instanceof ArrayBuffer) v = new Uint8Array(v);
        files.set(c.key, { d: v, n: v.length });
        c.continue();
      };
      cur.onerror = function () { L('idb: load cursor error: ' + Lerr(cur.error)); res(); };
    });
  }
  function idbPut(path, f) {
    if (!db) { L('idb: put skipped (no database): ' + path); return Promise.resolve(); }
    if (NOPERSIST.test(path)) return Promise.resolve();
    return new Promise(function (res) {
      try {
        var tx = db.transaction(STORE, 'readwrite');
        tx.objectStore(STORE).put(f.d.slice(0, f.n), path);
        tx.oncomplete = function () { res(); };
        tx.onerror = function () { L('idb: put ERROR ' + path + ': ' + Lerr(tx.error)); res(); };
        tx.onabort = function () { L('idb: put ABORTED ' + path + ': ' + Lerr(tx.error) + ' (kept in memory only)'); res(); };
      } catch (e) { L('idb: put threw ' + path + ': ' + Lerr(e)); res(); }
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
  var textLast = 0;
  /* the keyboard button exists only while the game asks for typed text (name entry) */
  function pollText() {
    var t = ex.web_text_mode ? ex.web_text_mode() : 0, b = $('kbtoggle');
    if (t === textLast) return;
    textLast = t;
    b.style.display = t ? 'flex' : 'none';
    if (!t) { var k = $('kb'); if (k && document.activeElement === k) k.blur(); }
  }
  function pollPad() {
    pollText();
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
  var kb = $('kb');
  window.addEventListener('keydown', function (e) {
    if (e.target === kb) return;                      /* the on-screen keyboard field has its own handlers (below) */
    if (!running || e.ctrlKey || e.metaKey) return;
    var id = keyId(e.code);
    if (id) { e.preventDefault(); if (!e.repeat) key(id, true); }
    if (e.key && e.key.length === 1 && !e.altKey) ex.web_text(e.key.charCodeAt(0));
  });
  window.addEventListener('keyup', function (e) {
    if (e.target === kb) return;
    var id = keyId(e.code);
    if (id) { e.preventDefault(); key(id, false); }
  });
  window.addEventListener('blur', function () { if (!running) return; Object.keys(KEYS).forEach(function (c) { ex.web_key(KEYS[c], 0); }); ex.web_key(15, 0); });

  function mouse(e) {
    if (!running) return;
    var r = canvas.getBoundingClientRect();
    var x = Math.max(0, Math.min(W - 1, Math.floor((e.clientX - r.left) * W / r.width)));
    var y = Math.max(0, Math.min(H - 1, Math.floor((e.clientY - r.top) * H / r.height)));
    ex.web_mouse(x, y, e.type === 'pointerup' || e.type === 'pointercancel' ? 0 : (e.buttons & 3));
  }
  /* Touch / pen: the game highlights what the pointer is over and a click acts on the highlighted item. So a finger first MOVES the pointer
     (the game shows the highlight), dragging moves it without clicking, and lifting a finger that did not drag is the click (sent a moment
     later, so the game has seen the new position first). The mouse keeps its own buttons. */
  function cpos(e) {
    var r = canvas.getBoundingClientRect();
    return { x: Math.max(0, Math.min(W - 1, Math.floor((e.clientX - r.left) * W / r.width))),
             y: Math.max(0, Math.min(H - 1, Math.floor((e.clientY - r.top) * H / r.height))) };
  }
  var T = null;                                       /* the finger in progress: { id, cx, cy, drag } */
  function touchPtr(e, t) {
    if (!running) return;
    var p = cpos(e);
    if (t === 'pointerdown') {
      if (T) return;
      T = { id: e.pointerId, cx: e.clientX, cy: e.clientY, drag: false };
      ex.web_mouse(p.x, p.y, 0);
    } else if (T && e.pointerId === T.id) {
      if (t === 'pointermove') {
        if (!T.drag && Math.abs(e.clientX - T.cx) + Math.abs(e.clientY - T.cy) > 12) T.drag = true;
        ex.web_mouse(p.x, p.y, 0);
      } else {
        var tap = (t === 'pointerup') && !T.drag;
        T = null;
        ex.web_mouse(p.x, p.y, 0);
        if (tap) setTimeout(function () {
          if (!running) return;
          ex.web_mouse(p.x, p.y, 1);
          setTimeout(function () { if (running) ex.web_mouse(p.x, p.y, 0); }, 90);
        }, 40);
      }
    }
  }
  ['pointerdown', 'pointermove', 'pointerup', 'pointercancel'].forEach(function (t) {
    canvas.addEventListener(t, function (e) {
      e.preventDefault();
      if (t === 'pointerdown') try { canvas.setPointerCapture(e.pointerId); } catch (x) {}
      if (e.pointerType === 'mouse') mouse(e); else touchPtr(e, t);
    });
  });
  /* on-screen keyboard: a button in the bar focuses a hidden text field, which makes the phone's keyboard appear (name entry).
     The field always holds a few blanks, so that a Backspace has something to delete; whatever changes is sent to the game. */
  var SENT = '        ';
  function kbReset() { kb.value = SENT; try { kb.setSelectionRange(SENT.length, SENT.length); } catch (x) {} }
  function tapKey(id) { key(id, true); setTimeout(function () { key(id, false); }, 80); }
  kb.addEventListener('input', function () {
    if (!running) return;
    var v = kb.value, i;
    if (v.length < SENT.length) { for (i = v.length; i < SENT.length; i++) tapKey(14); }
    else if (v !== SENT) {
      var add = v.replace(/^ {0,8}/, '');
      for (i = 0; i < add.length; i++) ex.web_text(add.charCodeAt(i));
    }
    kbReset();
  });
  kb.addEventListener('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); if (!e.repeat) tapKey(5); } });
  $('kbtoggle').onclick = function () {
    if (document.activeElement === kb) kb.blur(); else { kbReset(); kb.focus(); }
  };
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
    var ks = Array.from(files.keys());
    L('showStart: haveData=' + has + ' (looking for key "data/LIBINDEX.DIR"), ' + ks.length + ' file(s) in store' + (ks.length ? '; first keys: ' + ks.slice(0, 8).join(', ') : ''));
    $('start').style.display = has ? '' : 'none';
    $('forget').style.display = has ? '' : 'none';
    $('intro').style.display = has ? 'none' : '';
    $('msg').style.color = '#9c9';
    $('msg').textContent = has ? 'Game files found.' : 'Waiting for the game files.';
  }
  /* ---- zip reading: no library; the browser's DecompressionStream does the Deflate part ---- */
  var crcTab = null;
  function crc32(d) {
    var c, n, k, r = 0xFFFFFFFF;
    if (!crcTab) {
      crcTab = new Uint32Array(256);
      for (n = 0; n < 256; n++) { c = n; for (k = 0; k < 8; k++) c = c & 1 ? 0xEDB88320 ^ (c >>> 1) : c >>> 1; crcTab[n] = c >>> 0; }
    }
    for (n = 0; n < d.length; n++) r = crcTab[(r ^ d[n]) & 255] ^ (r >>> 8);
    return (r ^ 0xFFFFFFFF) >>> 0;
  }
  function isZip(f, head) {
    return /\.zip$/i.test(f.name) || (head.length >= 4 && head[0] === 0x50 && head[1] === 0x4B && head[2] === 3 && head[3] === 4);
  }
  /* the entries of a zip: [{ name, method, flags, crc, csize, usize, off }] from the central directory (which, unlike the local headers,
     always has the real sizes, also for zips written with data descriptors) */
  function zipEntries(z) {
    var v = new DataView(z.buffer, z.byteOffset, z.byteLength), i, out = [];
    for (i = z.length - 22; i >= Math.max(0, z.length - 22 - 65535); i--) if (v.getUint32(i, true) === 0x06054B50) break;
    if (i < 0 || v.getUint32(i, true) !== 0x06054B50) throw new Error('not a zip file (no end-of-archive record)');
    var count = v.getUint16(i + 10, true), pos = v.getUint32(i + 16, true);
    if (count === 0xFFFF || pos === 0xFFFFFFFF) throw new Error('zip64 archives are not supported');
    for (i = 0; i < count; i++) {
      if (pos + 46 > z.length || v.getUint32(pos, true) !== 0x02014B50) throw new Error('damaged zip (bad central directory)');
      var fl = v.getUint16(pos + 8, true), nl = v.getUint16(pos + 28, true), el = v.getUint16(pos + 30, true), cl = v.getUint16(pos + 32, true);
      var nb = z.subarray(pos + 46, pos + 46 + nl);
      out.push({
        name: new TextDecoder((fl & 0x800) ? 'utf-8' : 'latin1').decode(nb).replace(/\\/g, '/'),
        flags: fl, method: v.getUint16(pos + 10, true), crc: v.getUint32(pos + 16, true),
        csize: v.getUint32(pos + 20, true), usize: v.getUint32(pos + 24, true), off: v.getUint32(pos + 42, true)
      });
      pos += 46 + nl + el + cl;
    }
    return out;
  }
  async function zipRead(z, e) {
    var v = new DataView(z.buffer, z.byteOffset, z.byteLength), o = e.off;
    if (e.flags & 1) throw new Error(e.name + ' is encrypted');
    if (o + 30 > z.length || v.getUint32(o, true) !== 0x04034B50) throw new Error('damaged zip (bad entry for ' + e.name + ')');
    var a = o + 30 + v.getUint16(o + 26, true) + v.getUint16(o + 28, true), raw = z.subarray(a, a + e.csize), d;
    if (e.method === 0) d = raw.slice();
    else if (e.method === 8) {
      if (typeof DecompressionStream !== 'function') throw new Error('this browser cannot unpack zip files (no DecompressionStream); unzip it and choose the folder instead');
      try { d = new Uint8Array(await new Response(new Blob([raw]).stream().pipeThrough(new DecompressionStream('deflate-raw'))).arrayBuffer()); }
      catch (x) { throw new Error(e.name + ' is damaged (cannot be unpacked)'); }
    } else throw new Error(e.name + ' uses an unsupported zip compression method (' + e.method + ')');
    if (d.length !== e.usize || crc32(d) !== e.crc) throw new Error(e.name + ' is damaged (checksum mismatch)');
    return d;
  }
  /* A zip normally holds the game inside a folder of its own (Princess_Maker_2/LIBINDEX.DIR). That folder is the game's root:
     what is under it goes to data/, the same as when the folder itself is chosen. A zip without LIBINDEX.DIR (just the sound banks,
     say) loses its one top-level folder, if it has exactly one. */
  function zipRoot(names) {
    var i, parts, top = null;
    for (i = 0; i < names.length; i++) {
      parts = names[i].split('/');
      if (parts[parts.length - 1].toUpperCase() === 'LIBINDEX.DIR') { parts.pop(); return parts.join('/'); }
    }
    for (i = 0; i < names.length; i++) {
      parts = names[i].split('/');
      if (parts.length < 2) return '';
      if (top === null) top = parts[0]; else if (top !== parts[0]) return '';
    }
    return top || '';
  }
  /* every file of the zip, as [path under data/, bytes], in the order of the archive */
  /* the whole file's bytes. The read is started as soon as the file is picked (see picked()), before the input is cleared: on Android the
     picked file can stop being readable (NotFoundError) once the input lets go of it. Falls back to FileReader if arrayBuffer() fails. */
  function readBuf(f) {
    var p = f.__p || (f.__p = f.arrayBuffer());
    return p.catch(function (e) {
      L('read: arrayBuffer() failed for ' + f.name + ': ' + Lerr(e) + ' - trying FileReader');
      return new Promise(function (res, rej) {
        var r = new FileReader();
        r.onload = function () { res(r.result); };
        r.onerror = function () { rej(r.error || new Error('FileReader failed')); };
        r.readAsArrayBuffer(f);
      });
    });
  }
  async function zipFiles(f, onProgress) {
    var t0 = performance.now();
    L('zip: reading ' + f.name + ' into memory (' + f.size + ' bytes)...');
    var z;
    try { z = new Uint8Array(await readBuf(f)); } catch (x) { L('zip: arrayBuffer() FAILED: ' + Lerr(x)); throw x; }
    L('zip: read ' + z.length + ' bytes in ' + Math.round(performance.now() - t0) + ' ms; first 4 bytes: ' + Array.prototype.slice.call(z.subarray(0, 4)).map(function (b) { return b.toString(16); }).join(' '));
    var all;
    try { all = zipEntries(z); } catch (x) { L('zip: central directory FAILED: ' + Lerr(x)); throw x; }
    L('zip: central directory lists ' + all.length + ' entr' + (all.length === 1 ? 'y' : 'ies'));
    var ents = all.filter(function (e) {
      return e.name.slice(-1) !== '/' && !/(^|\/)(__MACOSX\/|\._|\.DS_Store$)/.test(e.name);
    });
    L('zip: ' + ents.length + ' file entr' + (ents.length === 1 ? 'y' : 'ies') + ' after dropping folders/junk; first: ' + ents.slice(0, 5).map(function (e) { return e.name; }).join(' | '));
    var root = zipRoot(ents.map(function (e) { return e.name; })), pre = root ? root + '/' : '', out = [], i, e;
    L('zip: game root inside zip = "' + root + '" (LIBINDEX.DIR ' + (ents.some(function (e) { return /(^|\/)LIBINDEX\.DIR$/i.test(e.name); }) ? 'IS' : 'is NOT') + ' in the zip)');
    for (i = 0; i < ents.length; i++) {
      e = ents[i];
      if (pre && e.name.indexOf(pre) !== 0) { L('zip: skip (outside root) ' + e.name); continue; }
      var rel = e.name.slice(pre.length).split('/');
      rel[rel.length - 1] = rel[rel.length - 1].toUpperCase();
      onProgress(i + 1, ents.length, rel[rel.length - 1]);
      var t1 = performance.now(), d;
      try { d = await zipRead(z, e); } catch (x) { L('zip: ENTRY FAILED ' + e.name + ' (method ' + e.method + ', csize ' + e.csize + ', usize ' + e.usize + '): ' + Lerr(x)); throw x; }
      L('zip: ' + (i + 1) + '/' + ents.length + ' ' + e.name + ' method=' + e.method + ' ' + e.csize + '->' + d.length + ' bytes, ' + Math.round(performance.now() - t1) + ' ms => data/' + rel.join('/'));
      out.push([norm('data/' + rel.join('/')), d]);
    }
    L('zip: unpacked ' + out.length + ' file(s) in ' + Math.round(performance.now() - t0) + ' ms');
    return out;
  }
  async function store(path, d) {
    var rec = { d: d, n: d.length }, t0 = performance.now();
    files.set(path, rec);
    await idbPut(path, rec);
    L('store: ' + path + ' ' + d.length + ' bytes (memory + IndexedDB) in ' + Math.round(performance.now() - t0) + ' ms');
  }
  /* Android hands the browser a file picked through the picker's "Downloads" shortcut or "Recent" list as a link that Chrome and Firefox often
     cannot open (NotFoundError in Chrome; a bare "cancel" in Firefox). The same file picked through "Internal storage" opens fine. */
  var HINT = 'Android did not let the browser open that file. This happens when a file is picked through the picker\'s "Downloads" shortcut or "Recent" list. ' +
             'Tap Choose zip again, open the picker\'s menu (the three lines at the top left), choose "Internal storage", open the Download folder and pick the zip there.';
  async function addFiles(list) {
    var arr = Array.prototype.slice.call(list), i, zips = 0, bad = null;
    L('addFiles: ' + arr.length + ' file(s) to process');
    for (i = 0; i < arr.length; i++) {
      var f = arr[i], rel = (f.webkitRelativePath || f.name).split('/'), n = i + 1;
      L('addFiles: #' + n + ' name="' + f.name + '" size=' + f.size + ' type="' + f.type + '" relpath="' + (f.webkitRelativePath || '') + '"');
      try {
        var head = new Uint8Array((await readBuf(f)).slice(0, 4));
        var zip = isZip(f, head);
        L('addFiles: #' + n + ' head bytes=' + Array.prototype.slice.call(head).join(',') + ' => isZip=' + zip);
        if (zip) {
          zips++;
          var got = await zipFiles(f, function (k, t, nm) { $('msg').textContent = 'Unpacking ' + f.name + ' ' + k + ' / ' + t + ': ' + nm; });
          if (!got.length) throw new Error('no files in it');
          for (var j = 0; j < got.length; j++) await store(got[j][0], got[j][1]);
          L('addFiles: zip done, ' + got.length + ' file(s) stored');
          continue;
        }
      } catch (e) { bad = f.name + ': ' + Lerr(e); L('addFiles: #' + n + ' FAILED: ' + bad); continue; }
      if (rel.length > 1) rel.shift();               /* the chosen folder's own name */
      rel[rel.length - 1] = rel[rel.length - 1].toUpperCase();
      var path = norm('data/' + rel.join('/'));
      $('msg').textContent = 'Copying ' + n + ' / ' + arr.length + ': ' + f.name;
      try { await store(path, new Uint8Array(await readBuf(f))); } catch (e) { bad = f.name + ': ' + Lerr(e); L('addFiles: #' + n + ' copy FAILED: ' + bad); }
    }
    L('addFiles: loop finished');
    showStart();
    if (bad) { $('msg').style.color = '#e88'; $('msg').textContent = /NotFoundError|NotReadableError/.test(bad) ? HINT : 'Cannot read ' + bad; }
    else if (!haveData()) { $('msg').style.color = '#e88'; $('msg').textContent = zips ? 'LIBINDEX.DIR is not in the zip you chose.' : 'LIBINDEX.DIR is not among the files you chose.'; }
  }
  /* copy the list first: clearing the input (so that choosing the same file again fires change) empties its live FileList */
  var picking = false;
  function picked(e) {
    var n = e.target.files ? e.target.files.length : 0;
    L('picker: "' + e.type + '" on #' + e.target.id + ', files.length=' + n);
    if (!n) { L('picker: no files in the list, nothing to do'); return; }
    if (picking) { L('picker: already busy, ignoring'); return; }
    picking = true;
    var inp = e.target, l = Array.prototype.slice.call(inp.files);
    l.forEach(function (f) { try { f.__p = f.arrayBuffer(); f.__p.catch(function () {}); } catch (x) { L('read: cannot start reading ' + f.name + ': ' + Lerr(x)); } });
    L('picker: taking ' + l.map(function (f) { return f.name + ' (' + f.size + ' bytes)'; }).join(', '));
    $('msg').style.color = '#9c9'; $('msg').textContent = 'Received ' + l.length + ' file(s)...';
    addFiles(l).catch(function (x) { L('addFiles: THREW ' + Lerr(x) + (x && x.stack ? '\n' + x.stack : '')); $('msg').style.color = '#e88'; $('msg').textContent = 'Cannot read the files: ' + Lerr(x); })
      .then(function () { picking = false; try { inp.value = ''; } catch (x) {} });
  }
  /* Firefox on Android has been seen to report "cancel" (or nothing) although a file was chosen: look at the inputs' file lists
     on every picker event and for a while after the page regains focus, and take the file wherever it shows up */
  function grab(why) {
    ['dirpick', 'zippick'].forEach(function (id) {
      var el = $(id);
      if (el.files && el.files.length && !picking) { L('grab (' + why + '): #' + id + ' holds ' + el.files.length + ' file(s)'); picked({ type: why, target: el }); }
    });
  }
  ['dirpick', 'zippick'].forEach(function (id) {
    var el = $(id);
    ['click', 'cancel', 'input'].forEach(function (t) {
      el.addEventListener(t, function () {
        L('event "' + t + '" on #' + id + ', files.length=' + (el.files ? el.files.length : 'n/a'));
        if (t !== 'click') { grab(t); setTimeout(function () { grab(t + '+300ms'); }, 300); setTimeout(function () { grab(t + '+1500ms'); if (t === 'cancel' && !picking && !haveData() && !(el.files && el.files.length)) { $('msg').style.color = '#e88'; $('msg').textContent = 'No file was received. ' + HINT; } }, 1500); }
      });
    });
    el.onchange = picked;
  });
  window.addEventListener('focus', function () {
    var n = 0, iv = setInterval(function () { grab('poll'); if (++n > 20) clearInterval(iv); }, 500);
  });
  window.addEventListener('dragover', function (e) { e.preventDefault(); });
  window.addEventListener('drop', function (e) { if (!running && e.dataTransfer && e.dataTransfer.files.length) { e.preventDefault(); addFiles(e.dataTransfer.files); } });
  $('forget').onclick = async function () {
    if (!confirm('Delete the game files and all saves stored in this browser?')) return;
    files.clear(); await idbClear(); await loadBanks(); showStart();
  };

  /* ---------------------------------------------------------------- start */
  var wasmMod = null;
  /* the sound banks ship with the site (data/ next to index.html, copied from assets/ by build.sh); fetched once into the file store */
  async function loadBanks() {
    var names = ['PM2GM.PHD', 'PM2GM.PBD', 'PM2GM2.PHD', 'PM2GM2.PBD'], i;
    for (i = 0; i < names.length; i++) {
      if (files.has('data/' + names[i])) { L('banks: ' + names[i] + ' already in store'); continue; }
      try {
        $('msg').textContent = 'Loading sound bank ' + names[i] + '...';
        var r = await fetch('data/' + names[i]);
        L('banks: fetch data/' + names[i] + ' => HTTP ' + r.status);
        if (r.ok) await store('data/' + names[i], new Uint8Array(await r.arrayBuffer()));
      } catch (e) { L('banks: ' + names[i] + ' FAILED: ' + Lerr(e)); }
    }
  }
  async function boot() {
    L('boot: start');
    try {
      db = await idbOpen();
      await idbLoadAll();
      L('boot: fetching pm2.wasm');
      var resp = await fetch('pm2.wasm', { cache: 'no-cache' });
      if (!resp.ok) throw new Error('pm2.wasm: HTTP ' + resp.status);
      var buf = await resp.arrayBuffer();
      L('boot: pm2.wasm downloaded, ' + buf.byteLength + ' bytes; compiling');
      wasmMod = await WebAssembly.compile(buf);
      L('boot: pm2.wasm compiled');
    } catch (e) { L('boot: FAILED: ' + Lerr(e)); return fail('Cannot load the game', e); }
    await loadBanks();
    L('boot: sound banks done');
    showStart();
    L('boot: finished, waiting for the user');
  }
  $('start').onclick = async function () {
    L('start: clicked');
    if (running) return;
    if (navigator.storage && navigator.storage.persist) navigator.storage.persist().then(function (p) { L('storage.persist() => ' + p); }, function (e) { L('storage.persist() failed: ' + Lerr(e)); });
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
