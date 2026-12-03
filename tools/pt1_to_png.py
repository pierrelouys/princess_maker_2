#!/usr/bin/env python3
"""Decode PM2 PT1 planar graphics to PNG without requiring the original game.

This independently implemented converter reads a concatenation of PT1 records.
Record headers are six little-endian uint16 values: type, x-byte, y, width-bytes,
height, compressed-size. Type 2 carries four 1-bit color planes. Type 3 normally
carries a transparency mask immediately before the matching type-2 image.

Coordinates in headers are byte columns, so x-pixels = x-byte * 8.

  pt1_to_png.py FILE.PT1... -o OUTDIR           one PNG per image record
  pt1_to_png.py FILE.PT1... --stitch -o F.png   all records on one canvas at their x/y
  pt1_to_png.py FILE_OR_DIR... --check          decode only, print totals, exit 1 on any error (palette-only files are counted, not errors)
"""
from __future__ import annotations

import argparse
import struct
import sys
from dataclasses import dataclass
from pathlib import Path
from typing import Iterable

try:
    from PIL import Image
except ImportError as exc:  # pragma: no cover - environment diagnostic
    raise SystemExit("Pillow is required: python -m pip install Pillow") from exc

HEADER_SIZE = 12
MAX_DIMENSION = 4096
MAX_DECODED_BYTES = 64 * 1024 * 1024
# Palette entries appear in RGB byte order in the supplied English PT1 rendering.
_PALETTE_RGB = (
    (0x00, 0x00, 0x00), (0xDF, 0xEF, 0xFF), (0xBA, 0xCF, 0xFF), (0x86, 0x9A, 0xEF),
    (0x51, 0x51, 0xAA), (0x24, 0x24, 0x86), (0x00, 0x00, 0x51), (0x65, 0x65, 0x65),
    (0xCB, 0xCB, 0xCB), (0xDF, 0x34, 0x00), (0x00, 0x00, 0xFF), (0xAE, 0x9A, 0xFF),
    (0x00, 0xCB, 0x00), (0xEF, 0xCF, 0x45), (0x00, 0xEF, 0xFF), (0xFF, 0xFF, 0xFF),
)
PALETTE = _PALETTE_RGB


class PT1FormatError(ValueError):
    """Malformed, unsupported, or unsafe PT1 data."""


@dataclass(frozen=True)
class Record:
    kind: int
    x_byte: int
    y: int
    width_bytes: int
    height: int
    compressed_size: int
    offset: int
    raw: bytes

    @property
    def pixel_width(self) -> int:
        return self.width_bytes * 8

    @property
    def plane_bytes(self) -> int:
        return self.width_bytes * self.height

    @property
    def expected_mask_bytes(self) -> int:
        # Mask payloads may be padded to an even byte count.
        return (self.plane_bytes + 1) & ~1

    @property
    def pixel_origin(self) -> tuple[int, int]:
        return self.x_byte * 8, self.y


def unpack_payload(src: bytes, max_output: int = MAX_DECODED_BYTES) -> bytes:
    """Decode PM2's 16-bit command stream with strict bounds and termination checks.

    Low 15 bits encode a byte count in 16-bit words. Zero terminates. A set high
    bit means the following uint16 is a backward byte distance; otherwise the
    command bytes are copied literally. Backreferences support overlap.
    """
    if max_output < 0 or max_output > MAX_DECODED_BYTES:
        raise PT1FormatError(f"invalid output cap: {max_output}")
    out = bytearray()
    pos = 0
    while True:
        if pos + 2 > len(src):
            raise PT1FormatError(f"missing command word at compressed offset {pos}")
        cmd = struct.unpack_from("<H", src, pos)[0]
        pos += 2
        count = (cmd & 0x7FFF) * 2
        if count == 0:
            if pos != len(src):
                raise PT1FormatError(f"{len(src) - pos} trailing bytes after terminator")
            return bytes(out)
        if len(out) + count > max_output:
            raise PT1FormatError(f"decoded output exceeds cap of {max_output} bytes")
        if cmd & 0x8000:
            if pos + 2 > len(src):
                raise PT1FormatError("missing backreference distance")
            distance = struct.unpack_from("<H", src, pos)[0]
            pos += 2
            if distance == 0 or distance > len(out):
                raise PT1FormatError(f"invalid backreference distance {distance} at output size {len(out)}")
            for _ in range(count):
                out.append(out[-distance])
        else:
            if pos + count > len(src):
                raise PT1FormatError("literal run exceeds compressed input length")
            out.extend(src[pos:pos + count])
            pos += count


