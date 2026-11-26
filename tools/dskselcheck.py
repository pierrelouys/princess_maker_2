#!/usr/bin/env python3
"""Host-side mirror of the rules in src/dsksel.c (data select window of DSKTOOL: KOSO11/WIDDATSL.ASM, MAINLP.ASM).
Used by tests/test_dsksel.py. A Python copy of the rules, not the C code (the C code is also run by tools/dsksel_harness.c).
Only the numbers that decide where things go are mirrored, not the pixels.
"""
from __future__ import annotations

SLOTS = 10
WIN = (1, 146, 45, 251)                 # column, y, columns, pixels
SD_X, SD_Y, SD_XL, SD_YL = 47, 146, 16, 67
WEEK = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
UP, RIGHT, DOWN, LEFT = 0x10, 0x20, 0x40, 0x80      # PM2_BTN_*


def row_xy(num):
    """LOC_XY: text origin in pixels; 0 is the header row, 11 and up are side menu items"""
    if num <= SLOTS:
        return (1 + 2) * 8, num * 20 + 146 + 16
    return (SD_X + 2) * 8, (num - SLOTS - 1) * 20 + SD_Y + 16


def date_text(year, month, week, day):
    """EDIT_DATE: 'YYYY/MM/DD(Www)', numbers padded with spaces"""
    w = WEEK[week] if 0 <= week < 7 else "   "
    return "%4d/%2d/%2d(%s)" % (year % 10000, month % 100, day % 100, w)


def number_text(n):
    """DSP_BANGO: DECSTR + STRZTS, last three characters"""
    return "%3d" % n


def side_height(lines):
    return lines * 20 + 29


def move(cur, buttons, side_lines, last_slot):
    total = SLOTS + max(0, side_lines)
    if buttons & UP and cur > 1:
        cur -= 1
    if buttons & DOWN and cur < total:
        cur += 1
    if buttons & RIGHT and cur <= SLOTS and side_lines > 0:
        cur = SLOTS + 1
    if buttons & LEFT and cur > SLOTS:
        cur = last_slot
    return max(1, min(total, cur))


def table_lines(side=False, lines=2):
    """horizontal line tops and vertical line x positions of the table"""
    if not side:
        x1, y1 = 1 * 8 + 12, 146 + 12
        xs = [x1 - 3, x1 + 40, x1 + 164, x1 + 334 - 1]
        ys = [y1 + k * 20 for k in range(SLOTS + 2)]
        return x1, x1 + 334 - 1, xs, ys, (y1 + 1, (SLOTS + 1) * 20 + y1 + 2)
    x1, y1 = SD_X * 8 + 11, SD_Y + 13
    ys = [y1 + k * 20 for k in range(lines + 1)]
    return x1, x1 + 105 - 1, [x1 - 1, x1 + 105 - 1], ys, (y1, lines * 20 + y1 + 1)


def cursor_box(num):
    """CURSOLE_XY: (x, y, dot width, height) of the cursor box"""
    if num <= SLOTS:
        return 2 * 8 - 1, num * 20 + 146 + 10, 294 + 49, 24
    return (SD_X + 1) * 8 - 1, (num - SLOTS - 1) * 20 + SD_Y + 10, 112, 24
