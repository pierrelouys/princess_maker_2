#!/usr/bin/env python3
"""Convert a General MIDI SoundFont (SF2) into PM2GM.BNK, the instrument bank of the SAS music option (src/sasb.c).

Run once by the project author; the result ships with the port, players never run this. Used on TimGM6mb.sf2
(Tim Brechbill / David Bolton, GPL-2). Keeps GM presets 0..127 of bank 0 and the Standard drum kit (bank 128, preset 0,
stored as preset 128). Samples become mono 16-bit PCM, cut at the loop end when they loop (sceSasCore loops from a start
position to the end of the data) and halved in rate until they fit the 65535 sample limit of a SAS PCM voice.

File layout, all little-endian:
  0   "PM2G"
  4   u32 version (1)
  8   u32 sample count
  12  u32 region count
  16  u32 PCM blob offset in the file (64-byte aligned)
  20  u32 PCM blob size in bytes
  24  u32 preset_start[130]: first region of preset 0..128, entry 129 = region count (regions are sorted by preset)
  544 samples, 16 bytes each: u32 offset in the blob (bytes), u32 length (samples), u32 loop start (0xFFFFFFFF = none), u32 rate
      regions, 24 bytes each: u8 keylo, keyhi, vello, velhi; u16 sample; u8 root key; u8 exclusive class;
      s16 tuning in cents (coarse + fine + sample correction); u16 gain (amplitude, 1000 = 1.0); s8 pan (-63..63);
      u8 sustain level (percent of full amplitude); u16 attack ms; u16 decay ms (time to reach the sustain level);
      u16 release ms; two reserved u16 (24 bytes in all)
  then the PCM blob.
"""
import struct, sys, math
import numpy as np

SRC = sys.argv[1] if len(sys.argv) > 1 else '/usr/share/sounds/sf2/TimGM6mb.sf2'
DST = sys.argv[2] if len(sys.argv) > 2 else 'PM2GM.BNK'
MAXLEN = 65535

d = open(SRC, 'rb').read()
assert d[:4] == b'RIFF' and d[8:12] == b'sfbk'

def chunks(o, end):
    while o + 8 <= end:
        t = d[o:o+4]; n = struct.unpack_from('<I', d, o+4)[0]
        yield t, o + 8, n
        o += 8 + n + (n & 1)

sec = {}
for t, o, n in chunks(12, len(d)):
    if t == b'LIST':
        lt = d[o:o+4]
        for t2, o2, n2 in chunks(o + 4, o + n):
            sec[(lt, t2)] = (o2, n2)

