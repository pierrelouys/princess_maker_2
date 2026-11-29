#!/usr/bin/env python3
"""List what the game's General MIDI songs (G*.MMD of MG.LBX, B*G.MMD of MB.LBX) use from a GM bank.

    mmd_used.py [datadir [out.json]]

Walks every song with the format of src/mmd.c (note = F0 + part transpose, drums have none) and writes
{"progs": {program: [keys]}, "drum": [keys]}: the keys played on each program (any channel that selects it in the same
song; a channel with notes and no program change uses program 0) and the keys played on channel 9 (drums).
sf2_to_phd.py --used reads it so that the bank holds only what the game can play.
"""
import sys, json, collections
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import lbx

DATA = Path(sys.argv[1] if len(sys.argv) > 1 else 'data')
OUT = sys.argv[2] if len(sys.argv) > 2 else str(Path(__file__).resolve().parent / 'mmd_used.json')


def scan(b, progs, drum):
    gtr = b[1] - 256 if b[1] > 127 else b[1]
    ch_progs = collections.defaultdict(set)
    ch_keys = collections.defaultdict(set)
    for k in range(18):
        off = b[2 + 4 * k] | b[3 + 4 * k] << 8
        b2, ch = b[4 + 4 * k], b[5 + 4 * k]
        if ch >= 16 or off < 0x50 or off >= len(b):
            continue
        tr = 0
        if not b2 & 0x80:
            t = ((b2 << 1) & 0x80) | b2
            tr = (t + gtr + 128) % 256 - 128
        p, f = off, [0, 0, 0, 0]
        while p < len(b):
            c = b[p]
            if c == 0xFE:
                break
            if 0x80 <= c <= 0x8F:
                p += 1
                for bit, i in ((8, 0), (4, 1), (2, 2), (1, 3)):
                    if c & bit:
                        f[i] = b[p]; p += 1
            else:
                f = list(b[p:p + 4]); p += 4
            if f[0] < 0x80:
                ch_keys[ch].add(max(0, min(127, f[0] + tr)))
            elif f[0] == 0xEC:
                ch_progs[ch].add(f[2] & 0x7F)
    for ch, keys in ch_keys.items():
        if ch == 9:
            drum |= keys
            continue
        for pr in (ch_progs[ch] or {0}):
            progs[pr] |= keys


def main():
    progs = collections.defaultdict(set); drum = set(); n = 0
    for lib, test in (('MG.LBX', lambda s: s.startswith('G') and s.endswith('.MMD')),
                      ('MB.LBX', lambda s: s.startswith('B') and s.endswith('G.MMD'))):
        data, arc = lbx.read_lbx(DATA / lib)
        for m in arc.members:
            if test(m.name):
                scan(lbx.extract_member_bytes(data, arc, m.name), progs, drum); n += 1
    out = {'progs': {str(k): sorted(v) for k, v in sorted(progs.items())}, 'drum': sorted(drum)}
    json.dump(out, open(OUT, 'w'))
    print('%d songs: %d programs, %d drum keys -> %s' % (n, len(progs), len(drum), OUT))


main()
