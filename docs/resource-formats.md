# Resource-format notes

This document separates validated binary facts from hypotheses that still need tests. Counts below refer to the user-provided English distribution in which `.LBX` containers were unpacked to ZIP files.

## 1. PM2 `.LBX` member library

**Confidence: high; validated against 57/57 original English `.LBX` files during Milestone 1.**

Footer, final six bytes:

| Offset relative to EOF | Size | Type | Meaning |
|---:|---:|---|---|
| -6 | 2 | `uint16_le` | number of members |
| -4 | 4 | `uint32_le` | byte offset where directory begins / payload ends |

Let `count` be the member count and `dir_start = file_size - 6 - count * 20`. The footer's `payload_end` must equal `dir_start`. There are `count` fixed 20-byte entries starting at `dir_start`, each made of a 12-byte DOS name, a 32-bit little-endian byte offset, and a 32-bit little-endian size.

The reader checks names, bounds, order, contiguity, and duplicate names; `python tools/lbx.py list|extract|check` lists a library, extracts one member, or checks that every library under a folder parses and every script unwraps. The new `prime2.zip` input already contains these members unpacked, so no LBX unpacker is needed for the next stages.

## 2. Wrapped `.TXT` script stream

**Confidence: high for wrapper decode; command semantics remain a separate task.**

- Starts with little-endian `0x0401` (`01 04`).
- Bytes following the two-byte signature use a repeating six-byte additive transform with key bytes `13 A2 B4 6C 79 4C` (hex); the decoder reverses this transform modulo 256.
- The result is a little-endian 16-bit command stream. `0` terminates it. A command whose top bit is set is a back-reference: low 15 bits times two gives the copy length in bytes, followed by a 16-bit backward distance. Otherwise the word gives a literal-copy length in 16-bit words, followed by that many bytes.
- Back-reference copying is bytewise so overlapping runs are legal. The decoder checks truncated commands, distance validity, and output-size bounds.

The decoder is an offline analysis utility. It does not interpret commands as game logic or render strings. The repository includes metadata only, not decoded dialogue.

## 3. `.PT1` planar graphics

**Confidence: high for image records in this supplied English version; host-side rendering verified against the title logo and an opening scene.**

### Record envelope

A `.PT1` file is a concatenation of records. The first six little-endian 16-bit words are:

| Word | Meaning |
|---:|---|
| 0 | record type (`2` color planes, `3` mask or compatibility image; `4` palette/control data) |
| 1 | x origin in **byte columns**, not pixels |
| 2 | y origin in pixels |
| 3 | width in bytes; pixel width is `width_bytes * 8` |
| 4 | height in pixels |
| 5 | compressed payload byte count |

The 12-byte record header is followed by exactly the given payload length. Type-2/type-3 image payloads use a bounded 16-bit command stream:

- `command & 0x7fff` gives the decoded byte count in 16-bit words (`word_count * 2`).
- A zero count terminates the stream, which must end at the payload boundary.
- If the command high bit is set, the next little-endian 16-bit value is a backward distance in **bytes**; copy that many output bytes from that distance, allowing overlap.
- Otherwise, copy the next decoded-count bytes literally.

Each image record expands to four one-bit color planes, each `width_bytes * height` bytes. Bytes are column-major (`byte_x * height + y`), and bits are MSB-first across the 8 pixels represented by each byte. The four planes OR palette-index bits 0–3.

### Transparency and special records

- A type-3 record whose decoded data length is `width_bytes * height` (or padded to the next even byte) is a 1-bit transparency mask when immediately followed by a matching type-2 record with the same origin and geometry. Set mask bits are transparent.
- Some type-3 records in the supplied English package expand to four color planes rather than a mask. `tools/pt1_to_png.py` treats those as standalone four-plane images and marks this compatibility fallback in its metadata.
- `OP/OPNPALET.PT1` and `EN/ENDPALET.PT1` begin with type `4` records: palette/control payloads, not renderable image records. The image converter intentionally rejects these as PNG input instead of guessing a palette interpretation.
- The 16 palette RGB entries used by the verified image path are encoded in `tools/pt1_to_png.py` as `PALETTE`. The renderer writes transparent pixels as alpha 0 when a mask is present, then stitching composites on black.

### Results against the provided resource set

- 771 `.PT1` files found.
- 769 contain image records successfully decoded; the other two are palette/control-only records noted above.
- 3,645 image/mask records parsed across those 769 files.
- 2,143 rendered image outputs: 1,502 type-3 mask + type-2 color pairs, 622 ordinary type-2 records, and 19 type-3 four-plane compatibility records.
- `OP/TITLE3L.PT1` + `OP/TITLE3R.PT1` reconstruct a 640×400 English Princess Maker 2 title graphic using encoded origins `(0,0)` and `(40,0)` (x values are byte columns, hence 0 and 320 pixels).
- `OP/OPN01L.PT1` + `OP/OPN01R.PT1` reconstruct another 640×400 opening scene. This independent sample helps validate the plane layout and stitching rules.

Host tools and fixtures:

```sh
python tools/pt1_to_png.py --stitch --size 640x400 -o /tmp/TITLE3.png \
  /path/to/extracted/OP/TITLE3L.PT1 /path/to/extracted/OP/TITLE3R.PT1
python tools/prepare_psp_title.py /tmp/TITLE3.png \
  --output /tmp/title_screen.rgb565 --preview /tmp/title_preview.png
python -m unittest discover -s tests -v
```

The PSP texture converter writes a 512×512 raw little-endian RGB565 texture (524,288 bytes), of which the 480×272 visible area contains an aspect-fitted title image. Proprietary source assets and outputs are intentionally not embedded in this source bundle.

## 4. Save files: `.GNX` excluded from implementation scope

The user confirmed that the eight `.GNX` files in the supplied package are save files. The port will implement its **own native PSP save format** for new saves and will not read or convert legacy `.GNX` save files. They are therefore outside the game-content asset pipeline and are not candidates for runtime resource loading.

## 5. Remaining payload types

| Suffix | Count in the supplied English distribution | Needed analysis before native use |
|---|---:|---|
| `.MMD` | 78 | map header/chunk/track representation, timing and loop points; test a short track end-to-end |
| `.M` | 38 | determine whether sequencer data, samples, or another music representation; do not assume it is directly playable by a standard player |
| `.BNK` | 40 | inspect record IDs/offsets and links to sound or graphics resources |
| `.MAP` | 6 | map dimensions, tile IDs, animation flags and coordinate conventions |
| `.ATR` | 6 | attribute schema and binding to other resources |
| `.COM` | 4 | treat as legacy DOS payloads unless proved to be data; never execute on PSP |
| `.EFC` | 1 | determine effect-event/timing format and links to resource IDs |

Counts and library membership are in `../analysis/lbx_members.csv`; no original payloads are included. These classifications are provisional, based on suffixes and the source project's module naming.

## 6. Conversion strategy

Continue reverse-engineering with host-side tools, then write canonical converted outputs:

- images → compact 16-bit or indexed assets with explicit alpha/palette handling; keep the proprietary asset pack local;
- music/effects → a format supported by a native PSP audio path, possibly converted to PCM/ADPCM based on quality, size and CPU measurements;
- scripts/tables → a validated binary/resource representation plus an explicit command registry and state-transition tests;
- save/load → a newly specified versioned PSP save schema, with checksums, bounds checking, and atomic replacement; legacy `.GNX` compatibility is not required.

Each conversion should have a small fixture, a content hash, and a human-inspected result. The PSP should load converted assets, not decode opaque legacy formats at runtime unless constrained profiling proves that worthwhile.
