#!/usr/bin/env python3
"""Host-side mirror of src/items.c (KOSO6/PARAEDIT.ASM), statement by statement.

Used by tests/test_items.py to check the item rules without a PSP build. Keep it in step with items.c.
It is a Python copy of the rules, not the C code, so it cannot find a C typing slip.
"""
from __future__ import annotations

NAME_LEN, PROG_LEN, HELP_LEN, ITEM_N = 16, 64, 18, 50
OFF_DN = 0
OFF_DP = OFF_DN + NAME_LEN
OFF_DH = OFF_DP + PROG_LEN
OFF_IN = OFF_DH + HELP_LEN
OFF_IK = OFF_IN + NAME_LEN * ITEM_N
OFF_IH = OFF_IK + PROG_LEN * ITEM_N
OFF_EN = OFF_IH + HELP_LEN * ITEM_N
OFF_EK = OFF_EN + NAME_LEN
OFF_EH = OFF_EK + PROG_LEN
OFF_AN = OFF_EH + HELP_LEN
OFF_AK = OFF_AN + NAME_LEN
OFF_AH = OFF_AK + PROG_LEN
MEM_SIZE = OFF_AH + HELP_LEN


def u16(v): return v & 0xFFFF


def sym_char(c): return c.isalnum() and c.isascii() or c in '_$'


