# WIP status

## Direction (read first; set by the user)
The port is a native C engine: the original scripts run unmodified in `src/bb.c` and every primitive is re-implemented in C.
The PC-98 assembly is the specification of what a primitive does, not code to translate (no planes, segments or VRAM
offsets). The user compiles and playtests after every merge, so the work is ordered by what runs end to end:
1. Silent calls inside the wired scripts (`WIRED` in `src/prims.c`: PARAINIT, OPENING, MAINEVNT, MAINBORN, MAINLOOP).
   The live list is "Gaps inside the wired scripts" in `docs/recompile-indicator.md`.
2. Wiring in the next script (add its name to `WIRED`). Scripts that a wired one `LOAD`s and that are already mostly native go first.
3. Everything else (primitives no wired script calls): only on the user's say-so, or as the last thing a script about to be wired needs.

Measured when this was written (indicator at 10.1%): the five wired scripts make 1,021 primitive calls and are about 85% native by
call count; 158 calls are silent or partial. Biggest: `PARC` 29 and `PIC` 25 (both only partial in functions the wired scripts never
call: they call PARC 1/2/3/4 and PIC 15/16/18/19, which exist), `CLENDER` 23, `WWPROF` 15, `ITEMPRN` 12, `MUSIC` 10, `WWGIRL` 10,
`TXF` 8. Scripts directly `LOAD`ed by the wired ones and mostly native already (candidates for wiring): `EVNT015` (438 calls, 95%),
`SCNGIRL` (300, 99%), `SSRUNS` (420, 94%), `SCNCASTL` (255, 97%), `KAIMONO` (255, 86%), `SCNSYUGO` (226, 82%), the other `EVNT0xx`
(82 to 98%). Their missing calls are mostly `MUSIC`, `WWIVENT`, `WWPROF`, `ITEMPRN`, `CLENDER`. The wiring plan is in
`docs/WORKFLOW.md`. The pattern put family (`PTM`, `PIC` 8..13) is used by none of the wired scripts: see "Parked" below.

## GM bank conversion (2026-11-27; tool only, no game code touched, nothing compiled)
- Measured offline against the original recording of the intro (`G2.MMD`, found by note-onset correlation with `orig.wav`) with a host model of
  bank + MMD player + `sas.c` voice logic: the model reproduces the PSP capture (rms 2145 vs 1832), so the SAS side does what the code says, and the
  bank's spectral shape is within about 3 dB of the original per octave. What is missing is mostly level.
- `tools/sf2_to_phd.py`: (1) loops longer than 8192 samples after tiling were stretched alone, which detuned the sustained part against the attack
  (164 of 470 looped waveforms, median 2 cents, up to 45); the whole waveform is now stretched and its rate corrected, so pitch is exact.
  (2) `initialAttenuation` is applied at 0.4 (`ATT_SCALE`, E-mu convention), +1.6 dB overall in the model. `data/PM2GM.PHD/.PBD` rebuilt from TimGM6mb.sf2.
- Still open: the remaining ~8 dB is the gain law in `sas.c` (velocity, channel volume, expression squared, `MASTER` 0.35); not changed.
- Real cause of "nothing like the original" (measured on the captures, not a level matter): pitch (chroma 0.78) and rhythm of the PSP capture match the original, and
  its onset shapes match the host model, but the original keeps a continuous sustained wash in every band (energy 160 ms after an onset still 55% of peak
  in the 3-8 kHz band, PSP 25%; 300 ms retention 0.75-0.85 vs 0.45-0.8): the GM module's reverb. `sas.c` had the SAS effect unit switched off. Now: effect
  type Hall, dry + wet on, effect volume max, per-voice send = dry * CC91 (default 40) * 1.6 (`REV_K`), CC91 handled. Values are untuned; checked with
  `gcc -fsyntax-only` against stub PSP headers + the SDK's `pspsascore.h` only.
- Recompile indicator unchanged (no primitive added or removed).

## GE rendering path, step 1: all drawing through `gfx_*` (2026-11-27; only `gcc -fsyntax-only -Wall -Wextra` run, not linked or run)
Goal: the PSP renders entirely on the GE (PSP-only backend, step 2). Step 1 makes that possible: no file outside `gfx.c` touches pixel memory any more.
- `gfx.h` new: surfaces (`GFX_SCREEN`, `GFX_VIRT`, `GFX_PLANE_A`, `GFX_PLANE_B`, `gfx_set_target`), `gfx_copy`, `gfx_copy_masked` (dissolve step), `gfx_put_clip`,
  `gfx_checker`, `gfx_box_xor`, `gfx_pixel`, `gfx_text_or`, `gfx_bits_put`. The software versions are in `gfx.c` and are what SDL uses.
- Converted: `anime.c` (planes are surfaces; no `g_plane`), `vvram.c` (11/12 switch the target, no 256 KB swaps, no `g_save`), `dsksel`, `itemwin`, `loadscr`,
  `wingrp` (checker, `text_or`), `tour` (xor box), `namein` (pixel), `ending` (bit 1 plane), `musya` (chip put), `prims.c` (telop bit 3, window scroll).
- Deviation: while PIC 11 has the virtual plane as target, the screen keeps being shown (the old code showed the plane). Checker colours are masked to 4 bits.
- Not verified: nothing run. Look at: anime windows, PIC 8..13 dissolve, ending typewriter, telop scroll, name input background colour.
- Recompile indicator unaffected (no game code ported).

## Text pause and age input (2026-11-26; nothing compiled, not even -fsyntax-only)
- `@P` (`pause_wait`, `prims.c`) = `WID_TEXT_PAUSE` -> `MSWWAT`: waits for a new CIRCLE / CROSS press and nothing else. It used to end on
  `timer_done()` (a stale TIMER1 deadline, so it never waited) or on `g_skip` (set by any START, cleared only by PARC(4)). A marker blinks
  every 20 ticks at the bottom centre of the text frame: the original cursor images `CUSDAT_ON` / `CUSDAT_OFF` of `VMUSCR2.ASM` (32 x 12, planes + mask, tables in `prims.c`), alternated as `MSWWAT` does.
- `@C` = `WID_TEXT_CLR` -> `TKTCLR`: clears the text only. It used to wait too; the original does not.
- Open: `g_skip` still sticks after START in a menu and then cuts `WAIT1` / ending waits short.
- Select windows (title menu and every SLCT / SLCTX): the cursor is the original mouse pointer `MUSCURSOLE` of `VMUSCOR.ASM` (32 x 32, planes + mask, table `MUS_CURSOR` in `prims.c`), put on the chosen row with its tip at the right end of the row. It replaces the gold arrowhead stand-in. Without a mouse the position is a choice of this port.
- Main screen: the guardian star icon (`ICON` 88..97 = `ICON88`, ten 32 x 32 records compiled into `PM2.EXE`, found at file offset 0x22CC0 by its record chain; `icon88_load` in `profwin.c`) is drawn now. The wall painting `P001..P006` is put at (46 columns, 34) like `PIC(1)`; before it was put at the file's own origin (0,0) and clipped away (`girlwin.c`).
- Age input (`age_select`, `namein.c`): two digits, LEFT/RIGHT choose the digit, UP/DOWN change it (tens 1..9, units 0..9, wrapping).
- Recompile indicator unchanged (no primitive added or removed).

## Title screen look (2026-11-26; nothing compiled)
- Resolution unchanged (640x400, all targets). The English original is 640x480: a 40-line bar above (`FRMMAINU`, the logo) and below
  (`FRMMAIND`) the 400-line area (OPENING even boxes y -40..440). Only PARAINIT's title is adapted: after its full-screen
  `PIC(18,0,0,639,393,0)` the bars are put on rows 0..39 / 360..399 (`mainscr_title_bars`, `mainscr.c`), and the title's `PIC(15)` text
  and select window move up by `MAINSCR_TITLE_DY` (-40) so they fit between the bars (`title_dy()` in `prims.c`, only while the
  script is PARAINIT and until the next GRPCLS). This also covers the strip at rows 394..399 that used to show frame leftovers.
