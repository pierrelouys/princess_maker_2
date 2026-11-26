#!/usr/bin/env python3
"""Host-side check of PM2EFC.EFC as src/pmd.c (efc_load / efc_start) reads it.

Walks every effect of the table with the length rules of the command language (pmd.c CMDLEN) and reports each
effect's tone, length in ticks and whether it ends cleanly. Run from the repo root: python tools/efccheck.py
"""
from __future__ import annotations
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tools'))
import lbx  # noqa: E402

# operand bytes per command (0xC3..0xFF), same table as CMDLEN in pmd.c for the commands the effects use
OPERANDS = {0xFF: 1, 0xFE: 1, 0xC4: 1, 0xFD: 1, 0xFC: 1, 0xFB: 0, 0xFA: 2, 0xD5: 2, 0xF9: 2, 0xF8: 4, 0xF7: 2, 0xF6: 0,
            0xF5: 1, 0xE7: 1, 0xF4: 0, 0xF3: 0, 0xE3: 1, 0xE2: 1, 0xDD: 1, 0xF2: 4, 0xF1: 1, 0xD6: 2, 0xDA: 2}


def load(root: Path = ROOT) -> bytes:
    raw = (root / 'data' / 'ROOT.LBX').read_bytes()
    arc = lbx.parse_lbx(raw)
    m = arc.find('PM2EFC.EFC')
    return raw[m.offset:m.offset + m.size]


def rd16(d: bytes, p: int) -> int:
    return d[p] | (d[p + 1] << 8)


def tones(d: bytes):
    """(id, nine bytes) records at the offset in the last table word, ending with 00 FF"""
    out = []
    t = rd16(d, 254)
    while t + 10 <= len(d) and not (d[t] == 0 and d[t + 1] == 0xFF):
        out.append((d[t], d[t + 1:t + 10]))
        t += 10
    return t, out


def walk(d: bytes, n: int):
    """(ok, ticks, tone ids used) of effect n, one pass through the data (loops counted once)"""
    p = rd16(d, 2 * n)
    ticks, used = 0, []
    while 0 < p < len(d):
        b = d[p]
        if b == 0x80:
            return True, ticks, used
        p += 1
        if b == 0xDA:                       # portamento: note, note, length - a note of its own
            ticks += d[p + 2] or 256
            p += 3
            continue
        if b > 0x80:
            if b == 0xFF:
                used.append(d[p])
            if b not in OPERANDS:
                return False, ticks, used
            p += OPERANDS[b]
            continue
        ticks += d[p] or 256
        p += 1
    return False, ticks, used


def main() -> int:
    d = load()
    end, tl = tones(d)
    print(f'{len(d)} bytes, tone area at {rd16(d, 254):#x}, {len(tl)} tones, end marker at {end:#x}')
    for n in range(0, 18):
        ok, ticks, used = walk(d, n)
        print(f'effect {n:2d}: start {rd16(d, 2 * n):#05x}  {"ok " if ok else "BAD"} {ticks:4d} ticks  tones {sorted(set(used))}')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
