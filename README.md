# pm2 - port of Princess Maker 2 (DOS, English)

WORK IN PROGRESS. The PSP build before the split into `src/`, `psp/` and `sdl/` was built and run on a PSP; the split itself and the whole generic (SDL) target are written but not yet compiled (see `docs/wip-status.md`).
`docs/recompile-indicator.md` shows how much of the whole game has been recompiled so far.

Approach: port the engine, run the original Princess BASIC scripts unmodified, read all data straight from
the original DOS files (`data/` next to the program: `*.LBX`, `LIBINDEX.DIR`, `PM2.EXE`).

Two targets share one core (`src/`):

| target | what | where | result |
|---|---|---|---|
| generic | SDL2, runs on Windows 10; portable to Android and others | `sdl/`, `CMakeLists.txt` | `pm2.exe` + `SDL2.dll` |
| PSP | native PSP | `psp/` | `EBOOT.PBP` |

PSP-only code is behind `#ifdef PSP` or lives in `psp/`.

Build: `./build.sh` (both), `./build.sh win`, `./build.sh psp`; on Windows `build.bat` (needs MSYS2, see the
comments in the script). Results land in the project root, next to `data/`. Details: `docs/targets.md`.