- Select window (`slc_run`, all SLCT/SLCTX): gold frame over the dark checker (`wingrp_frame_gold`), 20 columns wide at least,
  30 + 20 px per row, no highlight bar; a gold cursor arrowhead right of the window marks the chosen row. The original's cursor
  sprite (the mouse driver's own) is not in the data files, so the arrowhead is a stand-in. Settings entry kept.
- Indicator unchanged (no primitive added or removed).

## Ending chain wired (2026-11-26; nothing compiled)
- `PALET_SETONLY(rec, table)` is new in `game.c`. It is not in the PC-98 source; it is an English-build primitive and was read
  from the machine code of `PM2.EXE` (handler 0xC0F -> 0x305A, code segment 0x392, file offset 0x1410 + 0x392 * 16): the same
  steps as `PT_PALET_SET` (KOSO4/PICTUER.ASM) but the palette table number is the second argument and `NORMIN` is not called.
  Table 0 is the base palette; table 1 is stored for `EFC(14,1,0)`, which is not ported (EETN03, 04, 07, 08, 09).
- All 92 `EE*` scripts are in `WIRED` (EECALC -> EEGIRL / EEGIRB / EEGIRC / EEWK74 -> EEWORK -> EEWKxx, EETNxx, EEALLE ->
  EESTAF). None of them calls an unbound primitive any more. Indicator 26.2% -> 42.3% (scripts 29.4% -> 61.8%).
- Not seen by the indicator, because it counts a partial primitive as a whole: the ending set still calls `EFC` 14 (5), 21 (1),
  22 (4), 23 (4) = palette animation effects, `PARC(2,n)` with n = 4, 8, 12, 13, 18, 19 (21 calls), `TXF` 4, 5, 6, 7, 8,
  `MUSIC(6)` (18, sound effects) and `PIC(20)` (1). They are silent no-ops now; the run goes on.
- `EETNMT` loads `EETN01`, `EETN02` (WORK_KIND 3, works 1 to 23), `EETN05` and `EETN06`. These four scripts are not in the
  shipped data (not in `LIBINDEX.DIR`, in no `.LBX`), so those branches stop the run at "Next script to port" whatever is done.
- `TEST` is wired too: its first lines play music and `LOAD("MAINLOOP")`, so `EEWORK -> TEST -> MAINLOOP` is how the game goes on after
  the ending. Its `*START` menu (Test, Fortune Teller, Show faces, ...) is a developer menu that the English build still contains.
  `TEST02` is another one (event flags, skip month / year, choose tournament). New for them: `PRV` and `LLF` (debug print, in
  `helpers.c`, read from PM2.EXE: PRV writes to the log, LLF does nothing) and `PIC(1..5)` (room picture, girl picture, `girlwin_pic()`).
  Then `TEST04`, `TEST05`, `EVNT023`, `EVNT039`, `SSEV023` and `SSBATL` became reachable and have no unbound primitive; wired.
- Exits left: `RPGRUN` (`WWMUSYA` 26 calls: the RPG window, judging by the name MUSYA the warrior-training part), `SSTOUR` (`WWTOUR` 34 calls: the
  tournament window), and `EETN01`, `EETN02`, `EETN05`, `EETN06` (not in the data, see above).

## PSPLINK added (2026-11-26; nothing compiled)
`tools/psplink/` (run.sh, README, WSL/udev helpers, `attach-psp-wsl.ps1` kept), `objs` target in `psp/Makefile`, `./build.sh psplink`,
`PM2_PSP/` staging folder (gitignored). See `docs/targets.md`, "PSPLINK". No game code changed: the recompile indicator is unchanged (55.5%).

## Settings file, log switch, perf line, PSP libs (2026-11-26; nothing compiled)
- `src/settings.c/.h`: `PM2PORT.CFG`, plain text, RELATIVE path (folder of the EBOOT / PRX / exe; `host0:/` under PSPLINK):
  `audio=fm|sas`, `log=on|off`. Loaded first thing in `main` (before `log_init`). The audio key moved here from `music.c`
  (it used to live in the game folder). Settings menu (title menu -> Settings) has a new row `Logging: On/Off`; every change saves.
- Log off = no file is created or written, no watchdog, no perf accounting. Switching on at run time opens/truncates `pm2_log.txt`.
- `src/perf.c/.h`: main-thread time attribution. Each microsecond between two reports goes to exactly one bucket (nested = exclusive),
  so the buckets add up to `total` (printed with cumulative rounding, so the printed numbers add up too). One line per second:
  `[PM2-DIAG] perf: t= fps= | ms/frame: total= other= input= blit= text= pt1= io= upload= draw= gpu= vsync= present= audio_sync= log=
  | steps= blits= kpx= reads= presents= | audio thread (not in total) ms/s: synth= wait= | free= top_block= in_use= arena=`.
  Frame = one `plat_frame` (or flush that redraws). `other` = script interpreter + primitives + game logic (not split yet:
  first run decides whether it needs per-primitive sampling). `steps` = interpreter steps per frame.
- PSP link: `-lpspdebug -lpspnet -lpspnet_apctl` dropped (build.mak appends them to LIBS; `psp/Makefile` overrides LIBS after the include).

## Two targets (this slice)
The project now builds two ways from one shared game core:
- `src/` shared core: interpreter, primitives, calendar, music synth, file access, drawing. No console SDK calls.
- `psp/` native PSP target: `psp/Makefile`, `psp/src/platform_psp.c` (GU video, pad, timing, exit callback, sceAudio
  thread, folder listing) and `psp/src/log_psp.c`. PSP-only code in shared files is behind `#ifdef PSP`
  (`main.c` module info only).
- `sdl/` generic target (SDL2; Windows 10 first, Android and others later): `sdl/platform_sdl.c`, `sdl/log_sdl.c`,
  built through `CMakeLists.txt`.
- `build.sh` / `build.bat` build both. The split and the SDL target are not compiled yet. See `docs/targets.md`.
- The seam is `src/platform.h`. New there: `PM2_BTN_*` button bits (same values as the PSP ones),
  `plat_time_us`, `plat_sleep_us`, `plat_data_dir`, `plat_list_dir`, `plat_audio_open/close`. `pmd.c` no longer
  touches sceAudio; the platform audio thread or callback calls `pmd_mix()`.
- Behaviour on the PSP is meant to be unchanged; the changes there are moves and the new indirection.

## Done (src, shared core)
- `fs.c`      LIBINDEX.DIR wildcard resolver (same rules as DSKCH2.ASM) + LBX member reader.
               Logic checked in a Python port: 1197/1204 members resolve to their own library
               (the 7 others are names duplicated across libraries; first match wins, as in the original).
- `pt1.c`     PT1 decoder (type 2/3 images, mask pairing, type 4 palette records). Logic checked against
               `tools/pt1_to_png.py` on all 771 PT1 members.
- `gfx.c`     640x400 16-colour indexed screen, put/get/box/text, HSB palette records -> RGB, fade level.
               Font: 8x8 ASCII table found inside PM2.EXE, drawn 8x16 (stand-in; not confirmed as the in-game font).
- `platform_psp.c` (psp/src) PSP GU output (two 320x400 T8 textures + shared CLUT), pad, timing, exit callback, audio thread.
- `platform_sdl.c` (sdl/) SDL2 window with the 640x400 screen as one streaming texture, keyboard and game controller, 60 Hz pacing, audio callback.
- `symtab.c`  Builtin symbol table read from PM2.EXE (English build has 327 names; data vs code by segment).
- `bb.h`      Interpreter interface.

- `bb.c`      Script unlock (LZ + KANFUKU + UNPACHANKA), loader, label/depth index and the interpreter.
               Lines are parsed as they run (same grammar as `tools/bbcheck.py`), not compiled to a binary stream.
- `prims.c`   The 22 primitives OPENING.TXT calls (STRSCLEAR GRPCLS TIMER1 PARC LOAD EFC PIC PTBK PTLD PTLA PTCLR
               PTGT PTX PTMF PTPLT EDTX TXLC TXOPEN TXCLOSE TXFACE TXT TXA), the print/direct hooks, and native
               versions of the ENDING.COM calls PARC(2,5/6/9/10/11/14/15/16/17).
- `main.c`    Entry point: init, then runs PARAINIT (title pictures, starting values, then OPENING and MAINEVNT). The
               closing note names the first script that is not wired up yet. The hand-written splash is gone.
- `calendar.c` Date rules ported from KOSO4/WIDCLEND.ASM: leap year, weekday, season and day flags, next day,
               ages, next month, "today" and special days (CLENDER 3, 4, 5, 6, 8, 11). Original quirks kept (see below).
               `tools/calcheck.py` mirrors it for `tests/test_calendar.py`.
- `game.c`    RANDAM (original scaling over a non-repeating 1..200 bag), CLENDER dispatch, STRCOPY (text buffers in
               variables), IRAND2, P1X100, GOLDADD (cap 100000000), TXF 1/2/3/7/9/10/11/12 (arguments of 1, 7 and 9 are in BX; an earlier version read AX), PALET_SET, FFDISK, silent PLAY/MUSIC.
- `bb.c`      Now records which variable each call argument came from (`bb_arg_addr`), needed by STRCOPY/TXA, and has
               `bb_note_unimplemented` for partly ported primitives.
- `prims.c`   LOAD runs PARAINIT, OPENING, MAINEVNT, MAINBORN and MAINLOOP and stops at any other script (see `WIRED`); WAIT1, END; TXA prints
               STRCOPY text buffers. TXGIRL (FACE10x/FACE14x by age). The main screen child DSKTOOL.COM (PARC(1) remembers
               which child was loaded): PARC(2,101) is the command window (WIDCMND.ASM layout, D-pad + CIRCLE),
               PARC(2,102) switches buttons off, 201-203 answer "user disk present". Also TXLF, TXGOLD, TXPOINT (plain digits, "G" after gold) and the selection menu SLCT/SLCTX/SLCPOS
               (up/down, CIRCLE chooses, CROSS cancels except in SLCTX; result in ISLCT and DX).
- `pt1.c`     Now also keeps the raw record numbering (masks and palettes count) used by PTX/PTMF/PTPLT.
- `tools/bbtrace.py`  Host-side trace that mirrors `bb.c` statement by statement. `OPENING.TXT` runs to
               `LOAD("MAINEVNT")` (461 primitive calls, 1515 line steps) with the expected argument values.

- `loadscr.c` Start-up "reading data" window of the original (framed box, library member names in three columns, twelve per page; measured on a screenshot of the DOS build). `fs_preload` opens every `.LBX` and feeds it the names, so the libraries are read at start instead of on first use. The window is held until the script first draws (GRPCLS ignored while held; EFC, PIC, PTX, PTMF, PTPLT, PTGT, TXOPEN and the select menus release it), which covers the picture loads at the top of PARAINIT. Not compiled or seen on the PSP yet: window position on the 400-line screen and the page speed are untested. The scripts are not compiled by this port (`bb_load` only decodes and indexes lines), so there is no script compile step to show.

## Not verified
Nothing in this tree has been compiled or run on a PSP. `bb.c` logic was checked only through `bbtrace.py`; the calendar
rules only through `tests/test_calendar.py` (a Python mirror, not the C code). `docs/recompile-indicator.md` shows how much of the total game is recompiled (`python tools/recompile_indicator.py`).

## Next in the script chain
PARAINIT -> OPENING -> MAINEVNT -> MAINBORN -> MAINLOOP. MAINLOOP runs: it shows the command window and sends the
choice to its own subroutines. Commands that LOAD another script (SCNKENKO, KAIMONO, SCNCASTL, SCNSYUGO, RUNNING, ...)
end the run and the note names the script. In-script commands (TALKGIRL, ...) run, but they need windows that are not
drawn yet: ITEMPRN, ITEMSLCT, SCHD_OPEN/SCHD_ICON/SCHD_CLOSE (schedule screen), WWPROF/WWGIRL, GR_*/GRP*/GOLDOPEN,
PROFILE, STATUS, GOLDCMP, ITEM_SRCH, CVT_*, VALSTR, BORTHDAYSTR, WAITU. All are silent no-ops that bump the
unimplemented counter. The main screen background (girl, calendar, frame) is not drawn, so only the command window shows.

## Gaps reachable now (silent or noted, the run continues)
- WWFRAME, WWPROF, WWGIRL, WWIVENT: not drawn (main screen). CLENDER(1/2) calendar window: not drawn.
- The parameter windows (GR_*, GRP*, GOLDOPEN) and the schedule screen: not drawn.
- The command window has no mouse: the D-pad moves, CIRCLE chooses, there is no cancel (as in the original).
- DSKTOOL data select windows (save/load list, functions 2-9): not ported.
- PIC(15)/(16) standard text: drawn in the chosen colour, but size and type are ignored.
- PCALC_* parameter engine (KOSO6): month growth, birthday growth, daily step, start data, parameter clear.
  They are named in the unimplemented counter when called.
- The selection menu is a plain native window, not the original WIDSLCT look.
- Music: `pmd.c` plays the P.M.D. `.M` files (PLAY, MUSIC 1/2/8) with the Sound Blaster (OPL) tones that each file carries (10-byte records, ids match every tone the songs select in all 38 files), a 2-operator OPL-style synth, the driver's pitch/F-number rules, tick rate (one tick per timer IRQ, checked against the jingle wait in SSRUNS; `TICK_DIV` in pmd.c flips it), LFO, portamento, ties and loops. Not compiled or heard yet, so timbre balance, mix level and the 1.5 s fade are unchecked. No sound effects (MUSIC(6,n)), no rhythm/ADPCM parts, no volume LFO, pan or register-poke commands. FFDISK reports "no floppy, no save".
- PALET_SET reads the 16 palette records of PALET.PT1 from PM2.EXE (PATTAN.ASM compiles PALET.INC into the executable; it is not a library member). Before this the generic default palette was used, which turned the command window blue. Record 0 (normal) is the main screen palette. Not seen on the PSP yet.
- TXF(4, 5, 6, 8) are not ported (4 kanji name packing, 5 6 8 face-only drawing). The text feed timer (TXF 7/10/11/12) is now used by the text printer: see "Text feed timer" below.

## Open audio issues (pmd.c, nothing compiled or heard yet)
- Tempo is unconfirmed. PMDL's INT 8 handler counts IRQs up to 2 before it runs a tick, which reads as half rate; the jingle wait in SSRUNS (B7 held for MUSIC(8,450) = 7.5 s, last note at 6.5 s at the full IRQ rate) says full rate, which is what is used. `TICK_DIV` in pmd.c flips it. A first test of the half-rate build was reported as wrong tempo, jingles outlasting their scenes and music in silent moments.
- Fade: MUSIC(2) is the driver's fade-out function (AH=2, AL=6, PMDL stops when the fade value overflows 255 in steps of 6). The step rate was not pinned down (about 12 s or more); pmd.c uses a fixed 1.5 s linear fade.
- PLAY(n) ignores n while n is the last started number, even after the track ended (as the driver glue does); MUSIC(1)/(2) clear it. Not checked against a real run.
- Timbre and levels are estimates: operator modulation depth (2 cycles at full scale), feedback depth, mix level 0.22, vibrato/tremolo depth, key scale and envelope curves follow the OPL as far as remembered, not measured.
- Not implemented: sound effects MUSIC(6,n) / PM2EFC.EFC, rhythm and ADPCM parts (empty in P1.M, the other files not checked), volume LFO, LFO types other than triangle, pan, register-poke commands (EF, E0), master volume. The General MIDI route (.MMD) is the SAS option below, MT-32 is not started; MUSIC 3/4/5/7/11 mode selection is ignored (SB assumed; START.TXT is skipped by this port).
- No audio output on the music-off setup choices ("No sound" in START.TXT) because that menu is not run.

## Settings and the SAS audio option (new, nothing compiled or heard yet)
- Title menu: "Settings" is inserted below "Begin a new game" and "Restore saved game" (`slc_run` in prims.c, only for a
  menu whose first item is "Begin a new game"). The script never sees it; its own indexes are unchanged. The window has
  one row, "Music", plus "Back". LEFT/RIGHT/CIRCLE change the music, CROSS or "Back" leaves. On targets other than the
  PSP only the P.M.D. FM synth is offered. The choice is saved in `PM2PORT.CFG` (`audio=fm` or `audio=sas`) next to the
  game files and read at start-up. Switching restarts the current track in the new backend.
- `music.c` is the front door: PLAY / MUSIC in game.c now call `music_*`, which go to `pmd.c` (FM) or `sas.c` (SAS).
- `mmd.c` (all targets): player for the General MIDI sequences G1..G31.MMD (MG.LBX) and B1G..B7G.MMD (MB.LBX). The format
  was read from MMD.COM 2.0 (tick routine 0x4AB, command table 0x5A4); it is written up at the top of mmd.c. Header = tempo
  BPM, global transpose, 18 part entries (offset, transpose, channel); events are four running fields with an update-mask
  byte; 48 ticks per quarter note. Commands in the General MIDI files: control change, program change, pitch bend,
  relative tempo, loop start/end. A throwaway script run over all 38 files found every part ending or looping inside its
  data, equal loop lengths across the parts of each song (G1: all 3072 ticks), tempos 70..182 BPM, about 60 GM programs and the
  standard drum map on channel 10.
- `sas.c` (PSP only, stubs elsewhere), rewritten from the PSP documents and the SDK's pspsascore.h and sascore sample: a
  thread (high priority, ends by itself) runs `mmd_run()` once per 256 frame grain, lets `__sceSasCore` mix it and hands
  the double buffered result to sceAudio. Everything audible is SAS: ADPCM (VAG) voices, SAS pitch (0x1000 x fs / 44100,
  as the SDK sample does), the SAS ADSR (`__sceSasSetADSRmode` curves, `__sceSasSetADSR` rates, `__sceSasSetSL`) and SAS
  per-voice volume (dry left / right, send 0). Reverb stays at the initial state (off, dry only). The master fade is the
  volume given to `sceAudioOutputPannedBlocking` (1.5 s). 32 voices, up to 4 tones per note; when none is free the oldest
  released voice is taken, otherwise the new note is dropped.
- The envelope rate unit is not in the documents (the ADSR figures are missing from the document set). `sas_start()` measures
  it on SAS itself: a silent voice gets a linear attack, `__sceSasGetEnvelopeHeight` is read after two and three grains, and
  the height gained per grain per rate unit gives the rate for any wanted time. If it cannot be measured, `sas_open()` fails
  and the music option stays on FM. Assumptions to check on the PSP: sustain with rate 0 holds, the release curve is linear
  (the exponential curve constants are not identified in the documents), 0x1000 pitch = the waveform at its own rate.
- The bank is `data/PM2GM.PHD` + `data/PM2GM.PBD` in the PHD/PBD format of the documents, made once from TimGM6mb.sf2 by
  `tools/sf2_to_phd.py` (provenance; players never run it): 128 programs plus the drum kit (one extra attribute 'PPDR'),
  1357 tones, 511 ADPCM waveforms (1.8 MB). Loops carry the block flags 6 / 3 (loop start encoded with filter 0), one-shots
  end with a flag 7 block. `adsr1` / `adsr2` of a tone hold times in ms (attack, decay, release, sustain permille), not the
  hardware bit fields; the layout is at the top of the tool. Volume = velocity x CC7 x CC11 (squared) x tone volume, pan =
  CC10 + tone pan, pitch bend range from RPN 0 (2 semitones until a song sets it), sustain pedal, all-notes-off. Drums (channel
  10) play out and ignore note off. The SAS option is only offered when both bank files are present.
- Build: the PSP link line now has `-lpspsascore` and the code includes `<pspsascore.h>`, so the PSPSDK must be the one with
  sceSasCore (the one in pspsdk.zip). The modules AV_AVCODEC and AV_SASCORE are loaded by the SAS thread.
- Not done: INITGM.MMD is not played (its effect, pitch bend range 12 and a controller reset, is built in), other controllers are ignored (CC1 modulation: no vibrato; SoundFont filters, LFOs and per-note modulators are not carried
  over), SysEx commands are skipped, no sound effects (MUSIC(6,n) is an FM-only call in the original too), MT-32 (.MMD in
  MM.LBX) is not supported. Notes more than about two octaves above a sample's root are clamped at the 4x SAS pitch limit
  (90 of 16,259 key/region pairs, extreme high notes of a few instruments); keys outside an instrument's range use its nearest region.

## Opening roll (PARC(2,17), telop_scroll)
The opening story text scrolls 430 steps at 3 ticks, 21.5 s by the script's own numbers (PARC(2,9,3,430,2)). The old loop waited
3 ticks after finishing each step, so every late frame added its delay to the rest (measured 24.7 s). It now follows an absolute
schedule and skips steps it missed. PIC(19) (palette set) now ends a fade-out or white-out like PALET_SET: OPENING writes the
text colours right after EFC(1), and before this the roll ran on an all-black palette. Not seen on the PSP yet.

## Calendar quirks kept from the source
- The leap test always uses VAL_YEAR and tests (year-1) against 400 and 100 first.
- CLENDER(4) gives "weekday + 1" as the first weekday, so it is only right on the last day of a month.
- DAILY_CHECK copies P_BORTHDAY into BORTH_YEAR and P_BORTHYEAR into BORTH_DAY (looks swapped); CLENDER(3) recomputes the
  ages afterwards. Check against PM2.EXE when PCALC_BORTHDAY is ported.
- Text variables: the original passes the address of a bare variable to STRCOPY/TXA; here the address comes from `bb_arg_addr`.

## Stubbed or approximate
- Any primitive without an implementation is a silent no-op; `bb_last_unimplemented()` names the last one.
- LOAD of a script outside PARAINIT/OPENING/MAINEVNT ends the run and names it.
- Text windows: geometry now follows KOSO4/WIDTEXT.ASM (frame position/size, columns, lines, 22 px line step, text area per window
  type 1..19, and the TXLC face placement: 1 left, 2 right, 3 top left, 4 top right). The portrait sits in its own frame outside the
  text frame, so text no longer runs under it. Text is laid out word by word (a word that does not fit moves to the next line, a word
  may span TXT/TXA calls, a hyphen between letters is a break point); a full window scrolls one line. @C clears the text area only.
  Frame art is a plain box (the original BASE_FLAME / PT_MINI_FRAME patterns are not reproduced). No window-open animation.
  The per-character feed is in "Text feed timer" below. Double-byte text is skipped.
- Font is the 8x8 ASCII table from PM2.EXE drawn 8x16. Glyphs m and w are replaced (3-stem pattern) because the stock
  one-pixel middle stem is lost when the screen is scaled to the PSP display, which made m read as n.
- EFC: 0-4, 7-10, 16, 17 are simple fades (16 frames). 5, 6, 11-15, 18-25 do nothing; EFC(24)/(25), the
  palette 5-7 animation of the opening, is therefore missing.
- Opening telop: the virtual plane keeps only bit 0 of each pattern pixel and is scrolled into bit 3 of the screen.
  PIC(19) palette entries use the HSB scale of the palette records. The scroll timing is `wait` frames per step.
- PTPLT ignores the table number; the palette becomes active at once.
- @F and @R use placeholder names ("Hero", "Princess"). @T is the reading wait (see "Text feed timer"); @1..@9 only restart the shown-character count, the window selection is not done. @P/@C wait for TIMER1 or a
  CROSS/CIRCLE press; START skips (what PARC(4) returns as AX=1).
- A line that does not parse stops the run with a message; the original jumps to LOAD MAINLOOP.
- An IF block at the very end of a script jumps to end of text.

## Verified language facts (tools/bbcheck.py compiles OPENING, MAINEVNT, MAINLOOP, PARAINIT, START with 0 errors)
- Script text after LZ unwrap still needs BBUNLOCK: 0x0C -> CR LF, 0x0B -> EOF, bytes 0xA0-0xDF / 0x0D-0x1F expand
  to kana, 0x02..0x03 brackets add 0x80.
- Indentation is structure. IF with a false condition jumps to the first later non-blank line whose TAB depth is
  <= the IF line's. `LOOP v` jumps to the start of the deeper block directly above it (run-table rule in BBLOOP).
- `IF ( a )( b )` = OR; conditions inside one pair of parentheses = AND. Arithmetic is left to right.
- Call args fill AX,BX,CX,DX,SI,DI,BP,ES in order; a string argument goes to SI without using a slot.
- `@G` ... `@@` captures raw lines into the edit buffer; execution resumes mid-line after `@@`.
  `@R` girl name, `@F` father name. `@P` pause, `@C` clear window, `@L` LF, `@T` timer wait, `@1..@9` window select.
- Labels can be called with arguments. Palette records: 96 bytes = {hue,contrast,brightness} x (L 8, H 8) words;
  hardware slot order L = 0,9..15 then H = 8,1..7.
- PARC(4): waits for TIMER1 end; AX=1 PLUS key, 2 ESC, 0 timer end. PARC(2,n,...) are ENDING.COM functions
  (10 scroll view, 11 line height, 14 opening text, 15/16/17 telop clear/put/scroll, 9 scroll settings, 5 pos, 6 center).
- Default text-window geometry table is in KOSO4/WIDTEXT.ASM (DEF_WDn_*).

## Kept tooling
`tools/` (LBX, PT1, script inspection, `bbcheck.py` reference compiler) and `tests/`.

## Main screen (`src/mainscr.c`) - in progress
- `WWFRAME(n)` (WIDFULL.ASM over PT_FRMFULL): 1 = girl's room (FRMMAINL/R/M slabs, then room picture P001..P006 picked by
  ROOM_PIC at column 46, y 34), 2 = journey frame (FRMMSYAL/R then FXHPMP), 50 = FXHPMP only, 100 = report the frame on screen.
  Frames 3 to 7 draw nothing here, as in the original. The gold figure (PT_P_UNIT, record 0 of FXUNIT at column 77, y 107; `put_gold_unit` in `mainscr.c`) is drawn after FXHPMP in frames 2 and 50. Written, `gcc -fsyntax-only` clean, not run. Frame 50 puts FXHPMP record 0 only (as `PT_FRMFULL_RPG_HPMP`), frame 2 puts 0..2.
