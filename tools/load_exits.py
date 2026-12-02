#!/usr/bin/env python3
"""Load exits: every place a wired script LOADs a script that is not wired yet.

Those are the places where the port stops with "The game reached the end of the ported part. Next script to port: X"
(src/main.c). Run from anywhere:   python tools/load_exits.py        (prints the report and rewrites docs/load-exits.md)

For each exit it lists the wired script, its line and label, and the target. For each target it then lists the calls
that are not fully native yet.

Wired scripts and bound primitives are read the same way as tools/recompile_indicator.py (WIRED in src/prims.c, the
binding tables in src/*.c). Static analysis only: nothing is compiled or run, and a LOAD whose argument is a variable
instead of a quoted name is not seen. A name list such as LOAD("SSKYUSO,EVNT042") counts as one exit per name.
Generated file: do not edit docs/load-exits.md by hand (docs/WORKFLOW.md, rule 3).
Options: --top N, --pc98 DIR (PMBASIC.DOC descriptions), --summary, --no-write. The first section, "Do next", is the ranked work list;
gaps are split into blockers (reach a note) and silent ones (the handler accepts the call and does nothing).

Once (nearly) every script is wired the exits run dry, so the report has two more parts that name the real blockers:
 - Gaps by sub-call: for a partial primitive the handler's `case N:` / `default:` segments are read, and a call such as
   PIC(14,..) only counts as not native when its case (or the default) reaches bb_note_unimplemented. Calls the handler
   already covers are no longer counted, which is what made PIC / GR_F look worse than they are. A primitive that is
   marked partial but whose handler has no such segment (port-map.csv override, or a note outside any case) counts as
   not native for every call. A handler with a switch but no note at all (p_PIC, p_PARC) counts its listed cases as native and everything else as a gap. Nested switches inside a case are not told apart: read it as a heuristic.
 - Wired scripts by remaining gaps: how many not-native calls each wired script still has, and which.
Load targets that are not in the manifest at all (data question, nothing to port) are listed apart from the real exits.
"""
from __future__ import annotations
import os, re, sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tools'))
import lbx                                              # noqa: E402
from bbcheck import unlock, load_builtins_exe           # noqa: E402
import recompile_indicator as ri                        # noqa: E402

DATA = ROOT / 'data'
ANALYSIS = ROOT / 'analysis'
REPORT = ROOT / 'docs' / 'load-exits.md'
LOAD_RE = re.compile(r'\bLOAD\s*\(\s*"([^"\r\n]*)"')
LABEL_RE = re.compile(r'^\*([A-Za-z0-9_$+-]+)')


def script_texts() -> dict[str, str]:
    """script name -> decoded text (latin1), for every script of the manifest"""
    out: dict[str, str] = {}
    libs: dict[str, tuple[bytes, object]] = {}
    for row in ri.read_csv(ANALYSIS / 'script_member_manifest.csv'):
        lib = row['library']
        if lib not in libs:
            raw = (DATA / lib).read_bytes()
            libs[lib] = (raw, lbx.parse_lbx(raw))
        raw, arc = libs[lib]
        m = arc.find(row['member'])
        out[row['member'].rsplit('.', 1)[0]] = unlock(raw[m.offset:m.offset + m.size]).decode('latin1')
    return out


QUOTED_RE = re.compile(r'"([^"\r\n]*)"')


def quoted_refs(texts: dict[str, str]) -> dict[str, dict[str, list[int]]]:
    """script -> {name of another script: [line numbers]} for every quoted string that names a script of the manifest
    (a name list such as "A,B" counts per name). Catches what LOAD_RE cannot: names put in variables or tables first
    (e.g. RUNNING holds "TRG000".."TRG009" and loads them through a variable)."""
    out: dict[str, dict[str, list[int]]] = {}
    for s, text in texts.items():
        d: dict[str, list[int]] = defaultdict(list)
        for i, line in enumerate(text.split('\r\n'), 1):
            t = line.strip()
            if t.startswith(';'):
                continue
            for m in QUOTED_RE.finditer(t):
                for n in (x.strip().upper() for x in m.group(1).split(',')):
                    if n in texts and n != s:
                        d[n].append(i)
        out[s] = dict(d)
    return out


START = 'PARAINIT'


def load_depths(texts: dict[str, str], start: str = START) -> dict[str, int]:
    """script -> number of LOADs from the start script (static LOAD graph over ALL scripts, wired or not).
    This is how early the player can reach a script, so a gap in a script near the start blocks more than a gap in a late one."""
    graph: dict[str, set[str]] = {}
    quoted_refs_cache = quoted_refs(texts)
    for s, text in texts.items():
        out: set[str] = set()
        for line in text.split('\r\n'):
            t = line.strip()
            if t.startswith(';'):
                continue
            for m in LOAD_RE.finditer(t):
                out.update(n.strip().upper() for n in m.group(1).split(',') if n.strip())
        out.update(quoted_refs_cache.get(s, {}))        # names held in variables / tables
        graph[s] = out
    depth = {start: 0}
    queue = [start]
    for s in queue:
        for t in sorted(graph.get(s, ())):
            if t not in depth:
                depth[t] = depth[s] + 1
                queue.append(t)
    return depth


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


NOTE_RE = re.compile(r'bb_note_unimplemented|\bnote_once\s*\(')   # musya.c notes its gaps with note_once()
CASE_RE = re.compile(r'\b(?:case\s+([^:\s]+)\s*:|(default)\s*:)')
# A segment with no code (only break / return) is a deliberate no-op when its comment says so, otherwise it is a silent gap:
# the script goes on, but the effect the call asks for is missing (this is what hid the EFC 5, 6, 11..25 effects).
INTENT_RE = re.compile(r'need(s)? nothing|nothing (is drawn|here|to do|happens)|no-?op|not needed|no effect|no floppy|no EMS|'
                       r'driver set-?up|as the source|does nothing|ignored|no mouse', re.I)
GAP_RE = re.compile(r'not (yet )?(implemented|ported|done|supported)|stand-?in|TODO|unimplemented|not drawn|not shown|silent', re.I)