class Items:
    def __init__(self, vars=None):
        self.mem = bytearray(MEM_SIZE + 1)
        self.max = 0
        self.dim = ITEM_N
        self.icon = [0] * ITEM_N
        self.gold = [0] * ITEM_N
        self.attr = [0] * ITEM_N
        # slots by attr-1: equip, arms, dress
        self.slot = [dict(icon=0, gold=0, on=OFF_EN, op=OFF_EK, oh=OFF_EH),
                     dict(icon=0, gold=0, on=OFF_AN, op=OFF_AK, oh=OFF_AH),
                     dict(icon=0, gold=0, on=OFF_DN, op=OFF_DP, oh=OFF_DH)]
        self.dress_num = 0
        self.vars = vars if vars is not None else {}      # effect symbols (words, unsigned)
        self.sch_cur = 0
        self.sch_cnt = 0

    # ---- strings
    def text(self, off):
        e = self.mem.index(0, off)
        return self.mem[off:e].decode('latin1')

    def strsetz_c(self, dst, s, mx):
        b = s.encode('latin1') + b'\0'
        for i in range(mx):
            if dst + i >= MEM_SIZE: break
            c = b[i] if i < len(b) else 0
            self.mem[dst + i] = c
            if c == 0: break

    def strsetz_mem(self, dst, src, mx):
        for i in range(mx):
            if dst + i >= MEM_SIZE or src + i >= MEM_SIZE: break
            c = self.mem[src + i]
            self.mem[dst + i] = c
            if c == 0: break

    def strfill(self, dst, n):
        if dst < 0 or dst >= MEM_SIZE: return
        n = min(n, MEM_SIZE - dst)
        self.mem[dst:dst + n] = bytes(n)

    # ---- effect programs
    def prog_check(self, s: str, reverse: int) -> int:
        p = 0
        def skip():
            nonlocal p
            while p < len(s) and s[p] in ' \t': p += 1
        def getsym(cap):
            nonlocal p
            out = ''
            if p < len(s) and s[p] in '+-' and len(out) < cap - 1:
                out += s[p]; p += 1
            while p < len(s) and sym_char(s[p]) and len(out) < cap - 1:
                out += s[p]; p += 1
            return out
        while True:
            skip()
            if p >= len(s): return 0
            sym = getsym(28).upper()
            if sym not in self.vars: return 1
            skip()
            if p >= len(s): return 1
            op = s[p]; p += 1
            skip()
            val = getsym(64)
            neg = 0; q = 0
            if val[:1] == '+': q = 1
            elif val[:1] == '-': neg = 1; q = 1
            v = 0
            while q < len(val) and val[q].isdigit():
                v = (v * 10 + int(val[q])) & 0xFFFF; q += 1
            dx = u16(-v) if neg else v
            cur = u16(self.vars[sym])
            if op == '!': self.vars[sym] = 0 if reverse else 1
            elif op == '=': self.vars[sym] = dx
            elif op in '+-':
                add = (op == '+') != bool(reverse)
                if add: self.vars[sym] = u16(cur + dx)
                else: self.vars[sym] = 0 if cur < dx else cur - dx
            else: return 1

    # ---- attribute
    def get_attr(self, rec):
        """returns (AX, BX)"""
        r = u16(rec)
        if r >= u16(self.max) or r >= ITEM_N: return 0, r
        dx = u16(self.attr[r])
        if dx < 1000: ax = 0
        elif dx < 2000: ax = 1; dx -= 1000
        elif dx < 3000: ax = 2; dx -= 2000
        elif dx < 4000: ax = 3; dx -= 3000
        elif dx < 5000: ax = 4; dx -= 4000
        elif dx < 6000: ax = 5; dx -= 5000
        else: ax = 0
        return ax, dx & 1

    def equip_set(self, rec):
        if u16(rec) >= self.max or u16(rec) >= ITEM_N: return
        self.attr[rec] |= 1

    def equip_clear(self, attr):
        if u16(attr) > 3: return
        lo = (0, 1000, 2000, 3000)[attr]
        for i in range(min(self.max, ITEM_N)):
            if lo <= self.attr[i] < lo + 1000: self.attr[i] &= 0xFFFE

    def soubi_clear(self, attr):
        self.equip_clear(attr)
        if attr < 1 or attr > 3: return
        s = self.slot[attr - 1]
        self.prog_check(self.text(s['op']), 1)
        s['icon'] = 0; s['gold'] = 0
        self.strfill(s['on'], NAME_LEN); self.strfill(s['op'], PROG_LEN); self.strfill(s['oh'], HELP_LEN)
        if attr == 3: self.dress_num = 0

    def soubi_change(self, rec):
        attr, _ = self.get_attr(rec)
        self.equip_clear(attr)
        self.equip_set(rec)
        if attr < 1 or attr > 3: return
        s = self.slot[attr - 1]
        self.prog_check(self.text(s['op']), 1)
        s['icon'] = self.icon[rec]; s['gold'] = self.gold[rec]
        self.strsetz_mem(s['on'], OFF_IN + NAME_LEN * rec, NAME_LEN)
        self.strsetz_mem(s['op'], OFF_IK + PROG_LEN * rec, PROG_LEN)
        self.strsetz_mem(s['oh'], OFF_IH + HELP_LEN * rec, HELP_LEN)
        self.prog_check(self.text(s['op']), 0)
        if attr == 3: self.dress_num = u16(s['icon'] - 42)

    # ---- search
    def icon_srch(self, fn, icon):
        """returns (AX, DX)"""
        if self.max == 0: return 0, 0
        if fn == 1:
            self.sch_cur = 0; self.sch_cnt = self.max
        elif fn == 2:
            if self.sch_cnt == 0: return 0, 0
        else: return 0, 0
        pos, cx = self.sch_cur, self.sch_cnt
        while cx > 0:
            if pos < 0 or pos >= ITEM_N: break
            v = u16(self.icon[pos]); pos += 1; cx -= 1
            if v == u16(icon):
                self.sch_cur = pos; self.sch_cnt = cx
                return 1, u16(self.max - (cx + 1))
        return 0, 0

    def srch(self, fn, bx):
        """returns (AX, DX) or None when the original leaves them undefined"""
        f = fn & 0xFF
        if f in (1, 2): return self.icon_srch(fn & 0xFFFF, bx)
        if f == 3:
            ax, b = self.get_attr(bx); return ax, b
        if f in (4, 6): self.soubi_change(bx); return None
        if f == 5: self.soubi_clear(bx); return None
        return None

    # ---- install / kill
    def cleaner(self):
        n = min(self.max, ITEM_N)
        if self.dim == self.max: return
        for i in range(n, ITEM_N): self.icon[i] = self.gold[i] = self.attr[i] = 0
        self.strfill(OFF_IN + NAME_LEN * n, NAME_LEN * (ITEM_N - n))
        self.strfill(OFF_IK + PROG_LEN * n, PROG_LEN * (ITEM_N - n))
        self.strfill(OFF_IH + HELP_LEN * n, HELP_LEN * (ITEM_N - n))

    def inst(self, icon, gold, attr, name, prog, help):
        if self.max >= self.dim or self.max >= ITEM_N: return 1
        r = self.max
        self.icon[r], self.gold[r], self.attr[r] = icon, gold, attr
        self.strsetz_c(OFF_IN + NAME_LEN * r, name, NAME_LEN)
        self.strsetz_c(OFF_IK + PROG_LEN * r, prog, PROG_LEN)
        self.strsetz_c(OFF_IH + HELP_LEN * r, help, HELP_LEN)
        self.max += 1
        if self.get_attr(r)[0] == 4: self.prog_check(self.text(OFF_IK + PROG_LEN * r), 0)
        return 0

    def kill(self, rec):
        old = self.max
        if old == 0: return
        if u16(rec) >= old or u16(rec) >= ITEM_N: return
        attr, _ = self.get_attr(rec)
        if attr == 4: self.prog_check(self.text(OFF_IK + PROG_LEN * rec), 1)
        elif attr == 5: self.prog_check(self.text(OFF_IK + PROG_LEN * rec), 0)
        self.max = old - 1
        cnt = self.max - rec
        if cnt == 0: return
        for i in range(cnt):
            self.icon[rec + i] = self.icon[rec + 1 + i]
            self.gold[rec + i] = self.gold[rec + 1 + i]
            self.attr[rec + i] = self.attr[rec + 1 + i]
        for off, ln in ((OFF_IN, NAME_LEN), (OFF_IK, PROG_LEN), (OFF_IH, HELP_LEN)):
            src = off + ln * (rec + 1)
            self.mem[off + ln * rec: off + ln * rec + ln * cnt] = self.mem[src: src + ln * cnt]
        self.cleaner()
