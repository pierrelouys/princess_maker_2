#!/usr/bin/env python3
"""Host-side mirror of the rules in src/schedule.c (KOSO4/WIDSCHED.ASM). Used by tests/test_schedule.py.
A Python copy of the rules, not the C code. Pixel drawing is not mirrored, only the numbers that decide where things go.
"""
from __future__ import annotations

WIN_X1, WIN_Y1 = 1, 8
DAY_X0, DAY_Y0 = WIN_X1 + 1, WIN_Y1 + 40
DAY_STEP_X, DAY_STEP_Y = 4, 32


def day_to_locate(day, start_day, start_week):
    v = ((day - start_day) + start_week) & 0xFFFF
    return (v % 7) * DAY_STEP_X + DAY_X0, (v // 7) * DAY_STEP_Y + DAY_Y0


def schedule_days(start, end):
    """SCHEDULE_DAYS: returns (count, [(first, last), ...])"""
    a, e = start & 0xFFFF, end & 0xFFFF
    lines = []
    x = (a + 9 + 3) & 0xFFFF
    if not x < e:
        return 1, [(a, e)]
    x -= 3
    lines.append((a, x))
    first = (x + 1) & 0xFFFF
    x = (first + 9 + 3) & 0xFFFF
    if not x < e:
        lines.append((first, e))
        return 2, lines
    x -= 3
    lines.append((first, x))
    third = (x + 1) & 0xFFFF
    lines.append((third, e))
    return 3, lines


def draws_days(start, week, end):
    """DAY_PRINT_SET: does the window draw days / year / month at all?"""
    return (((end - (start - 1)) + week) & 0xFFFF) != 0


def number_digits(value, length):
    """PUT_NUMBER: the characters drawn for value in a field of `length` (blank = ' ')"""
    s = '%010d' % (value & 0xFFFF)
    s = list(s)
    i = 0
    while i < 9 and s[i] == '0':
        s[i] = ' '
        i += 1
    return ''.join(s[10 - length:])


def icon_record(icon):
    """ICON_PUT: record of ICON.PT1 (None = nothing drawn)"""
    if icon == 0:
        return None
    if icon >= 98:
        return icon - 98 + 87
    if icon >= 88:
        return None
    return icon - 1


def icon_span(start, end):
    """WIDSCHD_SET_ICON: the days that get an icon (empty when the span is refused)"""
    a, e = start & 0xFFFF, end & 0xFFFF
    if a > e:
        return []
    if e - a + 1 > 32:
        return []
    return list(range(a, e + 1))