def segment_kind(seg: str) -> str:
    """'ok' | 'blocker' (reaches a note) | 'silent' (no code, or a comment that says it is not done)"""
    if NOTE_RE.search(seg):
        # a note on the rare path of a segment that does the work otherwise (`if (table == 0) ...; else note(...)`) is not a gap
        return 'ok' if re.search(r'\bif\s*\(|\belse\b', seg) and re.search(r'\b(gfx_|win_|set_|ramp|memcpy|\w+_\w+)\s*\(', re.sub(NOTE_RE, '', seg)) else 'blocker'
    comments = ' '.join(re.findall(r'/\*(.*?)\*/', seg, re.S) + re.findall(r'//([^\n]*)', seg))
    code = re.sub(r'/\*.*?\*/|//[^\n]*', '', seg, flags=re.S)
    code = re.sub(r'\b(break|return)\s*;|[{}\s;]', '', code)
    if code:
        return 'ok'                       # does something (a comment such as "demo mode is not ported" explains why it is simple)
    if GAP_RE.search(comments):
        return 'silent'                   # empty, and its own comment says the effect is not done
    return 'ok' if comments.strip() else 'weak'   # empty with a comment = documented no-op; empty without = suspect


def handler_cases() -> dict[str, dict]:
    """partial primitive -> {'ok': set, 'bad': set (blocker), 'silent': set, 'default': kind}, read from the handler's case
    segments. A primitive missing from the result has no usable case information: every call of it counts as a blocker."""
    src = '\n'.join(p.read_text(errors='replace') for p in sorted(ri.SRC.glob('*.c')))
    out: dict[str, dict] = {}
    for name, fn in re.findall(r'\{\s*"([A-Z0-9_]+)"\s*,\s*(p_\w+)\s*\}', src):
        body = ri.function_body(src, fn)
        labels = list(CASE_RE.finditer(body))
        has_note = bool(NOTE_RE.search(body))
        if not labels:
            continue            # no switch: nothing to read (an if-chain, or a note on a rare path); a partial one counts as not native, a full one as native
        kinds: dict = {}; default = None
        group: list = []
        for i, m in enumerate(labels):
            last = i + 1 == len(labels)
            end = labels[i + 1].start() if not last else len(body)
            seg = body[m.end():end]
            if last:
                seg = re.split(r'\n {0,4}\}', seg)[0]          # stop at the end of the switch
            if m.group(2):
                group.append(None)
            else:
                v = m.group(1)
                try:
                    group.append(int(v, 0))
                except ValueError:
                    group.append(v)
            if not re.sub(r'/\*.*?\*/|[\s;]', '', seg, flags=re.S) and not last:
                continue                                     # case 1: case 2: ... shares the next segment
            k = segment_kind(seg)
            for v in group:
                if v is None:
                    default = k
                else:
                    kinds[v] = k
            group = []
        if default is None:
            default = 'blocker' if has_note else 'weak'       # no default: values not listed fall through without a word
        out[name] = {'ok': {v for v, k in kinds.items() if k == 'ok'},
                     'bad': {v for v, k in kinds.items() if k == 'blocker'},
                     'silent': {v for v, k in kinds.items() if k == 'silent'},
                     'weak': {v for v, k in kinds.items() if k == 'weak'},
                     'default': default}
    return out


def calls_of(text: str, prims: set[str]) -> Counter:
    """(primitive, first integer argument or None) -> count"""
    t = re.sub(r'"[^"\r\n]*"', '""', text)
    t = re.sub(r';[^\r\n]*', '', t)
    c: Counter = Counter()
    for m in ri.TOKEN.finditer(t):
        if m.group(1) in prims:
            a = re.match(r'\s*\(\s*(-?\d+)\s*[,)]', t[m.end():])
            c[(m.group(1), int(a.group(1)) if a else None)] += 1
    return c


def gap_kind(p: str, arg, bound: dict, cases: dict):
    """None = native, 'blocker' = reaches bb_note_unimplemented (or the primitive is not bound / has no readable cases),
    'silent' = the call is accepted and does nothing although the original does something. A primitive marked full is only
    held to what its own comments and notes say (an explicit "not implemented"); a partial one also to every empty case."""
    full = bound.get(p) == 'full'
    g = cases.get(p)
    if g is None:
        return None if full else 'blocker'
    if arg is None:
        return None if full else 'blocker'
    if arg in g['bad']:
        return 'blocker'
    if arg in g['silent']:
        return 'silent'
    if arg in g['ok']:
        return None
    if arg in g['weak']:
        return None if full else 'silent'
    d = g['default']
    if d == 'weak':
        return None if full else 'silent'
    return None if d == 'ok' else d


def is_missing(p: str, arg, bound: dict, cases: dict) -> bool:
    return gap_kind(p, arg, bound, cases) is not None


def label_of(k) -> str:
    return f'{k[0]}({k[1]})' if k[1] is not None else f'{k[0]}(?)'


def bindings() -> dict[str, str]:
    """primitive -> 'file.c:line' of its handler (the table line `{ "NAME", p_NAME }` names the function)"""
    out: dict[str, str] = {}
    for f in sorted(ri.SRC.glob('*.c')):
        text = f.read_text(errors='replace')
        for name, fn in re.findall(r'\{\s*"([A-Z0-9_]+)"\s*,\s*(p_\w+)\s*\}', text):
            mm = re.search(r'^(?:static\s+)?\w[\w\s\*]*\b' + re.escape(fn) + r'\s*\(', text, re.M)
            if mm:
                out[name] = f'{f.name}:{text.count(chr(10), 0, mm.start()) + 1}'
    return out


def pc98_doc(path: Path | None) -> dict[tuple[str, int], str]:
    """(primitive, first argument) -> the one-line description of PMBASIC.DOC (optional: --pc98 DIR holding the PC-98 source)"""
    out: dict[tuple[str, int], str] = {}
    if not path:
        return out
    docs = list(Path(path).rglob('PMBASIC.DOC'))
    if not docs:
        return out
    for line in docs[0].read_bytes().decode('cp932', 'replace').splitlines():
        mm = re.match(r'\s*([A-Z][A-Z0-9_]+)\((\d+)[,)][^;]*;\s*(.+)$', line)
        if mm:
            out[(mm.group(1), int(mm.group(2)))] = mm.group(3).strip()
    return out


