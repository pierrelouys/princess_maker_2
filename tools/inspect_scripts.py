#!/usr/bin/env python3
"""Verify and inventory wrapped English script members without exporting dialogue."""
from __future__ import annotations
import argparse, csv, hashlib, re
from collections import Counter
from pathlib import Path
from lbx import read_lbx, extract_member_bytes
from unwrap_script import unwrap_script

OPCODE_RE = re.compile(rb'\b([A-Z][A-Z0-9_]{1,31})\s*\(')

def sha(b: bytes) -> str: return hashlib.sha256(b).hexdigest()

def main() -> int:
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--english-root',required=True,type=Path)
    p.add_argument('--outdir',required=True,type=Path)
    a=p.parse_args(); root=a.english_root.resolve(); out=a.outdir.resolve(); out.mkdir(parents=True,exist_ok=True)
    rows=[]; opcodes=Counter(); errors=[]
    for lib in sorted(root.rglob('*.LBX')):
        data,archive=read_lbx(lib)
        for m in archive.members:
            if not m.name.upper().endswith('.TXT'): continue
            packed=extract_member_bytes(data,archive,m.name)
            try:
                decoded=unwrap_script(packed)
            except ValueError as e:
                errors.append({'library':lib.name,'member':m.name,'error':str(e)})
                continue
            counts=Counter(x.decode('ascii') for x in OPCODE_RE.findall(decoded))
            opcodes.update(counts)
            rows.append({'library':lib.name,'member':m.name,'packed_bytes':len(packed),'packed_sha256':sha(packed),
                         'decoded_bytes':len(decoded),'decoded_sha256':sha(decoded),'signature':'0401','decode':'PASS',
                         'opcode_kinds':len(counts),'opcode_calls':sum(counts.values()),
                         'contains_english_ascii':any(65 <= c <= 122 for c in decoded) if decoded else False})
    rows.sort(key=lambda r:(r['library'],r['member']))
    with (out/'script_member_manifest.csv').open('w',newline='',encoding='utf-8') as f:
        w=csv.DictWriter(f,fieldnames=['library','member','packed_bytes','packed_sha256','decoded_bytes','decoded_sha256','signature','decode','opcode_kinds','opcode_calls','contains_english_ascii']);w.writeheader();w.writerows(rows)
    with (out/'script_opcode_counts.csv').open('w',newline='',encoding='utf-8') as f:
        w=csv.writer(f);w.writerow(['opcode','occurrences']);w.writerows(sorted(opcodes.items(),key=lambda x:(-x[1],x[0])))
    summary={'script_members_found':len(rows)+len(errors),'scripts_decoded':len(rows),'decode_errors':errors,
             'decoded_script_bytes_total':sum(r['decoded_bytes'] for r in rows),'unique_opcodes':len(opcodes),
             'opcode_calls_total':sum(opcodes.values()),
             'note':'Dialogue/text content is not exported by this tool; only member identities, sizes, hashes and command identifiers are recorded.'}
    import json
    (out/'script_decode_validation.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8')
    print(json.dumps(summary,indent=2))
    return 0 if not errors and len(rows)==260 else 1
if __name__=='__main__': raise SystemExit(main())
