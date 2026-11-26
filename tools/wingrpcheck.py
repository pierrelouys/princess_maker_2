#!/usr/bin/env python3
"""Python mirror of the drawing rules in src/wingrp.c (bar, frame, row geometry, update table).

It is a copy of the rules, not the C code: it can check that the numbers read from WIDGRAP.ASM / WIDFREAM.ASM / EFECT3.ASM
agree with each other, not that the C compiles or runs. Used by tests/test_wingrp.py.
"""
SOLID = -1
W, H = 640, 400

R_A = [(1,10,SOLID),(1,5,SOLID),(1,10,SOLID),(1,3,SOLID),(1,15,SOLID),(1,3,SOLID),(3,10,SOLID),(1,5,SOLID),(1,10,SOLID)]
R_B = [(1,10,SOLID),(1,5,SOLID),(7,10,SOLID),(1,5,SOLID),(1,10,SOLID)]
R_C = [(1,10,SOLID),(1,5,SOLID),(7,5,SOLID),(1,5,SOLID),(1,10,SOLID)]
R_D = [(1,4,SOLID),(1,5,SOLID),(7,6,5),(1,5,SOLID),(1,4,SOLID)]
R_E = [(1,5,SOLID),(1,5,SOLID),(7,6,SOLID),(1,5,SOLID),(1,5,SOLID)]
R_F = [(1,6,SOLID),(1,5,SOLID),(7,6,0),(1,5,SOLID),(1,6,SOLID)]
R_G = [(1,0,SOLID),(1,5,SOLID),(7,6,0),(1,5,SOLID),(1,6,SOLID)]
R_I = [(1,0,SOLID),(1,5,6),(7,6,0),(1,5,6),(1,6,SOLID)]
R_J = [(1,0,SOLID),(1,6,SOLID),(7,6,0),(1,6,SOLID),(1,6,SOLID)]
R_K = [(1,0,SOLID),(1,0,SOLID),(7,6,0),(1,6,SOLID),(1,6,SOLID)]
R_CAP = [(11,4,SOLID)]
TAIL = [(R_B,1),(R_C,2),(R_D,2),(R_E,2),(R_F,3),(R_G,4),(R_G,3),(R_I,4),(R_J,12)]
TAIL_LEN = sum(l for _, l in TAIL)

class Screen:
    def __init__(self): self.fb = [[None]*W for _ in range(H)]
    def px(self, x, y, c):
        if 0 <= x < W and 0 <= y < H: self.fb[y][x] = c
    def box(self, x1, y1, x2, y2, c):
        for y in range(min(y1,y2), max(y1,y2)+1):
            for x in range(min(x1,x2), max(x1,x2)+1): self.px(x, y, c)

def bar_seg(s, x, y, ln, rows, xend):
    x2 = x + ln - 1; end = x2 > xend
    if end: x2 = xend
    for h, c1, c2 in rows:
        for t in range(h):
            for px in range(x, x2 + 1):
                s.px(px, y + t, c1 if (c2 == SOLID or px % 2 == 0) else c2)
        y += h
    return end

def bar_line(s, x, y, maxlen, ln):
    xend = x + maxlen - 1; xx = x
    if ln:
        if bar_seg(s, xx, y, ln, R_A, xend): return
        xx += ln
        for rows, l in TAIL:
            if bar_seg(s, xx, y, l, rows, xend): return
            xx += l
    endl = xend - xx
    if endl < 0: return
    if endl:
        bar_seg(s, xx, y, endl, R_K, xend)
        if ln == 0: return
    bar_seg(s, xend, y, 1, R_CAP, xend)

def bar_len(value, scale, dotxl):
    v = value & 0xFFFF
    n = v // scale + (1 if v % scale else 0)
    return min(n, dotxl)

def graph_rect(x, y, rows):          # (x1, y1, x2, y2) in pixels
    return (x*8, y, (x+24)*8-1, y + 16*rows + 16 - 1)

def frame(s, xc, y, wc, h, c):
    x1, x2 = xc*8, (xc+wc)*8-1; vy1, vy2 = y, y+h-1; by = y+h-7
    for i, col in enumerate((c[3], c[0], c[1], c[2])): s.box(x1, y+i, x2, y+i, col)
    for i, col in enumerate((c[0], c[1], c[2], c[3])): s.box(x1, by+i, x2, by+i, col)
    s.box(x1, vy1, x1, vy2, c[3]); s.box(x1+1, vy1+1, x1+1, vy2-1, c[0])
    s.box(x1+2, vy1+2, x1+2, vy2-2, c[1]); s.box(x1+3, vy1+3, x1+3, vy2-3, c[2])
    s.box(x2-3, vy1+3, x2-3, vy2-3, c[0]); s.box(x2-2, vy1+2, x2-2, vy2-2, c[1])
    s.box(x2-1, vy1+1, x2-1, vy2-1, c[2]); s.box(x2, vy1, x2, vy2, c[3])

class Handles:
    """HDL_UPDATETBL: one flat table, handle h starts at word 8*h"""
    def __init__(self): self.t = [0]*(6*8+16)
    def set(self, h, ipnt, v): self.t[h*8+ipnt] = v
    def get(self, h, ipnt): return self.t[h*8+ipnt]

def lamp(value, now):
    if value == now: return 'off'
    return 'up' if value > now else 'down'
