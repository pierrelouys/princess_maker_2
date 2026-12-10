# TODO

The open work list of the project. Agents **read this file at the start of every session** and pick work from it (together with the
priorities in `docs/WORKFLOW.md`), and **maintain it**: add a task when you find one (a bug seen, a deviation you had to
leave, something you noticed and did not fix), update a task when you learn more, and move it to "Done" (with the date and what
changed) when it is finished. Do not mark a task done that was only written and not verified: say "written, not tested" instead.
Keep entries short. Newest findings go in the task they belong to, not in a new one.

Format: `- [ ] **Title** (area; targets) - what is wrong / what to do. Reference: where the original does it.`

## Open

- [ ] **Stuck walking in front of a sign** (RPG map, forest; all targets) - 2026-12-10: fix written, not tested (`src/musya.c`: marsh chip row, event cell pacing, `MAP_STRAT`; see WORKFLOW log). The lock was not reproduced; if it recurs, note which sign (its text), the keys held and whether the screen still animates. Reference: DOS `MUSYAE.COM` 0x1F7F, `KOSO7/VIEWMAP.ASM` `MAP_MOVE`.

- [ ] **Tab fast-forward is a build option** (debug aid; SDL and web) - 2026-12-01: compiled in only with `-DPM2_FASTFWD=ON`. `bash build.sh all` turns it on, `bash build.sh release` and the single-target builds leave it off (no Tab handling in C, Tab not mapped in `web/pm2.js`). Header `src/fastfwd.h`. Written, not tested. The PSP has none.

- [ ] **Harvest Festival tournament screen** (SSBATL / SSEV022 / SSEV023; all targets) - 2026-11-29: names (`SI = STR_WORK` text buffer handle fix in `bb.c`, 2026-11-29 third pass), arena y 54 from the EXE anime table (`anime.c`), doubled arena (`put_bg`) and window 12 text origin (EXE style table) written, not tested. Open: the DOS screen is 480 lines (frame bars at y -40 / 400), so the bottom of the SSTEXT frame (rows 400..412) and anything below row 400 is cut in the 400 line port; the 'which event' SLCT menu back colour (port 0/4 checker looks lighter than DOS); compare the arena again with a screenshot of the same opponent.

- [ ] **Adventure screen garbage** (cause found 2026-11-28: face frame save was 14 x 120, frame is 16 x 140; fixed in wingrp.c, written, not tested; the face windows of the text window in prims.c `WinDef` use 14 x 120 frames of their own and were not changed) (RPG map; all targets) - `adv_screen` shots: a twisted rope (hook under the gold box, runs down through the camp button) and an L-shaped thin black line remain on the right panel / left of the dialog box; not identified. Checked: not a record of FXYAJI / FXHPMP / FRMMSYAR / FRMMAINR (no thin tall record exists in any PT1), so it is probably a restore / copy smear (saved area of the face window, or a `gfx_copy` overlap). Next: log which windows (`TXOPEN` face, `WWIVENT`) are open when it shows, compare `gfx_get` / `gfx_put` rectangles with `WID_TEXT_OPEN` / `WID_TEXT_CLOSE` (`KOSO4/WIDTEXT.ASM`). WIDDIRSL buttons + cursor: written, not tested (2026-11-28).

- **Mouse cursor, remaining places** (written, not tested): the walking direction window (`WIDDIRSL`) is ported 2026-11-28 (written, not tested; hit test on the drawn rectangles); a click on empty space still chooses the highlighted item in every window; check the cursor on the PSP (GE path: `pointer_pre_present` before `gfxge_present_commands`, restore after the swap); other windows that call `MSCSRT` in the source (`WIDSLCT`, `WIDMULT`, `WIDAGE`, `WIDBLOOD` all covered or via `SLCT`) were not each compared.

