#!/usr/bin/env python3
"""Headless trace of a Princess BASIC script, mirroring psp/src/bb.c statement by statement.

Run on the host to check that the interpreter logic in bb.c walks a script the way it should:
every primitive call is printed with its argument registers. It stops at LOAD of another script.

Usage: bbtrace.py <Princess_Maker_2 dir> SCRIPT.TXT [--max N]
"""
import sys, os, re, glob
sys.path.insert(0, os.path.dirname(__file__))
import lbx
from bbcheck import unlock, load_builtins

REGS = ['AX', 'BX', 'CX', 'DX', 'SI', 'DI', 'BP', 'ES']
SYMCH = re.compile(r'[A-Za-z0-9_$]')
def s16(v): v &= 0xFFFF; return v - 0x10000 if v & 0x8000 else v
def sjis_lead(c): return 0x81 <= c <= 0x9F or 0xE0 <= c <= 0xFC


class Stop(Exception): pass


class VM:
    def __init__(self, text, builtins, out):
        raw = text.split(b'\r\n')
        self.lines = [l for l in raw]
        while self.lines and self.lines[-1] == b'': self.lines.pop()
        self.n = len(self.lines)
        self.depth = [len(l) - len(l.lstrip(b'\t')) for l in self.lines]
        self.blank = [l.strip(b' \t') == b'' for l in self.lines]
        self.data = {n for n, k, _ in builtins if k == 'DATA'}
        self.code = {n for n, k, _ in builtins if k == 'CODE'}
        self.mem = {}               # name -> list of words
        self.user = {}
        self.defdone = set()
        self.labels = {}
        for i, l in enumerate(self.lines):
            s = l.lstrip(b'\t ')
            if s.startswith(b'*'):
                m = re.match(rb'\*([A-Za-z0-9_$+-]+)', s)
                if m: self.labels[m.group(1).decode().upper()] = i
        self.line = 0; self.col = 0; self.stack = []
        self.out = out; self.edit = ''; self.strs = {}; self.str_n = 0
        self.reg = {r: 0 for r in REGS}
        self.calls = 0

    # ---- cursor helpers (cur = [s, p])
    def skipsp(self, c):
        s = c[0]
        while c[1] < len(s) and s[c[1]] in b' \t': c[1] += 1

    def getsym(self, c):
        self.skipsp(c); s = c[0]; q = c[1]; k = q
        if q < len(s) and s[q] in b'+-': q += 1
        while q < len(s) and SYMCH.match(chr(s[q])): q += 1
        c[1] = q
        return s[k:q].decode('latin1').upper()

    @staticmethod
    def isnum(sy): return re.fullmatch(r'[+-]?[0-9]+', sy) is not None

    def var(self, name):
        if name in self.user or name in self.data: return name
        return None

    def get(self, name, off=0):
        if name in REGS: return self.reg[name]
        return self.mem.setdefault(name, [0] * 64)[off] if off < 64 else 0

    def put(self, name, off, v):
        if name in REGS: self.reg[name] = s16(v); return
        self.mem.setdefault(name, [0] * 64)
        if off < 64: self.mem[name][off] = s16(v)

    def dim(self, c):
        self.skipsp(c); s = c[0]
        if c[1] >= len(s) or s[c[1]:c[1]+1] != b'[': return 0
        c[1] += 1; self.skipsp(c)
        if s[c[1]:c[1]+1] == b']': c[1] += 1; return 0
        sy = self.getsym(c)
        if not sy: raise Stop('bad dim')
        if self.isnum(sy): off = int(sy)
        else:
            if not self.var(sy): raise Stop('bad dim var ' + sy)
            off = self.get(sy)
        self.skipsp(c)
        if s[c[1]:c[1]+1] != b']': raise Stop('dim ]')
        c[1] += 1
        return off

    def operand(self, c):
        sy = self.getsym(c)
        if not sy: raise Stop('operand')
        if self.isnum(sy): return s16(int(sy))
        if not self.var(sy): raise Stop('unknown operand ' + sy)
        return self.get(sy, self.dim(c))

    def cond1(self, c):
        sy = self.getsym(c)
        if not sy or self.isnum(sy) or not self.var(sy): raise Stop('cond lhs ' + sy)
        off = self.dim(c); lhs = self.get(sy, off)
        self.skipsp(c); s = c[0]; two = s[c[1]:c[1]+2]
        op = None
        if two in (b'<=', b'=<'): op = 'le'; c[1] += 2
        elif two in (b'>=', b'=>'): op = 'ge'; c[1] += 2
        elif s[c[1]:c[1]+1] in (b'=', b'<', b'>', b'!'): op = chr(s[c[1]]); c[1] += 1
        if op is None: return lhs != 0
        self.skipsp(c); rhs = self.operand(c)
        return {'=': lhs == rhs, '<': lhs < rhs, '>': lhs > rhs, '!': lhs != rhs, 'le': lhs <= rhs, 'ge': lhs >= rhs}[op]

    def cond(self, c):
        self.skipsp(c); s = c[0]
        if s[c[1]:c[1]+1] != b'(': return self.cond1(c)
        c[1] += 1; anyv = False; grp = True
        while True:
            self.skipsp(c)
            if c[1] >= len(s): raise Stop('cond )')
            if s[c[1]:c[1]+1] == b')':
                c[1] += 1
                if grp: anyv = True
                self.skipsp(c)
                if s[c[1]:c[1]+1] == b'(': c[1] += 1; grp = True; continue
                return anyv
            if not self.cond1(c): grp = False

    def fskp(self, L):
        d = self.depth[L]
        for i in range(L + 1, self.n):
            if self.blank[i]: continue
            if self.depth[i] <= d: return i
        return self.n

    def bskp(self, L):
        d = self.depth[L]
        for i in range(L - 1, -1, -1):
            if self.blank[i]: continue
            if self.depth[i] <= d: return i + 1
        return 0

    def lit(self, text):
        if text not in self.strs: self.str_n += 1; self.strs[text] = self.str_n
        return self.strs[text]

    def call_args(self, c):
        k = 0; s = c[0]; self.skipsp(c)
        if c[1] >= len(s) or s[c[1]:c[1]+1] != b'(': return
        c[1] += 1
        while True:
            while c[1] < len(s) and s[c[1]] in b' \t,': c[1] += 1
            if c[1] >= len(s): raise Stop('call )')
            ch = s[c[1]:c[1]+1]
            if ch == b')': c[1] += 1; return
            if ch in (b'"', b"'"):
                q = s.find(ch, c[1] + 1)
                if q < 0: q = len(s)
                self.reg['SI'] = self.lit(s[c[1]+1:q].decode('latin1')); self.sarg = s[c[1]+1:q].decode('latin1')
                c[1] = q + 1 if q < len(s) else q; continue
            v = self.operand(c)
            if k < 8: self.reg[REGS[k]] = v
            k += 1

    def define(self, c, L):
        apply = L not in self.defdone
        c[1] += 1; name = self.getsym(c); size = 1; self.skipsp(c); s = c[0]
        if s[c[1]:c[1]+1] == b'[':
            c[1] += 1; sy = self.getsym(c)
            size = int(sy) if self.isnum(sy) else (self.get(sy) if self.var(sy) else 1)
            self.skipsp(c)
            if s[c[1]:c[1]+1] == b']': c[1] += 1
        if apply:
            self.user[name] = size; self.mem[name] = [0] * max(size, 1); self.defdone.add(L)
        self.skipsp(c); k = 0
        if s[c[1]:c[1]+1] == b'=':
            while True:
                c[1] += 1; self.skipsp(c); ch = s[c[1]:c[1]+1]
                if ch in (b'"', b"'"):
                    q = s.find(ch, c[1] + 1); q = len(s) if q < 0 else q
                    v = self.lit(s[c[1]+1:q].decode('latin1')); c[1] = q + 1
                else:
                    sy = self.getsym(c)
                    v = int(sy) if self.isnum(sy) else self.get(sy)
                if apply and k < size: self.mem[name][k] = v
                k += 1; self.skipsp(c)
                if s[c[1]:c[1]+1] != b',': break

    def calc(self, c, name):
        off = self.dim(c); self.skipsp(c); s = c[0]; two = s[c[1]:c[1]+2]
        cur = self.get(name, off)
        if two == b'++': c[1] += 2; self.put(name, off, cur + 1); return
        if two == b'--': c[1] += 2; self.put(name, off, cur - 1); return
        def ap(op, a, b):
            if op == '+': return s16(a + b)
            if op == '-': return s16(a - b)
            if op == '*': return s16(a * b)
            if op == '/': return s16(int(a / b)) if b else 0
            return b
        if two[:1] in (b'+', b'-', b'*', b'/') and two[1:2] == b'=':
            op = chr(two[0]); c[1] += 2; self.skipsp(c); acc = ap(op, cur, self.operand(c))
        elif s[c[1]:c[1]+1] == b'=':
            c[1] += 1; self.skipsp(c)
            if s[c[1]:c[1]+1] in (b'"', b"'"):
                ch = s[c[1]:c[1]+1]; q = s.find(ch, c[1] + 1); q = len(s) if q < 0 else q
                self.put(name, off, self.lit(s[c[1]+1:q].decode('latin1'))); c[1] = q + 1; return
            acc = self.operand(c)
        else:
            return
        while True:
            self.skipsp(c); r = s[c[1]:c[1]+1]
            if r not in (b'+', b'-', b'*', b'/', b'='): break
            c[1] += 1; self.skipsp(c); acc = ap(r.decode(), acc, self.operand(c))
        self.put(name, off, acc)

    def capture(self, L, p):
        line = L; col = p; first = True
        while True:
            s = self.lines[line]; f = s.find(b'@@', col)
            if f >= 0:
                seg = s[col:f]
                if seg.strip(b' \t'): self.edit += seg.decode('latin1')
                self.line = line; self.col = f + 2; return
            seg = s[col:]
            if not (first and not seg.strip(b' \t')): self.edit += seg.decode('latin1') + '\n'
            first = False; line += 1; col = 0
            if line >= self.n: raise Stop('unterminated @G')

    def step(self, prim):
        L = self.line; c = [self.lines[L], self.col]
        self.line = L + 1; self.col = 0
        s = c[0]
        while True:
            self.skipsp(c)
            if c[1] >= len(s): return
            ch = s[c[1]]
            if sjis_lead(ch):
                q = c[1]
                while q + 1 < len(s) and sjis_lead(s[q]): q += 2
                self.out('PRINT*', s[c[1]:q]); c[1] = q; continue
            if ch == 0x22:
                q = c[1] + 1
                while q < len(s) and s[q] >= 0x20 and s[q] != 0x22: q += 1
                self.out('PRINT', s[c[1]+1:q].decode('latin1')); c[1] = q + 1 if q < len(s) and s[q] == 0x22 else q; continue
            if ch in b';:': return
            if ch == 0x2E: self.define(c, L); continue
            if ch == 0x2A:
                while c[1] < len(s) and s[c[1]] not in b' \t': c[1] += 1
                continue
            if ch == 0x40:
                d = s[c[1]+1:c[1]+2]
                if d == b'G': self.capture(L, c[1] + 2); self.out('EDIT', self.edit); return
                if d: self.out('DIRECT', d.decode())
                c[1] += 2 if d else 1; continue
            if ch == 0x3F:
                c[1] += 1
                if not self.cond(c): return
                continue
            sy = self.getsym(c)
            if not sy: raise Stop('syntax at %r' % s[c[1]:c[1]+16])
            if sy == 'IF':
                if not self.cond(c): self.line = self.fskp(L); self.col = 0; return
                continue
            if sy == 'GOTO':
                lab = self.getsym(c)
                if lab not in self.labels: raise Stop('GOTO unknown ' + lab)
                self.line = self.labels[lab]; self.col = 0; return
            if sy == 'RET':
                if self.stack: self.line, self.col = self.stack.pop()
                else: self.line = 0; self.col = 0
                return
            if sy == 'LOOP':
                v = self.getsym(c); off = self.dim(c)
                if not self.var(v): raise Stop('LOOP var')
                cnt = self.get(v, off) & 0xFFFF
                if cnt == 0: continue
                cnt -= 1; self.put(v, off, cnt)
                if cnt == 0: continue
                self.line = self.bskp(L); self.col = 0; return
            if sy in self.labels:
                self.call_args(c); self.stack.append((L, c[1])); self.line = self.labels[sy]; self.col = 0; return
            if self.var(sy): self.calc(c, sy); continue
            if sy not in self.code: raise Stop('undefined symbol ' + sy)
            self.sarg = None
            self.call_args(c)
            prim(sy, self)
            self.calls += 1


