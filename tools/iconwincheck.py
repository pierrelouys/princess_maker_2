#!/usr/bin/env python3
"""Host-side mirror of the rules in src/iconwin.c (PRICON: KOSO4/WIDGRAP.ASM WIDGR_ARMS, KOSO4/WIDFREAM.ASM
WID_FRAME_ICON_PARA / ICONLOC, KOSO5/ICON.ASM). Used by tests/test_iconwin.py.
A Python copy of the rules, not the C code. Pixel drawing is not mirrored, only the numbers that decide where things go.
"""
from __future__ import annotations

WIN_XL, WIN_ROW_H, WIN_SIDE_Y = 26, 36, 16
ROW_X0, ROW_Y0 = 1, 10
ICON_DX, TEXT_DX, TEXT_DY2 = 4, 8, 18
ROWS_MAX = 10


def window(x, y, cnt):
    """(x column, y, width columns, height) of the frame; cnt is clamped like iconwin.c"""
    cnt = max(0, min(ROWS_MAX, cnt))
    return x, y, WIN_XL, WIN_ROW_H * cnt + WIN_SIDE_Y


def row_places(x, y, n):
    """where row n draws: label, icon (columns), name, description (columns, pixels)"""
    lx, ly = x + ROW_X0, y + ROW_Y0 + WIN_ROW_H * n
    return {"label": (lx, ly), "icon": (lx + ICON_DX, ly), "name": (lx + TEXT_DX, ly),
            "text": (lx + TEXT_DX, ly + TEXT_DY2)}


def icon_record(icon):
    """ICON_PUT: number -> record of ICON.PT1, None = draws nothing"""
    if icon <= 0:
        return None
    if icon >= 98:
        return icon - 98 + 87
    if icon >= 88:
        return None
    return icon - 1
