# Porting Plan: English Princess Maker 2 → Native PSP-1000

**Status:** Milestones 1–2 host-side analysis are complete. The repository now includes a validated PT1-to-PNG converter, RGB565 texture preparation, a native PSP title/menu shell source, and regression tests. The shell has **not** been compiled or run on PSP hardware because PSPSDK is not installed in this environment; gameplay implementation has not started.  
**Target deliverable:** a standalone `EBOOT.PBP` that runs the English edition as native PSP/Allegrex code on a PSP-1000.  
**Hard constraint:** no DOSBox, no PC-9801 emulator, no x86 emulator/recompiler, and no emulator bundled or required at runtime. The shipped game must implement the game's logic, rendering, input, audio, saving, and asset loading natively.

## 1. Decisions and acceptance criteria

### The porting strategy

Build a **native C/C++ reimplementation** of the game's runtime and gameplay semantics, using the released PC-9801 source as a behavioral/algorithm reference and the English DOS distribution as the English asset/content source. Port concepts and algorithms, not 8086 instructions or machine-dependent I/O. Use static inspection of the DOS executable only if needed to understand its formats or to resolve differences between editions; do not execute it as part of the final product.

This is the most realistic path because `PM2.EXE` in `Princess_Maker_2.zip` is an MZ/MS-DOS executable rather than Windows source code, and the PC-9801 source is 16-bit assembly. The supplied package does not contain C/C++ sources for the English build.

### Phase 0 execution update (2026-10-15)

The first audit validated all 57 English `.LBX` libraries (1,204 members, 11,415,378 payload bytes) and all 260 wrapped `.TXT` members (1,350,654 decoded bytes). Milestone 2 decoded 769 of the 771 supplied `.PT1` files into 3,645 records / 2,143 raster images or mask-image compositions, and reconstructed the 640×400 English title graphic plus a separate 640×400 opening scene. The native PSP source shell and RGB565 asset packer are now present. The image-reproduction portion of Gate 0 is demonstrated on the host, but Gate 0 as a whole remains open until the English event/gameplay data path is mapped. The eight `.GNX` files are save files per user confirmation and are out of scope; the native port will implement its own saves. PSPSDK is absent in this environment, so the new C shell has not been compiled or run on hardware.

### Definition of done

The port is only accepted when all of these are true:

1. It installs as a normal homebrew folder, for example `ms0:/PSP/GAME/PM2PSP/EBOOT.PBP`, and starts on a real PSP-1000.
2. The shipped EBOOT contains native PSP code. It has no dependency on DOSBox, an x86 interpreter, a PC-9801 emulator, Windows runtime DLLs, or the original executable.
3. The English edition's content and progression are preserved: new game/name entry, calendar, schedule selection, classes/jobs, stats and money, items/equipment, random and scripted events, shopping, vacations/adventures, harvest festival, save/load, and ending selection/results.
4. All required English text, graphics, music, and sound effects load through the native asset pipeline. No Japanese-only PC-9801 resources silently replace English content.
5. Saves survive power-off/restart; a malformed or interrupted save does not corrupt the only valid save.
6. It passes a gameplay regression suite and sustained tests on the actual PSP-1000, not just in a desktop emulator.
7. Any redistributed source/assets are covered by appropriate rights. The source repository's MIT license is **not** a blanket license for the game's art, script text, music, or trademark.

## 2. Archive findings that shape the work

### `PrincessMaker2xPC9801-main.zip`

- This is the **PC-9801 version's source**, primarily MASM-style 8086 assembly plus script files, not a portable engine.
- The source README says game/script text is mostly Shift-JIS and explains that character dialogue and important ending expressions are intentionally withheld.
- The major directories are useful as subsystem maps: `KOSO` (core and the `BB*` script/compiler/runtime modules), `KOSO2` (graphics, display, keyboard/mouse and ports), `KOSO3` (file access/EMS), `KOSO4` (window/UI modules), `KOSO5` (icons/palette), `KOSO6` (parameter/stat logic), `KOSO7` (RPG/adventure map), `KOSO8` (music/sound), `KOSO9` (name entry), `KOSO10` (ending), and `KOSOTEXT` / `KOSOTXT2` (game scripts/endings).
- `KOSO8` contains only its Makefile in the supplied tree. `KOSOTXT2` contains 28 files although the README describes 104 for that directory. Do not assume all game logic or ending cases are present in source.
- Source can explain game mechanics and the custom script language; do **not** copy PC-9801 video, interrupt, EMS, sound-driver, keyboard, or disk routines directly to PSP.