def work_items(m: dict, doc: dict) -> list[dict]:
    """One list of everything left to do, with a score. Items: a sub-call (blocker = the run notes it and goes on wrong or
    stops, silent = accepted and does nothing), an exit (a LOAD of a script that is not wired: the run stops there), an unwired
    script that is reachable through a variable / table, a load target missing from the data.
    Score = sum over the wired scripts that need it of 100 / (1 + LOAD depth): early scripts count most; x2 for a blocker; +20
    for every script this item alone would make fully native; +5 for every unreachable-by-LOAD script that needs it."""
    bound, cases, dep, ps = m['bound'], m['cases'], m['depths'], m['per_script']
    where = bindings()
    items: dict = {}
    for s, d in ps.items():
        for k, n in d['missing'].items():
            kind = gap_kind(k[0], k[1], bound, cases)
            it = items.setdefault(k, {'what': label_of(k), 'kind': kind, 'scripts': {}, 'calls': 0, 'unlocks': [], 'score': 0.0})
            it['scripts'][s] = dep.get(s); it['calls'] += n
            it['score'] += (100 / (1 + dep[s]) if s in dep else 5) * (2 if kind == 'blocker' else 1)
            if len(d['missing']) == 1:
                it['unlocks'].append(s); it['score'] += 20
    for k, it in items.items():
        reached = [d for d in it['scripts'].values() if d is not None]
        it['depth'] = min(reached) if reached else None
        it['where'] = where.get(k[0], 'not bound' if m['bound'].get(k[0]) is None else '?')
        it['hint'] = doc.get(k, '')
    out = list(items.values())
    real = [e for e in m['exits'] if m['targets'][e[3]]['known']]
    by_t: dict = defaultdict(list)
    for s, ln, lab, t in real:
        by_t[t].append(f'{s}:{ln}')
    for t, sites in by_t.items():
        d = m['depths'].get(t)
        out.append({'what': f'wire `{t}`', 'kind': 'exit', 'scripts': {x.split(':')[0]: m['depths'].get(x.split(':')[0]) for x in sites},
                    'calls': m['targets'][t]['calls'], 'unlocks': [], 'depth': d, 'where': ', '.join(sites[:3]), 'hint': '',
                    'score': 300 / (1 + (d if d is not None else 8)) * 2 + 10 * len(sites)})
    wired_set = set(m['wired'])
    for t in sorted(set(m['texts']) - wired_set):
        if t in by_t:
            continue
        d = m['depths'].get(t)
        if d is None:
            continue                                   # no way to reach it by LOAD: dead or developer script
        out.append({'what': f'wire `{t}` (named, not loaded by a literal LOAD)', 'kind': 'exit', 'scripts': {}, 'calls': 0,
                    'unlocks': [], 'depth': d, 'where': 'quoted name', 'hint': '', 'score': 200 / (1 + d)})
    for s, ln, lab, t in m['exits']:
        if not m['targets'][t]['known']:
            out.append({'what': f'`{t}` missing from the data', 'kind': 'data', 'scripts': {s: m['depths'].get(s)}, 'calls': 0,
                        'unlocks': [], 'depth': m['depths'].get(s), 'where': f'{s}:{ln}', 'hint': 'data question: not in LIBINDEX.DIR / any .LBX', 'score': 0.0})
    out += native_items(m)
    return sorted(out, key=lambda i: (-i['score'], i['what']))


DEV_RE = re.compile(r'INSTALL|TEST|TST|DEBUG|DBG|DUMP', re.I)


def native_items(m: dict) -> list[dict]:
    """Work that the script scan cannot see. The scan only asks "does a wired script call something unbound?"; it says nothing about
    PC-9801 assembly files that have no port at all, rows of port-map.csv that are partial, or approximations the C source admits.
    Those are listed here as work items so that "0 blockers" can never read as "done".
      asm     = source file with no row in port-map.csv (name mentioned in src/*.c = probably ported but not mapped: map it)
      partial = port-map.csv row marked partial; score also counts the wired-script calls of every primitive named in its note
      approx  = a comment in src/*.c that calls itself a stand-in / not done"""
    out: list[dict] = []
    allsrc = '\n'.join(p.read_text(errors='replace') for p in sorted(ri.SRC.glob('*.c')))
    rows = ri.read_csv(ri.PORT_MAP)
    pm = {r['name']: r for r in rows if r['kind'] == 'asm'}
    inv = {r['path']: int(r['lines']) for r in ri.read_csv(ANALYSIS / 'source_asm_inventory.csv')}
    use: Counter = Counter()                                  # primitive -> calls in wired scripts
    for s_ in m['wired']:
        for (p_, _a), n_ in calls_of(m['texts'].get(s_, ''), m['prims']).items():
            use[p_] += n_
    use_all: Counter = Counter()                              # primitive -> calls in every script the player can reach
    for s_ in m['depths']:
        for (p_, _a), n_ in calls_of(m['texts'].get(s_, ''), m['prims']).items():
            use_all[p_] += n_
    for path, lines in inv.items():
        stem = path.rsplit('/', 1)[1].rsplit('.', 1)[0]
        r = pm.get(path)
        cl = m.get('asmcls', {}).get(path)
        if r is None and cl:
            # classified by tools/asm_classify.py (needs --pc98): only handler / internal files are work; the rest is "no port needed"
            calls = sum(use_all[x] for x in cl['prims'])
            if cl['cls'] in ('handler', 'called-by-asm', 'unreferenced'):
                sc = {'handler': lines * 0.05 + 2 * min(calls, 50), 'called-by-asm': lines * 0.03 + min(calls, 50), 'unreferenced': lines * 0.01}[cl['cls']]
                out.append({'what': f'port `{path}`', 'kind': 'asm', 'scripts': {}, 'calls': calls, 'unlocks': [], 'depth': None,
                            'where': f'{lines} lines, {cl["cls"]}: {cl["why"]}', 'hint': 'no row in tools/port-map.csv', 'score': sc})
            else:
                out.append({'what': f'{path} ({cl["cls"]})', 'kind': 'noport', 'scripts': {}, 'calls': 0, 'unlocks': [], 'depth': None,
                            'where': f'{lines} lines', 'hint': cl['why'], 'score': 0.0})
            continue
        if r is None:
            ref = re.search(r'\b' + re.escape(stem) + r'\b', allsrc, re.I) is not None
            dev = bool(DEV_RE.search(stem))
            out.append({'what': f'port `{path}`', 'kind': 'asm', 'scripts': {}, 'calls': 0, 'unlocks': [], 'depth': None,
                        'where': f'{lines} lines' + (', named in src/*.c: map it?' if ref else '') + (', installer/test tool' if dev else ''),
                        'hint': 'no row in tools/port-map.csv', 'score': lines * 0.05 * (0.25 if dev else 1) * (0.5 if ref else 1)})
        elif r['status'] == 'partial':
            toks = {t for t in re.findall(r'\b[A-Z][A-Z0-9_]{2,}\b', r.get('note', '') + ' ' + stem) if t in m['prims']}
            calls = sum(use[t] for t in toks)
            out.append({'what': f'finish `{path}`', 'kind': 'partial', 'scripts': {}, 'calls': calls, 'unlocks': [], 'depth': None,
                        'where': f'{r.get("ported_in", "")}, {lines} lines', 'hint': r.get('note', '').replace('|', '/')[:160],
                        'score': lines * 0.025 + 2 * min(calls, 50)})
    for r in rows:
        if r['kind'] == 'prim' and r['status'] == 'partial':
            out.append({'what': f'finish prim `{r["name"]}`', 'kind': 'partial', 'scripts': {}, 'calls': use[r['name']], 'unlocks': [],
                        'depth': None, 'where': r.get('ported_in', ''), 'hint': r.get('note', '').replace('|', '/')[:160],
                        'score': 20 + 2 * min(use[r['name']], 50)})
    for f_, ln_, k_, t_ in source_notes():
        out.append({'what': f'{f_}:{ln_}', 'kind': 'approx', 'scripts': {}, 'calls': 0, 'unlocks': [], 'depth': None,
                    'where': f'{f_}:{ln_} ({k_})', 'hint': t_.replace('|', '/'), 'score': 30 if k_ == 'unfinished' else 15})
    return out