- Still to do in this module: `WWPROF`, `WWGIRL`, `WWIVENT`, the calendar window (`CLENDER` 1/2).
- Not compiled, not run. Pieces are put at the origin stored in each PT1 record; whether the parts line up as intended
  on screen is unchecked.

## Parameter engine (`src/pcalc.c`) - written, not compiled
- Ports every routine of `KOSO6/PARACALC.ASM`: `CALC_HYOKA` (four evaluations follow the change of their skill sums, capped 0..999),
  `PCALC_CUTTER` (base abilities and stress capped 0..999), `PCALC_M_BORN` (monthly height, weight by health care choice, bust, waist, hip,
  blood type effects, illness / delinquency indexes, face, love state, body shape), `PCALC_KOUGEKI` (attack power from strength / 10),
  `PCALC_V_UPER` (training targets clamped 0..100 move the skill values), `CHK_BODY`, `CHK_BREAST`, `CHK_RENAI`, `CHK_IROKE`,
  `PCALC_BORTHDAY`, `PCALC_MONTH` and the money helpers.
- Wired through `CLENDER`: 3 (daily, through `cal_update`), 7 (monthly, BX = 0..4 change report from `BBCTOOL3.ASM CLENDER_07FSUB`), 8, 9, 10, 12, 13.
- The cells no script can name (`V_KOGK_KIN`, `T_BK_*`, `H_BK_*`, the 100000000 gold cap) live in `pcalc.c`; they are not in the symbol table of PM2.EXE.
  They are not part of any save data here (there is no save yet); when saving is ported they must be written with the parameters.
- Random numbers use `game_randam()` (the RANDAM.ASM port in game.c), so the bag of 200 is shared with everything else, as in the original.
- `PARA_CLEAR` (CLENDER 14, `PARAMETR.ASM`, called once by PARAINIT right after the title pictures): the original clears byte ranges between
  assembler labels (`PARA_*_TOP/END`) that are not in the symbol table. `pcalc_para_clear()` starts each block at its first named variable and clears
  the length the source gives. The data layout of PARAMETR.ASM was laid out byte by byte and compared with the symbol addresses of the English PM2.EXE:
  base, technical, money, profile, counter, ura value and event blocks agree exactly. Between the profile and the battle block the English EXE is
  12 bytes shorter than the source (the four default name strings differ in the English build); STR_NM, STR_FM, STR_NM_01, STR_FM_01, the item
  strings and the health-care string are not script symbols and are not cleared here. The calendar block is 28 bytes in the source and 30 in the EXE's
  symbol spacing; the source length is used, so the last word of that spacing is left alone. Also set by it: ROOM_PIC = 5, the dress / equip / arms
  icon and gold cells and ITEM_MAX = 0, and the 50-word ITEM_ICON / ITEM_GOLD / ITEM_ATTR tables.
- Not done: `PCALC_GOLDSUB/GOLDSUB2/GOLDCMP` exist as C
  functions but no primitive is bound to them (shopping owns that). `PCALC_BORTHDAY` is not called by anything yet.
- Not verified: nothing compiled or run. Two things to check against the English PM2.EXE:
  1. `CHK_MAXPARA` is commented as the highest base ability, but its compares (`CMP` then `JL` skips the update) find the lowest, later one
     winning ties. Ported as the source reads. It decides the "sexy face" and when love ends, so if the game behaves oddly there, look here first.
  2. `CHK_MAXPARA` returns in AL only; the callers compare all of AX. Taken as 0..9.
- Behaviour that follows from the source and may surprise: the monthly step does not run `PCALC_GOLDSUB` for food (those lines are commented out in the source).
- Host checks: `tools/pcalccheck.py` mirrors pcalc.c, `tests/test_pcalc.py` (run `python -m unittest tests.test_pcalc`) passes. It checks the design notes
  in PARACALC.ASM against the mirror: 148.00 cm / 33.20 kg start grows to about 160 cm / 48.9 kg over the 96 months, the starting waist of 51.30,
  the 25.00..80.00 kg weight limits for all health care choices, the illness example (stress 240, stamina 200 = 40 %), skill values following
  clamped targets and the 999 caps. It is a Python copy of the rules, not the C code, so it cannot find a C typing slip.
- In PARAINIT (English) the script itself fills most start values and calls `CLENDER(13)` once (training values) and `CLENDER(8)` once, both now real.

## Item engine (`src/items.c`) - written, not compiled
- Ports every routine of `KOSO6/PARAEDIT.ASM`: `PARA_ITEM_INST`, `PARA_ITEM_KILL`, `PARA_ITEM_SRCH` 1..6 (icon search, next, attribute,
  equip set, equip clear, equipment change), `GET_ATTR`, `EQUIP_SET/CLEAR`, `SOUBI_CLEAR/CHANGE`, `ITEM_CLEANER` and the effect-program
  interpreter `PROG_CHECK` (`"V_BOUGYO+8 V_SENTOH-3"`, `"E_CAT!"`).
- Primitives now bound: `ITEM_INST`, `ITEM_KILL`, `ITEM_SRCH` (BBCTOOL3.ASM) and `GOLDSUB`, `GOLDSUB2`, `GOLDCMP` (BBCTOOL.ASM, through the
  `pcalc_gold_*` functions of `pcalc.c`; checked against `PCALC_GOLD*` in PARACALC.ASM). MAINLOOP, MAINBORN and MAINEVNT call `ITEM_SRCH`; MAINLOOP and
  MAINEVNT call `GOLDCMP`; MAINLOOP calls `ITEM_KILL`.