### `Princess_Maker_2.zip`

- The archive contains a DOS executable (`PM2.EXE`, MZ signature), DOS utilities (`DOSINST.EXE`, `PMDL.COM`), `PM2.CNF`, 57 `.LBX` files, eight `.GNX` files, and install/runtime artifacts including `PM2WINST.EXE` and `VBRUN300.DLL`.
- `README.TXT` tells the user to copy files to a DOS directory and launch `PM2`; this is not a Windows source tree.
- The user confirms that `.GNX` files are legacy save files. Their schema is not required for this port; implement a new versioned PSP save format instead. `.PT1` graphics and wrapped `.TXT` scripts have dedicated host-side tooling now.
- The `.LBX` total is about 11.4 MB in the provided archive. Do not assume the entire source package, the decoded assets, or the converted textures will fit in PSP-1000 RAM at once.
- `PMDL.COM` and the original DOS program are not PSP-compatible runtime modules. Reuse data only after the format and licensing are understood; implement audio playback through PSP-native APIs.

### `psp-developer-main.zip`

Use its guidance as project requirements, especially `SKILL.md` and these references: `build-toolchain.md`, `memory-map.md`, `file-io-memory-stick.md`, `rendering.md`, `textures-uv.md`, `audio.md`, `packaging-eboot.md`, `instrumentation.md`, and `real-hw-gotchas.md`.

Important target constraints from that guide: PSP-1000 has 32 MB main RAM, the normal display is 480×272, GE eDRAM is limited (assume 2 MB unless measured otherwise), and desktop-emulator memory/performance figures are not acceptance evidence. Use fixed pools and measured streaming/cache limits instead of allocating everything eagerly.

### Environment audit performed while writing this plan

The supplied `doctor.py --json` reports `make`, `ffmpeg`, Python, and Git present, but does not find the PSPDEV/PSPSDK toolchain, PPSSPP, or PSPLink. The plan must begin with toolchain setup and a native PSP smoke test; it must not assume those programs are installed in the eventual execution environment.

## 3. Technical architecture

Keep gameplay logic separate from PSP APIs so that it can be tested on the host without emulating the PC. Use C99 or conservative C++ with fixed-width integer types and explicit serialization. Avoid pulling in a large desktop game framework unless measurements establish a need for it.

```text
pm2-psp/
  src/core/       game state, calendar, schedules, stats, money, events, outcomes
  src/script/     English data/script reader; native command/event dispatch
  src/assets/     resource lookup, PT1/TXT readers, cache and decode interfaces
  src/platform/psp/ input, sceGu renderer, audio, clock/timing, Memory Stick saves
  tools/          inspect, extract, convert, validate and pack assets (host tools)
  tests/          unit tests, deterministic replays, asset-format fixtures, regression cases
  docs/           format notes, asset manifest, parity matrix, decisions, hardware test logs
  data/           generated native pack only; source game files stay outside the source tree
```

### Runtime modules

