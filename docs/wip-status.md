# WIP status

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
- PALET_SET uses PALET.PT1 if the data has it; it is not among the English library members, so the default palette is used.
- TXF(4, 5, 6, 8) are not ported. The text feed timer (TXF 7/10/11/12) is stored but not used by the text printer yet.

## Open audio issues (pmd.c, nothing compiled or heard yet)
- Tempo is unconfirmed. PMDL's INT 8 handler counts IRQs up to 2 before it runs a tick, which reads as half rate; the jingle wait in SSRUNS (B7 held for MUSIC(8,450) = 7.5 s, last note at 6.5 s at the full IRQ rate) says full rate, which is what is used. `TICK_DIV` in pmd.c flips it. A first test of the half-rate build was reported as wrong tempo, jingles outlasting their scenes and music in silent moments.
- Fade: MUSIC(2) is the driver's fade-out function (AH=2, AL=6, PMDL stops when the fade value overflows 255 in steps of 6). The step rate was not pinned down (about 12 s or more); pmd.c uses a fixed 1.5 s linear fade.
- PLAY(n) ignores n while n is the last started number, even after the track ended (as the driver glue does); MUSIC(1)/(2) clear it. Not checked against a real run.
- Timbre and levels are estimates: operator modulation depth (2 cycles at full scale), feedback depth, mix level 0.22, vibrato/tremolo depth, key scale and envelope curves follow the OPL as far as remembered, not measured.
- Not implemented: sound effects MUSIC(6,n) / PM2EFC.EFC, rhythm and ADPCM parts (empty in P1.M, the other files not checked), volume LFO, LFO types other than triangle, pan, register-poke commands (EF, E0), master volume. The MIDI routes (.MMD, MT-32 and General MIDI) are not started; MUSIC 3/4/5/7/11 mode selection is ignored (SB assumed; START.TXT is skipped by this port).
- No audio output on the music-off setup choices ("No sound" in START.TXT) because that menu is not run.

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
  Frame art is a plain box (the original BASE_FLAME / PT_MINI_FRAME patterns are not reproduced). No window-open animation, no
  per-character text feed. Double-byte text is skipped.
- Font is the 8x8 ASCII table from PM2.EXE drawn 8x16. Glyphs m and w are replaced (3-stem pattern) because the stock
  one-pixel middle stem is lost when the screen is scaled to the PSP display, which made m read as n.
- EFC: 0-4, 7-10, 16, 17 are simple fades (16 frames). 5, 6, 11-15, 18-25 do nothing; EFC(24)/(25), the
  palette 5-7 animation of the opening, is therefore missing.
- Opening telop: the virtual plane keeps only bit 0 of each pattern pixel and is scrolled into bit 3 of the screen.
  PIC(19) palette entries use the HSB scale of the palette records. The scroll timing is `wait` frames per step.
- PTPLT ignores the table number; the palette becomes active at once.
- @F and @R use placeholder names ("Hero", "Princess"). @T and @1..@9 are ignored. @P/@C wait for TIMER1 or a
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
