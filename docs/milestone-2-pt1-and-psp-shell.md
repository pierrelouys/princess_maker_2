# Milestone 2 — PT1 conversion and native PSP menu shell

**Status: host-side graphics path validated; PSP shell source added but not yet built or tested on hardware.** No emulator was run or included.

## Goal and outcome

The user's `prime2.zip` contains the English game with each former `.LBX` replaced by a ZIP of its members, so Milestone 2 skips container extraction and focuses on the inner resource format. `.GNX` files are confirmed save files and are excluded from the content pipeline. The port will create a new PSP-native save format.

This milestone implements a bounds-checked `.PT1` decoder and host-side conversion to PNG, reconstructs two complete English 640×400 graphics from their left/right halves, prepares a 512×512 RGB565 texture for PSP rendering, and adds a native PSP title/menu shell in C.

## Evidence collected from the supplied game data

`tools/inspect_pt1.py` was run against the extracted content from `prime2.zip`. The resulting metadata-only reports are `../data/pt1_validation.json` and `../data/pt1_image_manifest.csv`.

| Measure | Result |
|---|---:|
| `.PT1` files found | 771 |
| Files with renderable image records | 769 |
| Palette/control-only files | 2 |
| Files with decoder/format errors | 0 |
| Image and mask records parsed | 3,645 |
| Raster images after mask/color pairing | 2,143 |
| Mask + color record pairs | 1,502 |
| Standalone type-2 color records | 622 |
| Unusual type-3 four-plane compatibility records | 19 |

The two non-raster files are `OP/OPNPALET.PT1` and `EN/ENDPALET.PT1`; each contains a sequence of type-4 palette/control records. The converter rejects those files explicitly rather than guessing how to visualize palette metadata.

### Reconstructed graphics

- `OP/TITLE3L.PT1` + `OP/TITLE3R.PT1` reconstruct the English title graphic at 640×400. Their x origins are byte columns 0 and 40, corresponding to pixel x=0 and x=320.
- `OP/OPN01L.PT1` + `OP/OPN01R.PT1` reconstruct a separate 640×400 opening scene, serving as an independent confirmation of the planar byte order and stitching.
- The optional texture-preparation step converts the title image to a 512×512 RGB565 raw texture (524,288 bytes). The 480×272 visible area preserves the image aspect ratio with black padding.

The decoder verifies record sizes, compressed-payload bounds, command termination, back-reference validity, output length caps, mask/color geometry, and canvas boundaries. Type-3 records with mask-sized decoded data pair only with a following type-2 record with exactly matching geometry. Nineteen observed type-3 records instead expand to four full color planes; these are handled as standalone images and explicitly marked as a compatibility fallback.

## Reproduce locally

Assume `ROOT` is the directory containing the extracted PT1 files under paths such as `OP/TITLE3L.PT1` and `OP/TITLE3R.PT1`.

```sh
python tools/inspect_pt1.py ROOT \
  --json /tmp/pt1-validation.json \
  --csv /tmp/pt1-image-manifest.csv

python tools/pt1_to_png.py --stitch --size 640x400 \
  -o /tmp/TITLE3.png \
  ROOT/OP/TITLE3L.PT1 ROOT/OP/TITLE3R.PT1

python tools/prepare_psp_title.py /tmp/TITLE3.png \
  --output /tmp/title_screen.rgb565 \
  --preview /tmp/title_preview.png

python -m unittest discover -s tests -v
```

`inspect_pt1.py` reports only filenames, record metadata, hashes, and counts; it does not export original pixel or sound payloads. `pt1_to_png.py` requires Pillow for PNG I/O. The original resource content itself is not embedded in this project archive.

## Linker note: PSPDEV library names

The PSP Makefile lists only `-lpspgu`; PSPSDK build rules already add core user and utility imports, so duplicating `-lpspuser` / `-lpsputility` is avoided. `psputils.h` is included for the used cache-writeback API. The title asset is opened by a relative name after changing directory to the launched EBOOT folder. The screen-space sprite uses `GU_TRANSFORM_2D`.

## Native PSP shell

`psp/src/main.c` and `psp/Makefile` now provide the first native, non-emulating application shell:

- 480×272 screen via `sceGu`, using a locally converted RGB565 background texture;
- a menu (`NEW GAME`, `CONTINUE`, `EXIT`);
- D-pad up/down selection, Cross confirmation, Circle exit, and PSP exit callback handling;
- explicit placeholder messages for the future gameplay and save/load modules.

The shell loads `ms0:/PSP/GAME/PM2PORT/title_screen.rgb565`. Copy the locally generated `title_screen.rgb565` beside `EBOOT.PBP` in that directory. The background texture is provided separately as an output of this milestone for convenience; it is not included in the source ZIP, and it can be regenerated from the user's own PT1 files.

This is only a renderer/input integration prototype: selecting New Game or Continue does not start gameplay yet. It proves the asset pipeline and lays down the application boundary for later engine work.

## Validation performed

- `python -m unittest discover -s tests -v`: **31 tests passed**, covering prior LBX/TXT tools plus PT1 literal/back-reference decompression, corrupt commands, output caps, header/payload bounds, color-plane interpretation, transparency-mask pairing, unsupported palette records, and the type-3 fallback.
- Full scan of the supplied extracted resource tree: all 771 PT1 files classified; 769 image-bearing, two palette/control-only, zero unexpected failures.
- Host conversion: title graphic, opening scene, RGB565 texture and 480×272 preview written successfully.
- Toolchain availability: `psp-config`, `psp-gcc`, and other PSPDEV tools are not present. The native shell has **not** been compiled, linked into `EBOOT.PBP`, run in PPSSPP, or tested on physical PSP hardware. Those remain Phase 1 gates; this report does not claim hardware validation.

## Next milestone

1. Provision PSPSDK in the build environment and compile/fix the native title/menu shell.
2. Boot it on a PSP-1000 from Memory Stick (PPSSPP may be used optionally for quick sanity checks, never as the shipped runtime), validate RGB565 texture interpretation, screen coordinates, button edges, exit behavior, and low-memory operation.
3. Add a host-testable C/C++ game-state core and parity matrix; first target is a deterministic “start game / name / calendar / schedule selection” transition, but only after the English script/data path is understood well enough not to fabricate content.
4. Begin audio-format analysis for `.MMD`, `.M`, and `.BNK`; do not assume those formats are ordinary MIDI or samples until their internals are validated.