def verification(m: dict) -> tuple[list[str], dict]:
    """How much of "native" is read from the code and how much is taken on trust. Every call in every reachable script falls in one bucket:
      listed       the handler has a switch and the call's constant first argument has its own `case` (ok / blocker / silent is read from it)
      by default   the handler has a switch but the argument is not listed: the `default:` segment decides
      variable     the first argument is not a number, so no case can be matched: taken as native
      no switch    the handler has no `case` at all (if-chain, table, or one function): taken as native when marked full, else a gap
    Only `listed` is verified. A primitive that is mostly in the other buckets is "unverifiable": its handler should list what it
    supports (a `case N:` per function number, or a comment such as `/* functions: 1 2 3 */` next to a no-switch handler) before
    the tool can say it is done."""
    bound, cases = m['bound'], m['cases']
    st: dict = defaultdict(lambda: Counter())
    for s in m['reach_all']:
        for (p, a), n in calls_of(m['texts'][s], m['prims']).items():
            g = cases.get(p)
            b = 'no switch' if g is None else 'variable' if a is None else \
                'listed' if a in g['ok'] | g['bad'] | g['silent'] | g['weak'] else 'by default'
            st[p][b] += n
    tot = Counter()
    for c in st.values():
        tot.update(c)
    allc = sum(tot.values()) or 1
    L = ['## Verification: how much of "native" the tool actually read from the code', '',
         f'{allc:,} calls in the {len(m["reach_all"])} reachable scripts: **{tot["listed"] / allc:.1%} verified** (their `case` is in the handler), '
         f'{tot["by default"] / allc:.1%} decided by `default:`, {tot["variable"] / allc:.1%} with a variable first argument, '
         f'{tot["no switch"] / allc:.1%} in handlers with no switch. The last three are taken as native on trust, so a gap there is invisible. '
         'Primitives ranked by calls that are not verified:', '',
         '| Primitive | Status | Calls | Verified | By default | Variable arg | No switch | Reading |', '|---|---|---|---|---|---|---|---|']
    rows = []
    for p, c in st.items():
        unv = c['by default'] + c['variable'] + c['no switch']
        if unv:
            rows.append((unv, p, c))
    for unv, p, c in sorted(rows, key=lambda r: (-r[0], r[1]))[:25]:
        why = 'unverifiable: no switch, nothing declared (fine if the primitive has no function number)' if c['no switch'] and not c['listed'] else \
              'mostly variable arguments' if c['variable'] >= max(c['by default'], c['no switch']) else 'relies on default'
        L.append(f'| `{p}` | {bound.get(p) or "unbound"} | {sum(c.values())} | {c["listed"]} | {c["by default"]} | {c["variable"]} | {c["no switch"]} | {why} |')
    L.append('')
    return L, st


def worklist_section(items: list[dict], top: int) -> list[str]:
    nb = sum(1 for i in items if i['kind'] == 'blocker'); ns = sum(1 for i in items if i['kind'] == 'silent')
    ne = sum(1 for i in items if i['kind'] == 'exit'); nd = sum(1 for i in items if i['kind'] == 'data')
    na = sum(1 for i in items if i['kind'] == 'asm'); npt = sum(1 for i in items if i['kind'] == 'partial'); nx = sum(1 for i in items if i['kind'] == 'approx')
    L = ['## Do next: ranked work list', '',
         f'{len(items)} items: {nb} blocker sub-calls (reach `bb_note_unimplemented`), {ns} silent sub-calls (accepted, do nothing), '
         f'{ne} scripts to wire, {nd} missing from the data, {na} assembly files with no port, {npt} partial port-map rows, {nx} admitted approximations. '
         'THE SCRIPT SCAN ALONE NEVER MEANS DONE: it only sees unbound calls in wired scripts; the last three kinds are what it cannot see. Score = sum over the wired scripts that need it of 100 / (1 + LOAD depth '
         'from the start script), doubled for a blocker, +20 per script this item alone makes fully native. Kind: **blocker** stops or '
         'garbles the run, silent = visible effect missing but the run goes on, exit = the run stops with "Next script to port", '
         'data = nothing to port. "Unlocks" = scripts that become fully native when this item is done.', '',
         '| # | Score | Kind | Item | Depth | Scripts | Calls | Unlocks | Handler / sites | What the PC-98 doc says |', '|---|---|---|---|---|---|---|---|---|---|']
    for i, it in enumerate(items[:top], 1):
        L.append(f'| {i} | {it["score"]:.0f} | {it["kind"]} | `{it["what"]}` | {"-" if it["depth"] is None else it["depth"]} | '
                 f'{len(it["scripts"])} | {it["calls"]} | {", ".join(it["unlocks"][:4]) or "-"}{" +%d" % (len(it["unlocks"]) - 4) if len(it["unlocks"]) > 4 else ""} | '
                 f'{it["where"]} | {it["hint"] or "-"} |')
    if len(items) > top:
        L.append(f'| ... | | | {len(items) - top} more items below the cut (`--top N`) | | | | | | |')
    qw = [i for i in items if i['unlocks'] and i['kind'] in ('blocker', 'silent')]
    qw.sort(key=lambda i: (-len(i['unlocks']), i['calls'], i['what']))
    if qw:
        L += ['', '**Quick wins** (one item makes whole scripts fully native): ' + '; '.join(
            f'`{i["what"]}` -> {", ".join(i["unlocks"][:5])}' for i in qw[:8]), '']
    # by primitive: where the sub-calls cluster
    byp: dict = defaultdict(lambda: [0, 0, 0.0])
    for i in items:
        if i['kind'] in ('blocker', 'silent'):
            pn = i['what'].split('(')[0]
            byp[pn][0] += 1; byp[pn][1] += i['calls']; byp[pn][2] += i['score']
    if byp:
        L += ['**By primitive** (sub-calls open / calls / total score): ' + ', '.join(
            f'`{pn}` {v[0]} / {v[1]} / {v[2]:.0f}' for pn, v in sorted(byp.items(), key=lambda kv: -kv[1][2])[:12]), '']
    return L


