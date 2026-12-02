# Targets

## Layout
- `src/`      shared core. Talks to the machine only through `src/platform.h` (video, input, timing, audio, folder
              listing) and `src/log.h`.
- `psp/`      native PSP: `Makefile`, `src/platform_psp.c`, `src/log_psp.c`.
- `src/`      the generic target is the shared code plus its SDL2 backend `platform_sdl.c`, `log_sdl.c` (no own folder: only the PSP is a separate platform). Built by `../CMakeLists.txt`.
- `build.sh`, `build.bat`, `cmake/mingw-w64-x86_64.cmake`, `cmake/wasi.cmake`: build scripts (`bash build.sh web`: browser target, see `web/README.md`).

PSP-only code inside shared files is under `#ifdef PSP` (defined by `psp/Makefile`, and by `common.h` when the
compiler defines `__PSP__`). SDL-only code is under `PM2_SDL` (defined by CMake); today that is the
`SDL.h` include in `main.c`, which maps `main` to `SDL_main`.

## What each target is for
- generic (SDL2): the multiplatform target. Windows 10 first; Android and others later. It is also the easiest one to
  playtest on a PC.
- PSP: the specific, optimized target. It may use hardware that the generic one does not have (GU, sceSasCore, ...).
- Game behaviour lives in `src/` and must be identical on both. Only what depends on speed or hardware (video output,
  audio mixing, input, memory, timing source) may differ, behind `src/platform.h` or in `psp/`.
- The core is a native engine that runs the original scripts; it is not an emulator or a machine-code recompilation (see
  `README.md`).

## Building
`bash build.sh [psp|win|web|all|release|psplink|clean]` (default: psp; `release` builds everything and packages `PRINCESS_MAKER_2_YYYYMMDD/`; `all` also builds the Tab fast-forward debug aid into win / web and launches the PSP build through PSPLINK)

- psp: needs the PSPDEV toolchain (`psp-config` on PATH) with sceSasCore support (`pspsascore.h`, `-lpspsascore`). Output: `EBOOT.PBP` in the project root.
- win on Windows: install MSYS2, then in a MINGW64 shell
  `pacman -S --needed mingw-w64-x86_64-gcc mingw-w64-x86_64-cmake mingw-w64-x86_64-ninja mingw-w64-x86_64-SDL2`.
  `build.bat` starts that shell for you (set `MSYS2_ROOT` if MSYS2 is not in `C:\msys64`).
- win cross-compiled from Linux/macOS: MinGW-w64 plus the SDL2 mingw development package; set `SDL2_MINGW_DIR`
  to its `x86_64-w64-mingw32` folder (default when unset: `/mnt/c/SDL2/x86_64-w64-mingw32`).
- Output: `pm2.exe` and `SDL2.dll` in the project root. Run it from there, or set `PM2_DATA` to the folder that
  holds `LIBINDEX.DIR`.

## PSPLINK
`bash build.sh psplink` or `bash tools/psplink/run.sh [--build-only]` (PSP target only; docs in `tools/psplink/README.md`): compiles the PSP
objects once (`make -C psp objs`, `-j$(nproc)`), links a PRX (PSPSDK PRX linker script) and a plain ELF -> `EBOOT.PBP` from the same
objects (only the link step differs), and stages `PM2_PSP/` = `host0:/`: `PM2PORT.prx`, `PM2PORT.elf` (symbols), `EBOOT.PBP`,
`README.md`, `data/`. Without `--build-only` it starts `usbhostfs_pc`, does `cd host0:/` (the game finds `data/` through cwd),
`ldstart host0:/PM2PORT.prx` and follows `pm2_log.txt`. `tools/psplink/attach-psp-wsl.ps1` (WSL2 USB passthrough) stays.
Not compiled or run yet.

## Settings and diagnostics
`PM2PORT.CFG` (plain text, relative path, next to the EBOOT / PRX / exe): `audio=fm|sas`, `log=on|off`; the title menu's Settings
window edits it. With `log=on` the PSP build writes `pm2_log.txt` and one `[PM2-DIAG] perf:` line per second (fps, ms/frame per
cost centre adding up to the total, free memory); see `docs/wip-status.md`.

## Generic target controls
Arrows = D-pad; Enter, Z or Space = CIRCLE (choose); X, Esc or Backspace = CROSS (cancel); Tab = START (skip);
C, V, Q, E = TRIANGLE, SQUARE, L, R. F11 or Alt+Enter = full screen.
Game controller: D-pad, B = CIRCLE, A = CROSS, Y = TRIANGLE, X = SQUARE, shoulders, Start, Back.

## Adding a platform
Implement every function in `src/platform.h` and `src/log.h` and add the file list to the build. Audio: open an
output at `PMD_RATE`, 16-bit stereo, and call `pmd_mix(buf, frames)` from its thread or callback. The button
bits are the `PM2_BTN_*` values.

## Android (not done)
`CMakeLists.txt` has an `ANDROID` branch that builds a shared library called `main`, which is what SDL's Android
project template loads. It is an untested sketch. Still to do: take the SDL2 source into the Android template,
decide where the game files live (`plat_data_dir` looks in the app's external storage folder, `data/`), and add
touch input (nothing maps touches to buttons yet).

## Not done in either target
The split of the PSP code into `src/` and `psp/` and the SDL target are not compiled yet. The SDL backend has not been run; its key map, the 4:3 option and the audio callback
are untested. The recompile indicator is unaffected by this slice (no game code was ported).