- [ ] **SAS sound** (audio; PSP only) - sounds nothing like the original. Needs a careful review of `psp/src/sas.c` against the PSP
  SDK documents and headers (`pspsascore.h`, the sascore sample) and the PHD/PBD bank made by `tools/sf2_to_phd.py`: voice
  setup, pitch, ADSR, volume and fade, loop flags, sample rate, ADPCM encoding, how `mmd.c` drives it. The SAS is poorly
  documented, so use the SDK sources and samples in `pspsdk.zip` and do not guess: where something cannot be established,
  write down what was measured. Compare with a recording of the original (user-supplied WAVs) when available. The reference
  for what the music should sound like is the original game (DOS FM / `PMDL.COM`, MMD for General MIDI).
- [ ] **FM audio** (audio; all targets) - differs too much from the original in place (`src/pmd.c`: PMD / OPL emulation). Compare
  with recordings of the real game and with `PMDL.COM` (`disasm/PMDL.COM.asm`) and the PC-98 driver source: operator
  levels, envelope and key scaling, vibrato / LFO depth, tempo, fade, drum / effect parts. Earlier findings (see the work log of
  `docs/WORKFLOW.md`): upper partials 4 to 8 dB weak before `MOD_CYCLES` was set to 4, the recording runs about 3 % slower than
  the port, the original vibrato looks deeper, the low bands are 2 to 3 dB quiet.
- [ ] **FM opening song, remaining** (audio) - 2026-11-27: fades lengthened to the original 42 ticks and gain +2.4 dB (written, not tested). Still open: 100 to 126 Hz band 6 dB low and the 3 % slower tempo of the recording; if the user still hears a missing channel, name the bar / instrument so the part can be traced. Real game still fades about 1.7 s later (load time?).
- [ ] **EXE data tables and string buffers read by scripts** (scripts; all targets) - the port keeps no image of the EXE data
  segment, so a script that reads a table the EXE initialises gets 0 (a blank label, a missing word). Found and fixed so far:
  `DEF_STR_BROOD`, `DEF_STR_SIKYU` (profile), `DEF_STR_STAR` (guardian star name label), `NAME_FIRST` / `NAME_FAMILY`,
  `S_HEALTH_CARE`. Audit every one: (1) list all symbols of the EXE symbol table that have initial data in `PM2.EXE` or are
  pointers to buffers (`DEF_STR_LEVEL` is known to be unfilled); (2) grep the scripts of all `*.LBX` for each one; (3) fix those
  that scripts read, reading the values from `PM2.EXE` like `strtabs_init()` in `src/wingrp.c` (no new text); (4) look for the
  same class of bug in text pointers that scripts `STRCOPY` into. Then play through the places that show labels (status,
  profile, schedule, guardian star, tournament, ending) and compare with DOS screenshots.

- [ ] **Debug menu** (scripts; all targets) - 2026-11-30: as in the original: town list (KAIMONO) shows "Mad Eddy's" / "Beta Shop" when `mopi=1` in `PM2PORT.CFG` (shipped at the repo root); the port's SELECT / F1 chooser is removed; written, not tested. Old note (obsolete): Earlier note, written, not tested: check that `TEST` / `TEST02` run from the title
  without a started game (state set by PARAINIT) and that each function of them works (`TEST` has "Show faces", "Show ages",
  "Daughter faces", "Show paintings", "Marriage", "Harvest Festival", "Set ending..."; `TEST02` has the event flag / parameter
  windows `URAURA_*`). Fix what is silent or wrong against the scripts' own primitives. The two chooser labels are the port's own text.

