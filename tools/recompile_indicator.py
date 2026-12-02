#!/usr/bin/env python3
"""Recompilation indicator: how much of the TOTAL GAME the PSP port has recompiled so far.

Run from anywhere:  python tools/recompile_indicator.py        (prints the report and rewrites docs/recompile-indicator.md)

The game is measured in two parts, and the headline is their plain average:

 1. Scripts - every primitive call in all 260 game scripts (TX*.LBX members). A call counts when its script is
    wired into the port (WIRED in src/prims.c) and the primitive has a native implementation:
    full = 1, partial = 0.5, not bound = 0. Weight = number of calls, so busy scripts count for more.
 2. Native source - the 170 assembly files of the PC-9801 source (analysis/source_asm_inventory.csv, non-blank
    lines). A file counts through tools/port-map.csv: full = 1, partial = 0.5, anything not listed = 0.

Which primitives are bound is read from the tables in src/*.c. A bound primitive whose function calls
bb_note_unimplemented() is partial. tools/port-map.csv can mark further primitives partial (kind=prim).
Everything is static analysis of the source tree; nothing is compiled or run.

Reading it: the script half only counts scripts that are WIRED (they can actually run in the port). An unwired
script counts 0 however complete its primitives are. So the number rises by wiring in more scripts and by closing
the gaps inside the wired ones, which is also the order of work (docs/WORKFLOW.md, "Priorities"). The partial = 0.5
rule is coarse: a primitive counts as partial for every call, even when the wired scripts only use the functions
of it that exist (PIC and PARC are like that today: see "Gaps inside the wired scripts" in the report).
"""
from __future__ import annotations
import csv, re, sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tools'))
import lbx                                   # noqa: E402
from bbcheck import unlock, load_builtins_exe   # noqa: E402

DATA, SRC, ANALYSIS = ROOT / 'data', ROOT / 'src', ROOT / 'analysis'
PORT_MAP = ROOT / 'tools' / 'port-map.csv'
REPORT = ROOT / 'docs' / 'recompile-indicator.md'
WEIGHT = {'full': 1.0, 'partial': 0.5, 'none': 0.0}
TOKEN = re.compile(r'(?<![A-Za-z0-9_$*.])([A-Z][A-Z0-9_$]*)')


def read_csv(path: Path) -> list[dict]:
    with open(path, newline='', encoding='utf-8') as fh:
        return list(csv.DictReader(fh))


# ---------------------------------------------------------------- what the port has

def function_body(text: str, fn: str) -> str:
    m = re.search(r'\b' + re.escape(fn) + r'\s*\(void\)\s*\{', text)
    if not m:
        return ''
    depth, i = 1, m.end()
    while i < len(text) and depth:
        depth += {'{': 1, '}': -1}.get(text[i], 0)
        i += 1
    return text[m.end():i]


def bound_primitives() -> dict[str, str]:
    """primitive name -> 'full' | 'partial' for everything bound in src/*.c"""
    texts = {p.name: p.read_text(errors='replace') for p in sorted(SRC.glob('*.c'))}
    allsrc = '\n'.join(texts.values())
    out: dict[str, str] = {}
    for name, fn in re.findall(r'\{\s*"([A-Z0-9_]+)"\s*,\s*(p_\w+)\s*\}', allsrc):
        body = function_body(allsrc, fn)
        out[name] = 'partial' if 'bb_note_unimplemented' in body else 'full'
    for row in read_csv(PORT_MAP):
        if row['kind'] == 'prim' and row['name'] in out:
            out[row['name']] = row['status']
    return out


def wired_scripts() -> list[str]:
    m = re.search(r'WIRED\[\]\s*=\s*\{([^}]*)\}', (SRC / 'prims.c').read_text())
    return re.findall(r'"([A-Z0-9_]+)"', m.group(1)) if m else []


# ---------------------------------------------------------------- what the game has

def script_calls() -> dict[str, Counter]:
    """script name -> Counter(primitive -> call count), from the decoded script text"""
    prims = {n for n, kind, _ in load_builtins_exe(DATA / 'PM2.EXE') if kind == 'CODE'}
    calls: dict[str, Counter] = {}
    libs: dict[str, tuple[bytes, object]] = {}
    for row in read_csv(ANALYSIS / 'script_member_manifest.csv'):
        lib = row['library']
        if lib not in libs:
            raw = (DATA / lib).read_bytes()
            libs[lib] = (raw, lbx.parse_lbx(raw))
        raw, arc = libs[lib]
        m = arc.find(row['member'])
        text = unlock(raw[m.offset:m.offset + m.size]).decode('latin1')
        text = re.sub(r'"[^"\r\n]*"', '""', text)          # dialogue and string literals
        text = re.sub(r';[^\r\n]*', '', text)               # comments
        name = row['member'].rsplit('.', 1)[0]
        calls.setdefault(name, Counter()).update(t for t in TOKEN.findall(text) if t in prims)
    return calls


# ---------------------------------------------------------------- the numbers

def pct(a: float, b: float) -> float:
    return 100.0 * a / b if b else 0.0


