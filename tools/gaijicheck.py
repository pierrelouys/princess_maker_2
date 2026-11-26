#!/usr/bin/env python3
"""Python mirror of src/gaiji.c: finds the 16x16 gaiji table in the English PM2.EXE and renders label runs.

A copy of the rules, not the C code. Used by tests/test_gaiji.py.
  python tools/gaijicheck.py [data-dir] [out.png]   renders every gaiji run found in the scripts, one per row
"""
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

LEAD, FIRST, COUNT = 0xF0, 0x40, 124
BELOW_ASCII = 0x1264
TABLE_FNV = 0xD4393E9B
BANG = bytes([0x20, 0x70, 0x70, 0x20, 0x20, 0x00, 0x60, 0x00])
CAPA = bytes([0x18, 0x3C, 0x66, 0x66, 0x7E, 0x66, 0x66, 0x00])


def fnv1a(b):
    h = 0x811C9DC5
    for x in b:
        h = ((h ^ x) * 0x01000193) & 0xFFFFFFFF
    return h


def load_table(exe_bytes):
    """Same search as gaiji_load(): None when the build is not the expected one."""
    d = exe_bytes
    for i in range(8, len(d) - 8 * 96 + 1):
        if d[i:i + 8] == BANG and d[i + 256:i + 264] == CAPA:
            ascii_at = i - 8
            if ascii_at < BELOW_ASCII:
                return None
            t = ascii_at - BELOW_ASCII
            tab = d[t:t + COUNT * 32]
            if len(tab) == COUNT * 32 and fnv1a(tab) == TABLE_FNV:
                return tab
            return None
    return None


def glyph(tab, lead, trail):
    """32 bytes, or None (also for trail 0)."""
    if tab is None or lead != LEAD or not (FIRST <= trail < FIRST + COUNT):
        return None
    k = trail - FIRST
    return tab[k * 32:k * 32 + 32]


def text_w(tab, s):
    """gfx_text_w: 8 px per byte, 16 px per gaiji pair."""
    w, i = 0, 0
    while i < len(s):
        nxt = s[i + 1] if i + 1 < len(s) else 0
        if glyph(tab, s[i], nxt):
            w += 16; i += 2
        else:
            w += 8; i += 1
    return w


def rows(g):
    return [((g[r * 2] << 8) | g[r * 2 + 1]) for r in range(16)]


def script_runs(data_dir):
    """Every run of consecutive 0xF0xx codes in every English script -> {run tuple: count}."""
    from lbx import read_lbx, extract_member_bytes
    import bbcheck
    from pathlib import Path
    runs = {}
    for lib in sorted(Path(data_dir).glob('*.LBX')):
        data, arc = read_lbx(lib)
        for m in arc.members:
            if not m.name.upper().endswith('.TXT'):
                continue
            t = bbcheck.unlock(extract_member_bytes(data, arc, m.name))
            i, cur = 0, []
            while i < len(t) - 1:
                c = t[i]
                if c == LEAD:
                    cur.append(t[i + 1]); i += 2
                else:
                    if cur:
                        runs[tuple(cur)] = runs.get(tuple(cur), 0) + 1; cur = []
                    i += 2 if (0x81 <= c <= 0x9F or 0xE0 <= c <= 0xFC) else 1
    return runs


def main():
    data_dir = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, '..', 'data')
    out = sys.argv[2] if len(sys.argv) > 2 else 'gaiji_runs.png'
    from PIL import Image
    tab = load_table(open(os.path.join(data_dir, 'PM2.EXE'), 'rb').read())
    if tab is None:
        sys.exit('gaiji table not found / different build')
    runs = sorted(script_runs(data_dir))
    im = Image.new('L', (64, len(runs) * 17), 90)
    for r, run in enumerate(runs):
        for j, t in enumerate(run):
            for y, v in enumerate(rows(glyph(tab, LEAD, t))):
                for x in range(16):
                    im.putpixel((j * 16 + x, r * 17 + y), 255 if v & (0x8000 >> x) else 0)
    im.resize((im.width * 4, im.height * 4), Image.NEAREST).save(out)
    print(len(runs), 'runs ->', out)


if __name__ == '__main__':
    main()