APPROX_RE = re.compile(r'stand-?in|deviation|not confirmed|not (yet )?(ported|implemented|done)|approximat|TODO|FIXME|guess|placeholder|not exact|unconfirmed', re.I)


def source_notes() -> list[tuple[str, int, str, str]]:
    """(file, line, kind, comment text): places where the C source itself says it is approximate or unfinished.
    Not reachable through the script scan: these are drawing, timing and layout details inside handlers that are 'native'."""
    out = []
    for f in sorted(ri.SRC.glob('*.c')):
        for i, line in enumerate(f.read_text(errors='replace').split('\n'), 1):
            mm = re.search(r'/\*(.*?)(\*/|$)|//(.*)$', line)
            txt = (mm.group(1) or mm.group(3) or '').strip() if mm else ''
            if txt and APPROX_RE.search(txt) and 'bb_note_unimplemented' not in line:
                k = APPROX_RE.search(txt).group(0).lower()
                kind = 'deviation' if k.startswith(('stand', 'deviation', 'approx', 'guess', 'placeholder', 'not exact')) else \
                       'unconfirmed' if k in ('not confirmed', 'unconfirmed') else 'unfinished'
                out.append((f.name, i, kind, txt[:140]))
    return out


_ID_RE = re.compile(r'[A-Za-z_][A-Za-z0-9_$]*')


def _defs_of(text: str) -> tuple[set, list]:
    """names defined by '.NAME' statements (several may share a line: '.PXX.PYY') and the (line, names) of multi-definition lines"""
    d: set = set(); multi: list = []
    for i, l in enumerate(text.replace('\r', '').split('\n'), 1):
        if l.startswith('.'):
            names = [x.upper() for x in re.findall(r'\.([A-Za-z_][A-Za-z0-9_$]*)', l.split(';')[0])]
            d |= set(names)
            if len(names) > 1:
                multi.append((i, names))
    return d, multi


def variable_blockers(texts: dict, wired: list) -> dict:
    """Variables the interpreter needs that nothing defines (a '.PXX.PYY' line defines both: that is what the old scan missed,
    because it only looked at calls). Names used in IF conditions and assignments of a wired script, minus builtins,
    definitions of the script itself and of the scripts it is loaded together with (LOAD("A,B"))."""
    builtin = {n for n, _, _ in load_builtins_exe(DATA / 'PM2.EXE')}
    groups: dict = {}
    for s in texts.values():
        for m in LOAD_RE.finditer(s):
            parts = [x.strip().upper() for x in m.group(1).split(',')]
            for k, part in enumerate(parts[1:], 1):
                groups.setdefault(part, set()).update(parts[:k])
    out: dict = defaultdict(list); multi: dict = {}
    for n in wired:
        if n not in texts:
            continue
        D, mu = _defs_of(texts[n])
        if mu:
            multi[n] = mu
        for g in groups.get(n, ()):
            if g in texts:
                D |= _defs_of(texts[g])[0]
        for i, l in enumerate(texts[n].replace('\r', '').split('\n'), 1):
            st = re.sub(r'"[^"]*"|\'[^\']*\'', '', l.split(';')[0]).strip()
            if not st or st[0] in '.*@':
                continue
            segs = []
            m = re.match(r'IF\s*\((.*)\)', st)
            if m: segs.append(m.group(1))
            m = re.match(r'([A-Za-z_]\w*)\s*(\[[^\]]*\])?\s*(=|\+=|-=|\*=|/=|\+\+|--)(.*)', st)
            if m: segs += [m.group(1) + ' ' + (m.group(2) or ''), m.group(4)]
            for sg in segs:
                for x in _ID_RE.findall(sg):
                    x = x.upper()
                    if len(x) < 3 or x in builtin or x in D or x == 'IF':
                        continue
                    out[(x, n)].append(i)
    return {'undefined': out, 'multi': multi}


