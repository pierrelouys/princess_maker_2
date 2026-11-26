#!/usr/bin/env python3
"""Host-side mirror of the rules in src/ending.c (KOSO10 EDTTEXT.ASM EDT_CENTER / EDT_RIGHTCUT, MAINLP.ASM VRM_IMAGE_CHK and the
typewriter timing). Used by tests/test_ending.py. A Python copy of the rules, not the C code.
"""
from __future__ import annotations

STRBUFLEN = 80


def reflow(text, width, center):
    """EDT_CENTER (center=True) / EDT_RIGHTCUT: lines cut at `width`, at the last blank when there is one"""
    width = max(2, min(width, STRBUFLEN))
    out = []
    lines = text.split('\n')
    for li, line in enumerate(lines):
        if line.endswith('\r'):
            line = line[:-1]
        pos = 0
        n = len(line)
        chunks = []
        while True:
            take = n - pos
            brk = False
            if take > width:
                k = width
                while k > 0 and line[pos + k] != ' ':
                    k -= 1
                if k > 0:
                    take, brk = k, True
                else:
                    take = width
            nxt = pos + take
            if brk:
                while take > 0 and line[pos + take - 1] == ' ':
                    take -= 1
                while nxt < n and line[nxt] == ' ':
                    nxt += 1
            piece = line[pos:pos + take]
            if center and 0 < take < width:
                piece = ' ' * ((width - take) // 2) + piece
            chunks.append(piece)
            pos = nxt
            if pos >= n:
                break
        # an empty source line gives one empty chunk, which adds nothing but the line feed
        out.append('\n'.join(chunks))
    return '\n'.join(out)


def cell_weight(cell_rows):
    """VRM_IMAGE_CHK: cell_rows = 16 rows of 2 bytes, each byte a list of 8 glyph bits. empty 0, full 3, mixed 1"""
    w = 0
    for row in cell_rows:
        for byte in row:
            g = sum(byte)
            w += 0 if g == 0 else (3 if g == 8 else 1)
    return w


def cell_ticks(weight):
    if weight == 0:
        return 0
    if weight <= 3:
        return 60
    if weight <= 5:
        return 20
    return 6


def view_rows(now_lines, line_index):
    """where line `line_index` is drawn (screen row of its top) after `now_lines` lines are shown; 12 lines fit"""
    return 84 + 23 * min(line_index, 11)


def scroll_steps():
    return [5, 10, 15, 20, 23]
