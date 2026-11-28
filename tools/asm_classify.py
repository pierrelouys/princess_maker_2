#!/usr/bin/env python3
"""Sort the PC-98 assembly files that have no row in tools/port-map.csv, so that "no port" can be told apart from "needs no port".

Used by tools/load_exits.py (needs the PC-98 source folder: --pc98 DIR, or PM2_PC98_SRC). Static analysis only. Classes:
  pc98-variant  V98xxx whose VPCxxx twin is in the same folder. The English build is DOS/V and follows VPCxxx (docs/WORKFLOW.md).
  duplicate     same file name as another file with most lines shared (per-overlay copies such as MNGATE.ASM): port one, map all.
  hardware      mostly port I/O, BIOS interrupts, GDC / EMS access: the engine replaces it with gfx.c / platform.h.
  handler       defines the routine that BBSYMBL.ASM binds to a script primitive (a TA_CODE line of BBSYMBL.ASM names the routine;
                the routine label is found in the file). These are the files scripts really depend on.
  called-by-asm no handler of its own, but a handler file reaches it through CALL / JMP / EXTRN (call graph over the labels each
                file defines): implied work, the evidence names the chain and the primitives that depend on it.
  unreferenced  none of the above: no script primitive reaches it (dead, other build, or called some way the scan cannot see).
Heuristic. Every class and the evidence is printed, so a wrong guess is visible; fix by editing tools/asm_overrides.csv
(columns: path,class,reason; class is any of the names above).
"""
from __future__ import annotations
import re
from pathlib import Path

def overrides(root_tools: Path | None = None) -> dict[str, tuple[str, str]]:
    """path -> (class, reason) from tools/asm_overrides.csv (hand corrections of the heuristics)"""
    f = (root_tools or Path(__file__).resolve().parent) / 'asm_overrides.csv'
    out: dict[str, tuple[str, str]] = {}
    if f.exists():
        for l in f.read_text(encoding='utf-8').splitlines()[1:]:
            a = [x.strip() for x in l.split(',', 2)]
            if len(a) >= 2 and a[0] and not a[0].startswith('#'):
                out[a[0]] = (a[1], a[2] if len(a) > 2 else 'override')
    return out


REF_RE = re.compile(r'^\s*(?:CALL|JMP|J[A-Z]{1,3}|LOOP[A-Z]*)\s+(?:NEAR\s+PTR\s+|FAR\s+PTR\s+|SHORT\s+)?([A-Za-z_@$?][\w@$?]*)', re.I)
EXT_RE = re.compile(r'^\s*EXTRN\s+(.*)$', re.I)

HW_RE = re.compile(r'^\s*(IN|OUT)\s+(AL|AX|DX|\d)|^\s*INT\s+\w+H?\b|_7220_|\bGDC\b|\bEMS\b|\bOUT_|\bIN_', re.I)
LABEL_RE = re.compile(r'^([A-Za-z_@$?][\w@$?]*)\s*(:|\s+PROC\b)', re.I)
TC_RE = re.compile(r'^TC\s+(\w+)\s*;')
TA_RE = re.compile(r'^TA_CODE\d*\s+(\w+)\s*;')


def read(root: Path, rel: str) -> str:
    p = root / rel
    return p.read_bytes().decode('cp932', 'replace') if p.exists() else ''


def locate(root: Path) -> Path | None:
    """folder that holds PM2/KOSO/BBSYMBL.ASM: root itself or one level below (the zip adds a folder)"""
    for c in [root, *sorted(root.glob('*'))]:
        if (c / 'PM2' / 'KOSO' / 'BBSYMBL.ASM').exists():
            return c
    return None


def prim_handlers(sym: str) -> dict[str, str]:
    """routine label -> primitive name, from the TA_CODE lines of BBSYMBL.ASM: the name is the `: NAME(` of the comment, else the
    label without its PP_ prefix (the TC name table has 340 entries, variables included, so it cannot be zipped with TA_CODE)"""
    out = {}
    for l in sym.splitlines():
        m = TA_RE.match(l)
        if not m:
            continue
        n = re.search(r':\s*([A-Z][A-Z0-9_]*)\(', l)
        out[m.group(1)] = n.group(1) if n else re.sub(r'^PP_', '', m.group(1))
    return out


def labels(text: str) -> set[str]:
    return {m.group(1).upper() for l in text.splitlines() if (m := LABEL_RE.match(l))}


