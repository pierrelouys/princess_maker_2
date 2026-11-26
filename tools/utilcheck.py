#!/usr/bin/env python3
"""Host-side mirror of src/util.c (KOSO/BBCTOOL.ASM MOD, KOSO/BBCTOOL3.ASM IRAND999X IRNDPAR VALSTR BORTHDAYSTR,
KOSO2/RANDAM.ASM RAND999X). Used by tests/test_util.py. A Python copy of the rules, not the C code.
`bag` is any callable that returns the next 1..200 number (QRDGET).
"""
from __future__ import annotations


def s16(v):
    v &= 0xFFFF
    return v - 0x10000 if v & 0x8000 else v


def rand999x(max_, bag):
    m = max_ & 0xFFFF
    if m <= 1:
        return m
    if m > 999:
        m = 999
    a = bag()
    b = bag()
    v = (b % 5) * 200 + (a - 1)
    ratio = 99900 // m
    v = v * 100 // ratio
    return min(v, m)


def irndpar(value, percent, bag):
    k = ((value & 0xFFFF) * ((percent << 1) & 0xFFFF)) // 100
    k = min(k, 0xFFFF)
    r = rand999x(k, bag)
    out = s16(value) + (r - (k >> 1))
    return max(out, 0)


def mod(a, b):
    a, b = s16(a), s16(b)
    if b == 0 or (a == -32768 and b == -1):
        return 0
    q = abs(a) // abs(b)
    q = q if (a < 0) == (b < 0) else -q
    return a - q * b            # sign follows the dividend, like IDIV


def valstr(n):
    return str(n & 0xFFFF)


def borthdaystr(y, m, d):
    return '%04d/%02d/%02d' % ((y & 0xFFFF) % 10000, (m & 0xFFFF) % 100, (d & 0xFFFF) % 100)