def measure() -> dict:
    bound, wired = bound_primitives(), set(wired_scripts())
    calls = script_calls()
    total = sum(sum(c.values()) for c in calls.values())
    got, per_script, missing = 0.0, {}, Counter()
    for name, c in calls.items():
        n = sum(c.values())
        w = sum(WEIGHT[bound.get(p, 'none')] * k for p, k in c.items())
        for p, k in c.items():
            if bound.get(p, 'none') != 'full':
                missing[p] += k
        if name in wired:
            got += w
            per_script[name] = (n, pct(w, n))
    asm = read_csv(ANALYSIS / 'source_asm_inventory.csv')
    pmap = {r['name']: r for r in read_csv(PORT_MAP) if r['kind'] == 'asm'}
    dirs = defaultdict(lambda: [0, 0.0, 0])           # dir -> lines, ported lines, files
    mapped = []
    for r in asm:
        d, lines = r['path'].rsplit('/', 1)[0], int(r['lines'])
        st = pmap.get(r['path'], {}).get('status', 'none')
        dirs[d][0] += lines
        dirs[d][1] += WEIGHT[st] * lines
        dirs[d][2] += 1
        if r['path'] in pmap:
            mapped.append((r['path'], lines, pmap[r['path']]))
    nl = sum(v[0] for v in dirs.values())
    ng = sum(v[1] for v in dirs.values())
    return dict(bound=bound, wired=wired, calls=calls, total=total, got=got, per_script=per_script,
                missing=missing, dirs=dict(dirs), mapped=mapped, nl=nl, ng=ng, nfiles=len(asm),
                script_pct=pct(got, total), native_pct=pct(ng, nl))


def report(m: dict) -> str:
    overall = (m['script_pct'] + m['native_pct']) / 2
    L = ['# Recompilation indicator', '',
         f"**{overall:.1f}% of the game recompiled**", '',
         f"- Scripts: **{m['script_pct']:.1f}%** of {m['total']:,} primitive calls in {len(m['calls'])} scripts run natively",
         f"- Native source: **{m['native_pct']:.1f}%** of {m['nl']:,} lines in {m['nfiles']} PC-9801 assembly files ported",
         '', 'Headline = average of the two. Full counts 1, partial counts 0.5, missing 0. '
         'Static analysis of the source tree (`tools/recompile_indicator.py`); nothing is compiled or run by the indicator.', '',
         'How to read it: only wired scripts (the ones that can run in the port, `WIRED` in `src/prims.c`) count in the '
         'script half; an unwired script counts 0 however complete its primitives are. The number moves by wiring in more '
         'scripts and by closing the gaps inside the wired ones, in that order of priority (`docs/WORKFLOW.md`, Priorities).', '',
         '## Scripts', '',
         f"Wired into the port: {len(m['per_script'])} of {len(m['calls'])} scripts "
         f"({sum(v[0] for v in m['per_script'].values()):,} of {m['total']:,} calls). "
         f"Primitives bound: {sum(1 for v in m['bound'].values() if v == 'full')} full, "
         f"{sum(1 for v in m['bound'].values() if v == 'partial')} partial.", '',
         '| Wired script | Primitive calls | Of which native |', '|---|---|---|']
    L += [f"| {n} | {c} | {p:.0f}% |" for n, (c, p) in m['per_script'].items()]
    gaps, where = Counter(), defaultdict(Counter)
    for sname in sorted(m['wired']):
        for prim, k in m['calls'].get(sname, Counter()).items():
            if m['bound'].get(prim, 'none') != 'full':
                gaps[prim] += k
                where[prim][sname] += k
    L += ['', 'Gaps inside the wired scripts (do these first): primitives that are not fully bound, with their calls '
              'in the wired scripts. A partial one may only be partial in functions these scripts never call.', '',
          '| Primitive | State | Calls | Where |', '|---|---|---|---|']
    for prim, k in sorted(gaps.items(), key=lambda kv: (-kv[1], kv[0])):
        place = ', '.join(f'{n} {c}' for n, c in sorted(where[prim].items()))
        L.append(f"| `{prim}` | {m['bound'].get(prim, 'not bound')} | {k} | {place} |")
    L += ['', 'Biggest gaps by call count in ALL scripts (most of these scripts are not wired yet; primitive, calls, state):', '']
    for p, k in m['missing'].most_common(20):
        L.append(f"- `{p}` {k} - {m['bound'].get(p, 'not bound')}")
    L += ['', '## Native source', '', '| Directory | Files | Lines | Ported |', '|---|---|---|---|']
    for d in sorted(m['dirs']):
        lines, got, files = m['dirs'][d]
        L.append(f"| {d} | {files} | {lines:,} | {pct(got, lines):.1f}% |")
    L += ['', 'Files counted as ported (from `tools/port-map.csv`):', '',
          '| File | Lines | State | In | Note |', '|---|---|---|---|---|']
    for path, lines, r in m['mapped']:
        L.append(f"| {path} | {lines:,} | {r['status']} | {r['ported_in']} | {r['note']} |")
    L += ['', 'To change a state, edit `tools/port-map.csv` and run the tool again.', '']
    return '\n'.join(L)


def main() -> int:
    text = report(measure())
    REPORT.write_text(text, encoding='utf-8')
    print(text)
    return 0


if __name__ == '__main__':
    sys.exit(main())