def classify(root: Path, paths: list[str]) -> dict[str, dict]:
    """path -> {'cls', 'why', 'prims'}"""
    base = locate(root)
    if base is None:
        return {}
    texts = {p: read(base, p) for p in paths}
    h = prim_handlers(read(base, 'PM2/KOSO/BBSYMBL.ASM'))
    hu = {k.upper(): v for k, v in h.items()}
    pset = set(paths)
    ov = overrides()
    by_name: dict[str, list[str]] = {}
    for p in paths:
        by_name.setdefault(p.rsplit('/', 1)[1], []).append(p)
    out: dict[str, dict] = {}
    for p in paths:
        stem = p.rsplit('/', 1)[1].rsplit('.', 1)[0]
        d = p.rsplit('/', 1)[0]
        t = texts[p]
        lines = [l for l in t.splitlines() if l.strip() and not l.lstrip().startswith(';')]
        r = {'cls': 'unreferenced', 'why': 'no direct CALL / JMP path from a primitive routine (overlay entries reached by a table or far call are not seen)', 'prims': []}
        defined = labels(t)
        prims = sorted({hu[x] for x in defined if x in hu})
        r['prims'] = prims
        if p in ov:
            r['cls'], r['why'] = ov[p]
        elif stem.startswith('V98') and f'{d}/VPC{stem[3:]}.ASM' in pset:
            r['cls'], r['why'] = 'pc98-variant', f'English build uses VPC{stem[3:]}.ASM'
        else:
            twins = [q for q in by_name[p.rsplit('/', 1)[1]] if q != p]
            best = ('', 0.0)
            a = {l.strip() for l in lines}
            for q in twins:
                b = {l.strip() for l in texts[q].splitlines() if l.strip() and not l.lstrip().startswith(';')}
                j = len(a & b) / max(1, len(a | b))
                if j > best[1]:
                    best = (q, j)
            hw = sum(1 for l in lines if HW_RE.search(l))
            if best[1] >= 0.6 and p > best[0]:
                r['cls'], r['why'] = 'duplicate', f'{best[1]:.0%} of lines shared with {best[0]}'
            elif prims:
                r['cls'], r['why'] = 'handler', 'defines the routine of ' + ', '.join(prims[:6]) + (' ...' if len(prims) > 6 else '')
            elif lines and hw / len(lines) >= 0.08:
                r['cls'], r['why'] = 'hardware', f'{hw} of {len(lines)} code lines are port / BIOS / GDC / EMS access'
        out[p] = r
    # call graph over routines (PROC names): which routines each routine CALLs / JMPs to / declares EXTRN.
    # Names defined in more than one file are ambiguous and left out, so a macro-library name cannot link unrelated files.
    PROC_RE = re.compile(r'^([A-Za-z_@$?][\w@$?]*)\s+PROC\b', re.I)
    owner: dict[str, set] = {}
    body: dict[tuple, set] = {}
    for p in paths:
        cur = None
        for l in texts[p].splitlines():
            l = l.split(';')[0]
            m = PROC_RE.match(l)
            if m:
                cur = (p, m.group(1).upper()); body[cur] = set()
                owner.setdefault(cur[1], set()).add(p)
                continue
            if cur is None:
                continue
            m = REF_RE.match(l)
            if m:
                body[cur].add(m.group(1).upper())
    node_of = {n: next(iter(f)) for n, f in owner.items() if len(f) == 1}
    # handler routine -> everything it reaches; per file: primitives that reach it and the fewest hops
    reach: dict[str, dict] = {}
    for hl, prim in hu.items():
        if hl not in node_of:
            continue
        seen = {hl: 0}; q = [hl]
        for n in q:
            for r in sorted(body.get((node_of[n], n), ())):
                if r in node_of and r not in seen:
                    seen[r] = seen[n] + 1; q.append(r)
        for n, d in seen.items():
            f = node_of[n]
            e = reach.setdefault(f, {'prims': set(), 'hops': d, 'via': hl})
            e['prims'].add(prim)
            if d < e['hops']:
                e['hops'], e['via'] = d, hl
    for p in paths:
        r = out[p]
        e = reach.get(p)
        if r['cls'] == 'unreferenced' and e:
            r['cls'] = 'called-by-asm'
            r['prims'] = sorted(e['prims'])
            r['why'] = f'reached from {e["via"]} ({e["hops"]} call hops) by ' + ', '.join(r['prims'][:5]) + (f' +{len(r["prims"]) - 5}' if len(r['prims']) > 5 else '')
    return out