- **Game core:** deterministic state transitions for date/month/year, daughter attributes, cash/debt, stress/health, education/work outcomes, relationships, inventory/equipment, event flags, and final evaluation. Centralize random number generation so regression replays can seed it.
- **Script/event system:** first determine whether the English game's resources hold event scripts, compiled tables, or only assets. Implement the smallest compatible reader/dispatcher that the real data requires. Use PC-9801 `BB*` code and `KOSOTEXT` scripts to document semantics, but do not assume the DOS English format is byte-compatible with PC-9801 script binaries. Where source is incomplete, resolve gaps through resource analysis and static inspection, not fabricated dialogue or guessed ending rules.
- **Asset layer:** host-side extraction and conversion; a compact pack/index at runtime; bounded cache; explicit failures for missing, invalid, or out-of-range assets. Keep original filenames and hashes in a manifest for traceability.
- **Rendering:** native 2D composition using `sceGu` textured quads/sprites; use a 16-bit framebuffer to keep video memory low. Decode graphics off-device into PSP-ready formats (e.g., 16-bit textures or indexed textures where worthwhile). Preserve original proportions; use letterboxing if required rather than stretching portraits or UI. Determine the actual logical resolution and palette/alpha rules from the assets before locking scaling behavior.
- **Controls:** D-pad for navigation, Cross for confirm, Circle for cancel/back, Start for pause/menu, L/R for any useful page/tab or cursor acceleration. Make bindings consistent and record them in the in-game help screen.
- **Audio:** native PSP audio output only. Convert or decode source music/effects into PSP-ready assets during the host build. Stream long tracks and buffer short effects; do not run `PMDL.COM` or reproduce a DOS runtime. Verify looping, transitions, audio latency, and underruns on hardware.
- **Saves:** versioned, fixed-layout serialized game state; write a temporary file, flush/close, validate, then rename to commit. Keep at least one recoverable prior save or a two-slot journal. Use `sceIo`/PSP filesystem APIs and avoid opening a descriptor per asset.
- **Diagnostics:** build ID in every log, boot/session log, phase timings, peak allocations, texture/audio cache usage, save errors, and a crash/exception record. Keep instrumentation bounded so logging itself does not cause stalls.

## 4. Implementation phases

Each phase is a mergeable checkpoint. Do not start broad gameplay work until the resource-format risks in Phase 0 are understood.

### Phase 0 — Freeze inputs and resolve the high-risk unknowns

**Tasks**

1. Create immutable input manifests with SHA-256 for every archive and extracted file. Keep the original archives unchanged.
2. Create `docs/source-map.md`: module-to-purpose map, public-source gaps, all expected/released script filenames, and a list of English asset files.
3. Classify each `.LBX` member family by comparing headers, tails, offsets, lengths, and repeating records. Treat `.GNX` as legacy save files, not resources to decode; design a separate native save schema for this port.
4. Reverse-engineer one representative file from each content family before implementing a general decoder: title/menu graphics, portraits/character graphics, UI/font/text, map/adventure resources, schedule/job/event content, and audio/music data.
5. Do not assume the PC-9801 `FLIBREAD.ASM` archive format is the same as the English `.LBX` format. Its table convention is a lead for understanding the old toolchain, not proof of compatibility.
6. Determine the English build's logical graphics dimensions, palette/transparency conventions, fonts, audio format, and whether the relevant gameplay scripts/data can be recovered from the package.
7. Build a version-parity matrix: source-derived mechanics, decoded English data, and unresolved differences. Use static disassembly of `PM2.EXE` only where it answers a concrete question.
8. Add a license/provenance note. Separate tooling/code licenses from rights to game content; do not commit the supplied game assets or executable into a public repository by default.

**Deliverables**: input hashes; asset inventory; format notes with test fixtures; initial parity matrix; a list of blocked/missing resources. The title/opening graphics portion is achieved; audio/resource semantics and English gameplay/event-data mapping remain open.  
**Gate 0**: demonstrate successful extraction of enough assets to reproduce at least one English UI screen and identify the source of event/gameplay content. The screen-reproduction sub-gate is now met on the host. Gate 0 remains OPEN until the key English script/event/ending-data path is understood; do not pretend to have parity if it remains unresolved.

### Phase 1 — PSP build skeleton and real-hardware boot

**Current state:** `psp/src/main.c` and `psp/Makefile` now implement the first native title/menu shell and texture display path. This is source-only until PSPSDK is installed; the compilation and hardware acceptance gates below remain unmet.

**Tasks**

1. Install the open PSPDEV toolchain/PSPSDK from the official project: <https://pspdev.github.io/installation.html> and <https://github.com/pspdev/pspdev>.
2. Compile the existing `psp/Makefile` shell with the SDK's build rules; fix any API/link errors, add a build ID and bounded diagnostic log, then produce `EBOOT.PBP`.
3. Use normal PSP-1000 memory assumptions. Do not request a 64 MB large-memory mode as a requirement. Avoid kernel-only features and overclocking for the first release.
4. Run the skeleton through PPSSPP for fast functional checks if available, then launch it on the real PSP-1000 from the memory stick. PPSSPP is optional test infrastructure only; it is not part of the deliverable and its timing/memory measurements are not accepted.
5. Confirm the homebrew-launching firmware/setup, actual model, card path, and hardware transfer route before logging performance numbers.

