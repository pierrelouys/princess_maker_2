# Milestone 1 report — source and English resource audit

**Historical snapshot:** this report records Milestone 1 status only. Milestone 2 supersedes its PT1 status: see `milestone-2-pt1-and-psp-shell.md` for the validated graphics decoder and reconstructed English title/opening screens. Per user clarification, `.GNX` files are legacy saves and out of scope; the native port will create its own save format. The native PSP SDK build gate is still blocked.

## Inputs and reproducibility

The archive SHA-256 values are recorded in `../data/archive_sha256.json`. This binds the report to the provided inputs without including them in this toolkit.

| Input | Files found after extraction | Total extracted bytes | Result |
|---|---:|---:|---|
| PC-9801 source archive | 445 | 7,784,747 | source map captured; incomplete compared with its README |
| English game archive | 80 | 12,318,422 | DOS-era data distribution; archive structures inspected |
| PSP developer guide | used as reference | — | environment / build requirements reviewed |

The English archive contains 57 `.LBX` libraries and eight `.GNX` files. The four `.EXE` files include `PM2.EXE`, which has the DOS `MZ` header; this package is not the game's Windows source tree.

## `.LBX` library format (validated)

All 57 English libraries pass the parser's structural checks. Across them, 1,204 member entries cover 11,415,378 bytes of payload data.

The observed layout is:

```text
0                                                   payload_end
| concatenated member bytes in directory order      |
payload_end                                         directory_start
| 20-byte directory record × member_count            |
| uint16_le member_count | uint32_le payload_end      | final 6 bytes
```

Each 20-byte directory record is:

- bytes 0–11: ASCII DOS filename, padded with spaces / NUL as found;
- bytes 12–15: unsigned 32-bit little-endian payload offset;
- bytes 16–19: unsigned 32-bit little-endian payload length.

`directory_start = file_size - 6 - member_count * 20`, and the footer's `payload_end` equals `directory_start`. Member extents are contiguous in directory order, starting at offset zero and ending exactly at `payload_end`.

| Member suffix | Count | Current interpretation |
|---|---:|---|
| `.PT1` | 771 | graphics/image-like resources; pixel/palette semantics not decoded yet |
| `.TXT` | 260 | wrapped script/resource stream; decoder validates all members |
| `.MMD` | 78 | music/sound-related data; format and playback not decoded yet |
| `.M` | 38 | music/sound-related data; format and playback not decoded yet |
| `.BNK` | 40 | bank-like resources; internal schema pending |
| `.MAP` | 6 | map-like resources; internal schema pending |
| `.ATR` | 6 | attribute-like resources; internal schema pending |
| `.COM` | 4 | executable/command-like payloads; not PSP runtime modules |
| `.EFC` | 1 | effect-related resource; internal schema pending |

The suffix descriptions are working classifications based on names and the source tree, not assertions that the file bodies have been fully reverse-engineered.

## Wrapped English `.TXT` streams

All 260 `.TXT` members have the `0x0401` little-endian signature and pass the guarded decoder. The decoder:

1. leaves the first two signature bytes intact;
2. reverses a repeating six-byte additive byte transform on the remainder;
3. parses a word-oriented command stream, with literal-copy and back-reference commands;
4. validates every read and back-reference and imposes a configurable output-size limit.

Decoded payload total: **1,350,654 bytes**. The inventory writes only member names, encoded/decoded sizes, SHA-256 values, and command-identifier counts. Raw decoded dialogue is intentionally not committed to this project. Passing the wrapper decoder establishes a valid transform for this set; it does **not** establish that every game command has been semantically implemented in the new engine.

A public project, [`gitendo/pm2txtu`](https://github.com/gitendo/pm2txtu), was used as an external format reference. This project's `unwrap_script.py` is a small, bounds-checked implementation written for this milestone; third-party source code is not bundled. See `../THIRD_PARTY_NOTICES.md`.

## `.GNX` observations

The eight `.GNX` files are each 6,930 bytes and begin with the ASCII signature `PM2/ver1.02`. Probes identify human-readable strings embedded among binary table data. Their complete table/record schema and their relationship to runtime state are **not yet established**. `data/gnx_probe.csv` and `data/format_probe.json` contain metadata only, not the literal strings.

## Source completeness / gameplay evidence

The PC-9801 source tree contains 445 files. The source README describes more ending text than is present in `KOSOTXT2` (28 `.TXT` files in the provided archive); `KOSO8` has only a 224-byte Makefile in this archive, not a sound driver. The source is still useful as an algorithm and subsystem reference, but it is not a full drop-in engine and does not prove English-edition parity.

Useful subsystem directories are enumerated in `source-map.md`. PC-9801-specific assembly, display/input routines, EMS and legacy sound driver code will not be run or directly transplanted to PSP.

## Build environment

The PSP developer guide's doctor run found Python, Git, make, and ffmpeg; it did not find PSPSDK / `psp-gcc`, PPSSPP, or PSPLink. The memory-stick mount was unknown. The guide says to ask before downloads or installs, so this milestone made no toolchain installation attempt. A native `EBOOT.PBP` has not been built.

## Acceptance status

| Milestone condition | Result |
|---|---|
| Input hashes and file inventories | PASS |
| Parse every `.LBX` safely | PASS — 57/57; 1,204 members; no structural errors |
| Decode the `.TXT` outer wrapper | PASS — 260/260; no decode errors |
| Preserve provenance without distributing game payloads | PASS for this toolkit bundle |
| Decode and render at least one `.PT1` image | OPEN |
| Understand `.MMD`/`.M` for PSP audio conversion | OPEN |
| Map `.GNX` table semantics to game state | OPEN |
| Build / smoke-test a native PSP executable | BLOCKED — PSPSDK unavailable |
| Full game semantics and parity regression | NOT STARTED |

## Next milestone

1. Reverse-engineer one representative `.PT1` to a host PNG with verified dimensions, palette, and transparency; compare rendered output to its known role/name.
2. Repeat for the principal UI/title asset and establish a repeatable asset conversion manifest.
3. Determine `.GNX` record types/indices without relying on opaque addresses; tie each table back to script references and PC-9801 behavioral source.
4. Inspect `.M`/`.MMD` headers and frame/chunk layout, then decode one short effect and one loopable music sample for format validation.
5. Keep a parity matrix with clear confidence tags: observed in English asset, inferred from PC-9801 source, or unresolved.
6. After the user authorizes a PSPSDK install or supplies a toolchain, build a minimal native PSP smoke-test before implementing gameplay.
