# PM2 → PSP native port: Milestone 2 toolkit

This repository contains reverse-engineering tools and a PSP-native **title/menu shell prototype** for porting the English Princess Maker 2 data to PSP-1000. It does not contain the game's original executable, resource payloads, decoded dialogue, original images/audio, or extracted game archives. It does not run the game and is not an emulator.

## Milestone 1: archive and script audit

- Validated all 57 original English `.LBX` libraries (1,204 members; contiguous payload ranges; no out-of-bounds or overlapping entries).
- Implemented a bounds-checked reader/extractor for those libraries.
- Implemented a bounded decoder for the wrapper used by the 260 `.TXT` members. The repo stores metadata only, not extracted dialogue.

## Milestone 2: PT1 graphics and PSP shell

- Implemented an independently written, bounds-checked `.PT1` image decoder and PNG converter.
- Validated it against the provided ZIP-converted English resources: 769 of 771 `.PT1` files have renderable image records; the two exceptions are palette/control-only records. The scan decoded 3,645 records into 2,143 images / mask-image compositions.
- Reconstructed `OP/TITLE3L.PT1` + `OP/TITLE3R.PT1` into the English 640×400 title artwork and a 480×272 host preview, plus `OPN01L/R` as a second image-format cross-check.
- Added a texture-preparation tool that writes the 512×512 little-endian RGB565 texture expected by the PSP shell.
- Added `psp/src/main.c` and `psp/Makefile`: native `sceGu` texture display, D-pad menu selection, Cross confirmation, Circle exit, and explicit placeholder status for the not-yet-implemented game and save/load logic.
- Added malformed-input tests for compression commands, record bounds, color planes, masks, and compatibility fallback.

The eight `.GNX` files are treated as legacy save files and are **out of scope** for the port's content/resource pipeline. The native port will define its own save format.

## Continuous integration

The GitHub Actions workflow at `.github/workflows/psp-ci.yml` runs the host regression suite and builds `psp/EBOOT.PBP` with the version-pinned PSPDEV container. Successful builds are uploaded as the `pm2-psp-eboot` artifact for 14 days. See [`docs/ci-build.md`](docs/ci-build.md) for setup and hardware follow-through.

## Requirements

- Python 3.10+ for the offline tools.
- Pillow for PNG conversion (`python -m pip install Pillow`). The archive/source readers and most existing audit utilities otherwise use only the Python standard library.
- PSPSDK/PSPDEV for compiling `psp/Makefile` into `EBOOT.PBP`. PSPSDK was **not detected in the build environment**, so the C shell has not been compiled and no EBOOT is included. No emulator was used.

## Re-run tests

From this directory:

```sh
python -m unittest discover -s tests -v
```

## Convert the title art locally

First unpack the supplied nested-ZIP resource library and point the tool at the extracted PT1 members. In this example the two files are in an extracted `OP/` directory:

```sh
python tools/pt1_to_png.py --stitch --size 640x400 -o /tmp/TITLE3.png \
  /path/to/extracted/OP/TITLE3L.PT1 /path/to/extracted/OP/TITLE3R.PT1
python tools/prepare_psp_title.py /tmp/TITLE3.png \
  --output /tmp/title_screen.rgb565 --preview /tmp/title_preview.png
```

`pt1_to_png.py` supports individual images in output-directory mode (omit `--stitch`) and a JSON `--metadata` report. Coordinates in record headers use byte columns: the converter multiplies x by 8 pixels. The two palette-only files `OPNPALET.PT1` and `ENDPALET.PT1` are not raster images and are intentionally rejected as PNG input.

## Build/install the PSP shell (requires PSPSDK)

```sh
cd psp
make
```

Copy the generated `EBOOT.PBP` and the locally generated `title_screen.rgb565` into:

```text
ms0:/PSP/GAME/PM2PORT/EBOOT.PBP
ms0:/PSP/GAME/PM2PORT/title_screen.rgb565
```

The shell's visible prototype menu has `NEW GAME`, `CONTINUE`, and `EXIT`. Cross on the first two displays explicit “not implemented” status messages; Exit/Circle leaves the app. It is only a render/input smoke-test shell, not yet playable gameplay. The texture must be generated from the user's own extracted game files; it is not included in the source bundle.

## Repository layout

- `tools/`: LBX/TXT audit and extraction, PT1 converter, and PSP texture preparation.
- `psp/`: native title/menu shell source and PSPSDK Makefile.
- `tests/`: regression tests for the archive readers, script wrapper, and PT1 format.
- `data/`: hashes and metadata reports only; no original payloads.
- `docs/`: milestone reports, resource-format notes, source map, and the porting plan.

## Native-port constraint

The final product must be a PSP-native application. No DOSBox, PC-9801 emulator, x86 interpreter/recompiler, or original executable is included or required at runtime. The milestone 2 shell uses native PSP APIs, but the SDK is not installed here, so neither compilation nor PSP hardware testing has been claimed.


## Recent PSPDEV linker fix

The PSP Makefile now uses `-lpspgu -lpspsdk -lpspuser`; removed `-lpspiofilemgr` and `-lpsputils` because those standalone library names are absent from the current PSPDEV static SDK. The app's file-I/O imports use `-lpspuser`. Two regression tests guard this configuration. See [`docs/ci-build.md`](docs/ci-build.md).


## PSP shell troubleshooting

The native title shell resolves its asset directory from `argv[0]` and opens `title_screen.rgb565` relative to the EBOOT folder. The screen-space textured quad uses `GU_TRANSFORM_2D`; if the asset cannot be opened, the shell displays an on-screen diagnostic. CI fails builds that report PSPSDK import-stub fixup warnings.