**Deliverables**: reproducible build; native `EBOOT.PBP`; boot/input/exit logs from a PSP-1000.  
**Gate 1**: the PSP-1000 boots, accepts input, survives repeated exits/relaunches, and reports a unique build ID.

### Phase 2 — Host asset pipeline

**Current state:** `.LBX`/`.TXT` and `.PT1` inspection/conversion tools exist; the PT1 format has test fixtures, a per-image manifest, and full-dataset validation metadata. The title image converts into a PSP RGB565 texture. Audio and game-event resource families remain unresolved.

**Tasks**

1. Preserve the existing `tools/` readers and extend them by format rather than introducing parallel generic `pm2*` tools.
2. Reverse-engineer `.MMD`, `.M`, and `.BNK` with record-boundary checks, and determine their timing, loops, sample encoding, and resource cross-links.
3. Identify which `.TXT` streams or other members hold English event/gameplay data; map opcodes and parameter tables without inventing missing strings/outcomes.
4. Export decoded assets into review formats (PNG for graphics, structured JSON for non-proprietary metadata, WAV or another lossless intermediate for audio where decodable). Never rewrite the originals.
5. Generate PSP-ready resources: 16-bit or indexed textures, pre-packed sprites/atlases where useful, compact text/data tables, and loop/stream metadata. Include source hash and decode recipe in each metadata entry.
6. Add golden fixtures for known records and fuzz malformed headers, then build a compact runtime resource index with bounded caching and no file handle per asset.

**Deliverables**: reproducible extraction/pack build; asset manifest; representative decoded visual/audio samples; automated format tests.  
**Gate 2**: every asset required by the title, new game, core schedule UI, ordinary events, adventure, and ending selection resolves through the pack, with no decoder crashes on corrupt input.

### Phase 3 — Gameplay/state core and regression tests

**Tasks**

1. Define explicit structs/enums for game state and serialized saves; fixed-width integers, explicit signedness, known rounding/overflow rules, and no raw C struct dumps as save files.
2. Port or re-express the PC-9801 script semantics and parameter calculations in small functions. Begin with date progression, stat changes, money accounting, fatigue/stress/health, class/job effects, and schedule resolution.
3. Extract the English edition's actual tables, labels, event gates, and outcomes from the package where possible. Never substitute Japanese text or invent unavailable endings without a documented decision.
4. Build host unit tests for isolated calculations and deterministic replay tests for multi-month runs. Keep gameplay core independent of PSP-specific headers.
5. Track every unimplemented command/opcode/table entry from the `BB*` system and every unresolved file referenced by the scripts. Reject unknown commands in debug builds instead of silently skipping them.

**Deliverables**: tested state model; command/event inventory; deterministic replay fixtures; mechanics-parity report.  
**Gate 3**: calendar and schedule simulations give repeatable results, no undefined/overflow-dependent behavior remains in exercised paths, and source-vs-port differences are documented and justified.

### Phase 4 — Native renderer, UI and input

**Tasks**

1. Initialize a 480×272 display and 16-bit double buffer; 480×272×2×2 is about 522 KB for two framebuffer images. Avoid a depth buffer for the 2D UI unless measured necessary.
2. Implement blitting/sprite batching, clipping, palette/alpha handling, bitmap-font text, cursor/highlight, windows, fades, animation timing, and background redraw.
3. Determine whether the English edition's logical canvas is 320×200, 640×400, or another layout from actual assets/code; scale once from that logical canvas and preserve aspect ratio.
4. Recreate the title/start screen, name entry, main calendar/schedule, daughter profile, stat/equipment screens, event dialog/options, adventure map, festival, and ending pages.
5. Map PSP controls and test repeat/hold behavior. Add suspend/resume handling without losing game state.

**Deliverables**: representative English screens rendered natively; input map; screenshot/photo comparison set captured from the real device.  
**Gate 4**: all main screens are legible at 480×272, text never clips, selection works with the PSP controls, and repeated screen transitions do not leak memory.

