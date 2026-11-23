#!/usr/bin/env python3
"""Reference line compiler for Princess BASIC (offline verification tool).

Mirrors the grammar in PC-9801 source BBCOMPIL.ASM / BBASYS.ASM / BBDEFINE.ASM so the
C compiler in psp/src/bb_compile.c can be cross-checked against every shipped script.

Usage:  bbcheck.py <Princess_Maker_2 dir> <PM2 source dir/KOSO/BBSYMBL.ASM> [--list-unknown]

It unlocks every .TXT member, compiles every line, and reports lines that do not compile.
"""
from __future__ import annotations
import re, sys, struct, glob, os
sys.path.insert(0, os.path.dirname(__file__))
import lbx
from unwrap_script import unwrap_script


def unlock(raw: bytes) -> bytes:
    """BBUNLOCK: LZ unwrap, then KANFUKU (0C->CRLF, 0B->EOF, kana expand), then UNPACHANKA."""
    s = unwrap_script(raw)
    out = bytearray()
    i = 0
    n = len(s)
    while i < n:
        c = s[i]
        i += 1
        if c == 0x0C:
            out += b"\r\n"
        elif c == 0x0B:
            out.append(0x1A)
            break
        elif (0x81 <= c <= 0x9F) or (0xE0 <= c <= 0xFC):
            out.append(c)
            if i < n:
                out.append(s[i]); i += 1
        elif 0xA0 <= c <= 0xDF:
            out += bytes((0x82, c - 0xA0 + 0x9F))
        elif 0x0D <= c <= 0x1F:
            out += bytes((0x82, c - 0x0D + 0xDF))
        else:
            out.append(c)
    # UNPACHANKA
    res = bytearray(); kana = False
    for c in out:
        if c == 0x1A:
            res.append(c); break
        if c == 0x02: kana = True; continue
        if c == 0x03: kana = False; continue
        res.append((c + 0x80) & 0xFF if kana else c)
    return bytes(res)


def sjis_lead(c): return 0x81 <= c <= 0x9F or 0xE0 <= c <= 0xFC


def load_builtins_exe(exe_path):
    """Read the English symbol table straight from PM2.EXE (same logic as psp/src/symtab.c)."""
    d = open(exe_path, 'rb').read()
    i = d.find(b'\x02AX\x02BX\x02CX\x02DX\x02SI\x02DI\x02BP\x02ES')
    assert i >= 0
    names = []; p = i
    while d[p] != 0:
        n = d[p]; names.append(d[p + 1:p + 1 + n].decode('latin1').upper()); p += 1 + n
    for off in range(p, p + 5000):
        w = struct.unpack_from('<16H', d, off)
        offs, segs = w[0::2], w[1::2]
        if len(set(segs)) == 1 and all(offs[k + 1] - offs[k] == 2 for k in range(7)):
            break
    else:
        raise SystemExit('address table not found')
    tab = struct.unpack_from('<%dH' % (len(names) * 2), d, off)
    dseg = tab[1]
    out = []
    for k, n in enumerate(names):
        o, sg = tab[2 * k], tab[2 * k + 1]
        out.append((n, 'DATA' if sg == dseg else 'CODE', o))
    return out


def load_builtins(asm_path):
    if asm_path.upper().endswith('.EXE'): return load_builtins_exe(asm_path)
    t = open(asm_path, 'rb').read().decode('cp932', 'replace').replace('\r', '')
    names = [m.group(1) for m in re.finditer(r'^TC\t(\w+)', t, re.M) if m.group(1) != 'MACRO']
    kinds = [k for k in re.findall(r'^TA_(DATA|CODE01|CODE)\t(\w+)', t, re.M) if k[1] != 'MACRO']
    assert len(names) == len(kinds), (len(names), len(kinds))
    return [(n, k[0], k[1]) for n, k in zip(names, kinds)]


SYMCH = re.compile(r'[A-Za-z0-9_$]')