def main():
    game, name = sys.argv[1], sys.argv[2]
    maxn = int(sys.argv[sys.argv.index('--max') + 1]) if '--max' in sys.argv else 100000
    builtins = load_builtins(os.path.join(game, 'PM2.EXE'))
    text = None
    for f in sorted(glob.glob(os.path.join(game, '*.LBX'))):
        d = open(f, 'rb').read(); a = lbx.parse_lbx(d)
        for m in a.members:
            if m.name.upper() == name.upper(): text = unlock(d[m.offset:m.offset + m.size])
    if text is None: raise SystemExit('script not found')
    log = []
    def out(kind, v): log.append((kind, v))
    vm = VM(text, builtins, out)
    state = {'stop': None}
    def prim(sy, vm):
        r = vm.reg
        args = {k: r[k] for k in REGS}
        log.append(('CALL', sy, args, getattr(vm, 'sarg', None)))
        if sy == 'PARC' and r['AX'] == 4: r['AX'] = 0
        if sy == 'EDTX' and r['AX'] == 1: vm.edit = ''
        if sy == 'LOAD':
            state['stop'] = vm.sarg; raise Stop('LOAD ' + str(vm.sarg))
    try:
        steps = 0
        while vm.line < vm.n and steps < maxn:
            vm.step(prim); steps += 1
        reason = 'end of script' if vm.line >= vm.n else 'step limit'
    except Stop as e:
        reason = str(e)
    for e in log:
        if e[0] == 'CALL':
            a = e[2]; used = [str(a[k]) for k in REGS[:6]]
            print('%-9s %s%s' % (e[1], ','.join(used), ('  "%s"' % e[3]) if e[3] is not None else ''))
        else:
            print('   ', e[0], repr(e[1]))
    print('--- stopped:', reason, '| calls', vm.calls, '| steps', steps if 'steps' in dir() else '?')

if __name__ == '__main__': main()