### Phase 5 — Complete event, schedule, adventure and ending flows

**Tasks**

1. Connect UI choices to the state model and script/event dispatcher.
2. Port schedules, jobs and classes; completion/failure effects; events with conditions and flags; shop/inventory/equipment; vacations; adventure movement/encounters/rewards; harvest festival; year/month transitions; and ending calculation/presentation.
3. Reconcile branch conditions against the English content, not only the PC-9801 Japanese source. Build a coverage table listing every event/ending record and its trigger path.
4. Ensure random behavior uses a documented seed source, and let tests override the seed. Preserve gameplay ordering and rounding where source evidence supports it.
5. Add save checkpoints at safe transitions and verify continue/new-game/restart behavior.

**Deliverables**: end-to-end playable English campaign; event/ending coverage matrix; repeatable test replays for major branches.  
**Gate 5**: no known dangling event/script references; each discovered ending path is reachable in test fixtures; no key subsystem remains a placeholder.

### Phase 6 — Audio, save robustness and packaging

**Tasks**

1. Integrate native music/effect playback. Prefer small buffered effects and streamed/decoded music; bound the mixer, decoder and file buffers to the measured PSP-1000 budget.
2. Compare audio sources/converted audio for duration, loop points, pitch and transitions. Check resource permission before shipping music or art.
3. Implement atomic/checksummed saves, schema versioning, save rotation, and sensible error messages for full/unavailable Memory Stick storage.
4. Prepare `PARAM.SFO`, `ICON0.PNG` and optional menu artwork. Build the EBOOT with PSPSDK tools and validate its PBP members after packaging.
5. Keep game content on the user's Memory Stick install or include it in a local pack only where licensing permits. There must be no dependency on the original DOS files after the native pack is built.

**Deliverables**: native music/effects, resilient save/load, `EBOOT.PBP`, installation/readme, legal/provenance note, build instructions.  
**Gate 6**: a fresh install starts and plays without the original archives or DOS executable; save/load survives repeated power-off/restart tests; no music/asset I/O causes visible stalls.

### Phase 7 — PSP-1000 qualification and release candidate

**Tasks**

1. Profile on the PSP-1000 with phase timers for input/update/render/audio/I/O, heap high-water and largest-free-block logging, texture cache occupancy, open descriptors, and peak audio buffer use.
2. Keep decoded assets lazy. Add bounded LRU caches weighted by bytes, not entry count. Refuse or evict work safely before RAM exhaustion.
3. Resolve hardware-only failures: data-cache writeback before publishing CPU-built buffers, no CPU writes into GE-read memory before GE completion, correct display-list/texture lifetime, stack size, and suspend/resume cleanup.
4. Copy the release file-by-file to the card, hash it after copy, and safely eject the card. Record PSP model, firmware/homebrew setup, build ID, steps performed, and logs for each hardware test.
5. Run a long session with repeated screen changes, event chains, save/load, audio changes, adventure encounters, and exit/relaunch; inspect all memory and file errors.

**Deliverables**: real-hardware test report; final `EBOOT.PBP`; hashes; install and controls guide; open issues list.  
**Gate 7**: all acceptance criteria in Section 1 pass on PSP-1000; emulator-only success is not sufficient.

## 5. Test plan

### Functional matrix

- Boot/title/new game/continue/exit.
- Daughter name input, cursor movement, cancel/confirm, and saved name.
- Calendar progression across month/year boundaries, seasonal events, birthdays, and terminal age.
- Schedule selection for every known class/job; stat/money/fatigue/stress/health updates; success/failure paths.
- All event conditions, options, flags and chained events; random events tested with fixed seeds.
- Shop, purchase/sale, equipment, inventory limits, gifts and money edge cases.
- Every vacation/adventure region, movement bounds, encounters, combat/outcomes, rewards and return state.
- Harvest festival and the events around it.
- Save/load after ordinary turns and at sensitive transitions; corrupted save, full card, and missing file cases.
- Every discovered ending, ending summary, title return and new-game state reset.
- Music/effect start-stop, looping, fade, rapid transitions, suspend/resume and no-audio fallback behavior.

### Technical matrix