- [ ] **All PSP rendering on the GE** (video; PSP only) - plan in `docs/GE-RENDERER-PLAN.md`. Step 0 done, step 1 (seam) and step 2
  (frame, final pass, clear, box; `gfx_ge.c`) written, not compiled. Step 3 (`ge_texcache.c`, `gfxb_put`) written, not compiled. Step 4 (text, `gfxb_glyph`) written, not compiled. Step 5 (surfaces, `gfxb_copy`) written, not compiled. Step 6 (box_xor, checker, bits_put) written, not compiled. Step 7 (saved areas, `gfxb_get`, `gfxb_pixel`, `girlwin.c` canvas) written, not compiled. Step 8 (dissolve, `gfxb_copy_masked`) written, not compiled. Step 9 (audit, `ge:` counters on the perf line) written, not compiled. All steps written: next is the first PSP build and playtest; report the log lines `ge: stub`, `ge: texcache`, `ge: saved areas` and the perf line. Open from step 7: `prims.c` `telop_put` reads `pix` of bank records on the CPU (wrong for a record made by `PTGT` on the PSP); saved areas are 2 bytes per pixel in RAM, watch memory.
  **Requirements for every agent that works on this task (set by the user, 2026-11-28):**
  1. **Read the PSP documents in full before planning or writing any GE code.** Not by keyword search or grep of snippets:
     `PSP_DOCS` graphics (`GE-Overview`, `libgu-Overview`, the `libgu-Reference` entries you use) and all of
     `psp-hardware/gpu` (ge-overview, display-lists, block-transfers, raster-pipeline, texture-cache, image-formats).
     A plan or change that rests on skimmed text is rejected. Cite the page for each design decision.
  2. **No VRAM stuffing.** VRAM holds render targets only (display buffers and drawing surfaces). Textures, CLUTs, vertex data,
     display lists, glyphs and saved areas live in main RAM: the GE reads them from there at a slightly reduced rate. Do not
     design around VRAM capacity. Source graphics go through the RAM texture cache of the plan, whose size the code
     decides and the perf log reports.
  3. **Zero CPU fallbacks on the PSP.** The CPU renderer is deleted from the PSP build. No old path, no side-by-side mode, no
     "temporary" CPU drawing, no CPU pixel readback of the screen (except the documented rare `gfx_pixel`). Every step
     replaces a stub outright. If something cannot be done on the GE, say so and ask; do not add a CPU workaround.
  The SDL target keeps `src/gfx_cpu.c`; that is the only CPU renderer left.

## Done

- [x] 2026-11-27 `@1..@9` text window switch (guard talk, `SCNCASTL`): `host_direct()` now selects the window (`prims.c`). Written, not tested in the game.
- [x] 2026-11-27 `DEF_STR_STAR[]` read from `PM2.EXE` (`wingrp.c` `strtabs_init()`): the "Saturn:" label of the guardian star window. Written, not tested in the game.

## From things_to_fix (2026-11-28)
- Catmull-Rom filter cost (PSP) [2026-11-29, written, not tested: log showed pass1 14.9 + final 13.6 ms per present; BOX final 7.8 ms from one wide sprite thrashing the 64-line texture cache -> `buf_strips`; pass H strips 40 px; centre tap without destination read; the rest is 1.45 M blended bilinear pixels, see WORKFLOW 2026-11-29. Next if still too slow: report the new `pass1` / `final` figures, then decide with the user]: rewritten as 15 full-width sprites instead of ~3500 one-pixel-wide ones (see WORKFLOW log 2026-11-28); written, not tested. Check the perf line `gpu=` with Filtering = Catmull-Rom (was ~160 to 184 ms per present). If still high, next suspects: `trim_slot2` / `restore_slot2` (512 KB copies per frame when slot 2 holds a surface) and the per-pixel cost of the 5-tap blended passes (~1.4 M pixels); `box` / `blend` are much cheaper.
- SAS sound effects: written, not tested (see WORKFLOW log 2026-11-28). Check on the PSP that effects sound with audio = SAS and that the music does not glitch while one plays.
- Mouse cursor no longer jumps on screen change; resettles on arrow press: written, not tested.
- Settings (filtering / audio) on the PSP is now reached only through the title menu "Settings" row (the debug chooser row is gone).
- Adventure screen (`adv_screen/bug.txt`): garbage elements (leftover portraits?), no cursor, direction buttons do not light up; fix against the DOS / PC-98 code (open).

## Web build (2026-11-29, written, never compiled or run)
- [ ] **First `bash build.sh web` and playtest in a browser** (`web/README.md`): that the two downloads exist (versions in `build.sh`), that every core source compiles for wasm32-wasi, the WASI call set in `web/pm2.js`, Asyncify speed / size, audio, mouse and touch, saves surviving a reload, IndexedDB size with all LBX plus the banks. Possible follow-ups: a zip picker, a phone-portrait layout, `fd_readdir`.
