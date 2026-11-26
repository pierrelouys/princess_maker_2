#!/usr/bin/env python3
"""Load exits: every place a wired script LOADs a script that is not wired yet.

Those are the places where the port stops with "The game reached the end of the ported part. Next script to port: X"
(src/main.c). Run from anywhere:   python tools/load_exits.py        (prints the report and rewrites docs/load-exits.md)

For each exit it lists the wired script, its line and label, and the target. For each target it then lists the calls
that are not fully native yet and who holds them: the owner is taken from the Claims table in docs/AGENTS.md (a row
holds a primitive when the primitive name appears in backticks in its Area or Owns cell; "(part)" means the row names
only some functions, e.g. `PARC(1,"NAMEIN.COM")`, so the rest of that primitive is still free). "no row" means nobody
holds it. That match is a heuristic, so read the Claims table before you start something.

Wired scripts and bound primitives are read the same way as tools/recompile_indicator.py (WIRED in src/prims.c, the
binding tables in src/*.c). Static analysis only: nothing is compiled or run, and a LOAD whose argument is a variable
instead of a quoted name is not seen. A name list such as LOAD("SSKYUSO,EVNT042") counts as one exit per name.
Generated file: do not edit docs/load-exits.md by hand (docs/AGENTS.md, rule 4).
"""
from __future__ import annotations
import re, sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tools'))
import lbx                                              # noqa: E402
from bbcheck import unlock, load_builtins_exe           # noqa: E402
import recompile_indicator as ri                        # noqa: E402

DATA = ROOT / 'data'
AGENTS = ROOT / 'docs' / 'AGENTS.md'
REPORT = ROOT / 'docs' / 'load-exits.md'
LOAD_RE = re.compile(r'\bLOAD\s*\(\s*"([^"\r\n]*)"')
LABEL_RE = re.compile(r'^\*([A-Za-z0-9_$+-]+)')


def script_texts() -> dict[str, str]:
    """script name -> decoded text (latin1), for every script of the manifest"""
    out: dict[str, str] = {}
    libs: dict[str, tuple[bytes, object]] = {}
    for row in ri.read_csv(DATA / 'script_member_manifest.csv'):
        lib = row['library']
        if lib not in libs:
            raw = (DATA / lib).read_bytes()
            libs[lib] = (raw, lbx.parse_lbx(raw))
        raw, arc = libs[lib]
        m = arc.find(row['member'])
        out[row['member'].rsplit('.', 1)[0]] = unlock(raw[m.offset:m.offset + m.size]).decode('latin1')
    return out


def find_exits(texts: dict[str, str], wired: list[str]) -> list[tuple[str, int, str, str]]:
    """(wired script, line, label, target) for each LOAD of a script that is not wired"""
    exits = []
    for s in wired:
        label = '-'
        for i, line in enumerate(texts.get(s, '').split('\r\n'), 1):
            t = line.strip()
            m = LABEL_RE.match(t)
            if m:
                label = m.group(1)
            if t.startswith(';'):
                continue
            for m in LOAD_RE.finditer(t):
                for target in (n.strip().upper() for n in m.group(1).split(',')):
                    if target and target not in wired:
                        exits.append((s, i, label, target))
    return exits


def calls_of(text: str, prims: set[str]) -> Counter:
    t = re.sub(r'"[^"\r\n]*"', '""', text)
    t = re.sub(r';[^\r\n]*', '', t)
    return Counter(x for x in ri.TOKEN.findall(t) if x in prims)


