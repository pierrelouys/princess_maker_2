# Browser build

`bash build.sh web` (also part of `bash build.sh all` / `bash build.sh release`; on Windows `build.bat web`) writes `pm2_web/`: `index.html`, `pm2.js`, `pm2.wasm`, `data/PM2GM*.PHD/.PBD` (the sound banks, copied from `assets/`), `favicon.png`, `apple-touch-icon.png` (the icons made from `assets/icon_original.png`).
Put that folder on any static host (GitHub Pages works: no special headers, no service worker, no server code) or try it locally with
`python3 -m http.server -d pm2_web`.

**Dependencies:** a clang that targets WebAssembly (with `wasm-ld`), a WASI sysroot (wasi-libc) and binaryen's `wasm-opt`, plus cmake and
make or ninja. `build.sh` uses what the system has and installs only what is missing with the system package manager (apt, dnf, pacman,
brew): `clang lld wasi-libc` + the wasm32 runtime, and `binaryen`. `WASI_SDK`, `WASI_CC` + `WASI_SYSROOT`, `WASM_OPT` point at your own. No
Emscripten, no SDL, no Node.

**How it works**
- Same game code as the other targets; only the platform layer differs: `src/platform_web.c` (platform.h without SDL).
- The game's loops block. `wasm-opt --asyncify` makes the program suspendable at one import, `js_yield()`, which `plat_frame()` calls every
  frame. `pm2.js` unwinds the stack there, lets the browser run (input, audio, drawing), and rewinds.
- `fopen()` is WASI; `pm2.js` implements the few calls on an in-memory file store. On the first visit the page fetches the sound banks from its own `data/` and asks for the DOS game files (a folder,
  files, a `.zip` of the game folder, or drop them; a zip is unpacked in the browser with `DecompressionStream`, and the folder inside it that
  holds `LIBINDEX.DIR` becomes `data/`); they and the saves / `PM2PORT.CFG` are kept in IndexedDB (nothing is uploaded, no game file is part of the site). The log
  file is not kept.
- Keyboard as the desktop build (arrows, Z / Space / Enter = OK, X = cancel, `;` / Esc = skip, F1 = debug), mouse, touch (a touch is a left
  click; a pad with arrows, OK, X and Skip is shown on touch devices), gamepad (standard mapping).
- Settings > Filtering switches the canvas between pixelated and smooth scaling (the browser scales).

Not verified (nothing was compiled or run when this was written): see `docs/TODO.md`.