def measure(pc98: Path | None = None) -> dict:
    prims = {n for n, kind, _ in load_builtins_exe(DATA / 'PM2.EXE') if kind == 'CODE'}
    wired = ri.wired_scripts()
    bound = ri.bound_primitives()
    cases = handler_cases()
    texts = script_texts()
    exits = find_exits(texts, wired)
    targets: dict[str, dict] = {}
    for _, _, _, t in exits:
        if t in targets:
            continue
        if t not in texts:
            targets[t] = {'calls': 0, 'missing': Counter(), 'known': False}
            continue
        c = calls_of(texts[t], prims)
        targets[t] = {'calls': sum(c.values()), 'known': True,
                      'missing': Counter({k: n for k, n in c.items() if is_missing(k[0], k[1], bound, cases)})}
    per_script: dict[str, dict] = {}
    for s in wired:
        if s not in texts:
            continue
        c = calls_of(texts[s], prims)
        per_script[s] = {'calls': sum(c.values()),
                         'missing': Counter({k: n for k, n in c.items() if is_missing(k[0], k[1], bound, cases)})}
    depths = load_depths(texts)
    refs = quoted_refs(texts)
    # every script the player can reach, wired or not: the game-level view (see "Game coverage" in the report)
    reach_all: dict[str, dict] = {}
    for s in depths:
        if s in texts:
            c = calls_of(texts[s], prims)
            reach_all[s] = {'calls': sum(c.values()),
                            'missing': Counter({k: n for k, n in c.items() if is_missing(k[0], k[1], bound, cases)})}
    import asm_classify
    pc = pc98 or (Path(os.environ['PM2_PC98_SRC']) if os.environ.get('PM2_PC98_SRC') else None)
    asmcls = asm_classify.classify(pc, [r['path'] for r in ri.read_csv(ANALYSIS / 'source_asm_inventory.csv')]) if pc else {}
    return {'reach_all': reach_all, 'asmcls': asmcls, 'refs': refs, 'texts': texts, 'prims': prims, 'depths': depths, 'wired': wired, 'exits': exits, 'targets': targets, 'bound': bound,
            'per_script': per_script, 'cases': cases, 'vars': variable_blockers(texts, wired)}