def claim_owners(path: Path, prims: set[str]) -> dict[str, list[str]]:
    """primitive -> agents whose Claims row names it in backticks (Area or Owns cell); a name that only appears in a
    row's "Touches in shared files" cell is listed as "<agent> (touches)", and only when no row holds it directly"""
    owners: dict[str, list[str]] = defaultdict(list)
    touches: dict[str, list[str]] = defaultdict(list)
    if not path.exists():
        return owners
    in_claims = False
    for line in path.read_text(encoding='utf-8', errors='replace').split('\n'):
        if line.startswith('## '):
            in_claims = line.strip() == '## Claims'
            continue
        if not in_claims or not line.startswith('|') or line.startswith('|---'):
            continue
        cells = [c.strip() for c in line.strip().strip('|').split('|')]
        if len(cells) < 4 or cells[0] == 'Agent':
            continue
        agent = re.sub(r'\s*\(.*\)', '', cells[0])
        for name, args in re.findall(r'`([A-Z][A-Z0-9_$]*)(\([^`]*\))?`', cells[1] + ' ' + cells[2]):
            tag = agent + (' (part)' if args else '')   # `PARC(1,"NAMEIN.COM")` names a part of PARC, not all of it
            if name in prims and tag not in owners[name]:
                owners[name].append(tag)
        if len(cells) > 3:
            for name, _ in re.findall(r'`([A-Z][A-Z0-9_$]*)(\([^`]*\))?`', cells[3]):
                if name in prims and agent not in touches[name]:
                    touches[name].append(agent)
    for name, agents in touches.items():
        if name not in owners:
            owners[name] = [a + ' (touches)' for a in agents]
    return owners


def measure() -> dict:
    prims = {n for n, kind, _ in load_builtins_exe(DATA / 'PM2.EXE') if kind == 'CODE'}
    wired = ri.wired_scripts()
    bound = ri.bound_primitives()
    texts = script_texts()
    exits = find_exits(texts, wired)
    owners = claim_owners(AGENTS, prims)
    targets: dict[str, dict] = {}
    for _, _, _, t in exits:
        if t in targets:
            continue
        if t not in texts:
            targets[t] = {'calls': 0, 'missing': Counter(), 'known': False}
            continue
        c = calls_of(texts[t], prims)
        targets[t] = {'calls': sum(c.values()), 'known': True,
                      'missing': Counter({p: n for p, n in c.items() if bound.get(p) != 'full'})}
    return {'wired': wired, 'exits': exits, 'targets': targets, 'owners': owners, 'bound': bound}


def who(p: str, owners: dict, bound: dict) -> str:
    if p in owners:
        return '/'.join(owners[p])
    return 'no row'


def report(m: dict) -> str:
    L = ['# Load exits', '',
         'Generated by `python tools/load_exits.py`; do not edit by hand. Every place a wired script `LOAD`s a script that is '
         'not wired yet. The port stops there with "Next script to port: X" (`src/main.c`). See the tool for how owners are matched.', '',
         f'Wired: {", ".join(m["wired"])}', '']
    by_target: dict[str, list] = defaultdict(list)
    for s, ln, lab, t in m['exits']:
        by_target[t].append((s, ln, lab))
    order = sorted(by_target, key=lambda t: (-len(by_target[t]), t))
    L += ['## Targets (most load sites first)', '',
          '| Target | Load sites | Calls | Not native | Missing calls (owner) |', '|---|---|---|---|---|']
    for t in order:
        d = m['targets'][t]
        miss = d['missing']
        if not d['known']:
            L.append(f'| `{t}` | {len(by_target[t])} | ? | ? | script not found in the manifest |')
            continue
        cell = ', '.join(f'`{p}` {n} ({who(p, m["owners"], m["bound"])})' for p, n in miss.most_common()) or 'none'
        L.append(f'| `{t}` | {len(by_target[t])} | {d["calls"]} | {sum(miss.values())} | {cell} |')
    L += ['', '## Exit sites', '', '| Wired script | Line | Label | Target |', '|---|---|---|---|']
    for s, ln, lab, t in m['exits']:
        L.append(f'| {s} | {ln} | `*{lab}` | `{t}` |')
    gaps: Counter = Counter()
    for t in order:
        gaps.update(m['targets'][t]['missing'])
    L += ['', '## Missing calls over all targets', '', '| Primitive | Calls | Owner |', '|---|---|---|']
    for p, n in gaps.most_common():
        L.append(f'| `{p}` | {n} | {who(p, m["owners"], m["bound"])} |')
    return '\n'.join(L) + '\n'


def main() -> int:
    text = report(measure())
    REPORT.write_text(text, encoding='utf-8', newline='\n')
    print(text)
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