class Prog:
    def __init__(self, text: bytes, builtins):
        self.lines = []
        for l in text.split(b'\r\n'):
            if l.endswith(b'\x1a'): l = l[:-1]
            self.lines.append(l)
        while self.lines and self.lines[-1] == b'': self.lines.pop()
        self.builtin = {n: (k, t) for n, k, t in builtins}
        self.user = {}
        self.labels = {}
        self.errors = []
        self.unknown = set()
        # labels
        for i, l in enumerate(self.lines):
            s = l.lstrip(b'\t ')
            if s.startswith(b'*'):
                m = re.match(rb'\*([A-Za-z0-9_$+-]+)', s)
                if m: self.labels[m.group(1).decode().upper()] = i
        self.nest = [len(l) - len(l.lstrip(b'\t')) for l in self.lines]

    # --- symbol helpers -------------------------------------------------
    def getsym(self, s, p):
        while p < len(s) and s[p:p+1] in (b' ', b'\t'): p += 1
        q = p
        if q < len(s) and s[q:q+1] in (b'+', b'-'): q += 1
        while q < len(s) and SYMCH.match(chr(s[q])): q += 1
        return s[p:q].decode('latin1').upper(), q

    def lookup(self, name):
        if name in self.user: return ('DATA', 'USER')
        if name in self.builtin: return self.builtin[name][0], self.builtin[name][1]
        return None

    def isnum(self, sym):
        return re.fullmatch(r'[+-]?[0-9]+', sym) is not None

    def skipsp(self, s, p):
        if p is None: return 10**9
        while p < len(s) and s[p:p+1] in (b' ', b'\t'): p += 1
        return p

    def dim(self, s, p):
        """returns (kind, endpos): kind 0 none,1 mem,2 imm,3 err"""
        p = self.skipsp(s, p)
        if p >= len(s) or s[p:p+1] != b'[': return 0, p
        p += 1
        if p < len(s) and s[p:p+1] == b']': return 0, p + 1
        p = self.skipsp(s, p)
        sym, q = self.getsym(s, p)
        if sym == '': return 3, p
        if self.isnum(sym): kind = 2
        else:
            if self.lookup(sym) is None or self.lookup(sym)[0] != 'DATA': return 3, p
            kind = 1
        q = self.skipsp(s, q)
        if q >= len(s) or s[q:q+1] != b']': return 3, q
        return kind, q + 1

    # --- statements -------------------------------------------------------
    def compile_line(self, idx, start=0):
        s = self.lines[idx]
        p = start
        self.cap = None
        while p < len(s) and s[p:p+1] == b'\t' and start == 0: p += 1
        stmts = []
        while True:
            # print string handling
            p = self.skipsp(s, p)
            if p >= len(s): break
            c = s[p]
            if sjis_lead(c):
                p += 2; stmts.append('SJIS'); continue
            if c == 0x22:
                q = p + 1
                while q < len(s) and s[q] >= 0x20 and s[q] != 0x22: q += 1
                if q < len(s) and s[q] == 0x22: q += 1
                stmts.append('PRINT'); p = q; continue
            if c in b';:': break
            if c == 0x2E:  # define
                p = self.define(s, p); stmts.append('DEF'); continue
            if c == 0x2A:  # label
                while p < len(s) and s[p] not in b' \t': p += 1
                continue
            if c == 0x40:  # direct
                if s[p+1:p+2] == b'G':
                    self.cap = p + 2; stmts.append('CAPTURE'); break
                p += 2; stmts.append('DIRECT'); continue
            if c == 0x3F:  # ? question
                p = self.cond(s, p + 1); stmts.append('QIF'); continue
            sym, q = self.getsym(s, p)
            if sym == '':
                return None, 'syntax at col %d: %r' % (p, s[p:p+20])
            if sym == 'IF':
                q = self.cond(s, q)
                if q is None: return None, 'bad IF'
                p = q; stmts.append('IF'); continue
            if sym == 'GOTO':
                lab, q = self.getsym(s, q)
                if lab not in self.labels: return None, 'GOTO unknown label ' + lab
                p = q; stmts.append('GOTO'); continue
            if sym == 'RET':
                p = q; stmts.append('RET'); continue
            if sym == 'LOOP':
                v, q = self.getsym(s, q)
                if self.lookup(v) is None: return None, 'LOOP bad var'
                k, q = self.dim(s, q)
                if k == 3: return None, 'LOOP dim'
                p = q; stmts.append('LOOP'); continue
            if sym in self.labels:
                r = self.call(s, q)
                if r is None: return None, 'bad label call ' + sym
                p = r; stmts.append('CALL'); continue
            ent = self.lookup(sym)
            if ent is None:
                self.unknown.add(sym)
                return None, 'undefined symbol ' + sym
            if ent[0] == 'DATA':
                r = self.calc(s, p, q)
                if r is None: return None, 'bad calc'
                p = r; stmts.append('CALC'); continue
            r = self.call(s, q)
            if r is None: return None, 'bad call ' + sym
            p = r; stmts.append('FUNC:' + sym)
        return stmts, None

    def operand(self, s, p):
        """var/num with optional dim; returns end pos or None"""
        sym, q = self.getsym(s, p)
        if sym == '': return None
        if self.isnum(sym): return q
        e = self.lookup(sym)
        if e is None:
            self.unknown.add(sym); return None
        if e[0] != 'DATA': return None
        k, q = self.dim(s, q)
        return None if k == 3 else q

    def calc(self, s, p, q):
        # destination
        k, q = self.dim(s, q)
        if k == 3: return None
        q = self.skipsp(s, q)
        two = s[q:q+2]
        if two in (b'++', b'--'): return q + 2
        if two in (b'+=', b'-=', b'*=', b'/='):
            q += 2
            q = self.operand(s, self.skipsp(s, q))
            if q is None: return None
        elif s[q:q+1] == b'=':
            q2 = self.skipsp(s, q + 1)
            if s[q2:q2+1] in (b'"', b"'"):
                d = s[q2:q2+1]; r = q2 + 1
                while r < len(s) and s[r:r+1] != d: r += 1
                q = r + 1
                # string lists not allowed in assignment
                return q
            q = q + 1
            q = self.operand(s, self.skipsp(s, q))
            if q is None: return None
        else:
            # original: falls to loop; anything else = store only
            return q
        while True:
            r = self.skipsp(s, q)
            if r < len(s) and s[r:r+1] in b'+-*/=':
                nxt = self.skipsp(s, r + 1)
                e = self.operand(s, nxt)
                if e is None:
                    return None
                q = e
            else:
                return r

    def call(self, s, q):
        q = self.skipsp(s, q)
        if q >= len(s) or s[q:q+1] != b'(': return q
        q += 1
        while True:
            while q < len(s) and s[q:q+1] in b' \t,': q += 1
            if q >= len(s): return None
            if s[q:q+1] == b')': return q + 1
            c = s[q:q+1]
            if c in (b'"', b"'"):
                r = q + 1
                while r < len(s) and s[r:r+1] not in (c, b'\r', b'\x00'): r += 1
                q = r + 1; continue
            e = self.operand(s, q)
            if e is None: return None
            q = e

    def cond(self, s, p):
        p = self.skipsp(s, p)
        if s[p:p+1] != b'(':
            return self.cond1(s, p)
        p += 1
        while True:
            p = self.skipsp(s, p)
            if p >= len(s): return None
            if s[p:p+1] == b')':
                p = self.skipsp(s, p + 1)
                if s[p:p+1] == b'(': p += 1; continue
                return p
            p = self.cond1(s, p)
            if p is None: return None

    def cond1(self, s, p):
        sym, q = self.getsym(s, p)
        if sym == '' or self.isnum(sym): return None
        e = self.lookup(sym)
        if e is None: self.unknown.add(sym); return None
        if e[0] != 'DATA': return None
        k, q = self.dim(s, q)
        if k == 3: return None
        q = self.skipsp(s, q)
        two = s[q:q+2]
        if two in (b'<=', b'=<', b'>=', b'=>'): q += 2
        elif s[q:q+1] in (b'=', b'<', b'>', b'!'): q += 1
        else: return q   # logical
        q = self.skipsp(s, q)
        return self.operand(s, q)

    def define(self, s, p):
        p += 1
        p = self.skipsp(s, p)
        name, p = self.getsym(s, p)
        size = 1
        p = self.skipsp(s, p)
        if s[p:p+1] == b'[':
            p += 1; p = self.skipsp(s, p)
            sy, p = self.getsym(s, p)
            size = int(sy) if self.isnum(sy) else self.valof(sy)
            p = self.skipsp(s, p)
            if s[p:p+1] == b']': p += 1
        self.user[name] = size
        p = self.skipsp(s, p)
        if s[p:p+1] == b'=':
            while True:
                p += 1; p = self.skipsp(s, p)
                if s[p:p+1] in (b'"', b"'"):
                    d = s[p:p+1]; p += 1
                    while p < len(s) and s[p:p+1] != d: p += 1
                    p += 1
                else:
                    sy, p = self.getsym(s, p)
                p = self.skipsp(s, p)
                if s[p:p+1] != b',': break
        return p

    def valof(self, sym): return 1

    def run_all(self):
        bad = []
        i = 0
        while i < len(self.lines):
            st, err = self.compile_line(i)
            if err: bad.append((i + 1, err, self.lines[i][:70]))
            cap = self.cap
            if cap is not None:
                # raw capture until '@@'
                col = self.lines[i].find(b'@@', cap)
                while col < 0 and i + 1 < len(self.lines):
                    i += 1
                    col = self.lines[i].find(b'@@')
                if col >= 0:
                    st, err = self.compile_line(i, col + 2)
                    if err: bad.append((i + 1, err, self.lines[i][:70]))
            i += 1
        return bad


def main():
    game, asm = sys.argv[1], sys.argv[2]
    builtins = load_builtins(asm)
    total_bad = 0; total = 0; unknown = {}
    for f in sorted(glob.glob(os.path.join(game, '*.LBX'))):
        d = open(f, 'rb').read(); a = lbx.parse_lbx(d)
        for m in a.members:
            if not m.name.upper().endswith('.TXT'): continue
            txt = unlock(d[m.offset:m.offset + m.size])
            pr = Prog(txt, builtins)
            bad = pr.run_all(); total += 1
            for u in pr.unknown: unknown.setdefault(u, set()).add(m.name)
            if bad:
                total_bad += len(bad)
                if '-v' in sys.argv:
                    for b in bad[:8]: print(m.name, *b)
                else:
                    print(m.name, len(bad), 'bad lines; first:', bad[0])
    print('scripts', total, 'bad lines', total_bad)
    if '--list-unknown' in sys.argv:
        for k, v in sorted(unknown.items()): print(k, sorted(v)[:3])


if __name__ == '__main__':
    main()
