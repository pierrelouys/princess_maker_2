#!/usr/bin/env python3
"""List or extract a member from a Princess Maker 2 DOS .LBX library."""
from __future__ import annotations
import argparse
from pathlib import Path
from lbx import LbxFormatError, read_lbx, extract_member_bytes


def main() -> int:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('library', type=Path)
    p.add_argument('--list', action='store_true', help='list directory entries and exit')
    p.add_argument('--extract', metavar='MEMBER', help='extract one exact DOS member name')
    p.add_argument('--out', type=Path, help='output path required with --extract')
    a = p.parse_args()
    try:
        data, archive = read_lbx(a.library)
        if a.list:
            for m in archive.members:
                print(f'{m.name}\t{m.offset}\t{m.size}')
        if a.extract:
            if not a.out:
                p.error('--out is required with --extract')
            payload = extract_member_bytes(data, archive, a.extract)
            a.out.parent.mkdir(parents=True, exist_ok=True)
            a.out.write_bytes(payload)
            print(f'extracted {a.extract}: {len(payload)} bytes -> {a.out}')
        if not a.list and not a.extract:
            p.error('choose --list or --extract')
    except (OSError, LbxFormatError, KeyError) as exc:
        p.exit(2, f'error: {exc}\n')
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
