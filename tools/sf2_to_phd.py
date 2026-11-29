#!/usr/bin/env python3
"""Build the General Midi instrument bank PM2GM.PHD / PM2GM.PBD (read by psp/src/sas.c) from a GM SoundFont.

    sf2_to_phd.py [--used tools/mmd_used.json] [soundfont.sf2 [outdir]]

--rate HZ caps the waveform sampling rate (windowed-sinc low-pass, then decimation): the PSP has about 18 MB of heap, and a
44.1 kHz copy of a large SoundFont does not fit. The tone pitch maths uses the stored rate, so tuning is unchanged.
With --used only the programs the game's songs select, and in them only the zones that cover keys the songs play (and only
the drum keys they play), are converted; every other program number points at the nearest packed one, so the bank stays small.
The file comes from tools/mmd_used.py. Without it the whole General MIDI set is packed.

Layout: the PHD/PBD format of docs "PHD_PBD_Format" (little endian).
  PHD   'PPHD' common attribute (version 0x00010000), 'PPPG' program attribute (programs 0..127), 'PPTN' tone attribute,
        'PPVA' VAG attribute. One extra attribute 'PPDR' (arbitrary attributes are allowed by the format) holds the drum
        kit as one program parameter; the common attribute's reserve2[0] holds its offset.
  PBD   the ADPCM (VAG) waveform parts, back to back, 16 byte blocks of 2 header bytes + 14 bytes = 28 samples.
        Block header: byte 0 = (filter << 4) | shift, byte 1 = loop information as in the SAS Overview:
        6 = loop start block, 3 = loop end block, 7 = playback end (one-shot samples get one extra block with 7).
        The loop start block is always encoded with filter 0, so the looped sample does not depend on the history
        left over from the end of the loop.
Tone parameters follow the document (volume 0..4096, panpot 0..127, centerNote, centerDetune, note range ...).
Things this bank defines because the document leaves them to the user:
  * adsr1 / adsr2 hold times, not the hardware bit fields (those figures are not in the documents and libsndp is not
    used): adsr1 = attack_ms | decay_ms << 16, adsr2 = release_ms | sustain_permille << 16.
    decay_ms is the time to fall from full level to the sustain level; release_ms the time from full level to zero.
  * the VAG parameter's reserved word holds 1 when the waveform loops.
  * a region whose SoundFont scale tuning is 0 (drums) is split into one tone per key with centerNote = that key.
Bank 0 programs are the melodic presets, bank 128 preset 0 is the drum kit.
"""
import sys, struct, math, json
import numpy as np

USED = None                                    # --used FILE (tools/mmd_used.py): pack only what the songs play
if '--used' in sys.argv:
    _i = sys.argv.index('--used')
    USED = json.load(open(sys.argv[_i + 1]))
    del sys.argv[_i:_i + 2]
RATE_CAP = 0                                   # --rate HZ: waveforms sampled faster are low-passed and brought down to HZ
if '--rate' in sys.argv:
    _i = sys.argv.index('--rate')
    RATE_CAP = int(sys.argv[_i + 1])
    del sys.argv[_i:_i + 2]
SRC = sys.argv[1] if len(sys.argv) > 1 else '/usr/share/sounds/sf2/TimGM6mb.sf2'
OUT = sys.argv[2] if len(sys.argv) > 2 else '.'
REF_VEL = 100
ATT_SCALE = 0.4      # initialAttenuation scale: the E-mu convention (also used by common SoundFont players); at 1.0 this soundfont
                     # came out about 4 dB quieter in the offline comparison against the original recording
FILT = [(0, 0), (60, 0), (115, -52), (98, -55), (122, -60)]