def parse_pt1(data: bytes) -> list[Record]:
    records: list[Record] = []
    offset = 0
    while offset < len(data):
        if offset + HEADER_SIZE > len(data):
            raise PT1FormatError(f"truncated record header at offset {offset}")
        kind, x, y, width_bytes, height, compressed_size = struct.unpack_from("<6H", data, offset)
        if kind not in (2, 3):
            raise PT1FormatError(f"unsupported record type {kind} at offset {offset}; palette/control records are not images")
        if width_bytes == 0 or height == 0:
            raise PT1FormatError(f"zero dimension at record offset {offset}")
        if width_bytes * 8 > MAX_DIMENSION or height > MAX_DIMENSION:
            raise PT1FormatError(f"record dimensions exceed {MAX_DIMENSION}px limit at offset {offset}")
        if compressed_size == 0 or offset + HEADER_SIZE + compressed_size > len(data):
            raise PT1FormatError(f"invalid compressed payload bounds at record offset {offset}")
        if width_bytes * height * 4 > MAX_DECODED_BYTES:
            raise PT1FormatError(f"record decoded dimensions exceed {MAX_DECODED_BYTES} byte safety cap")
        start = offset + HEADER_SIZE
        payload = data[start:start + compressed_size]
        raw = unpack_payload(payload, max_output=width_bytes * height * 4)
        records.append(Record(kind, x, y, width_bytes, height, compressed_size, offset, raw))
        offset = start + compressed_size
    if not records:
        raise PT1FormatError("no image records found")
    return records


def record_to_image(color: Record, mask: Record | None = None) -> Image.Image:
    """Render a type-2 four-plane record to RGBA using source byte/bit order."""
    wh = color.plane_bytes
    if color.kind not in (2, 3) or len(color.raw) != wh * 4:
        raise PT1FormatError(
            f"record at {color.offset}: color data length {len(color.raw)} != {wh * 4}"
        )
    maskraw: bytes | None = None
    if mask is not None:
        if (mask.kind != 3 or (mask.x_byte, mask.y, mask.width_bytes, mask.height) !=
                (color.x_byte, color.y, color.width_bytes, color.height)):
            raise PT1FormatError("mask record geometry does not match color record")
        if len(mask.raw) not in (wh, color.expected_mask_bytes):
            raise PT1FormatError(f"mask payload length {len(mask.raw)} is not {wh} (or even-padded)")
        maskraw = mask.raw

    width, height = color.pixel_width, color.height
    indices = bytearray(width * height)
    for plane in range(4):
        base = plane * wh
        palette_bit = 1 << plane
        for byte_x in range(color.width_bytes):
            for y in range(height):
                value = color.raw[base + byte_x * height + y]
                if value:
                    row_base = y * width + byte_x * 8
                    for bit in range(8):
                        if value & (0x80 >> bit):
                            indices[row_base + bit] |= palette_bit
    if maskraw is not None:
        for byte_x in range(color.width_bytes):
            for y in range(height):
                value = maskraw[byte_x * height + y]
                if value:
                    row_base = y * width + byte_x * 8
                    for bit in range(8):
                        if value & (0x80 >> bit):
                            indices[row_base + bit] |= 0x10

    rgba = bytearray(width * height * 4)
    j = 0
    for index in indices:
        if index & 0x10:
            rgba[j:j + 4] = b"\x00\x00\x00\x00"
        else:
            r, g, b = PALETTE[index & 0x0F]
            rgba[j:j + 4] = bytes((r, g, b, 255))
        j += 4
    return Image.frombytes("RGBA", (width, height), bytes(rgba))


def classify_records(records: list[Record]) -> list[tuple[Record, Record | None, str]]:
    """Classify renderable images without spending time rasterizing every pixel."""
    output: list[tuple[Record, Record | None, str]] = []
    i = 0
    while i < len(records):
        rec = records[i]
        if rec.kind == 3 and len(rec.raw) in (rec.plane_bytes, rec.expected_mask_bytes):
            if i + 1 >= len(records):
                raise PT1FormatError(f"mask record at {rec.offset} has no following color record")
            color = records[i + 1]
            if color.kind != 2 or (rec.x_byte, rec.y, rec.width_bytes, rec.height) != (
                    color.x_byte, color.y, color.width_bytes, color.height):
                raise PT1FormatError(f"mask record at {rec.offset} is not followed by a matching type-2 image")
            output.append((color, rec, "type-3 mask + type-2 color"))
            i += 2
            continue
        # Normal color images are type 2. Unusual type-3 records with four planes
        # are treated as opaque color planes and marked as a compatibility fallback.
        if len(rec.raw) == rec.plane_bytes * 4:
            role = "4-plane image (type-3 compatibility fallback)" if rec.kind == 3 else "type-2 color"
            output.append((rec, None, role))
            i += 1
            continue
        raise PT1FormatError(
            f"record at {rec.offset}: type {rec.kind} expands to unsupported {len(rec.raw)}-byte form"
        )
    return output


def images_from_records(records: list[Record]) -> list[tuple[Record, Image.Image, str]]:
    """Render each classified record or mask/color pair to an RGBA image."""
    output: list[tuple[Record, Image.Image, str]] = []
    for color, mask, role in classify_records(records):
        output.append((color, record_to_image(color, mask), role))
    return output


