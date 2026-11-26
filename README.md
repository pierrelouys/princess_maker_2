# pm2 - port of Princess Maker 2 (DOS, English)

WORK IN PROGRESS. The PSP build before the split into `src/`, `psp/` and `sdl/` was built and run on a PSP; the split itself and the whole generic (SDL) target are written but not yet compiled (see `docs/wip-status.md`).
`docs/recompile-indicator.md` shows how much of the whole game has been recompiled so far.

What this is: a native port. It is not an emulator and not a machine-code recompilation. The original Princess BASIC
scripts (the `*.TXT` members of the English DOS `*.LBX` libraries) run unmodified in the interpreter `src/bb.c`; every
primitive they call (`PIC`, `PTM`, `TXOPEN`, `CLENDER`, ...) is re-implemented as native C. The PC-98 assembly source is the
**specification** of what each primitive does, not code to translate. All data is read straight from the original DOS files
(`data/` next to the program: `*.LBX`, `LIBINDEX.DIR`, `PM2.EXE`).

Order of work (details in `docs/AGENTS.md`, "Priorities"): first the silent calls inside the scripts that are already wired in,
then wiring in the next script, then everything else. Progress is measured by what runs end to end, because the user compiles
and playtests after every merge.

Two targets share one core (`src/`):

| target | what | where | result |
|---|---|---|---|
| generic | multiplatform SDL2 target: Windows 10 first, Android and others later | `sdl/`, `CMakeLists.txt` | `pm2.exe` + `SDL2.dll` |
| PSP | the specific, optimized target (native PSP) | `psp/` | `EBOOT.PBP` |

PSP-only code is behind `#ifdef PSP` or lives in `psp/`.

Build: `./build.sh` (both), `./build.sh win`, `./build.sh psp`; on Windows `build.bat` (needs MSYS2, see the
comments in the script). Results land in the project root, next to `data/`. Details: `docs/targets.md`.

PSPLINK (PSP only): `./tools/psplink/run.sh` builds the PRX and EBOOT from the same objects and stages `PM2_PSP/`; see `tools/psplink/README.md`.

Several agents work on this repo in parallel. Who owns what, and the rules for shared files: `docs/AGENTS.md`.
