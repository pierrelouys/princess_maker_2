#!/usr/bin/env python3
"""Create metadata-only validation reports for extracted PM2 PT1 files."""
from __future__ import annotations
import argparse
import csv
import hashlib
import json
import struct
import sys
from collections import Counter
from pathlib import Path

try:
    from .pt1_to_png import PT1FormatError, classify_records, parse_pt1
except ImportError:  # direct `python tools/inspect_pt1.py` execution
    from pt1_to_png import PT1FormatError, classify_records, parse_pt1


def is_palette_control(data: bytes) -> bool:
    """Return true for files made entirely of type-4 non-image palette records."""
    if len(data) < 12:
        return False
    offset = 0
    count = 0
    while offset < len(data):
        if offset + 12 > len(data):
            return False
        kind, _x, _y, width, height, length = struct.unpack_from('<6H', data, offset)
        if kind != 4 or width != 0 or height != 0 or length == 0:
            return False
        end = offset + 12 + length
        if end > len(data):
            return False
        offset = end
        count += 1
    return count > 0 and offset == len(data)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('root', type=Path, help='root directory containing extracted resource PT1 files')
    ap.add_argument('--json', type=Path, required=True, help='summary JSON output path')
    ap.add_argument('--csv', type=Path, required=True, help='renderable-image manifest CSV output path')
    args = ap.parse_args()
    if not args.root.is_dir():
        ap.error(f'not a directory: {args.root}')

    files = sorted(p for p in args.root.rglob('*') if p.is_file() and p.suffix.upper() == '.PT1')
    stats: Counter[str] = Counter()
    role_counts: Counter[str] = Counter()
    exceptions: list[dict[str, str]] = []
    rows: list[dict[str, object]] = []
    parsed_records = 0
    for path in files:
        data = path.read_bytes()
        digest = hashlib.sha256(data).hexdigest()
        rel = path.relative_to(args.root).as_posix()
        if is_palette_control(data):
            stats['palette_control_files'] += 1
            exceptions.append({'path': rel, 'kind': 'palette_control', 'detail': 'type-4 palette/control record; not a raster image'})
            continue
        try:
            records = parse_pt1(data)
            decoded = classify_records(records)
        except (PT1FormatError, ValueError) as exc:
            stats['errors'] += 1
            exceptions.append({'path': rel, 'kind': 'error', 'detail': str(exc)})
            continue
        stats['image_files'] += 1
        parsed_records += len(records)
        stats['rendered_images'] += len(decoded)
        for record, mask, role in decoded:
            role_counts[role] += 1
            rows.append({
                'path': rel,
                'sha256': digest,
                'record_offset': record.offset,
                'record_type': record.kind,
                'x_byte': record.x_byte,
                'x_pixels': record.x_byte * 8,
                'y': record.y,
                'width_pixels': record.pixel_width,
                'height_pixels': record.height,
                'compressed_bytes': record.compressed_size + (mask.compressed_size if mask else 0),
                'decoded_bytes': len(record.raw) + (len(mask.raw) if mask else 0),
                'role': role,
            })

    args.json.parent.mkdir(parents=True, exist_ok=True)
    args.csv.parent.mkdir(parents=True, exist_ok=True)
    report = {
        'root_label': args.root.name,
        'files_found': len(files),
        'image_files_decoded': stats['image_files'],
        'palette_control_files': stats['palette_control_files'],
        'files_with_errors': stats['errors'],
        'parsed_image_and_mask_records': parsed_records,
        'classifiable_image_outputs': stats['rendered_images'],
        'roles': dict(role_counts),
        'exceptions': exceptions,
    }
    args.json.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
    columns = ['path', 'sha256', 'record_offset', 'record_type', 'x_byte', 'x_pixels', 'y',
               'width_pixels', 'height_pixels', 'compressed_bytes', 'decoded_bytes', 'role']
    with args.csv.open('w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=columns)
        writer.writeheader()
        writer.writerows(rows)
    print(json.dumps({k: v for k, v in report.items() if k != 'exceptions'}, indent=2))
    if report['files_with_errors']:
        for item in exceptions:
            if item['kind'] == 'error':
                print(f"ERROR {item['path']}: {item['detail']}", file=sys.stderr)
        return 1
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