def report(m: dict, top: int = 30, doc: dict | None = None) -> str:
    bound = m['bound']
    real = [e for e in m['exits'] if m['targets'][e[3]]['known']]
    phantom = [e for e in m['exits'] if not m['targets'][e[3]]['known']]
    ps = m['per_script']
    L = ['# Load exits', '',
         'Generated by `python tools/load_exits.py`; do not edit by hand. Every place a wired script `LOAD`s a script that is '
         'not wired yet (the port stops there with "Next script to port: X", `src/main.c`), and what is still not native in '
         'the wired scripts. See the tool for how sub-calls are counted.', '']

    ind = ri.measure()
    nun = sum(1 for r in ri.read_csv(ANALYSIS / 'source_asm_inventory.csv') if r['path'] not in {x['name'] for x in ri.read_csv(ri.PORT_MAP) if x['kind'] == 'asm'})
    L += ['## Completeness: read this before "0 blockers"', '',
          f'Script calls native: {ind["script_pct"]:.1f}%. Native source ported: **{ind["native_pct"]:.1f}%** of {ind["nl"]:,} lines '
          f'({nun} of {ind["nfiles"]} assembly files have no port row at all). Zero script blockers means only that the wired scripts '
          'do not hit an unbound call; it does NOT mean the port is complete. Calls with a variable first argument and primitives marked '
          'full are taken as native without being checked.', '']
    ra = m['reach_all']; nat = [s for s, d in ra.items() if not d['missing']]
    wset = set(m['wired']); bad = {s: d for s, d in ra.items() if d['missing']}
    feat: dict = defaultdict(lambda: {'scripts': set(), 'calls': 0, 'first': 10**6})
    for s, d in bad.items():
        for k, n in d['missing'].items():
            f = feat[k[0]]; f['scripts'].add(s); f['calls'] += n; f['first'] = min(f['first'], m['depths'][s])
    L += ['## Game coverage: every script the player can reach, wired or not', '',
          f'{len(m["texts"])} scripts in the data; {len(ra)} are reachable from `{START}` through LOADs / quoted names; {len(wset & set(ra))} of those are wired. '
          f'**{len(nat)} of {len(ra)} reachable scripts are fully native** (every call bound and handled); {len(bad)} still contain a call that is a '
          f'blocker or silent. {len(set(m["texts"]) - set(ra))} scripts cannot be reached at all (test / developer / dead, or reached some way the tool cannot see). '
          'This is the number that says how much of the game runs, as opposed to the assembly line count.', '']
    if feat:
        L += ['| Primitive with a gap | Reachable scripts it blocks | Calls | Earliest depth |', '|---|---|---|---|']
        for p_, f in sorted(feat.items(), key=lambda kv: (-len(kv[1]['scripts']), -kv[1]['calls'], kv[0]))[:20]:
            L.append(f'| `{p_}` | {len(f["scripts"])} | {f["calls"]} | {f["first"]} |')
        L.append('')
    L += verification(m)[0]
    items_ = work_items(m, doc or {})
    L += worklist_section([i for i in items_ if i['kind'] != 'noport'], top)
    npz = [i for i in items_ if i['kind'] == 'noport']
    if npz:
        byc: dict = defaultdict(list)
        for i in npz:
            byc[i['what'].rsplit('(', 1)[1].rstrip(')')].append(i)
        L += ['## Assembly files with no port row that need no port (classified by `tools/asm_classify.py`)', '',
              f'{len(npz)} files, {sum(int(i["where"].split()[0]) for i in npz):,} lines: ' + ', '.join(f'{k} {len(v)}' for k, v in sorted(byc.items())) +
              '. Heuristic: check the list, and correct a wrong class in `tools/asm_overrides.csv`. Add a port-map row with status `skip` '
              'once you agree, so the count stays honest.', '', '| File | Class | Lines | Why |', '|---|---|---|---|']
        for i in sorted(npz, key=lambda i: i['what']):
            w, c = i['what'].rsplit(' (', 1)
            L.append(f'| `{w}` | {c.rstrip(")")} | {i["where"].split()[0]} | {i["hint"]} |')
        L.append('')
    notes = source_notes()
    L += [f'## Admitted approximations in the source ({len(notes)} comments)', '',
          'Comments in `src/*.c` that call themselves a stand-in, deviation, unconfirmed or not done. They sit inside handlers the script '
          'scan counts as native, so nothing above sees them. Fix list for fidelity once the blockers are gone; "unfinished" first.', '',
          '| Kind | Where | Comment |', '|---|---|---|']
    for f_, ln_, k_, t_ in sorted(notes, key=lambda x: ({'unfinished': 0, 'deviation': 1, 'unconfirmed': 2}[x[2]], x[0], x[1]))[:40]:
        L.append(f'| {k_} | {f_}:{ln_} | {t_.replace("|", "/")} |')
    if len(notes) > 40:
        L.append(f'| | | {len(notes) - 40} more (grep the pattern in the tool) |')
    L.append('')
    pmf = ROOT / 'tools' / 'port-map.csv'
    pm = [r for r in ri.read_csv(pmf) if r.get('status') == 'partial'] if pmf.exists() else []
    if pm:
        L += ['### Rows of `tools/port-map.csv` still marked partial', '', '| Kind | Name | Ported in | What is missing (the row says) |', '|---|---|---|---|']
        for r in pm:
            L.append(f'| {r.get("kind", "")} | `{r.get("name", "")}` | {r.get("ported_in", "")} | {r.get("note", "").replace("|", "/")[:220]} |')
        L.append('')

    # 0. urgent: gaps ranked by how early the player reaches them (LOAD depth from the start script)
    dep = m['depths']
    reach = {s: d for s, d in ps.items() if s in dep and d['missing']}
    ug: dict = defaultdict(lambda: {'depth': 10**6, 'scripts': {}, 'calls': 0})
    for s, d in reach.items():
        for k, n in d['missing'].items():
            u = ug[k]
            u['depth'] = min(u['depth'], dep[s]); u['scripts'][s] = dep[s]; u['calls'] += n
    def urgency(kv):
        k, u = kv
        early = sum(1 for dd in u['scripts'].values() if dd <= u['depth'] + 2)
        return (u['depth'], -early, -len(u['scripts']), label_of(k))
    L += [f'## Most urgent blockers: by how early the player reaches them (LOAD depth from `{START}`)', '',
          f'{len(dep)} scripts are reachable from `{START}` through LOADs; {len(reach)} of them are wired and still have a gap. '
          'Depth 0 is the start script. The first unnative call on the path stops or garbles the run, so sort order is: '
          'earliest depth first, then how many scripts at or near that depth need it, then total scripts. '
          'Raw call counts are in the next table and no longer set the order.', '',
          '| # | Sub-call | First reached at depth | Nearest script | Scripts (all) | Scripts within 2 of first |', '|---|---|---|---|---|---|']
    for i, (k, u) in enumerate(sorted(ug.items(), key=urgency)[:25], 1):
        first = sorted(u['scripts'].items(), key=lambda x: (x[1], x[0]))
        near = ', '.join(f'{s}@{d}' for s, d in first[:3])
        within = sum(1 for dd in u['scripts'].values() if dd <= u['depth'] + 2)
        L.append(f'| {i} | `{label_of(k)}` | {u["depth"]} | {near} | {len(u["scripts"])} | {within} |')
    L.append('')
    # per script on the early path
    early_rows = sorted(((dep[s], s, d) for s, d in reach.items()), key=lambda x: (x[0], -sum(x[2]['missing'].values()), x[1]))[:15]
    L += ['Earliest wired scripts with gaps: ' + '; '.join(
        f'{s}@{dp} ({", ".join(f"`{label_of(k)}` {n}" for k, n in d["missing"].most_common(4))})' for dp, s, d in early_rows), '']

    # 0b. every manifest script that is not wired, however it is reached
    texts_all, refs, dep0 = m['texts'], m['refs'], m['depths']
    wired_set = set(m['wired'])
    unw = sorted(set(texts_all) - wired_set)
    load_sites: dict[str, list] = defaultdict(list)
    for s_, ln_, lab_, t_ in m['exits']:
        load_sites[t_].append(f'{s_}:{ln_}')
    ref_sites: dict[str, list] = defaultdict(list)
    for s_, d_ in refs.items():
        for n_, lines_ in d_.items():
            if n_ in unw and s_ in wired_set and f'{s_}:{lines_[0]}' not in load_sites[n_]:
                ref_sites[n_].append(f'{s_}:{lines_[0]}')
    fam: dict[str, list] = defaultdict(list)
    for u_ in unw:
        fam[re.match(r'[A-Z]+', u_).group(0) if re.match(r'[A-Z]+', u_) else u_].append(u_)
    L += [f'## Unwired scripts: {len(unw)} of {len(texts_all)} in the manifest are not wired', '',
          'Listed whether or not a wired script LOADs them by a literal name: a script that is only reached through a variable or a '
          'table (the quoted name just sits in a string) never shows up as an exit, so it is named here with where its name appears. '
          '"LOAD" = a literal LOAD("NAME") site, "named" = the name appears in a quoted string of a wired script, "no reference" = '
          'no script mentions it (test or dead script, or reached by a mechanism the tool cannot see).', '',
          '| Family | Unwired | Of family in manifest | Reached how | Not native calls (all) |', '|---|---|---|---|---|']
    prims_ = m['prims']
    for f_, names in sorted(fam.items(), key=lambda kv: (-len(kv[1]), kv[0])):
        tot = sum(1 for k_ in texts_all if re.match(r'[A-Z]+', k_) and re.match(r'[A-Z]+', k_).group(0) == f_)
        how = Counter()
        for n_ in names:
            how['LOAD' if load_sites[n_] else 'named' if ref_sites[n_] else 'no reference'] += 1
        miss_ = Counter()
        for n_ in names:
            c_ = calls_of(texts_all[n_], prims_)
            for k_, v_ in c_.items():
                if is_missing(k_[0], k_[1], bound, m['cases']):
                    miss_[k_] += v_
        mc = ', '.join(f'`{label_of(k_)}` {v_}' for k_, v_ in miss_.most_common(6)) or 'none'
        L.append(f'| {f_} | {len(names)} ({names[0]}..{names[-1]}) | {tot} | ' + ', '.join(f'{v_} {k_}' for k_, v_ in how.items()) + f' | {mc} |')
    L += ['', '| Script | Reached by | Depth from start | Calls | Not native |', '|---|---|---|---|---|']
    for u_ in unw:
        by = ', '.join((load_sites[u_] + ref_sites[u_])[:3]) or 'no reference'
        c_ = calls_of(texts_all[u_], prims_)
        mm = Counter({k_: v_ for k_, v_ in c_.items() if is_missing(k_[0], k_[1], bound, m['cases'])})
        L.append(f'| `{u_}` | {by} | {dep0.get(u_, "-")} | {sum(c_.values())} | ' + (', '.join(f'`{label_of(k_)}` {v_}' for k_, v_ in mm.most_common(5)) or 'none') + ' |')
    L.append('')

    # 1. gaps by sub-call over the wired scripts: the main blockers
    gaps: dict = defaultdict(Counter)
    for s, d in ps.items():
        for k, n in d['missing'].items():
            gaps[k][s] += n
    total_missing = sum(sum(c.values()) for c in gaps.values())
    # 1b. interpreter / variable blockers (not calls)
    vb = m['vars']; und = vb['undefined']
    L += ['## Variable blockers: names a wired script uses that no definition covers', '',
          'The call scan above cannot see these: a script that reads or sets a variable nobody defined stops with "undefined symbol" / "bad definition" '
          'in `src/bb.c`. Names in IF conditions and assignments, minus PM2.EXE builtins and the `.NAME` definitions of the script and of the scripts '
          'loaded with it (`LOAD("A,B")`). Heuristic: names that are really calls or labels may show up; check each before porting.', '']
    if und:
        L += ['| Name | Script | Lines |', '|---|---|---|']
        for (x, n), ls in sorted(und.items(), key=lambda kv: (-len(kv[1]), kv[0])):
            L.append(f'| `{x}` | {n} | {", ".join(map(str, ls[:6]))} |')
    else:
        L.append('None.')
    mu = vb['multi']
    L += ['', f'Lines that define several variables at once (`.PXX.PYY`): {sum(len(v) for v in mu.values())} lines in {len(mu)} wired scripts. '
          'The interpreter must apply every definition of such a line, not only the first (fixed in `src/bb.c` 2026-11-27: the "already defined" '
          'flag was per line, so `PYY` of `.PXX.PYY` was never created). Scripts: ' + ', '.join(sorted(mu)) + '.', '']
    total_calls = sum(d['calls'] for d in ps.values())
    L += ['## Calls not native yet, by sub-call (wired scripts, by raw count)', '',
          f'{total_missing} of {total_calls} calls in the {len(ps)} wired scripts reach `bb_note_unimplemented` '
          '(or a primitive that is not bound). A partial primitive counts only in the cases its handler does not cover.', '',
          '| Sub-call | Calls | Scripts | Where (script count) |', '|---|---|---|---|']
    for k, c in sorted(gaps.items(), key=lambda kv: (-sum(kv[1].values()), label_of(kv[0]))):
        where = ', '.join(f'{s} {n}' for s, n in c.most_common(6)) + (f', +{len(c) - 6} more' if len(c) > 6 else '')
        L.append(f'| `{label_of(k)}` | {sum(c.values())} | {len(c)} | {where} |')
    L.append('')
    byprim: Counter = Counter()
    for k, c in gaps.items():
        byprim[k[0]] += sum(c.values())
    L += ['Per primitive: ' + ', '.join(f'`{p}` {n}' for p, n in byprim.most_common()) if byprim
          else 'Nothing left.', '']

    # 2. wired scripts by remaining gaps
    rows = [(s, d) for s, d in ps.items() if d['missing']]
    rows.sort(key=lambda sd: (-sum(sd[1]['missing'].values()), sd[0]))
    L += ['## Wired scripts by remaining gaps', '',
          f'{len(rows)} of {len(ps)} wired scripts still have a call that is not native; {len(ps) - len(rows)} are fully native.', '',
          '| Script | Calls | Not native | Gaps |', '|---|---|---|---|']
    for s, d in rows[:30]:
        L.append(f'| {s} | {d["calls"]} | {sum(d["missing"].values())} | '
                 + ', '.join(f'`{label_of(k)}` {n}' for k, n in d['missing'].most_common(8)) + ' |')
    if len(rows) > 30:
        L.append(f'| ... | | | {len(rows) - 30} more scripts with fewer gaps |')
    close = sorted(((s, d) for s, d in rows), key=lambda sd: (sum(sd[1]['missing'].values()), sd[0]))
    close = [(s, d) for s, d in close if len(d['missing']) == 1 and sum(d['missing'].values()) <= 3]
    if close:
        L += ['', 'Closest to fully native (one sub-call, at most 3 calls): ' +
              ', '.join(f'{s} (`{label_of(next(iter(d["missing"])))}` {sum(d["missing"].values())})' for s, d in close[:40]), '']

    # 3. real exits
    by_target: dict[str, list] = defaultdict(list)
    for s, ln, lab, t in real:
        by_target[t].append((s, ln, lab))
    order = sorted(by_target, key=lambda t: (-len(by_target[t]), t))
    L += ['', '## Load exits: targets in the data, not wired (most load sites first)', '']
    if order:
        L += ['| Target | Load sites | Calls | Not native | Missing calls |', '|---|---|---|---|---|']
        for t in order:
            d = m['targets'][t]; miss = d['missing']
            cell = ', '.join(f'`{label_of(k)}` {n}' for k, n in miss.most_common()) or 'none'
            L.append(f'| `{t}` | {len(by_target[t])} | {d["calls"]} | {sum(miss.values())} | {cell} |')
    else:
        L.append('None by literal LOAD("NAME") sites; see "Unwired scripts" above for scripts reached only through variables or tables.')

    # 4. data questions
    L += ['', '## Load targets that are not in the data (a data question, nothing to port)', '']
    if phantom:
        L += ['| Wired script | Line | Label | Target |', '|---|---|---|---|']
        for s, ln, lab, t in phantom:
            L.append(f'| {s} | {ln} | `*{lab}` | `{t}` |')
    else:
        L.append('None.')
    L += ['', '## Exit sites (all)', '', '| Wired script | Line | Label | Target |', '|---|---|---|---|']
    for s, ln, lab, t in m['exits']:
        L.append(f'| {s} | {ln} | `*{lab}` | `{t}` |')
    L += ['', f'Wired: {", ".join(m["wired"])}']
    return '\n'.join(L) + '\n'


def main() -> int:
    import argparse
    ap = argparse.ArgumentParser(description='Rank what is left to port (writes docs/load-exits.md unless --no-write).')
    ap.add_argument('--top', type=int, default=30, help='rows in the "Do next" table (default 30)')
    ap.add_argument('--pc98', type=Path, help='folder holding the PC-98 source: its PMBASIC.DOC supplies a one-line description per call')
    ap.add_argument('--no-write', action='store_true', help='print only, do not rewrite docs/load-exits.md')
    ap.add_argument('--summary', action='store_true', help='print only the "Do next" table')
    a = ap.parse_args()
    m = measure(a.pc98)
    text = report(m, a.top, pc98_doc(a.pc98))
    if not a.no_write:
        REPORT.write_text(text, encoding='utf-8', newline='\n')
    if a.summary:
        i = text.index('## Do next'); j = text.index('\n## ', i + 5)
        text = text[i:j]
    print(text)
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