- How strings work: the original keeps POINTERS in `ITEM_NAME[i]`, `ITEM_PROG[i]`, `ITEM_HELP[i]`, `EQUIP_*`, `ARMS_*`, `DRESS_*`, and scripts copy them
  (`ITEMID_TBL1[0]=ITEM_NAME[C1]`, `IGRP_TBL1[0]=ARMS_NAME`). Here those cells hold string handles of the current text (`bb_str_perm`, new in
  `bb.c`), refreshed after every change. A copied handle keeps the old text if `ITEM_KILL` shifts the records afterwards; the original pointer would
  have followed the buffer. If the item windows show a wrong name after a kill, look here first.
- `STRCOPY("Plain dress", ITEM_NAME[0])` (PARAINIT, wired): the original passes the VALUE of an indexed cell, which is the record's text buffer. Before
  this slice the port wrote the text over the pointer table itself (`ITEM_NAME[0..5]` became letters). `p_STRCOPY` now asks `items_strcopy()` first.
- Original behaviour kept (listed at the top of `items.c`): `ITEM_SRCH(2)` uses the BX of its own call; a failed `ITEM_SRCH(1)` leaves the next-search
  position at the table start; `ITEM_SRCH(3)` on a missing record gives AX 0 and DX = the record number; `ITEM_KILL` of the last record skips the cleaner;
  an up_once (5000s) item applies its effect when killed, an up_param (4000s) item applies on install and reverses on kill; a full string buffer is not
  terminated (`STRSETZ`), so a 16 character name runs on into the next record's name.
- Deviation: `ITEM_KILL` of a record that does not exist is ignored and logged (the original moves a huge block of memory).
- `ITEM_SRCH` 4, 5, 6 do not write AX / DX (undefined in the original).
- `ITEM_DIM` is set to 50 in `items_init()` (PARAMETR.ASM `DW 50`); PARA_CLEAR does not touch it. `items_para_clear()` clears the first buffer of each text
  table only, as the source does (`STRS_CLEAR name,length`), and is called at the end of `pcalc_para_clear()`.
- Not done here (still open or next): `ITEMPRN`, `ITEMSLCT`, `ITEMST` windows, `ITEMID_TBL*` shop tables, `SHOW_EQUIP` picture rows
  (`PRICON`), the dress picture change on the main screen (`DRESS_NUM` is set, nobody draws it yet).
- Not verified: nothing compiled or run. `tools/itemscheck.py` mirrors items.c and `tests/test_items.py` (19 tests, `python -m unittest tests.test_items`)
  passes, but that is a Python copy of the rules and cannot find a C typing slip. Unconfirmed against the real PM2.EXE: the symbol table treats
  `DRESS_PROG` as two words (the second is taken as the hidden `DRESS_HELP` pointer); effect strings only name built-in symbols, which is true of every
  string found in the scripts (`V_*`, `B_*`, `H_*`, `E_*`, `P_TAIJYU`).

## Parameter graph windows (`src/wingrp.c`) - written, not compiled
- Binds `GR_OPEN`, `GR_CLOSE`, `GR_F` 1..6, `GRPOPEN`, `GRPUPD`, `GOLDOPEN`, `GOLDUPD`, `PROFILE`, `PROLONG`, `PROPROPEN`, `PROPRUPD`, `STATUS` from its own table
  (`wingrp_init()` in `game_init()`). Sources: `WIDGRAP.ASM` (handles, update tables, openers), the frame routines and colour tables of `WIDFREAM.ASM`, `EF_BAR_LINE` of
  `EFECT3.ASM`, the wrappers in `BBCTOOL3.ASM`. Geometry and the original quirks kept are listed at the top of `wingrp.c`.
- What MAINLOOP uses: `GR_OPEN`, `GRPOPEN(type, handle)` for the ability / skill windows (10, 4, 6, 6 rows), `GRPUPD` per row, `GR_CLOSE`, `GR_F(1, bank)`,
  `GOLDOPEN` (one "Food" row). The profile, proportion and status windows are used by other scripts (not wired yet).
- Background: `GR_OPEN` starts saving the screen under every window opened afterwards; `GR_CLOSE` puts the saved areas back, newest first (up to 32 areas).
- Not done: corner ornaments (`PT_FRM_KAZARI`), the icon window `WIDGR_ARMS` (called by `PRICON`), exact face frame art (`GR_F` 2 and 4 try `SSFACE.PT1`, else a plain frame),
  the small value font (the 8x16 stand-in font is used), `IGRP_TBL5` (the English scripts fill it for the proportion window; `WIDGRAP.ASM` never reads it, so its meaning is unknown),
  the side effect of `GR_OPEN` on pattern bank 0 (`C1PATBNK` / `C1PATCLR`).
- Finding: many labels in the English scripts are not ASCII: they are written as 0xF0xx user characters (for example the four skill labels in MAINLOOP, "Strength" is ASCII but
  "Stamina" is not). The port has no glyphs for them, so those labels stay blank in the windows. The same will hit every window that prints these labels. Where the glyphs
  live (PM2.EXE, a font file) is open.
- Unconfirmed guesses: checker phase of the frame fill, which pixels of a dotted bar line take the first colour (even x), the exact text of the proportion value
  (`UNIT_S_S2KETA_G` blanks leading zeros; here `%3u.%02u`), gold shown as 16-bit (the original passes DX = 0), value text drawn 8x16 at the row top instead of the mini font one pixel lower.
- Not verified: nothing compiled or run. `tools/wingrpcheck.py` mirrors the bar, frame and update table rules, `tests/test_wingrp.py` (8 tests, `python -m unittest tests.test_wingrp`)
  passes. That is a Python copy of the rules and cannot find a C typing slip.

## Build fixes and gaiji
- First real build output (SDL and PSP) stopped at one error: `s8` unknown in `src/wingrp.c`. Fixed (`int8_t`). Every other module (`items`, `pcalc`, `mainscr`, `loadscr`, ...) compiled up to that point on both targets, so `wingrp.c` is the only one that has now been seen to fail; whether it links is still unknown. Warnings removed: `TMP_MAX` redefinition (`bb.c`), `-Wformat-truncation` (`fs.c`). Not recompiled after the fixes. A static check of header declarations against definitions found no missing functions.
- Gaiji, solved (`src/gaiji.c`, written, not compiled): the English scripts use 90 distinct codes in 31 runs, all `0xF040..0xF0BB` (1,048 uses; most in MAINLOOP and RPGCMP). The PC-98 source has no glyph data (`KOSO2/GETFONT.ASM` reads the host font through DOS/V `INT 15h`), but the English `PM2.EXE` carries a table of **124 glyphs of 32 bytes** at file offset `0x1D760` (`0x1264` bytes below the 8x8 ASCII table that `font_load` finds). Format: 16x16, 2 bytes per row, bit 7 of the first byte is the left pixel, indexed directly by `trail - 0x40` (so `0xF07F` is a slot too; no script uses it, and the codes after it are not shifted). A word is spread across consecutive glyphs: `F040-43` Constitution, `F044-47` Intelligence, `F048-4B` Refinement, `F04C-4F` Sensitivity, then two-line labels (Magical / Fighter / Social / Housework Reputation, Combat and Magical Skill / Attack / Defense), Conversation, Temperament, Refine, Char., Morals, Sensi., Stress, short ATK / DEF / SKL / MAG forms, Popularity (`F0B8-BB`). Checked by rendering every script run: all 31 come out as whole words (`python tools/gaijicheck.py data out.png`).
- How it is used: `gaiji_load("PM2.EXE")` (main.c) finds the table relative to the ASCII table and validates it with a hash of all 3,968 bytes; another build of the executable gets no gaiji (labels stay blank as before) instead of garbage. `gfx_text` draws a 0xF0xx pair as one 16 px glyph, `gfx_text_w` measures it as 16, `wingrp.c` `text_or()` keeps the pair, so the labels of the ability / skill / status windows should now show.
- Not done / not verified: nothing compiled or run, so how the glyphs look after the PSP downscale (the labels are word-art about 5 px per letter at 16 px height) is unseen. The text windows (`TXT`/`TXA` in `prims.c`) still skip double-byte text, so a gaiji inside dialogue or a `TXSLCT` menu would not show; no script was checked for that. Tiles `F081..F088` (Novice / Adept / Expert / Master pieces) and a few more are in the table but no script names them; the executable probably draws them itself (rank names). The 8x8 stand-in font is still not confirmed as the in-game ASCII font; the glyphs here are drawn as stored.
- Host check: `tests/test_gaiji.py` (7 tests, `python -m unittest tests.test_gaiji`) passes: table found at the offset, wrong build / corrupted table refused, direct indexing, text width, all 90 script codes have non-empty glyphs. A Python copy of the rules; it cannot find a C typing slip.

