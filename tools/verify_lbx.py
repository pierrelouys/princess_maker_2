#!/usr/bin/env python3
"""Validate all supplied PM2 DOS libraries and emit member inventory with hashes."""
from __future__ import annotations
import argparse, csv, hashlib, json
from collections import Counter
from pathlib import Path
from lbx import read_lbx, extract_member_bytes, LbxFormatError

def sha256(data: bytes) -> str: return hashlib.sha256(data).hexdigest()

def main() -> int:
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--english-root',required=True,type=Path)
    p.add_argument('--outdir',required=True,type=Path)
    a=p.parse_args(); root=a.english_root.resolve(); out=a.outdir.resolve(); out.mkdir(parents=True,exist_ok=True)
    libs=sorted(root.rglob('*.LBX')); rows=[]; summaries=[]; errors=[]
    for path in libs:
        try:
            data,archive=read_lbx(path)
            sizes=[]
            for m in archive.members:
                payload=extract_member_bytes(data,archive,m.name)
                sizes.append(m.size)
                rows.append({'library':path.name,'member':m.name,'offset':m.offset,'size':m.size,'sha256':sha256(payload)})
            summaries.append({'library':path.name,'library_bytes':len(data),'members':len(archive.members),'payload_end':archive.payload_end,
                              'directory_bytes':len(archive.members)*20,'payload_member_size_sum':sum(sizes),
                              'library_sha256':sha256(data),'validation':'PASS'})
        except (OSError,LbxFormatError,KeyError) as exc:
            errors.append({'library':path.name,'error':str(exc)})
            summaries.append({'library':path.name,'library_bytes':path.stat().st_size,'validation':'FAIL','error':str(exc)})
    rows.sort(key=lambda r:(r['library'],r['offset']))
    with (out/'lbx_members.csv').open('w',newline='',encoding='utf-8') as f:
        w=csv.DictWriter(f,fieldnames=['library','member','offset','size','sha256']);w.writeheader();w.writerows(rows)
    with (out/'lbx_validation_by_library.csv').open('w',newline='',encoding='utf-8') as f:
        fields=list(dict.fromkeys(k for r in summaries for k in r));w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(summaries)
    summary={'libraries_found':len(libs),'libraries_validated':len(libs)-len(errors),'member_count':len(rows),
             'extension_counts':dict(sorted(Counter(Path(r['member']).suffix.upper() for r in rows).items())),
             'member_bytes_total':sum(r['size'] for r in rows),'errors':errors,
             'format_rule':'last 6 bytes: uint16le member_count, uint32le payload_end; preceding member_count*20 bytes are (name[12], offset u32le, length u32le). Payload segments are contiguous in directory order and end at payload_end.'}
    (out/'lbx_validation.json').write_text(json.dumps({'summary':summary,'libraries':summaries},indent=2)+'\n',encoding='utf-8')
    print(json.dumps(summary,indent=2))
    return 0 if not errors and len(libs)==57 else 1
if __name__=='__main__': raise SystemExit(main())
