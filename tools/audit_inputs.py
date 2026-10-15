#!/usr/bin/env python3
"""Read-only inventory tool for the supplied PM2 source and English data.

This tool does not execute game binaries, modify source inputs, or extract LBX members.
It emits content hashes and format fingerprints to make follow-up reverse engineering reproducible.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import json
import math
import re
import struct
from collections import Counter
from pathlib import Path
from typing import Iterable

PRINTABLE_RE = re.compile(rb"[\x20-\x7e]{4,}")


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def byte_entropy(data: bytes) -> float:
    if not data:
        return 0.0
    counts = Counter(data)
    n = len(data)
    return -sum((c / n) * math.log2(c / n) for c in counts.values())


def printable_runs(data: bytes) -> list[str]:
    return [m.group().decode("ascii", errors="replace") for m in PRINTABLE_RE.finditer(data)]


def identify(path: Path, data: bytes) -> str:
    ext = path.suffix.lower()
    if data.startswith(b"MZ"):
        return "MS-DOS/Windows MZ executable (static header only)"
    if ext == ".gnx" and data.startswith(b"PM2/ver1.02\0"):
        return "Princess Maker 2 GNX v1.02 signature"
    if ext == ".lbx":
        if data.startswith(b"\xad\xfe\x00\x00"):
            return "SimTex-style LBX signature (not seen in supplied PM2 sample set)"
        return "PM2/custom LBX-family binary; member format not yet verified"
    if ext == ".dir" and b"FLIBindex" in data[:128]:
        return "FLIB textual library index"
    if ext in {".asm", ".inc"}:
        return "assembly/include source"
    if ext in {".txt", ".md"}:
        return "text/document"
    return "unclassified"


def file_record(path: Path, root: Path) -> dict:
    data = path.read_bytes()
    strings = printable_runs(data)
    # Never export literal strings from proprietary game binaries to the inventory.
    # Metadata and hashes are enough for reproducible format work.
    sensitive_binary = path.suffix.lower() in {".lbx", ".gnx", ".exe", ".com", ".dll", ".mmd", ".m", ".pt1", ".bnk", ".map", ".atr"}
    rec = {
        "relative_path": path.relative_to(root).as_posix(),
        "bytes": len(data),
        "sha256": sha256_file(path),
        "extension": path.suffix.lower(),
        "classification": identify(path, data),
        "prefix_hex_32": data[:32].hex(" "),
        "suffix_hex_16": data[-16:].hex(" ") if data else "",
        "entropy_bits_per_byte": round(byte_entropy(data), 5),
        "printable_ascii_runs_ge_4": len(strings),
        "printable_ascii_preview": "",
    }
    if path.suffix.lower() == ".lbx":
        rec["first_u16le"] = struct.unpack_from("<H", data, 0)[0] if len(data) >= 2 else None
        rec["first_u32le"] = struct.unpack_from("<I", data, 0)[0] if len(data) >= 4 else None
    return rec


def write_csv(path: Path, rows: list[dict]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fields = list(dict.fromkeys(k for row in rows for k in row.keys()))
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fields, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rows)


def archive_record(path: Path) -> dict:
    return {"filename": path.name, "bytes": path.stat().st_size, "sha256": sha256_file(path)}


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source-root", required=True, type=Path, help="Extracted PC-9801 repository root")
    parser.add_argument("--english-root", required=True, type=Path, help="Extracted English game directory root")
    parser.add_argument("--archives", nargs="*", type=Path, default=[], help="Original ZIP archive paths to hash")
    parser.add_argument("--outdir", required=True, type=Path, help="Directory for generated reports")
    args = parser.parse_args()

    source_root = args.source_root.resolve()
    english_root = args.english_root.resolve()
    out = args.outdir.resolve()
    out.mkdir(parents=True, exist_ok=True)

    source_files = sorted(p for p in source_root.rglob("*") if p.is_file())
    english_files = sorted(p for p in english_root.rglob("*") if p.is_file())
    source_rows = [file_record(p, source_root) for p in source_files]
    english_rows = [file_record(p, english_root) for p in english_files]
    write_csv(out / "source_file_inventory.csv", source_rows)
    write_csv(out / "english_file_inventory.csv", english_rows)

    dir_rows = []
    for d in sorted(p for p in source_root.rglob("*") if p.is_dir()):
        fs = [p for p in d.iterdir() if p.is_file()]
        dir_rows.append({
            "directory": d.relative_to(source_root).as_posix(),
            "direct_files": len(fs),
            "direct_bytes": sum(p.stat().st_size for p in fs),
            "extensions": ";".join(f"{e or '[no extension]'}:{c}" for e, c in sorted(Counter(p.suffix.lower() or "[no extension]" for p in fs).items())),
        })
    write_csv(out / "source_directory_inventory.csv", dir_rows)

    lbx_rows = []
    for p in sorted(english_root.rglob("*.LBX")):
        rec = file_record(p, english_root)
        rec["family_guess"] = "compressed/script-oriented" if p.name.startswith("TX") else "binary resource library; inner member type TBD"
        lbx_rows.append(rec)
    write_csv(out / "lbx_probe.csv", lbx_rows)

    gnx_rows = []
    for p in sorted(english_root.rglob("*.GNX")):
        data = p.read_bytes()
        runs = printable_runs(data)
        gnx_rows.append({
            "filename": p.name,
            "bytes": len(data),
            "sha256": sha256_file(p),
            "header_ascii": data[:12].split(b"\0")[0].decode("ascii", errors="replace"),
            "first_16_hex": data[:16].hex(" "),
            "printable_ascii_runs": len(runs),
            "ascii_string_lengths": ";".join(str(len(x)) for x in runs),
        })
    write_csv(out / "gnx_probe.csv", gnx_rows)

    archives = [archive_record(p.resolve()) for p in args.archives]
    (out / "archive_sha256.json").write_text(json.dumps(archives, indent=2) + "\n", encoding="utf-8")

    ext_counts = Counter(p.suffix.lower() or "[no extension]" for p in english_files)
    size_counts = {
        "source_files": len(source_files),
        "source_bytes": sum(p.stat().st_size for p in source_files),
        "english_files": len(english_files),
        "english_bytes": sum(p.stat().st_size for p in english_files),
        "english_extensions": dict(sorted(ext_counts.items())),
        "lbx_count": sum(p.suffix.lower() == ".lbx" for p in english_files),
        "gnx_count": sum(p.suffix.lower() == ".gnx" for p in english_files),
        "gnx_sizes": sorted({p.stat().st_size for p in english_files if p.suffix.lower() == ".gnx"}),
        "source_subsystem_dirs": [p.name for p in sorted(source_root.iterdir()) if p.is_dir()],
    }
    (out / "summary.json").write_text(json.dumps(size_counts, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(size_counts, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
