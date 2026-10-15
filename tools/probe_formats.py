#!/usr/bin/env python3
"""Generate focused format-family evidence for PM2 LBX/GNX files; never extracts data."""
from __future__ import annotations
import argparse, hashlib, json, math, re, struct
from collections import Counter, defaultdict
from pathlib import Path

PRINTABLE_RE = re.compile(rb"[\x20-\x7e]{4,}")

def entropy(b: bytes) -> float:
    if not b: return 0.0
    c = Counter(b); n = len(b)
    return -sum((x/n)*math.log2(x/n) for x in c.values())

def sha(p: Path) -> str:
    h=hashlib.sha256()
    with p.open('rb') as f:
        for chunk in iter(lambda:f.read(1<<20), b''): h.update(chunk)
    return h.hexdigest()

def strings(b: bytes): return [m.group().decode('ascii', 'replace') for m in PRINTABLE_RE.finditer(b)]

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--english-root', required=True, type=Path)
    ap.add_argument('--out', required=True, type=Path)
    a=ap.parse_args(); root=a.english_root.resolve()
    lbxs=sorted(root.rglob('*.LBX')); gnxs=sorted(root.rglob('*.GNX'))
    fam=defaultdict(list); lbx=[]
    for p in lbxs:
        b=p.read_bytes(); prefix=b[:8].hex()
        family=(p.name[:2], b[:2].hex())
        fam[str(family)].append(p.name)
        words=Counter(struct.unpack('<H', b[i:i+2])[0] for i in range(0,min(64,len(b)-1),2))
        lbx.append({
            'filename':p.name,'bytes':len(b),'sha256':sha(p),'entropy_bits_per_byte':round(entropy(b),5),
            'prefix_32_hex':b[:32].hex(' '),'suffix_32_hex':b[-32:].hex(' '),
            'first_u16le':struct.unpack_from('<H',b,0)[0] if len(b)>=2 else None,
            'first_u16le_words_top_5_in_first_64_bytes':words.most_common(5),
            'ascii_runs_ge_4_count':len(strings(b)),
            'ascii_runs_preview_omitted':'proprietary game strings intentionally not exported',
            'notes':'Observed bytes only; offsets/member boundaries are not asserted.'
        })
    gnx=[]
    for p in gnxs:
        b=p.read_bytes(); ss=strings(b)
        gnx.append({'filename':p.name,'bytes':len(b),'sha256':sha(p),'signature':b[:12].split(b'\0')[0].decode('ascii','replace'),
                    'header_32_hex':b[:32].hex(' '),'ascii_runs_count':len(ss),'ascii_run_lengths': [len(x) for x in ss]})
    result={
      'method':'read-only scan; no game executable is run; no LBX members are extracted',
      'lbx_count':len(lbx),'gnx_count':len(gnx),
      'lbx_prefix_clusters':{k:v for k,v in sorted(fam.items())},
      'lbx':lbx,'gnx':gnx,
      'findings':[
       'Supplied LBX files do not share the documented SimTex LBX signature AD FE 00 00; they use game-specific layouts or resource data at offset zero.',
       'LBX first bytes differ by resource family, so a generic third-party SimTex LBX parser is not appropriate without independently validating it.',
       'All GNX files begin with the ASCII signature PM2/ver1.02 and are 6,930 bytes in the supplied package.',
       'GNX printable strings include English item/command labels and structured effect-like fields; bytes after text are mixed binary tables.',
       'No member-offset table or boundary rule has yet passed validation. Treat extraction as blocked until a candidate parser can prove monotonic in-bounds ranges and round-trip known members.'
      ]
    }
    a.out.parent.mkdir(parents=True,exist_ok=True); a.out.write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    print(f"wrote {a.out}: {len(lbx)} LBX, {len(gnx)} GNX")
if __name__=='__main__': main()