def decode_file(path: Path) -> list[tuple[Record, Image.Image, str]]:
    return images_from_records(parse_pt1(path.read_bytes()))


def is_palette_control(data: bytes) -> bool:
    """True for files made entirely of type-4 non-image palette records."""
    if len(data) < 12:
        return False
    offset = 0
    count = 0
    while offset < len(data):
        if offset + 12 > len(data):
            return False
        kind, _x, _y, width, height, length = struct.unpack_from("<6H", data, offset)
        if kind != 4 or width != 0 or height != 0 or length == 0:
            return False
        end = offset + 12 + length
        if end > len(data):
            return False
        offset = end
        count += 1
    return count > 0 and offset == len(data)


def check_files(paths: list[Path]) -> int:
    """Decode every .PT1 (directories are searched recursively) without rendering; print totals. 0 = no errors."""
    files: list[Path] = []
    for path in paths:
        files.extend(sorted(q for q in path.rglob("*") if q.is_file() and q.suffix.upper() == ".PT1") if path.is_dir() else [path])
    images = palette = outputs = 0
    errors: list[str] = []
    for path in files:
        data = path.read_bytes()
        if is_palette_control(data):
            palette += 1
            continue
        try:
            outputs += len(classify_records(parse_pt1(data)))
            images += 1
        except (PT1FormatError, ValueError) as exc:
            errors.append(f"{path}: {exc}")
    for line in errors:
        print(f"ERROR {line}", file=sys.stderr)
    print(f"{len(files)} files: {images} image files ({outputs} images), {palette} palette-only files, {len(errors)} errors")
    return 1 if errors or not files else 0


def parse_size(value: str) -> tuple[int, int]:
    try:
        w_s, h_s = value.lower().split("x", 1)
        w, h = int(w_s), int(h_s)
    except (ValueError, AttributeError) as exc:
        raise argparse.ArgumentTypeError("size must be WIDTHxHEIGHT, e.g. 640x400") from exc
    if w <= 0 or h <= 0 or w > 8192 or h > 8192:
        raise argparse.ArgumentTypeError("size dimensions must be between 1 and 8192")
    return w, h


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("inputs", nargs="+", type=Path, help="one or more .PT1 files extracted from the supplied game (with --check: files or directories)")
    ap.add_argument("-o", "--output", type=Path, help="PNG output in stitch mode, or output directory otherwise (required unless --check)")
    ap.add_argument("--check", action="store_true", help="decode everything, write nothing, print totals")
    ap.add_argument("--stitch", action="store_true", help="place input records at their encoded x/y coordinates on one canvas")
    ap.add_argument("--size", type=parse_size, default=(640, 400), help="stitch canvas size (default: 640x400)")
    ap.add_argument("--metadata", type=Path, help="write JSON metadata report (no pixel data)")
    args = ap.parse_args(argv)
    if args.check:
        return check_files(args.inputs)
    if not args.output:
        ap.error("-o/--output is required unless --check is given")

    metadata: list[dict[str, object]] = []
    try:
        decoded: list[tuple[Path, Record, Image.Image, str]] = []
        for path in args.inputs:
            for record, image, role in decode_file(path):
                decoded.append((path, record, image, role))
                metadata.append({
                    "input": str(path), "offset": record.offset, "type": record.kind,
                    "x_byte": record.x_byte, "x_pixels": record.x_byte * 8, "y": record.y,
                    "width_pixels": image.width, "height": image.height,
                    "compressed_size": record.compressed_size, "decoded_size": len(record.raw), "role": role,
                })
        if args.stitch:
            canvas_size = args.size
            canvas = Image.new("RGBA", canvas_size, (0, 0, 0, 255))
            for path, rec, image, role in decoded:
                x, y = rec.pixel_origin
                if x + image.width > canvas.width or y + image.height > canvas.height:
                    raise PT1FormatError(
                        f"{path}: record at ({x},{y}) size {image.width}x{image.height} exceeds canvas {canvas.width}x{canvas.height}"
                    )
                canvas.alpha_composite(image, (x, y))
            args.output.parent.mkdir(parents=True, exist_ok=True)
            canvas.convert("RGB").save(args.output)
            print(f"wrote {args.output} ({canvas.width}x{canvas.height}; {len(decoded)} image records)")
        else:
            args.output.mkdir(parents=True, exist_ok=True)
            for index, (path, rec, image, role) in enumerate(decoded):
                name = f"{path.stem}_{index:03d}_x{rec.x_byte * 8}_y{rec.y}.png"
                target = args.output / name
                image.save(target)
                print(f"{path}: record {rec.offset:#x} -> {target} ({image.width}x{image.height}, {role})")
        if args.metadata:
            import json
            args.metadata.parent.mkdir(parents=True, exist_ok=True)
            args.metadata.write_text(json.dumps(metadata, indent=2) + "\n", encoding="utf-8")
    except (OSError, PT1FormatError) as exc:
        print(f"pt1_to_png: error: {exc}", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