# ------------------------------------------------------------------------------------------------ SoundFont
def read_sf2(path):
    d = open(path, 'rb').read()
    assert d[:4] == b'RIFF' and d[8:12] == b'sfbk'
    ch = {}
    def walk(o, end):
        while o + 8 <= end:
            tag, sz = d[o:o + 4], struct.unpack_from('<I', d, o + 4)[0]
            if tag == b'LIST':
                walk(o + 12, o + 8 + sz)
            else:
                ch[tag] = (o + 8, sz)
            o += 8 + sz + (sz & 1)
    walk(12, len(d))
    def recs(tag, size, fmt):
        o, sz = ch[tag]
        return [struct.unpack_from(fmt, d, o + i * size) for i in range(sz // size)]
    so, ss = ch[b'smpl']
    return dict(
        smpl=np.frombuffer(d, dtype='<i2', count=ss // 2, offset=so),
        phdr=recs(b'phdr', 38, '<20sHHHIII'), pbag=recs(b'pbag', 4, '<HH'), pgen=recs(b'pgen', 4, '<Hh'),
        inst=recs(b'inst', 22, '<20sH'), ibag=recs(b'ibag', 4, '<HH'), igen=recs(b'igen', 4, '<Hh'),
        shdr=recs(b'shdr', 46, '<20sIIIIIBbHH'))


def zones(bag, gen, a, b, last):
    """Zones a..b-1 of a bag table as dicts (the global zone is merged into the others)."""
    glob, out = {}, []
    for z in range(a, b):
        g0, g1 = bag[z][0], bag[z + 1][0]
        gs = {}
        for oper, amt in gen[g0:g1]:
            gs[oper] = amt
        if last in gs:
            m = dict(glob); m.update(gs); out.append(m)
        elif z == a:
            glob = gs
    return out


def rng(v, default=(0, 127)):
    if v is None:
        return default
    v &= 0xFFFF
    return (v & 0xFF, v >> 8)


def tc(v, default):
    return 2.0 ** ((default if v is None else v) / 1200.0)


def preset_regions(sf, idx):
    ph = sf['phdr']
    regs = []
    for pz in zones(sf['pbag'], sf['pgen'], ph[idx][3], ph[idx + 1][3], 41):
        pk, pv = rng(pz.get(43)), rng(pz.get(44))
        ii = pz[41]
        inst = sf['inst']
        for iz in zones(sf['ibag'], sf['igen'], inst[ii][1], inst[ii + 1][1], 53):
            k, v = rng(iz.get(43)), rng(iz.get(44))
            klo, khi = max(k[0], pk[0]), min(k[1], pk[1])
            vlo, vhi = max(v[0], pv[0]), min(v[1], pv[1])
            if klo > khi or vlo > vhi:
                continue
            r = dict(iz); r['klo'], r['khi'], r['vlo'], r['vhi'] = klo, khi, vlo, vhi
            r['p_att'] = pz.get(48, 0)
            regs.append(r)
    sel = [r for r in regs if r['vlo'] <= REF_VEL <= r['vhi']]
    return sel or regs


# ------------------------------------------------------------------------------------------------ ADPCM
def encode_adpcm(x, loop_block0, loop_blocks, oneshot):
    """x: int array, multiple of 28 long. Returns bytes. loop_block0 = index of the loop start block or -1."""
    x = np.asarray(x, dtype=np.int64)
    nb = len(x) // 28
    xp1 = np.concatenate(([0], x[:-1])); xp2 = np.concatenate(([0, 0], x[:-2]))
    shifts = np.zeros((5, nb), dtype=np.int64); mres = np.zeros((5, nb), dtype=np.int64)
    for f, (c0, c1) in enumerate(FILT):
        r = (x - ((xp1 * c0 + xp2 * c1) >> 6)).reshape(nb, 28)
        pos, neg = r.max(axis=1), -r.min(axis=1)
        need = np.maximum(np.maximum(pos, 0) / 7.0, np.maximum(neg, 0) / 8.0)
        with np.errstate(divide='ignore'):
            sh = 12 - np.ceil(np.log2(np.maximum(need, 1.0))).astype(np.int64)
        shifts[f] = np.clip(sh, 0, 12); mres[f] = np.maximum(pos, neg)
    score = shifts * 100000000 - mres
    pick = score.argmax(axis=0)
    pick[0] = 0
    if loop_block0 >= 0:
        pick[loop_block0] = 0
    out = bytearray()
    s1 = s2 = 0
    xs = x.tolist()
    last = nb - 1
    for b in range(nb):
        f = int(pick[b]); sh = int(shifts[f][b]); c0, c1 = FILT[f]; step = 1 << (12 - sh)
        flag = 0
        if loop_block0 >= 0:
            if b == loop_block0: flag = 6
            if b == last: flag = 3
        blk = bytearray([(f << 4) | sh, flag])
        nib = []
        for n in range(28):
            pred = (s1 * c0 + s2 * c1 + 32) >> 6
            q = int(round((xs[b * 28 + n] - pred) / step))
            q = -8 if q < -8 else 7 if q > 7 else q
            rec = pred + q * step
            rec = -32768 if rec < -32768 else 32767 if rec > 32767 else rec
            s2, s1 = s1, rec
            nib.append(q & 15)
        for i in range(14):
            blk.append(nib[2 * i] | (nib[2 * i + 1] << 4))
        out += blk
    if oneshot:
        out += bytes([0, 7]) + bytes(14)
    return bytes(out)


def gcd(a, b):
    while b: a, b = b, a % b
    return a


def resample(x, sc):
    """Catmull-Rom resampling of x by the factor sc (output length round(len * sc))."""
    x = np.asarray(x, dtype=np.float64)
    n = int(round(len(x) * sc))
    pos = np.arange(n) / sc
    i = np.floor(pos).astype(np.int64); f = pos - i
    g = lambda j: x[np.clip(i + j, 0, len(x) - 1)]
    p0, p1, p2, p3 = g(-1), g(0), g(1), g(2)
    y = 0.5 * ((2 * p1) + (-p0 + p2) * f + (2 * p0 - 5 * p1 + 4 * p2 - p3) * f * f + (-p0 + 3 * p1 - 3 * p2 + p3) * f ** 3)
    return np.rint(np.clip(y, -32768, 32767)).astype(np.int64)


_cache = {}
def downsample(x, sc):
    """Low-pass at 0.45 * the new Nyquist-limited band (windowed sinc), then Catmull-Rom resampling by sc < 1."""
    fc = 0.5 * sc * 0.9
    n = 64
    t = np.arange(-n, n + 1)
    h = 2 * fc * np.sinc(2 * fc * t) * np.blackman(2 * n + 1)
    h /= h.sum()
    y = np.convolve(np.asarray(x, dtype=np.float64), h, mode='same')
    return resample(y, sc)


def make_vag(sf, sid, r):
    """Returns (pbd bytes, looped, rate) for sample sid with the region's offsets and loop mode."""
    sh = sf['shdr'][sid]
    start, end, ls, le, rate = sh[1], sh[2], sh[3], sh[4], sh[5]
    s_off = r.get(0, 0) + r.get(4, 0) * 32768
    e_off = r.get(1, 0) + r.get(12, 0) * 32768
    ls_off = r.get(2, 0) + r.get(45, 0) * 32768
    le_off = r.get(3, 0) + r.get(50, 0) * 32768
    mode = r.get(54, 0) & 3
    key = (sid, s_off, e_off, ls_off, le_off, mode)
    if key in _cache:
        return _cache[key]
    a, b = start + s_off, end + e_off
    pcm = sf['smpl'][a:b].astype(np.int64)
    looped = mode in (1, 3) and (le + le_off) - (ls + ls_off) >= 8 and a <= ls + ls_off and le + le_off <= b
    sc = 1.0
    if RATE_CAP and rate > RATE_CAP and len(pcm) > 64:
        sc = RATE_CAP / float(rate)
        if looped and round((le + le_off - ls - ls_off) * sc) < 8:
            sc = 1.0
    if sc != 1.0:
        pcm = downsample(pcm, sc)
        rate = int(round(rate * sc))
    if looped:
        L0, L1 = int(round((ls + ls_off - a) * sc)), int(round((le + le_off - a) * sc))
        L1 = min(L1, len(pcm))
        head, loop = pcm[:L0], pcm[L0:L1]
        head_raw = head
        pad = (-len(head)) % 28
        head = np.concatenate((np.full(pad, pcm[0] if len(pcm) else 0, dtype=np.int64), head))
        n = len(loop)
        k = 28 // gcd(n, 28)
        if k * n <= 8192:
            loop = np.tile(loop, k)                           # exact: a whole number of repeats fills whole blocks
        else:
            # The loop length has to be a multiple of 28. Stretching only the loop would play the sustained part at another
            # pitch than the attack (up to 45 cents in this bank). Stretch the whole waveform by m / n instead and raise its
            # sampling rate by the same factor: the pitch stays exact and the loop is m samples.
            m = max(56, int(round(n / 28.0)) * 28)
            sc = m / float(n)
            full = resample(np.concatenate((head_raw, pcm[L0:])), sc)
            L0 = int(round(len(head_raw) * sc))
            head = full[:L0]
            loop = full[L0:L0 + m]
            if len(loop) < m:
                loop = np.concatenate((loop, full[L0:L0 + m - len(loop)]))
            rate = int(round(rate * sc))
            pad = (-len(head)) % 28
            head = np.concatenate((np.full(pad, head[0] if len(head) else 0, dtype=np.int64), head))
        if len(loop) < 56:
            loop = np.tile(loop, 2)                           # the start (6) and end (3) flags need two blocks
        x = np.concatenate((head, loop))
        data = encode_adpcm(x, len(head) // 28, len(loop) // 28, False)
    else:
        if len(pcm) < 28:
            pcm = np.concatenate((pcm, np.zeros(28 - len(pcm), dtype=np.int64)))
        pcm = np.concatenate((pcm, np.zeros((-len(pcm)) % 28, dtype=np.int64)))
        data = encode_adpcm(pcm, -1, 0, True)
    _cache[key] = (data, looped, rate)
    return _cache[key]


# ------------------------------------------------------------------------------------------------ bank
def build():
    sf = read_sf2(SRC)
    ph = sf['phdr']
    find = {}
    for i in range(len(ph) - 1):
        find[(ph[i][2], ph[i][1])] = i                     # (bank, preset)

    vags, vag_index, tones = [], {}, []

    def add_tone(r, key_lo, key_hi, center_override=None):
        sid = r[53]
        sh = sf['shdr'][sid]
        vkey = (sid, r.get(0, 0), r.get(1, 0), r.get(2, 0), r.get(3, 0), r.get(4, 0), r.get(12, 0), r.get(45, 0), r.get(50, 0), r.get(54, 0) & 3)
        if vkey not in vag_index:
            data, looped, rate = make_vag(sf, sid, r)
            vag_index[vkey] = len(vags)
            vags.append((data, rate, looped))
        root = r.get(58, -1)
        if root < 0 or root > 127:
            root = sh[6] if sh[6] <= 127 else 60
        c = r.get(51, 0) * 100 + r.get(52, 0) + sh[7]
        n = int(round(c / 100.0))
        center = root - n if center_override is None else center_override
        cdet = -(c - 100 * n) if center_override is None else -c
        cdet = max(-99, min(99, cdet))
        att = r.get(48, 0) + r.get('p_att', 0)
        vol = int(round(4096 * 10 ** (-max(att, 0) * ATT_SCALE / 200.0)))
        pan = int(round(64 + max(-500, min(500, r.get(17, 0))) / 500.0 * 63))
        sus_cb = max(0, r.get(37, 0))
        sus = 10 ** (-sus_cb / 200.0)
        att_ms = int(min(65535, tc(r.get(34), -12000) * 1000))
        sus_db = sus_cb / 10.0
        dec_ms = int(min(65535, tc(r.get(36), -12000) * 1000 * sus_db / 100.0)) if sus < 0.999 else 0
        rel_ms = int(min(65535, max(8, tc(r.get(38), -12000) * 1000 * 0.25)))
        tones.append(dict(vag=vag_index[vkey], lo=key_lo, hi=key_hi, vol=max(0, min(4096, vol)), pan=max(0, min(127, pan)),
                          center=max(0, min(127, center)), cdet=cdet,
                          adsr1=att_ms | (dec_ms << 16), adsr2=rel_ms | (int(round(sus * 1000)) << 16)))
        return len(tones) - 1

    def kit(idx, keys=None):
        out = []
        for r in preset_regions(sf, idx):
            if r.get(56, 100) == 0:
                for k in range(r['klo'], r['khi'] + 1):
                    if keys is None or k in keys:
                        out.append(add_tone(r, k, k, center_override=k))
            elif keys is None or any(r['klo'] <= k <= r['khi'] for k in keys):
                out.append(add_tone(r, r['klo'], r['khi']))
        return out

    progs = {}
    need = {int(k): set(v) for k, v in USED['progs'].items()} if USED else None
    for p in range(128):
        if need is not None and p not in need:
            continue
        if (0, p) in find:
            progs[p] = kit(find[(0, p)], need[p] if need is not None else None)
        else:
            print('program %d missing in the SoundFont, borrowing a neighbour' % p)
    for p in range(128):
        if p not in progs:
            q = min(progs, key=lambda x: (abs(x - p), x))      # nearest packed program (unused numbers only)
            progs[p] = progs[q]
    drum = kit(find[(128, 0)], set(USED['drum']) if USED else None) if (128, 0) in find else []
    if not drum: print('WARNING: no drum kit (bank 128 preset 0) in the SoundFont')

    # ---- PBD
    pbd = bytearray(); vparams = []
    for data, rate, looped in vags:
        vparams.append((len(pbd), rate, len(data), 1 if looped else 0))
        pbd += data
    # ---- PHD
    ntone, nvag = len(tones), len(vags)
    p_off = 64
    prog_off_tab = 8 + 24 + 128 * 4                          # attribute header + reserve1[6] + 128 offsets
    pbytes = bytearray(); poff = []
    base = p_off + prog_off_tab
    cache = {}
    for p in range(128):
        key = tuple(progs[p])
        if key not in cache:
            cache[key] = base + len(pbytes)
            pbytes += struct.pack('<4I', len(key), 0, 0, 0) + struct.pack('<%dI' % len(key), *key)
        poff.append(cache[key])
    prog_attr_size = prog_off_tab + len(pbytes)
    t_off = p_off + prog_attr_size
    tone_attr = 32 + 96 * ntone
    v_off = t_off + tone_attr
    vag_attr = 32 + 16 * nvag
    d_off = v_off + vag_attr
    phd = bytearray()
    phd += b'PPHD' + struct.pack('<II', 56, 0x00010000) + struct.pack('<I', 0) + struct.pack('<3I', p_off, t_off, v_off)
    phd += struct.pack('<9I', d_off, 0, 0, 0, 0, 0, 0, 0, 0)
    assert len(phd) == 64
    phd += b'PPPG' + struct.pack('<I', prog_attr_size - 8) + bytes(24) + struct.pack('<128I', *poff) + pbytes
    phd += b'PPTN' + struct.pack('<I', tone_attr - 8) + struct.pack('<II', 96, 0) + struct.pack('<IIII', 0, ntone - 1, 0, 0)
    for t in tones:
        phd += struct.pack('<24I',
            t['vag'], 64, 0, 0, t['lo'], t['hi'], 0, 0,
            t['vol'], t['pan'], 0, 64, t['center'], t['cdet'] & 0xFFFFFFFF, 0, 0,
            2, 2, 0, 0, t['adsr1'], t['adsr2'], 0, 0)
    phd += b'PPVA' + struct.pack('<I', vag_attr - 8) + struct.pack('<II', 16, 0) + struct.pack('<IIII', 0, nvag - 1, 0, 0)
    for v in vparams:
        phd += struct.pack('<4I', *v)
    dr = struct.pack('<4I', len(drum), 0, 0, 0) + struct.pack('<%dI' % len(drum), *drum)
    phd += b'PPDR' + struct.pack('<I', len(dr)) + dr
    open(OUT.rstrip('/') + '/PM2GM.PHD', 'wb').write(phd)
    open(OUT.rstrip('/') + '/PM2GM.PBD', 'wb').write(pbd)
    print('PM2GM.PHD %d bytes, PM2GM.PBD %d bytes: %d tones, %d waveforms, drum kit %d tones' % (len(phd), len(pbd), ntone, nvag, len(drum)))


if __name__ == '__main__':
    build()
