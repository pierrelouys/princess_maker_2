#!/usr/bin/env python3
"""Decode Princess Maker 2 DOS script members to their word-oriented text stream.

The source archive entry remains unchanged. This decoder checks every command and
back-reference instead of using the unchecked fixed-buffer operations of vintage tools.

Observed wrapper:
- uint16le 0x0401 signature;
- bytes after the signature are transformed by subtracting a repeating six-byte key;
- transformed stream is a little-endian word command stream: 0 terminates, low-bit commands
  copy N*2 literal bytes, high-bit commands copy N*2 bytes from a prior output position.
"""
from __future__ import annotations
import argparse
from pathlib import Path

SIGNATURE = 0x0401
KEY = bytes((0x13, 0xA2, 0xB4, 0x6C, 0x79, 0x4C))

class ScriptFormatError(ValueError): pass


def unwrap_script(source: bytes, *, max_output: int = 16 * 1024 * 1024) -> bytes:
    if len(source) < 4:
        raise ScriptFormatError('script too short')
    if int.from_bytes(source[:2], 'little') != SIGNATURE:
        raise ScriptFormatError('signature is not 0x0401; not a known wrapped PM2 text script')
    transformed = bytearray(source)
    for i in range(2, len(transformed)):
        transformed[i] = (transformed[i] - KEY[(i - 2) % len(KEY)]) & 0xFF

    pos = 2
    out = bytearray()
    def read_u16() -> int:
        nonlocal pos
        if pos + 2 > len(transformed):
            raise ScriptFormatError('truncated command stream')
        value = int.from_bytes(transformed[pos:pos + 2], 'little')
        pos += 2
        return value

    while True:
        code = read_u16()
        if code == 0:
            break
        if code & 0x8000:
            count = code & 0x7FFF
            distance = read_u16()
            nbytes = count * 2
            if count == 0:
                raise ScriptFormatError('zero-length back-reference')
            if distance == 0 or distance > len(out):
                raise ScriptFormatError(f'invalid back-reference distance {distance} at output length {len(out)}')
            if len(out) + nbytes > max_output:
                raise ScriptFormatError('decoded output exceeds configured safety limit')
            # Copy bytewise to support overlapping LZ references.
            for _ in range(nbytes):
                out.append(out[-distance])
        else:
            count = code
            nbytes = count * 2
            if count == 0:
                raise ScriptFormatError('zero literal command (unexpected terminator state)')
            if pos + nbytes > len(transformed):
                raise ScriptFormatError(f'literal requires {nbytes} bytes but stream has {len(transformed)-pos}')
            if len(out) + nbytes > max_output:
                raise ScriptFormatError('decoded output exceeds configured safety limit')
            out.extend(transformed[pos:pos + nbytes])
            pos += nbytes
        if pos > len(transformed):
            raise ScriptFormatError('command stream overrun')
    return bytes(out)


def main() -> int:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('source', type=Path)
    p.add_argument('output', type=Path)
    p.add_argument('--max-output', type=int, default=16 * 1024 * 1024)
    a = p.parse_args()
    try:
        data = unwrap_script(a.source.read_bytes(), max_output=a.max_output)
        a.output.parent.mkdir(parents=True, exist_ok=True)
        a.output.write_bytes(data)
        print(f'decoded {a.source.name}: {len(data)} bytes -> {a.output}')
    except (OSError, ScriptFormatError) as exc:
        p.exit(2, f'error: {exc}\n')
    return 0

if __name__ == '__main__': raise SystemExit(main())
