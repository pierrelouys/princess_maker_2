# Princess Maker 2 engine (PSP, PC, browser)

A game engine that runs the English DOS release of *Princess Maker 2*, written in C. You supply the game's original data files; this
repository contains none of them.

It started from wanting to play this on a PSP-1000. DOSBox is possible on a PC but was never a good experience for me: too slow,
constant audio crackle. Full PC-98 emulation is out of reach for a PSP without heavy optimisation, and the only English version of the
game is the DOS one, so this is not an emulator and not a line-by-line port either.

## How it works

- The game's own scripts (the Princess BASIC `*.TXT` members inside the `*.LBX` libraries) run unmodified in an interpreter, `src/bb.c`.
- Every primitive those scripts call (`PIC`, `PTM`, `TXOPEN`, `CLENDER`, ...) is re-implemented as native C.
- The PC-98 assembly source ([ritsuro/PrincessMaker2xPC9801](https://github.com/ritsuro/PrincessMaker2xPC9801)) is used as the specification
  of what each primitive does. It is not translated.
- All game data is read directly from the DOS files: `*.LBX`, `LIBINDEX.DIR`, `PM2.EXE` and friends.

Because the engine is plain C behind one small platform layer (`src/platform.h`), it is easy to move between targets.

## Targets

| target | what | output | status |
|---|---|---|---|
| PSP | native, optimised: GE rendering, SAS audio | `EBOOT.PBP` | runs on real hardware (PSP-1000) |
| Windows | SDL2 | `pm2.exe` + `SDL2.dll` | builds from the same core |
| Browser | WebAssembly, no Emscripten, no SDL | `pm2_web/` | plays from any static web host |

The Android branch in `CMakeLists.txt` is an untested sketch.

## Audio

- **FM** (default): software emulation of the original PC-98/DOS FM music driver.
- **General MIDI** (PSP): the original game also shipped General MIDI music. On the PSP this uses the SAS (the sound core in the PSP's
  audio hardware) to play the samples. The SAS is only a mixer and voice engine; the sequencing is done by the port's own MMD player,
  since Sony's sequencer library is not part of the homebrew SDK. The sound bank is converted from the free TimGM6mb SoundFont.

Neither sounds like the original yet; this is tracked in `docs/TODO.md`.

## Running it

You need the English DOS game files. Put them in a `data/` folder next to the program (the folder that holds `LIBINDEX.DIR`).

- **PSP:** copy `psp/EBOOT.PBP` from the release to `ms0:/PSP/GAME/<any name>/` and put `data/` beside it. A custom firmware is required.
  The analog stick moves the mouse cursor used by some windows.
- **Windows:** run `pm2.exe` from the folder that contains `data/`, or set `PM2_DATA` to the folder with `LIBINDEX.DIR`.
- **Browser:** serve `web/` from any static host (`python3 -m http.server -d web` works locally). The page asks for the game files on the
  first visit and keeps them in your browser; nothing is uploaded.

Desktop controls: arrows = D-pad, Enter / Z / Space = Circle (confirm), X / Esc / Backspace = Cross (cancel), Tab = Start (skip),
C / V / Q / E = Triangle / Square / L / R, F11 or Alt+Enter = full screen. A game controller works too.

Settings are in the title menu and are saved to `PM2PORT.CFG` next to the program: audio (FM or GM), sound bank, units (metric or
imperial), screen filter, text softening and text scrolling.

## Building

```sh
./build.sh            # PSP: EBOOT.PBP
./build.sh win        # Windows: pm2.exe + SDL2.dll
./build.sh web        # browser: pm2_web/
./build.sh release    # all of the above (no debug aids), packaged in PRINCESS_MAKER_2/
./build.sh all        # like release but with the Tab fast-forward, then run the PSP build through PSPLink
./build.sh psplink    # PSPLink PRX staged in PM2_PSP/, no launch
./build.sh clean
```

- **PSP** needs the PSPDEV toolchain (`psp-config` on PATH) with `pspsascore.h`.
- **Windows** needs CMake, Ninja or Make, and SDL2: MSYS2 MINGW64 on Windows (`build.bat` starts it), or MinGW-w64 plus the SDL2 MinGW
  package when cross-compiling (set `SDL2_MINGW_DIR`).
- **Browser** needs CMake, a clang that targets WebAssembly with `wasm-ld`, a WASI sysroot and `wasm-opt`. Missing packages are installed
  with the system package manager. Details in `web/README.md`.

`PRINCESS_MAKER_2/` contains one folder per target built (`psp/`, `windows/`, `web/`), each with its own README, `LICENSE` and
`THIRD_PARTY_NOTICES.md`. It never contains game data. The PSPLink PRX is not part of it; PSPLink uses `PM2_PSP/` (see
`tools/psplink/README.md`).

`./build.sh all` builds the Windows and browser versions with a hold-Tab fast-forward debug aid (`-DPM2_FASTFWD=ON`); `release` and the
single-target builds leave it out.

More: `docs/targets.md` (target layout, adding a platform), `docs/WORKFLOW.md` (scope and priorities).

## Status

Work in progress. Not every script is wired in yet, and some branches stop with a "next script to port" message. `docs/recompile-indicator.md`
shows how much of the game has been recompiled so far, and `docs/TODO.md` lists the open work. Known gaps include audio fidelity and a few
screens that are written but not yet checked against the original.

## Licence and credits

Engine code: MIT, see `LICENSE`. The licence covers the code only, not the game's art, script, music or trademarks.

- [ritsuro/PrincessMaker2xPC9801](https://github.com/ritsuro/PrincessMaker2xPC9801): PC-9801 source used as the specification (MIT).
- TimGM6mb SoundFont by Tim Brechbill and David Bolton (GPL-2): the General MIDI bank is derived from it.
- SDL2 (zlib), linked for the Windows target.
- Binaryen's `wasm-opt` and wasi-libc, used to build the browser target.

Full notices: `THIRD_PARTY_NOTICES.md`.