smpl_o, smpl_n = sec[(b'sdta', b'smpl')]
SMPL = np.frombuffer(d, dtype='<i2', count=smpl_n // 2, offset=smpl_o)

def table(name, size):
    o, n = sec[(b'pdta', name)]
    return [d[o + i*size: o + (i+1)*size] for i in range(n // size)]

phdr = [struct.unpack('<20sHHHIII', r) for r in table(b'phdr', 38)]
pbag = [struct.unpack('<HH', r) for r in table(b'pbag', 4)]
pgen = [struct.unpack('<Hh', r) for r in table(b'pgen', 4)]
pgen_raw = table(b'pgen', 4)
inst = [struct.unpack('<20sH', r) for r in table(b'inst', 22)]
ibag = [struct.unpack('<HH', r) for r in table(b'ibag', 4)]
igen = [struct.unpack('<Hh', r) for r in table(b'igen', 4)]
igen_raw = table(b'igen', 4)
shdr = [struct.unpack('<20sIIIIIBbHH', r) for r in table(b'shdr', 46)]

def zones(bags, gens, raws, first, last):
    """zones of a preset or instrument: list of dicts oper -> value (ranges as (lo, hi))"""
    out = []
    for z in range(first, last):
        g0 = bags[z][0]
        g1 = bags[z+1][0]
        zd = {}
        for gi in range(g0, g1):
            op, amt = gens[gi]
            if op in (43, 44):
                zd[op] = (raws[gi][2], raws[gi][3])
            else:
                zd[op] = amt
        out.append(zd)
    return out

DEF = {33: -12000, 34: -12000, 35: -12000, 36: -12000, 37: 0, 38: -12000, 48: 0, 17: 0, 51: 0, 52: 0}
ADDITIVE = (17, 34, 36, 37, 38, 48, 51, 52)

def tc(v): return 2.0 ** (v / 1200.0)

samples = {}          # key -> index
sample_list = []      # (pcm int16 array, loopstart or None, rate)
regions = []          # (preset, fields...)

def get_sample(sid, g):
    name, start, end, sl, el, rate, pitch, corr, link, typ = shdr[sid]
    s0 = start + g.get(0, 0) + g.get(4, 0) * 32768
    e0 = end + g.get(1, 0) + g.get(12, 0) * 32768
    loop = (g.get(54, 0) & 3) in (1, 3)
    ls = sl + g.get(2, 0) + g.get(45, 0) * 32768
    le = el + g.get(3, 0) + g.get(50, 0) * 32768
    if loop and not (s0 <= ls < le <= e0 + 1 and le - ls >= 8):
        loop = False
    if loop:
        pcm = SMPL[s0:le].astype(np.float32)
        lstart = ls - s0
    else:
        pcm = SMPL[s0:e0].astype(np.float32)
        lstart = None
    if len(pcm) < 4:
        return None
    rate = rate if rate > 0 else 22050
    while len(pcm) > MAXLEN:
        n = len(pcm) // 2 * 2
        pcm = pcm[:n].reshape(-1, 2).mean(axis=1)
        if lstart is not None: lstart //= 2
        rate = max(rate // 2, 1000)
    if lstart is not None and lstart >= len(pcm) - 4:
        lstart = max(0, len(pcm) - 8)
    key = (s0, e0, lstart, loop, rate, len(pcm))
    if key not in samples:
        samples[key] = len(sample_list)
        sample_list.append((np.clip(pcm, -32768, 32767).astype('<i2'), lstart, rate))
    return samples[key], pitch, corr

def convert_preset(pidx, outid):
    name, prog, bank, bag0, _, _, _ = phdr[pidx]
    bag1 = phdr[pidx + 1][3]
    pz = zones(pbag, pgen, pgen_raw, bag0, bag1)
    gp = pz[0] if pz and 41 not in pz[0] else {}
    n = 0
    for z in pz:
        if 41 not in z:
            continue
        pg = dict(gp); pg.update(z)
        iid = pg[41]
        ib0, ib1 = inst[iid][1], inst[iid + 1][1]
        iz = zones(ibag, igen, igen_raw, ib0, ib1)
        gi = iz[0] if iz and 53 not in iz[0] else {}
        for zi in iz:
            if 53 not in zi:
                continue
            g = dict(gi); g.update(zi)
            klo, khi = g.get(43, (0, 127)); vlo, vhi = g.get(44, (0, 127))
            pk = pg.get(43, (0, 127)); pv = pg.get(44, (0, 127))
            klo, khi = max(klo, pk[0]), min(khi, pk[1])
            vlo, vhi = max(vlo, pv[0]), min(vhi, pv[1])
            if klo > khi or vlo > vhi:
                continue
            tot = {}
            for op in ADDITIVE:
                tot[op] = g.get(op, DEF.get(op, 0)) + pg.get(op, 0)
            sm = get_sample(g[53], g)
            if sm is None:
                continue
            sidx, pitch, corr = sm
            root = g.get(58, -1)
            if root < 0: root = pitch if pitch != 255 else 60
            cents = tot[51] * 100 + tot[52] + corr
            att = max(0.0, tot[48]) / 10.0                      # centibels -> dB (attenuation only)
            gain = 10 ** (-att / 20.0)
            atk = tc(tot[34]) * 1000
            dec_t = tc(tot[36])
            sus_cb = min(max(tot[37], 0), 1000)
            sus = 0.0 if sus_cb >= 1000 else 10 ** (-sus_cb / 200.0)
            dec = dec_t * (0.6 if sus_cb >= 1000 else sus_cb / 1000.0) * 1000
            rel = tc(tot[38]) * 1000 * 0.6
            pan = int(round(max(-500, min(500, tot[17])) / 500.0 * 63))
            regions.append((outid, klo, khi, vlo, vhi, sidx, root, g.get(57, 0) & 0xFF, cents,
                            int(min(gain, 1.0) * 1000), pan, int(round(sus * 100)),
                            int(min(atk, 65535)), int(min(dec, 65535)), int(min(rel, 65535))))
            n += 1
    return n

def find(prog, bank):
    for i, p in enumerate(phdr[:-1]):
        if p[1] == prog and p[2] == bank: return i
    return None

counts = {}
for prog in range(128):
    i = find(prog, 0)
    counts[prog] = convert_preset(i, prog) if i is not None else 0
i = find(0, 128)
counts[128] = convert_preset(i, 128)
regions.sort(key=lambda r: r[0])

# pack
start = [0] * 130
for p in range(129):
    start[p] = next((k for k, r in enumerate(regions) if r[0] >= p), len(regions))
start[129] = len(regions)

blob = bytearray()
stab = bytearray()
for pcm, ls, rate in sample_list:
    off = len(blob)
    data = pcm.tobytes()
    blob += data
    pad = (-len(blob)) % 64
    blob += b'\0' * pad
    stab += struct.pack('<IIII', off, len(pcm), 0xFFFFFFFF if ls is None else ls, rate)
rtab = bytearray()
for (p, klo, khi, vlo, vhi, sidx, root, excl, cents, gain, pan, sus, atk, dec, rel) in regions:
    rtab += struct.pack('<BBBBHBBhHbBHHHHH', klo, khi, vlo, vhi, sidx, root, excl, cents, gain, pan, sus, atk, dec, rel, 0, 0)

head_size = 24 + 130 * 4
body = head_size + len(stab) + len(rtab)
blob_off = (body + 63) & ~63
out = bytearray(b'PM2G')
out += struct.pack('<IIIII', 1, len(sample_list), len(regions), blob_off, len(blob))
out += struct.pack('<130I', *start)
out += stab + rtab
out += b'\0' * (blob_off - len(out))
out += blob
open(DST, 'wb').write(out)
print('presets with regions:', sum(1 for v in counts.values() if v), 'of 129; empty:', [k for k, v in counts.items() if v == 0])
print('samples', len(sample_list), 'regions', len(regions), 'file bytes', len(out))
print('longest sample', max(len(s[0]) for s in sample_list), 'looped', sum(1 for s in sample_list if s[1] is not None))
