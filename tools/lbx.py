#!/usr/bin/env python3
"""Reader for the PM2 DOS FLIB library layout observed in supplied .LBX files.

Observed layout (validated against all supplied English .LBX files):
- resource payloads occupy [0, payload_end), concatenated without gaps;
- fixed-width 20-byte directory entries follow the payload: 12-byte space-padded DOS name,
  uint32 little-endian payload offset, uint32 little-endian payload length;
- final 6 bytes are uint16 little-endian member count and uint32 little-endian payload_end.

This is a conservative reader: every offset, extent, ordering constraint, and name is checked.
It does not decode the internal PT1/TXT/MMD/etc. member formats.
"""
from __future__ import annotations
from dataclasses import dataclass
from pathlib import Path
import struct

ENTRY_SIZE = 20
FOOTER_SIZE = 6
NAME_SIZE = 12

class LbxFormatError(ValueError):
    pass

@dataclass(frozen=True)
class LbxMember:
    name: str
    offset: int
    size: int

@dataclass(frozen=True)
class LbxArchive:
    payload_end: int
    members: tuple[LbxMember, ...]

    def find(self, name: str) -> LbxMember:
        folded = name.upper()
        matches = [m for m in self.members if m.name.upper() == folded]
        if not matches:
            raise KeyError(f"member not found: {name}")
        if len(matches) > 1:
            raise LbxFormatError(f"duplicate member name: {name}")
        return matches[0]


def parse_lbx(data: bytes) -> LbxArchive:
    if len(data) < FOOTER_SIZE:
        raise LbxFormatError("file is shorter than footer")

    count = struct.unpack_from("<H", data, len(data) - FOOTER_SIZE)[0]
    payload_end = struct.unpack_from("<I", data, len(data) - 4)[0]
    directory_start = len(data) - FOOTER_SIZE - count * ENTRY_SIZE

    if count == 0:
        raise LbxFormatError("zero-member archive is not supported by the observed PM2 layout")
    if directory_start < 0:
        raise LbxFormatError("directory count extends before file start")
    if payload_end != directory_start:
        raise LbxFormatError(
            f"footer payload_end={payload_end} disagrees with computed directory_start={directory_start}"
        )

    members: list[LbxMember] = []
    seen: set[str] = set()
    expected_offset = 0
    for i in range(count):
        pos = directory_start + i * ENTRY_SIZE
        raw_name = data[pos:pos + NAME_SIZE]
        try:
            name = raw_name.split(b"\0", 1)[0].decode("ascii").rstrip(" ")
        except UnicodeDecodeError as exc:
            raise LbxFormatError(f"member {i} name is not ASCII") from exc
        if not name:
            raise LbxFormatError(f"member {i} has an empty name")
        if any(ch in name for ch in ("/", "\\", ":")) or name in {".", ".."}:
            raise LbxFormatError(f"member {i} contains unsafe DOS path syntax: {name!r}")
        key = name.upper()
        if key in seen:
            raise LbxFormatError(f"duplicate member name: {name}")
        seen.add(key)
        offset, size = struct.unpack_from("<II", data, pos + NAME_SIZE)
        if offset != expected_offset:
            raise LbxFormatError(
                f"member {name}: expected contiguous offset {expected_offset}, observed {offset}"
            )
        end = offset + size
        if end < offset or end > payload_end:
            raise LbxFormatError(f"member {name}: range [{offset}, {end}) exceeds payload_end={payload_end}")
        members.append(LbxMember(name=name, offset=offset, size=size))
        expected_offset = end

    if expected_offset != payload_end:
        raise LbxFormatError(f"last member ends at {expected_offset}, payload_end={payload_end}")
    return LbxArchive(payload_end=payload_end, members=tuple(members))


def read_lbx(path: Path) -> tuple[bytes, LbxArchive]:
    data = path.read_bytes()
    return data, parse_lbx(data)


def extract_member_bytes(data: bytes, archive: LbxArchive, name: str) -> bytes:
    member = archive.find(name)
    result = data[member.offset:member.offset + member.size]
    if len(result) != member.size:
        raise LbxFormatError(f"short read extracting {member.name}")
    return result


def extract_member(library_path: Path, name: str, output_path: Path) -> LbxMember:
    data, archive = read_lbx(library_path)
    member = archive.find(name)
    payload = extract_member_bytes(data, archive, name)
    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_bytes(payload)
    return member