## Script utility primitives (`src/util.c`) - written, not compiled
- Binds `MOD`, `IRAND999X`, `IRNDPAR`, `VALSTR`, `BORTHDAYSTR`, `WAITU`, `SLCTBAK`, `STRSTACK` from its own table (`util_init()` in `game_init()`). Sources: `BBCTOOL.ASM`, `BBCTOOL3.ASM`, `KOSO2/RANDAM.ASM` (`RAND999X`), `KOSO2/MACLIB.ASM` (`DECSTR`, `STRZTS`, `STRSPL`), `KOSO6/UNITSTR.ASM` (`UNIT_DATE_VAL_TO_STR`), `KOSO/USERTOOL.ASM` (`USERWAIT`). All eight names were checked to exist as code symbols in the English `PM2.EXE`.
- Used by wired scripts: `MAINLOOP` calls `WAITU` (3 places), `VALSTR(P_NENREI)` and `BORTHDAYSTR(...)` (the profile age and birthday text, result in SI, then `STRCOPY`); `SLCTBAK` and `WAITU` are also used by many event scripts (`EVNT0xx`, not wired yet).
- `RAND999X` is built from `game_randam(200)`, which is `QRDGET` exactly (at range 200 the original scaling is the identity), so the bag is shared with `RANDAM` as in the original. `IRAND999X` and `IRNDPAR` also write `IRND`.
- Quirks kept: `MOD` is a signed remainder and gives 0 for a zero divisor; `RAND999X` returns max itself for 0 and 1 and clamps to 999; `IRNDPAR` does 16-bit unsigned maths and floors at 0; `VALSTR` is the unsigned decimal with no padding; `BORTHDAYSTR` is `YYYY/MM/DD` from the low digits.
- Deviations: `STRSTACK` never answers "full" (it uses the interpreter's ring of temporary strings, which `STRSCLEAR` empties); `WAITU` waits for CIRCLE, CROSS or START (mouse buttons do not exist, the demo mode 55 is not ported); `SLCTBAK` only remembers the number (`util_slct_bank()`, `util_slct_bank_done()`) because the native selection window keeps no background bank; nothing calls `util_slct_bank_done()` yet.
- Not verified: nothing compiled or run. `tools/utilcheck.py` mirrors the rules and `tests/test_util.py` (7 tests, `python -m unittest tests.test_util`) passes; that is a Python copy of the rules and cannot find a C typing slip. `WAITU` was not tried on a pad.

## Schedule window (`src/schedule.c`) - written, not compiled
- Binds `SCHD_OPEN(day, week, end, month, year)`, `SCHD_ICON(first, last, icon)`, `SCHD_CLOSE` (`schedule_init()` in `game_init()`). Sources: `WIDSCHED.ASM`, `PT_SCHED_*`, `PUT_NUMBER`, `PT_S_MID_NUMBER` of `PICTUER.ASM`, `WID_FLAME_SCHED` of `WIDFREAM.ASM`, `ICON_PUT` of `ICON.ASM`, the wrappers of `BBCTOOL3.ASM`.
- Drawn: the area under the window is saved and put back on close; frame `FXSCHD` (30 columns x 240 rows at column 1, row 8); year (`FXNUM` digits in a cleared 4 column box) and month (`FXMONTH`); every day in a 7 x n grid (cell 4 columns x 32 rows from column 2, row 48): cover `FXSCDAY`, silhouette `FXSCMSK`, then the number (one digit `FXMIDN`, two digits `FXNUM`); icons from `ICON.PT1` (96 records: icons 1..87 are records 0..86, icons 98..106 are records 87..95).
- Script variables: `SCHD_OPEN` fills `SCH_STARTDAY[0..2]`, `SCH_ENDDAY[0..2]`, `SCH_COUNT` (lines of 10 days; a rest of up to 3 days joins the line before). `MAINLOOP` reads them for `SCHD_ICON`. The Python mirror (`tools/schedcheck.py`) checks the line split, the grid, the number field, the icon record numbers and the span limits (`tests/test_schedule.py`, 8 tests).
- Not done / not verified: nothing compiled or run, nothing seen on screen. Icons 88..97 (the original's `ICON88` bank, sun and similar) are not in this data set, so they draw nothing. Frame art is the real `FXSCHD` picture, but its position relative to the text window and the colours are untested; `PT_VRAM_ID_ALL_ASSIGN`, `VTXSIZ` and `VTXCOL` have no meaning on this screen and are skipped. The helpers around the window that `MAINLOOP` needs next (`SCHED_MAIN` runs `ITEMPRN` / `ITEMSLCT`, `TXSLCT`, `CVT_*`) are not ported. The 62-day cap on the draw loop is a safety limit of the port, not in the original.

## Parked: pattern put family and virtual VRAM (tier 3, nothing written)
This was started earlier and set aside when the priorities above were set. No code exists. The earlier research notes were not in the
zip this was recovered from, so what follows is only what the notes stated; redo the reading before
building on it.
- Scope: `PTM` (340 calls in the game), `PTF`, `PTMFX`, `PTMD`, `PIC` 8..13 (81 / 81 / 78 calls for 11 / 12 / 13). They sit in the
  EEWK, SS* and EVNT* scripts that are not wired yet, so no wired script calls them (checked 2026-11-25).
- Sources named earlier: `KOSO/BBCTOOL3.ASM` (`PP_PTM*`), `KOSO4/PICTUER.ASM` (`PICTUR_08N..13N`, `MASK_PTX/PTF`),
  `KOSO2/PARTST.ASM`, `PLSLD5.ASM`, `PLSLD7.ASM`, `OVLAP.ASM`.
- What carries over from the original is behaviour (where the pixels land, how the crop works, the dissolve order and timing), as plain
  surface blits on the 640x400 bitmap; the quirk that the crop lands at the put position is the kind of detail to keep.
- Pick it up when the EEWK / SS* / EVNT* scripts are about to be wired.

## Text feed timer (`src/txfeed.c`) - written, not compiled
- What it is: the pause after each character that the original puts on a text window (the typewriter feel of every dialogue line), and
  the `@T` reading wait. Tier 1: the wired scripts call `TXF` 8 times (`TXF(10)` 6, `TXF(3)` 1, `TXF(12)` 1) and the old code stored the timer and
  never read it. Sources: `KOSO4/TALKER.ASM` (`CHARPUT`, `TKTWAIT`, `TKTWTIME`, `TKTCOUNT`, `TK1CHR`), `KOSO4/WIDTEXT.ASM` (`WID_TEXT_PAC`,
  `WID_TEXT_TIMER`, callers of `TKTSTL` / `TKTCLR`), `KOSO/BBCTOOL3.ASM` (`TXF`), `KOSO/BBCOMPIL.ASM` (`DIRECT_CMND` `@T`), `KOSO2/VPCTIMER.ASM`.
- Ticks are 60 per second. The English build is DOS/V and `VPCTMVSRT` programs the timer with 0x4DAE (1193180 / 19886 = 60.0). The PC-98 timer
  (`V98TIMER.ASM`) is 56.4 Hz; do not use that rate for anything of the English build.
- Rules ported: the flag and the wait are global and both 0 at start-up (the old stored default of 2 was wrong: the feed is off until a script calls
  `TXF(10)`); `TXF(7,n)` sets flag = (n != 0), wait = n; `TXF(10)` = 2 ticks per character; `TXF(11)` and `TXF(12)` switch it off. Per character: set the
  timer, draw the glyph, wait for the timer to end (`TMVSET` / `TMVEWT`). Blanks are characters too (the port drops a blank at a line end but still waits).
  Window type 4 never waits (that type does not exist in `WDEF`, so it cannot happen here). A Japanese punctuation mark waits 4 times as long; English text
  never sets that, so `txfeed_char_ticks(type, 0)` is always called with 0.
- `@T`: waits the number of characters shown since the window was opened, cleared (`@C`, `TKTCLR`) or restyled (`@1`..`@9`, `TKTSTL`), plus 60 if that is
  under 60 (so 60..119 ticks for a short text, 1 to 2 s). It waits whether or not the feed is on. The count includes every character, with the feed off too.
- Deviation: a new START press cuts the feed short for the rest of the current `TXT` / `TXA` string and for its `@T` (the original has no key for it; the port
  already uses START as skip). CROSS / CIRCLE do not skip the feed.
- Where it lives: the tick arithmetic is platform-free in `txfeed.c`; the waiting is `feed_start()` / `feed_wait()` in `prims.c` (next to `poll()`), called from the
  glyph loop `win_draw_chars`, the blank in `win_feed`, and `host_direct` (`@T`, `@1..@9`). `win_clear_text` and `p_TXOPEN` reset the count. `game.c` `p_TXF` calls
  `txfeed_pac()`; the `g_txf_timer` variable is gone.
- Not done: `TALKDEMO` (demo mode 55 skips the waits in the original; nothing in the scripts sets it that this port has seen). `TXF(4, 5, 6, 8)`.
  Words are still laid out whole before they are drawn, so the first glyph of a word appears when the word ends (a blank or the end of the string), not as each
  letter arrives; the per-glyph pauses inside the word are right but a long word with no blank (or a text string that ends in a word that is flushed later) shows up late.
- Not verified: nothing compiled or run. Playtest checks: a dialogue line should type out at about 30 characters a second (2 ticks each); a `TXF(12)` mode
  (battle text) should print at once; START should dump the rest of a line. `tools/txfeedcheck.py` mirrors the rules and `tests/test_txfeed.py` (11 tests,
  `python -m unittest tests.test_txfeed`) passes; that is a Python copy and cannot find a C typing slip.

## Name codes and the name entry child - in progress
- Name codes, written, `gcc -fsyntax-only` clean on `prims.c`, not run: `@R` prints `NAME_FIRST` and `@F` prints `NAME_FAMILY` (`BBTEXT.ASM` `NAME_PUTS`; the source comment calls `@F` the
  father's name but the code loads `NAME_FAMILY`, and the English script fills it with the family name). Both are script text variables set by `STRCOPY` (PARAINIT: "Olive", "Oyl"); `host_name_first()` /
  `host_name_family()` in `src/prims.c` read them with `symtab_find` + `game_strvar`, defaults "Olive" / "Oyl" if a script has not set them. The old code printed the placeholders "Hero" / "Princess"
  and had `@F` and `@R` the wrong way round. Open: `@F` / `@R` inside text that does not go through `expand()` (none found in `src/`).
- Name entry child (`PARC(1,"NAMEIN.COM",0,0)` in PARAINIT, after `PLAY(1)`): not started yet. Until it exists the game runs on the defaults the script sets before it
  (Olive Oyl, daughter 4/2/1200, father 4/3/1162, blood type 0) and `p_PARC` answers AX = 0 for the child load.

## Icon parameter window `PRICON` - written, not compiled into the game
- Tier 1: the two `PRICON(1,1)` calls of MAINLOOP (`*SHOW_EQUIP`, the equipment boxes; one of them is followed by `WAITU` and `GR_CLOSE`). New `src/iconwin.c/.h`
  (own table, one primitive). Source: `BBCTOOL3.ASM` `PRICON` -> `WIDGRAP.ASM` `WIDGR_ARMS` / `WID_ICON_OPEN` -> `WIDFREAM.ASM` `WID_FRAME_ICON_PARA`, `ICONLOC`, `PUT_ICON` -> `ICON.ASM` `ICON_PUT`.
- Window: profile frame, 26 columns wide, `36 * rows + 16` pixels high. Row n (lx = `IGRP_X` + 1, ly = `IGRP_Y` + 10 + 36 n): label (`IGRP_TBL4`) at (lx, ly), icon (`IGRP_TBL2`) at
  (lx + 4, ly), name (`IGRP_TBL1`) at (lx + 8, ly), description (`IGRP_TBL3`) at (lx + 8, ly + 18); text colour 15 with OR. `WIDGRAP.ASM` and `WIDFREAM.ASM` both define `ICON_SIDE_XL` / `ICON_SIDE_YL`
  with different values (26 / 8 for the size, 1 / 10 for the rows); both are used where the source uses them.
- `PRICON` ignores its two arguments and has no handle (`WIDGR_ARMS` does no `HANDLE_ASSIGN`). The frame goes through `wingrp_open_frame()`, so `GR_CLOSE` restores the screen.
- Shared edits: `src/wingrp.c/.h` got two exported functions at the end (`wingrp_open_frame`, `wingrp_text_or`; nothing existing changed); `src/game.c` (include, `iconwin_init();` after `schedule_init();`);
  `iconwin` in `CMakeLists.txt` and `psp/Makefile`; one `prim` row in `tools/port-map.csv`; indicator regenerated (MAINLOOP 81% to 82% native, the `PRICON` gap is gone).
- Deviations: row count limited to 0..10; `ICON.PT1` is read per window and freed again; icons 88..97 draw nothing (no ICON88 file in the data set, as in `schedule.c`).
- Not verified: `gcc -fsyntax-only -Wall -Wextra` is clean on `iconwin.c`, `wingrp.c`, `game.c`; nothing was linked or run. `tools/iconwincheck.py` / `tests/test_iconwin.py` (4 tests) mirror the numbers only.
  Playtest: open the equipment screen from the main menu; two boxes (weapon, armour) with label, icon, name and description; the icon should sit just right of the label. If the label overlaps the icon,
  the English labels are wider than 4 columns (the original draws the icon over them too). Gray's notes above that say `WIDGR_ARMS` is not done are out of date.

## Guardian star face and the data select window - written, not run in the game
- `TXSYU(star)` (5 calls: KAIMONO, SCNSYUGO, SCNDEATH, EVNT006, EVNT042): `p_TXSYU` in `src/prims.c`. `PT_FACE_SYUGO` builds the file name `F1xx` with xx = 87 + star, so `F187`..`F196` (sun, moon, Mars, Mercury, Jupiter, Venus, Saturn, Uranus, Neptune, Pluto; all ten are in FG.LBX). It goes through the same face path as `TXGIRL` (`txface_name`). A star outside 0..9 is ignored and logged (the original does not check).
- `PARC(2,2..9)`, the data select child of DSKTOOL (SCNSYUGO makes about 27 of the non-native `PARC` calls): new `src/dsksel.c/.h`, called from `dsk_run` in `prims.c`. 2 open, 3 close, 4 set item (slot, year, month, weekday, day, name), 5 show item, 6 header text, 7 select (answer in BX: slot 1..10, side item 11 and up, -1 cancel), 8 print text, 9 side menu lines. Source: `KOSO11/WIDDATSL.ASM` (all constants are its `WD_INI_*` values), `MAINLP.ASM`, `WID_FLAME_DSKTOOL` / `BASE_LDSV_FLM` (gold frame). The argument slots: PARC's second argument is the function, so MAINLP's BX is the call's third argument (`R_CX`), CX is `R_DX`, DX is `R_SI`, SI is `R_DI`, DI is `R_BP`, BP (the name) is `R_ES`.
- Looks: list frame at column 1, y 146, 45 columns x 251; side menu at column 47, 16 columns x (20 * lines + 29); 4 pixel table lines in colours 4, 15, 8, 4; the cursor is the beveled box of `CURSOLE_PAT` (colours 14 / 3 / 4). Text columns: number 3, date 8, name 24; date text `YYYY/MM/DD(Www)`. `tools/dsksel_harness.c` renders it with the real `gfx.c` (frame and text stubbed): the table, a filled slot, a "diskcheck......" row and the side menu come out where the numbers say.
- Deviations (also at the top of `dsksel.c`): pad instead of mouse (UP / DOWN walk the slots and on into the side menu, LEFT / RIGHT jump between list and side menu, CIRCLE chooses, CROSS cancels like the right button; the cursor starts on slot 1 and keeps its place between calls); no corner ornaments (`PT_FRM_KAZARI` 12); the covered screen areas are saved with `gfx_get` instead of pattern banks 0 and 1; the name is cut at 20 bytes (the original joins first name, "・" and family name first; the join belongs to `FFDISK(3)`, which is not done); the side menu area saved is at least 67 high as in the original.
- Shared edits: `src/wingrp.c/.h` got `wingrp_frame_gold()` (the gold frame without the saved-area list) and `wingrp_text_or_col()` appended; nothing existing changed.
- Still not done around it: `FFDISK(1,2,3)` (save, load, check) answers "no save", so from the pray menu the list opens but a save ends in "disk error" and a load in "nothing recorded". That is next. `PARC(2,201..203)` (user disk) are answered as before. The load-exits tool still lists the `PARC` calls of SCNSYUGO as not native because it counts a primitive as native only when it is fully bound; the calls it makes (2 to 9) are bound now.
- Not verified: nothing compiled into a running game. `gcc -fsyntax-only -Wall -Wextra` is clean on `dsksel.c`, `wingrp.c`, `prims.c`, `game.c`; `dsksel.c` ran in `tools/dsksel_harness.c` (pad moves, text positions, area restore all asserted). `tests/test_dsksel.py` (9 tests) mirrors the numbers in Python. Playtest: pray (command 8) -> record time: the list should open at the lower left with ten empty numbered rows and a one-row side menu "Quit" / "Cancel"; the gold cursor should move with UP / DOWN, RIGHT should jump to the side item.

## Script helper primitives (`src/helpers.c`) - written, not compiled

- Bound: `CVT_LENGTH`, `CVT_WEIGHT`, `CK_LVL`, `CK_GUARA`, `STRLEN`, `TXTSZ`, `FREE`, `XDBG`. These closed the MAINLOOP gaps `CVT_LENGTH` (4 calls), `CVT_WEIGHT`, `CK_LVL`, `CK_GUARA`, `FREE` and part of `XDBG`, and the `STRLEN` / `TXTSZ` gaps of `RUNNING`.
- `CVT_LENGTH` / `CVT_WEIGHT` have no PC-98 source (English build only). Found by disassembling the English `PM2.EXE`: with `UNITS = 1` in `PM2.CNF` they convert cm to inches (x39/100) and kg to pounds (x221/100); without the key (the shipped `PM2.CNF`) they leave AX unchanged. So the profile window shows cm / kg unless `UNITS = 1` is added to `data/PM2.CNF`.
- `XDBG`: 1 and 2 (demo flags), 3, 4, 6, 7 (debug aids) do nothing; 5 answers "normal". `FREE` prints nothing. `TXTSZ` only checks the mode.
- Not verified: not compiled, not run (no compiler in these sessions). Worth a look when playtesting: the profile window in MAINLOOP (height, weight, bust, waist, hip come from `CVT_*`).

## Profile window `WWPROF` (`src/profwin.c`) - written, syntax checked, not run
- `WWPROF(1..8)`: set (frame `FXPROF` at column 60, gold unit mark, then everything), redraw, money, age, and the four RPG variants (money, HP, MP, equipment icons). Source: `WIDPROF.ASM` and the `PT_PROFILE_*`, `PT_RPGPROF_*`, `PUT_NUMBER`, `PUT_MIDNUM`, `PROFILE_ICON_PUT` routines of `PICTUER.ASM`. Closes the `WWPROF` gap in MAINBORN (8 calls), MAINEVNT (1), MAINLOOP (6) and the `WWPROF` calls of SCNGIRL, SCNKENKO and 15 more scripts.
- Not drawn: the guardian star icon (`ICON 88..97`, the `ICON88` file is not in the data set). Everything else uses files that are present (`FXPROF`, `FXNUM`, `FXMIDN`, `FXUNIT`, `FXCOVER`, `FXBLOOD`, `ICON`).
- Not verified: `gcc -fsyntax-only -Wall -Wextra` is clean; not linked or run. Look at it when playtesting: the right-hand profile column (name, blood type, health text, money, age, icons, body sizes). Body sizes are the stored value / 100 (the script stores them x100).

## Wired: `SCNGIRL` (the girl status screen)
- Added `SCNGIRL` to `WIRED` in `src/prims.c`. After `WWPROF` it has no call left that is not native (`tools/load_exits.py`); its only `LOAD` is `MAINLOOP`. It is reached from MAINLOOP `*SCNGIRL_LOOP` (3 sites). Indicator 11.1% to 11.9%.
- Not verified: nothing of it has run. If it misbehaves in play, take the name out of `WIRED` (one line).

## Wired: SCNKENKO, EVNT005, EVNT007 (2026-11-26)
Added to `WIRED` in `src/prims.c` (names only). `SCNKENKO` is the doctor / health check scene loaded from MAINLOOP; every call it makes is native. `EVNT005` and `EVNT007` are events loaded from MAINEVNT; their only silent calls are `MUSIC(2)` / `MUSIC(6)`, and `MUSIC(6)` is a no-op on DOS/V. Not verified: none of it was compiled or played. Expected on playtest: the three scenes now run and return to MAINLOOP / MAINBORN instead of stopping with "Next script to port"; `EVNT005` still stops at `EECALC` in its ending branch. If one misbehaves, remove its name from `WIRED`.

## WWIVENT: the event picture window (2026-11-26)
`src/ivent.c`: `WWIVENT(1..7, type, ...)` of `WIDIVENT.ASM`. Open saves the screen under the window into the save bank (default 6), draws the frame `FRM04` (small) or `FRM03` (large) and the event picture (`E001`, `L003`, ...) through the load bank (default 4); close puts the saved area back; function 5 moves the window; 6 / 7 name the banks for one call. Small window: 25 x 128 at column 10, row 200; large: 35 x 180. The geometry and the bank rules are written up at the top of `ivent.c`. Uses the same banks as `PTBK` / `PTGT` / `PTX` through three exports at the end of `prims.c`.
Not verified: nothing compiled into the game or run. Things to look at when you playtest: window position on the 400 line screen, that the frame lines up with the picture, and that closing restores the main screen without leftovers. Frame and picture are put plain (not masked), as `PATTAN_PTX` does.
Wired with it: `EVNT011`, `EVNT013`, `EVNT016`, `EVNT017`, `EVNT020`, `EVNT052` (their last non-native call was `WWIVENT`; `MUSIC(2/6)` stay silent). `SCNKENKO`, `EVNT005`, `EVNT007` were wired just before.

## WWGIRL: the girl picture (2026-11-26)
`src/girlwin.c`: `WWGIRL(1..8)` of `WIDGIRL.ASM` / `PT_GIRL_*` of `PICTUER.ASM`. The girl is built from the wall (`FRMMAINM` + room picture `P00n`), body, breast, face, dress and dress-breast parts, on a canvas that is a copy of the screen rectangle (columns 20..57), and put back; the damaged (sleeping) girl is the lower 200 lines of columns 20..79 with `GIRL10X1`; face only is columns 29..45, lines 0..175. The check rules (face 5 at age 10, breast up to 14, the dress table) and the part file names are written up at the top of `girlwin.c`.
Not done: the dissolve of put mode 1 (`OVLAP`) and the fade of the smooth mode (`FEDOUT` / `FEDIN`); the picture is copied at once. Not verified: nothing compiled into the game or run. Things to look at when you playtest: the girl and wall land at the right place (column 20, line 0), a missing part file for some age / dress combination is logged and skipped, `WWGIRL(7)` leaves no leftover of the damaged picture.
Wired with it: `EVNT003`, `EVNT004`, `EVNT045`, `EVNT046`, `SCNDEATH` (their last non-native call was `WWGIRL`; `MUSIC(2)` stays silent).

## Name entry child NAMEIN.COM (`src/namein.c`) - written, syntax checked, not run (2026-11-26)
`PARC(1,"NAMEIN.COM",0,0)` in PARAINIT now runs `namein_run()` (called from `p_PARC` in `src/prims.c`). It replaces the old silent no-op, so the game no longer
runs on the script defaults only. Flow = `KOSO9/MAINLP.ASM` (checked against the machine code of the English `NAMEIN.COM`, which has the same main loop):
family name -> daughter's first name -> daughter's birthday (12 months from Jan 1200) -> father's age -> father's birthday (start year = girl year - age + 10 - 1,
`FATHER_BORTH_D_CHK` applied) -> blood type (0 A, 1 B, 2 O, 3 AB). TRIANGLE steps back, SELECT on the first screen skips everything (defaults stay).
Results are written like `MAIN_F_NAMEIN_SET` (`KOSO/CHILD.ASM`): `P_BORTHYEAR/MONTH/DAY[0,1]`, `P_NENREI[0,1]`, `P_BLOOD`, `NAME_FIRST` (daughter), `NAME_FAMILY`, through the new `game_set_strvar()` (`src/game.c`, same rule as STRCOPY).
Read from the English NAMEIN.COM: the 12 x 5 letter and symbol key tables, 15 character limit, empty name refused, 17 byte name buffers, function keys Done / Back / Letters / Symbols.
Controls: D-pad moves, CIRCLE presses a key, CROSS backspace, START = Done, TRIANGLE cancel; age UP/DOWN +-1, LEFT/RIGHT +-10 (10..99); calendar LEFT/RIGHT day, UP/DOWN week, L/R month.
Not done: keyboard typing, colour overlap (COLOR_OL) and fade-in, guardian star text, "Kanji" tab, forbidden-name list (Japanese), digit-pad for age, original mini font (3x5 digits used).
Guesses to check on playtest: text colours 15 / 14 and key colours (palette record 14 is set with PALET_SET), key and calendar positions on the blue panel, weekday of the 1st from `cal_week_check()`.

## Small primitives and three more scripts (2026-11-26)
- `P100PAR(value, base)` (BBC_P100PAR: `((10000 / base) * value) / 100`, base 0 gives 100), `TIMER2` / `TMCHK2` (second 1/60 s timer;
  `TMCHK2` returns the ticks left in DX) in `src/helpers.c`; `PTM(x, y, rec)` (masked part put) and `PTMD(mode)` (stored) in `src/prims.c`.
- Wired scripts: `EVNT010`, `EVNT036`, `EVNT025` (they only needed `MUSIC`, which is a silent no-op for the sound-effect calls, and `P100PAR`).
- `PALET_SETONLY` is not ported (needs the palette table the original keeps; used by RPGRUN only).
- Not compiled, not run.

## Wired SCNCASTL, SCNVACAN, EVNT044 and sound effects MUSIC(6,n) (2026-11-26) - written, not compiled or heard
- `tools/load_exits.py` showed these three as the cheapest exits: `SCNCASTL` (255 calls, reached from MAINLOOP `*MAIN_SLCT`), `SCNVACAN` (113 calls, from
  RUNNING) and `EVNT044` (77 calls, from SCNCASTL `*SLC_BUKAN`) were native apart from `MUSIC(8)` (already done) and the `WWFRAME(1)` gold figure. Wired.
  SCNCASTL loads only EVNT044 and MAINLOOP, SCNVACAN only RUNNING, EVNT044 nothing outside the wired set.
- `MUSIC(6,n)` (175 calls in the scripts, n = 1..16): `PM2EFC.EFC` is a member of ROOT.LBX (index record `PM2E*`), 912 bytes, laid out like a `.M` file
  without the leading byte: 128 effect start words (effect 0 = a lone 80), effect data, tone area at the offset in the LAST table word (0x2D0), 19
  tone records of 10 bytes (id + nine OPL bytes) ending with `00 FF`. Each effect is one part in the same command language as the songs (FF tone, FD volume,
  F2/F1 LFO, DA portamento, F9/F8/F3 loops, 80 end), so `pmd.c` plays it with the existing part and voice code on a separate voice mixed over the song
  (and without a song). A new effect cuts the one still sounding. Tempo: the driver default (timer B 200).
- `tools/efccheck.py` and `tests/test_efc.py` check the layout and walk all 16 effects with the command lengths (all end cleanly on an 80, use tones that exist,
  1 pass = 18 to 267 ticks).
- Not verified: nothing compiled or heard. The original hands the number to the resident driver (DSOUND.ASM `SNDON` = `FM_EFFECT_ON`); how loud it mixes an effect
  against the song is not known (same level as a song part here). Effect 10 selects tone 109 (`FF 6D`), which the file does not carry: `song_tone()` then uses the
  built-in tone, as for songs. The General MIDI backend (`MUSIC_SAS`) plays no effects. A fade (`MUSIC(2)`) does not fade a sounding effect.
- Line endings: `src/music.c` and `src/music.h` use CRLF (the only files that do); edited in binary mode to keep that.

## Multi-item window `src/itemwin.c` (2026-11-26) - written, not compiled, not run
Binds `ITEMSLCT`, `ITEMST` (also `ITEMST(99)`), `ITEMPRN` 1..6 from `WIDMULT.ASM` + `WIDFREAM.ASM`. Result in `ISITM`: item index over all pages, -1 cancel, -2 "Weapon off", -3 "Armor off".
- Pad: D-pad moves to the nearest box, CIRCLE chooses (white blink, 2 x 6 ticks), CROSS cancels (only if the cancel box is on), L / R trigger changes page.
- Layout, paging and box positions are mirrored in `tools/itemwincheck.py` (tests pass). The cancel / expand boxes stay where page 0 put them, as in the original (`PAGE_RECMAX[0]`).
- Not drawn: corner ornaments (`PT_FRM_KAZARI`), mini font (8x16 font instead; gold has a "G" unit mark guessed); captions of the boxes are not centred. Parameter label and value are one string.
- Guesses: default of `ITEMPRN(6)` page keep is off; `ITEMST` sets `ISITM` as `ITEMSLCT` does.
- The frame bottom border is at y+h-4..y+h-1 (source); `wingrp.c` draws it 3 px higher (Violet's note).
- Next: wire EVNT015 / EVNT006 / EVNT008 once `tools/load_exits.py` shows no other blocker.

## TXSLCT and SCNSYUGO (2026-11-26) - written, not compiled
- `TXSLCT(type)` is `WID_TEXT_STRIME` (`WIDTEXT.ASM`): it makes window `type` the current text window again (reloads the window location and style tables, then `TKTSTL`,
  which swaps in that window's saved cursor and zeroes the typing counter). No frame, no clear. It is not a selection menu; the old "354 calls, the largest gap" note in the
  indicator was only a call count. `p_TXSLCT` in `src/prims.c`: flush the old current window, `g_cur = type`, `txfeed_count_reset()`.
- Why scripts need it: `SLCT` / the disk window leave another window (for example the closed window 5) as the current one, and `SCNSYUGO` calls `TXSLCT(11)` 21 times to print
  into the save/load window again. Without it that text would have gone to the wrong window.
- `SCNSYUGO` (the save / load / quit screen, reached from `PARAINIT` and `MAINLOOP`) is now in `WIRED`. Its calls are bound; what stays imperfect: `PARC(2,x)` goes through the
  disk window of `dsksel.c` (functions 2..9, 201..203 all handled), `WWFRAME(1)` is partial, `XDBG(5)` answers 0.
- Not verified: nothing compiled or run. Whether window 11 still has its saved cursor after the disk window (the port keeps one cursor per window, like the original handles).


## PIC 8..13 virtual VRAM and SSRUNS (2026-11-26) - written, not compiled
- `src/vvram.c/.h`: PIC 8/9/10 rect moves (byte columns), 11/12 draw-target swap (virtual plane swapped into `gfx_fb`, screen kept aside), 13 OVLAP dissolve (MORG 0x88, per-row list rotation + ROR, 4x4 steps, 6 ticks each). Virtual plane is 640x400, not 40 bytes wide.
- `p_PIC` calls `vvram_pic` for 8..13. `SSRUNS` added to `WIRED`. Its loads SSTOUR/SSARTS/SSDANC/SSCOOK are still unwired.

## WWANIME, anime window (2026-11-26) - written, not compiled
- `src/anime.c/.h`: WWANIME 1..17 from WIDANIME.ASM. Two 640x400 virtual planes (small / large types), background save and restore, BG put, plane -> screen copy, masked pattern puts (plain / bank / offset), bank 6 save. Frame via the new `wingrp_frame_normal`. `prims_select_bank` added to prims.c/h (P_BANK behaviour).
- Wired: SSBT02..18, SSCOOK, SSDANC, SSALEND, SSEV022 (WIRED in prims.c). `PIC 14` is a no-op (the original only stores the face file name).
- PIC 17 = WID_FLAME_USER (type 1 = normal frame); SSARTS wired.
- Open: SSEV022 exits to TEST02 (debug) at *X_FINALE; TXF(4/5/6/8) still only notes; GR_F is "partial" in the map only for ornaments/face art.

## Ending text engine and EECALC (`src/ending.c`) - written, not compiled
- `EECALC` is now in the wired list (`WIRED` in `src/prims.c`). It is plain script arithmetic; its `PARC(1,"ENDING.COM")`, `PARC(3,1)`, `PARC(2,2,DI,ES)` and `TXF(7,0)` calls already do what they need. It ends with `LOAD("EEGIRL" / "EEGIRB" / "EEGIRC")` (or `EEWK74`), which are not wired yet, so the run now stops there.
- New `src/ending.c`: the `ENDING.COM` edit-buffer functions that `EEGIRL`/`EEGIRB`/`EEGIRC` call through `PARC(2,n)`: 3 (check print), 4 (print the buffer on the screen, colour 0), 6 (centre lines in the buffer), 8 (cut lines at the right edge), 18 (typewriter display) and 19 (line count for 18). 5, 9, 10, 11, 14..17 stay in `prims.c` (opening credits).
- 6 and 8 now rewrite the edit buffer in place, as `EDT_CENTER` / `EDT_RIGHTCUT` do, so `EDTX(5)` counts the wrapped lines. Because of that `telop_print` (function 14) no longer centres by itself; `OPENING` always calls 6 right before 14, so the opening text should look the same. Not checked on screen.
- 18 renders all lines into a plane first, then shows 12 lines of 23 rows in a view at column 10, row 84, one 16 pixel cell at a time: 6 ticks per cell, none for an empty cell, 60 / 20 ticks after a cell that holds almost nothing (a full stop or comma), and a 5 step scroll of 23 rows before every line after the 12th. The text goes to screen plane 1 only (bit value 2).
- Assumption: the Japanese source cuts a line exactly at the width. The English text is long lines meant to wrap, so a line breaks at the last blank within the width. The English `ENDING.COM` is not in the sources.
- Small additions elsewhere: `gfx_text_mask()` in `src/gfx.c` (the glyph code drawing into a byte buffer), `host_edit_get/set/expand` and `prims_wait_ticks` in `src/prims.c`, `src/prims.h`.
- Not done: 7, 12, 13 (staff roll: used by `EESTAF`), the 16x16 two byte characters. `PIC` still lacks something `EEGIRL` calls (the load-exits tool counts one `PIC` call as missing in each of `EEGIRL`, `EEGIRB`, `EEGIRC`): next to find out.
- Not verified: nothing compiled or run. `tools/endingcheck.py` mirrors the line cutting and the timing rules (`tests/test_ending.py`, 9 tests). The indicator headline does not move: `PARC` stays "partial" as a whole primitive.

## Tournament bracket `WWTOUR` (`src/tour.c`) - written, not compiled; SSTOUR wired
- All 13 functions of `KOSO4/WIDTOUR.ASM`: entry table and name boxes (`WWTOUR(3,4,10)`), pairing per round (8, 4, 2, 1 matches; `5`, `6`, `8`, `12`), win / loss table,
  the bracket lines (`2`, `11`, `13`), `7` the flash of the two name boxes, `9` the result. Drawing follows the source: lines are 3 pixels wide (7 and white for `13`),
  grey for elements that are off drawn first and red over them for elements that are on; the name box is the normal window frame (`wingrp_frame_normal`); the
  name is printed with OR at `(x+1)*8, y*8+4`, colour 9 for an entry that lost, 15 otherwise. Segment tables were generated from the source lines, not typed.
- Quirks kept (see the comment at the top of `tour.c`): element state is shared between calls; `WWTOUR(9)` always answers 1 (the round test is commented out in the
  original); `ELE_CLR_SET` arithmetic; a segment whose x differs is drawn horizontal. Deviations: out of range table reads are ignored, and the flash waits with
  `prims_wait_ticks`, so START cuts it short.
- Wired: `SSTOUR` (added to `WIRED`). It was the load target of `SSRUNS` and `SSBATL`. Still silent inside it: `GR_F(3)` twice (line 1210, 1225) and `TXF(4, STR_WORK, 20)` (line 678).
- New exit after wiring it: `SSBFIN` (see `docs/load-exits.md`). `EETN01/02/05/06` in the list are not real blockers: those scripts do not exist in the English data.
- Not verified: nothing compiled or run. `tools/tourcheck.py` mirrors the bracket logic and `tests/test_tour.py` (15 tests: tables, pairing, a random full tournament,
  attributes) passes; it cannot find a C typing slip or a wrong pixel.

## The warrior pilgrimage map window `src/musya.c` (2026-11-26) - stage 1, syntax checked, host rendered, not run in the game

`WWMUSYA` is the last exit of the wired scripts (`RUNNING` -> `RPGRUN`, 26 calls). In the original it is a thin wrapper
(`KOSO4/WIDMUSYA.ASM`) around the child program `MUSYAE.COM` (`KOSO7`: `MUSYAE.ASM`, `VIEWMAP.ASM` 5043 lines, a planar chip engine
with walking, effects, camp and map edits). It is ported in stages; `musya.c` holds both halves.

Done (stage 1): the wrapper state machine; the six map types (size, animation chip ranges, day / night palette record) from the
tables of `WIDMUSYA.ASM`; loading `MAPxx0.MAP` / `.ATR` and the chip banks `CIPxx<n>.BNK` selected by the bank switch bits
(RPG.LBX, RP2.LBX); the view of 28 x 24 chips at (64, 8): background chip, mask chip overlay (bank 4), the girl (2 x 3 chips,
bank 5, direction 0..3) with the mask / attribute priority rules, the water chip swap; `WWMUSYA` 1, 2, 5, 8, 9, 10, 11, 12, 16, 17,
21, 22, 23, 24 and the palette part of 18. `tools/musya_harness.c` renders the first screen of the East, West, South and North 1
maps with the real `fs.c` / `gfx.c` / `pt1.c` and the palette from `PM2.EXE`: tiles, towers, signs, the girl and the colours match
what a PC-98 screen should look like (looked at, not compared with the original).

Chip format found (no document had it): 128 bytes = 16 x 16, four planes of 32 bytes (16 rows x 2 bytes, MSB left), plane 0 is
colour bit 0; 128 chips per 16384 byte bank; chip word bits 0..6 chip, 7..9 bank, 10..15 mask chip (bank 4: pattern at n * 128,
mask at n * 128 + 8192); character word: chip, bank in bits 8..10 (girl = bank 5, patterns 0..47, masks +6144), effect chip in
bits 11..14, bit 15 = mask in front.

Not done (stage 2 and later, in this order): walking `WWMUSYA(3)` (`MAP_MOVE`, `DIR_AJAST`, `MAP_LOC_AJAST`, attributes, the pad
replacing the mouse direction window `WIDDIRSL.ASM`, place events, time out, the 10 step pick-up); effects `WWMUSYA(4)` (hole,
marsh, camp, falls, stairs, 15 variants); map shift (13), camp (14), in-map select (15); map edits (19: chests, spring, stairs)
and guardian star chips (20; the flags are kept); the palette cross fade of 18 / 3 and the west map palette interrupt; the camp
bank. **`RPGRUN` is not in `WIRED[]` on purpose:** `RPGLOP` calls `WWMUSYA(3)` in a loop, and without walking the day would end
at once. Wire it when walking works. Also still missing for `RPGRUN`: `WWFRAME` function 1.

## Walking on the pilgrimage map, WWMUSYA(3) (2026-11-26) - host tested, not run in the game
- `src/musya.c`: `WWMUSYA(3)` is a port of `MUSYA_WALK` (WIDMUSYA.ASM) and `MAP_MOVE` (VIEWMAP.ASM) with `DIR_AJAST`, `MAP_LOC_AJAST`, `MAP_LOC_CHECK`, `GET_ATTR`
  (attribute 2 rows below the girl; 0 = blocked), `VIEW_SLIP` (ice, attributes 4 / 5), `CHAR_DIRECTION`, the 60 Hz day / night time budget (timer 5, kept in `time_left` so
  mode 5 continues and `WWMUSYA(23)` reads it), the 7 tick step timer, `CHK_EVENT50N` (every 80 steps, 6 % from feeling 150, 10 % from 400) and the day <-> night palette overlap (modes 3 / 4, 120 ticks).
  Returns AX 0 / 1 place event (attribute 7) / 2 time out / 3 camp / 4 event 50, BX CX map position, DX direction, SI grand level (always 0), DI BP original direction.
  Drawing now only repaints the chips that changed (`NOW_VIEW_TBL`), reset by every redraw.
- Deviations: the pad replaces the mouse arrow window (d-pad = 8 arrows, TRIANGLE = camp button, window not drawn); no PC98 page flip (so the time-out check runs every pass, as on DOS/V).
  Not ported: `GRAND_LEVEL_AJAST` (marsh sinking), camp walk mode, west map palette interrupt (modes 6 / 7).
- Tested with `tools/musya_walk_harness.c` (real fs / gfx / pt1, virtual clock, scripted pad): 70 ticks of RIGHT = 11 steps then time out (status 2, time left 0); TRIANGLE = status 3 with
  the remaining time kept; a longer route ends on a signpost (status 1). Screen looked at, not compared with the original. Nothing run in the game.
- `RPGRUN` is NOT in `WIRED` yet. Found while checking: `p_LOAD` compares the whole string, but `RPGRUN` ends with `LOAD("RPGLOP,RPG000")`, so a comma list needs handling (or entries) first;
  the scripts after it still need `WWMUSYA` 4 (effects), 13 (map shift), 14, 15 (select), 19 (edits): 86 of RPG000's 90 unbound calls are WWMUSYA. Also `WWFRAME(1)`.

## RPGRUN wired, map shift, select, comma LOAD lists (2026-11-26) - syntax checked, not run in the game
- `tools/load_exits.py` at the start: exits `RPGRUN` (from `RUNNING`) and `EETN01/02/05/06` (from `EETNMT`). The four `EETN` scripts are in no English LBX (`TXEE.LBX` holds only
  `EETN03/04/07/08/09` and `EETNMT`), yet `EECALC` can pick them (`WORK_KIND` 3 with `WORKS_NUM` 1..23, kinds 5 and 6). Data question for the user: either the English release lacks them or the data folder is incomplete.
- `src/prims.c`: `p_LOAD` accepted only a single wired name; `RPGRUN` ends with `LOAD("RPGLOP,RPG000")` and `bb_load()` already joins a comma list into one text, so `p_LOAD` now accepts a list when **every**
  name in it is wired (the "Next script to port" message names the first name that is not). 58 scripts added to `WIRED`: `RPGRUN`, `RPGLOP`, `RPG000..003`, `RPGCMP`, `RPGMNS`, `RPGMEN`, `RPGDWN`, `EVNTBSIN`, `EVNTBSN2`, `EVNTBSN3`,
  `RPZ01N..RPZ25N`, `RPY01N..RPY09N`, `EVNT028..035`, `EVNT047..049`. Every primitive they call is bound; the partial ones (`WWMUSYA`, `TXF`, `GR_F`, `PIC`, `WWFRAME`) were checked at function level:
  everything they call of `TXF` (2, 10, 11), `GR_F` (1..4), `PIC` (8..12), `WWFRAME` (1, 2, 50) exists. What is still missing is only in `WWMUSYA` (below).
- `src/musya.c`: `WWMUSYA(13)` = `MAP_SHIFT` (VIEWMAP.ASM): count steps of 7 ticks, adds the map and girl shifts (no range or attribute check), `VIEW_DRAW` with the direction cleared. `WWMUSYA(15)` = the select: the
  string comes in `SI` (string arguments of the script go to SI), the answer in `BX`; it opens the `SLCT` window through the new `prims_select()` (no cancel; `ISLCT` and `DX` are restored).
  Argument note: `WWMUSYA(4,n)` has the effect number in **BX** (the "(CX)" in the BBCTOOL3.ASM comment is a typo, the wrapper reads BX).
- Still only noted in `WWMUSYA`: 4 effects (51 calls in the RPG scripts), 14 camp, 19 map edits (30 calls), 20 guardian star chips, the day/night cross fade of 18. The pilgrimage runs without those: effects do nothing,
  chests and springs are not redrawn. Playtest `RUNNING` -> `RPGRUN`; the log lists each piece once.
- Indicator: 47.3% -> 55.2% (scripts 67.1% -> 82.9%, 168 -> 226 wired scripts). `tests/`: 20 files, all pass (they do not cover C).

## Save slots: FFDISK(1,2,3) - written, host-checked, not run in the game
- `src/savedata.c/.h`: save, load and check of the ten slots in the original `PM2/ver1.02` file (`KOSO6/PARADISK.ASM`, `PDISK_SAVE` / `LOAD` / `CHECK`), named `F101.GNX` .. `F110.GNX` in the game folder (digits 3 and 4 of the five digit slot number). Same bytes as the DOS game: your DOS saves load, and a save made here loads in DOS. Older `ver1.00` / `ver1.01` files (no header size field) load too, as in `PARA_AREA_LOAD`.
- Layout (written at the top of `savedata.c`): 58 byte header (name, date), 10 parameter blocks (10, 45, 2, 19, 5, 22, 161, 7, 147, 14 words), four 32 byte name buffers, `ROOM_PIC`, `DRESS_NUM`, dress / equip / arms with texts, `ITEM_MAX`, 50 items with texts, the health care text. 6930 bytes in all.
- The blocks are the variables `pcalc_para_clear()` already names. Words of the technical block that no script variable names (`V_KOGK_KIN`, `T_BK_*`, `H_BK_*`) are kept inside `pcalc.c`; `pcalc_hidden_cell()` gives access. Item and equipment texts come from `items.c` (`items_text_ptr`) and are republished after a load. `FFDISK(3)` hands the name over as "first family" (a text handle in DI); the data select window cuts it at 20 bytes.
- **Names:** `NAME_FIRST` and `NAME_FAMILY` are two words each in the EXE's symbol table (the original stores two pointers), so the in-place `STRCOPY` kept only 3 letters of a name ("Olive" became "Oli"). They now live in four 32 byte buffers in `savedata.c`, reached through `savedata_strvar` / `savedata_strcopy`, which `game_strvar`, `p_STRCOPY` and `game_set_strvar` call first. This also serves the name entry child (`namein.c`) and `@R` / `@F`.
- Checked on the host with the real `symtab.c`, `fs.c`, `items.c`, `pcalc.c` (`tools/savedata_harness.c`): each of the 8 saves in `data/` decodes and re-encodes byte for byte; each loads into the script variables and saves again byte for byte (this includes the hidden technical cells, the item texts and the names). `tests/test_savedata.py` parses the same files with an independent reader (size, block lengths, header date equals the calendar block).
- Deviations: the original raises BBERROR 101 on a disk error, here `FFDISK` answers 1. No disk change (`FFDISK(4)` still says "no floppy").
- Not verified: not compiled into the running game, nothing on the PSP (file writes go through `fs_write_loose`). Playtest: pray (command 8) -> record -> slot -> the list now shows your F101..F110 saves with date and name; picking one in "load" should bring that game back (the script reloads the main screen). Things I could not check: whether script state kept outside the variables (open windows, the music, the calendar's cached strings) needs a refresh after a load; the original reloads the screen after `FFDISK(2)`, and so does the script.


## Name entry look on the 400 line screen, English 8x16 font (2026-11-26) - written, not compiled
- Cause: NAMEIN is one of the few 480 line screens (40 line wood bars FRMNAMEU/D around a 400 line picture). `namein.c` drew boxed keys in the 8x8 stand-in font and filled the calendar with the panel colour.
- `src/gfx.c`: the real English text font is now loaded from `PM2.EXE` (96 glyphs of 8x16 at file offset 0x1D15C, found by its first two glyphs) and used by `gfx_text` everywhere; the 8x8 table stays as fallback. This changes the look of all text in the game (same 8x16 cell, so layouts do not move). Revert = remove the font16 block in `font_load` / `glyph`.
- `src/namein.c`: bars not drawn, the 400 line picture is shown whole. Letters bare on the teal panel (highlight box only on the cursor), function words Done/Back/Letters/Symbols, name centred above the prompt, no underline row. Calendar: ground colour taken from FRMBORTL/R, 3 x 4 months 190 px / 85 lines apart, day numbers in the 8x16 font at a 13 line pitch, Sundays colour 13, black boxes with year / month / day top left. Positions are measured from the two DOS screenshots, so expect small offsets (month block x origins are the least certain).
- Not done: wood bars (could be overlaid like the title's, but that would cut the calendar), mouse cursor, palette overlap COL_OL.

## Session 2026-11-27: TXCLR, JOB / TRG wiring, load_exits accuracy
- `TXCLR` (`p_TXCLR` in `src/prims.c`): WID_TEXT_CLR -> TKTCLR (clear the text area, cursor home, typing counter 0). It calls `host_direct('C')`, the same path as the `@C` code. It was the only unbound call in the work and training result scripts.
- Wired: `JOB000..JOB014`, `TRG000..TRG009` (RUNNING loads them through a variable) and `SCNKYUSO`. Written, `gcc -fsyntax-only` clean on `prims.c`; not compiled into the game or run. Not checked: whether RUNNING really reaches them with the right variable values.
- `WWFRAME` frame 50 now puts FXHPMP record 0 only (as `PT_FRMFULL_RPG_HPMP`); frame 2 puts 0..2.
- `tools/load_exits.py` was wrong about `PIC` and `PARC`: a handler with a `switch` but no `bb_note_unimplemented` counted every call as not native, so `PIC(14..19)` and `PARC(1..4)` showed up as the top blockers although they are implemented. It now reads the listed cases as native and the rest (including a silent default) as gaps, and counts `note_once(` (musya.c) as a gap marker. Handlers without a switch (if-chains) are still counted as fully not native.

## Session 2026-11-27: WWMUSYA(4) effects (src/musya.c) - written, `gcc -fsyntax-only -Wall -Wextra` clean, not compiled into the game or run
- `WWMUSYA(4, n)` (effect number in BX) = `MUSYA_EFC` -> `MAP_EFC_SET` (`VIEWMAP.ASM`), all 15 variants: 1 / 2 hole in / out, 3 / 4 marsh in / out, 5 / 6 camp (empty RETs in the original), 7 waterfall, 8 / 9 up / down, 10 / 11 from up / from down, 12 fall into snow, 13 / 14 left / right, 15 flee from the war god.
- Same machinery as the original: `GIRL_AN_TBL` / `GIRL_AN01_TBL` / `GIRL_AN02_TBL` (6 chip words, 2 x 3), `VIEW_EFC_DRAW` (girl chips straight into the second word of the view cells, no priority or attribute pass), `VIEW_EFC_BG_DRAW` (background words, marsh water), `SHIFT_MAPMOV` (put modes 0 and 2, with or without `DIR_AJAST` / `MAP_LOC_CHECK`), `GIRL_DRAW`, `GIRL_SPIN`, `EFC_FALLS`, `EFC_FALLS_SNOW`, `EFC_UPDOWN_IN / OUT`; times 7 / 7 / 4 / 7 ticks as in the source, timers are `tm_set` / `tm_wait` on `plat_ticks60`.
- Deviations: no 98 page flip (`VRAM98*`, nothing on the DOS/V build). **`GRAND_LEVEL` is not written** (the original sets 0 in effect 2 and -1 in effect 4 and relies on `GRAND_LEVEL_AJAST` in `VIEW_DRAW` to keep it right afterwards; that routine is not ported, so writing -1 would leave `WWMUSYA(3)` returning -1 in SI for good). When `GRAND_LEVEL_AJAST` is ported, add the two assignments to `efc_from_hole` / `efc_from_marsh`.
- Falls length comes from `WWMUSYA(11)` (`M.falls_len`, default 1 as in `MUSYAE.ASM`).
- Playtest: any RPG hole / marsh / stairs / waterfall / snow fall event; the girl should sink, climb out and spin, or step in and out of doors up / down / left / right.

## Session 2026-11-27: WWMUSYA(19) map edits, (6) and (20) (src/musya.c) - `gcc -fsyntax-only -Wall -Wextra` clean, not compiled into the game or run
- `WWMUSYA(19, n)` = `MAP_EDITION` / `MAP_EDITER` (`VIEWMAP.ASM`): 1 west spring dried up (`MAP_EDIT_WEST_SPRING`), 2 north guardian star (`MAP_EDIT_STAR`, 2 x 4 chips from the star set by `WWMUSYA(20)`), 3 / 4 stairs vanish (`MAP_EDIT_S_STEP` / `B_STEP`, map and attributes), 5..9 chest 1..5 open (east, west, south, north 2 tables from `TREA_*_X/Y`). The flags are kept in `M.edit` and `MAP_EDITER` now runs after every map load (`load_map`), as `MAP_MAP_RELOAD` does, so `WWMUSYA(10)` / `(21)` keep the edits. The view is not redrawn by the edit (the scripts call `WWMUSYA(8,1)`).
- **Source oddity, ported as is:** 10..14 ("chest close") set the flag of chest n - 5 to **1**, the same as 5..9 (`MOV TBL_EDIT_FUNC[BX],1`). The earlier code here cleared the flag instead. With the source a chest that could not be taken (inventory full) stays drawn open after `WWMUSYA(21)`. If that looks wrong in the game, change `map_edition` to clear the flag for 10..14 (one line).
- `WWMUSYA(6)` (`MUSYA_MODE_RPG`) only opens the arrow window of `WIDDIRSL`; the pad replaces it (as in walking), so it is a plain no-op now, no log note. `WWMUSYA(20)` is only a store of the star number (`MAP_SYUGO_SET`), no note either.

## Session 2026-11-27: WWMUSYA(18) day / night cross fade (src/musya.c) - `gcc -fsyntax-only -Wall -Wextra` clean, not compiled into the game or run
- `WWMUSYA(18, n)` = `MUSYA_DAY_NIGHT`: 1 day palette, 2 night palette (as before), 3 day -> night and 4 night -> day now run the overlap (`PALET_EVENING` / `PALET_MORNING` -> `PALET_OV_LAP` -> `PLTOLS`) with the walking fade code (`fade_begin` / `fade_step`). Length from `PLTEFC.ASM`: `STPDEV` 20 steps x `INT_V_INTERVAL` 5 V-syncs = 100 ticks (`TIME_PALET_OL`).
- **Deviations:** (1) the original starts the overlap from the V interrupt and returns at once (the script goes on, e.g. `EFC(16)`, `WAIT1`, `TIMER1`); the port has no frame hook, so the call waits the 100 ticks. The scripts that use 3 / 4 (`RPGCMP`, `EVNT048`, `RPGMNS` through `DAYLIGHT`) follow it with a wait or a fade anyway. (2) The steps are a straight RGB mix over the time, not the 20 colour-space steps of `PLTOL_DEV`. (3) The fade of `WWMUSYA(3)` while walking still uses 120 ticks (`TIME_EVENING`), the walk timer, not 100; not changed.


## Session 2026-11-27: frame corner ornaments (WID_KAZARI) - `gcc -fsyntax-only -Wall` clean on wingrp.c, itemwin.c, dsksel.c; not compiled into the game or run
- New `wingrp_kazari(num, xc, y, wc, h, bottom_up)` in `src/wingrp.c` (declared in `wingrp.h`): WID_KAZARI (bottom_up 15) / WID_KAZA2N (4) over PT_FRM_KAZARI / PT_P_KAZARI. Reads `FXKAZA.PT1`, puts records num..num+3 at the four corners with PATTAN_PTX semantics (record origin ignored, not masked). Right column = xc + wc - 2, bottom row = y + h - 1 - bottom_up.
- Wired: `itemwin.c` `frame_fill` (set 4, BASE_MLUT_FLAME), `dsksel.c` (set 12, BASE_LDSV_FLM) on both frames.
- **Not wired:** selection window `slc_draw` in `prims.c` (BASE_SLCT_FLM, set 0): not confirmed that WIDSLCT puts them there; one line `wingrp_kazari(0, x/8, y, w/8, h, 15)` after `wingrp_frame_gold` if it does.
- **Unverified:** that FXKAZA raw record numbers 0..15 are the four sets in that order (pattern number = P_NUM_FXKAZA + n, bank order assumed); itemwin puts them on the small cancel / page boxes too; dsksel on the side menu too.
- Playtest: item / weapon shop window, save / load window: four corner pieces should sit on the frame corners; if they look scrambled the record order is wrong (log shows nothing then).