- Fuzz every resource parser with truncated headers, invalid offsets/lengths, duplicate IDs and unexpected record counts.
- Boot from a fresh install with no unpacked source folders and no original executable present.
- Measure RAM/cache/descriptor peaks on PSP-1000; use PPSSPP only for functional checks, never as the authority for memory, speed, or hardware correctness.
- Repeat cold boot, suspend/resume, forced exit and relaunch; verify the log includes the exact build ID and failure stage.
- Confirm the final EBOOT launches from the PSP menu under the intended homebrew-enabled firmware and does not require PSP-specific kernel or overclocking hacks.

## 6. Memory and performance rules for PSP-1000

1. Budget for the PSP-1000's 32 MB RAM and its smaller user partition. Measure free memory on the actual device at boot and at every content-heavy transition; do not rely on a generic allocation target.
2. Do not load every LBX and every decoded bitmap/audio track at launch. Read the index once, then load the screen/event group as needed and evict by byte budget.
3. Keep transient conversion off the PSP. Pre-decode/repack resources on the host; use fixed-size work buffers and bounded pools in the game.
4. Render in 2D with no depth buffer unless proven necessary. Keep VRAM use measured and below the actual available eDRAM.
5. No large synchronous resource conversion in the frame loop; batch Memory Stick requests and cache recent assets.
6. Logging must be bounded and should not write continuously to Memory Stick during normal play.
7. Do not enable “large memory” PSP build flags on the assumption that a PSP-1000 has 64 MB. Do not use overclocking as a substitute for profiling.

## 7. Rights, provenance and release hygiene

- Preserve the PC-9801 repository's license notice for code taken from that tree, but treat the game IP, character art, English dialogue, endings, music, sound, executable and logos as separate rights-controlled materials.
- The PC-9801 README explicitly attributes the game rights to Akai Takami / Yonago Gainax and says to obtain permission for commercial use. The English distribution's provenance does not by itself grant redistribution rights.
- Do not publish the supplied `.LBX`/`.GNX` files, original executable, original DLLs, or extracted copyrighted assets in a public source repository by default. Keep local asset inputs excluded, document hashes, and make the toolchain reproducible without embedding unauthorized files.
- The shipped EBOOT must never launch the DOS binary or include any emulator. Native test tools and format converters run on the development host, not on the PSP as an emulation layer.

## 8. First coding session checklist

- [x] Create repository skeleton and milestone notes.
- [x] Hash/list input archives and record metadata without bundling the game payloads.
- [x] Read the supplied source/readmes and PSP development references into project notes.
- [ ] Install PSPSDK and compile the current native `psp/` shell.
- [ ] Launch that EBOOT on a PSP-1000; the host-side preview alone is not hardware evidence.
- [x] Validate LBX/TXT tooling and add binary-layout fixtures; `.GNX` compatibility is intentionally out of scope.
- [x] Decode the English title screen end-to-end and produce a local RGB565 texture.
- [ ] Create `docs/parity-matrix.csv` with columns `feature`, `PC98 source evidence`, `English data evidence`, `implementation`, `test`, `status`.
- [ ] Implement one deterministic game-state transition with host unit tests before starting the full gameplay UI.

## References

- Supplied `PrincessMaker2xPC9801-main.zip`: `README.md`, `LICENSE`, `PM2/KOSO/BB*.ASM`, `PM2/KOSO3/FLIBREAD.ASM`, `PM2/KOSO6/PARAMETR.ASM` and related files, `PM2/KOSO7/`, `PM2/KOSOTEXT/`, `PM2/KOSOTXT2/`.
- Supplied English game archives: original `Princess_Maker_2.zip` and user-provided `prime2.zip` with `.LBX` contents converted to nested ZIPs; `README.TXT`, `PM2.EXE`, `PM2.CNF`, PT1/TXT/audio/data resources, and legacy `.GNX` save files. The native port does not need to decode `.GNX`.
- Supplied `psp-developer-main.zip`: `SKILL.md` and the PSP references listed in Section 2.
- PSPDEV / PSPSDK (current project documentation): <https://pspdev.github.io/installation.html>, <https://github.com/pspdev/pspdev>, <https://github.com/pspdev/pspsdk>.
- Public PC-9801 source project: <https://github.com/ritsuro/PrincessMaker2xPC9801>.
