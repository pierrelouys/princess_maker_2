# WIP status

## Done (psp/src)
- `fs.c`      LIBINDEX.DIR wildcard resolver (same rules as DSKCH2.ASM) + LBX member reader.
               Logic checked in a Python port: 1197/1204 members resolve to their own library
               (the 7 others are names duplicated across libraries; first match wins, as in the original).
- `pt1.c`     PT1 decoder (type 2/3 images, mask pairing, type 4 palette records). Logic checked against
               `tools/pt1_to_png.py` on all 771 PT1 members.
- `gfx.c`     640x400 16-colour indexed screen, put/get/box/text, HSB palette records -> RGB, fade level.
               Font: 8x8 ASCII table found inside PM2.EXE, drawn 8x16 (stand-in; not confirmed as the in-game font).
- `platform.c` PSP GU output (two 320x400 T8 textures + shared CLUT), pad, timing, exit callback.
- `symtab.c`  Builtin symbol table read from PM2.EXE (English build has 327 names; data vs code by segment).
- `bb.h`      Interpreter interface.

- `bb.c`      Script unlock (LZ + KANFUKU + UNPACHANKA), loader, label/depth index and the interpreter.
               Lines are parsed as they run (same grammar as `tools/bbcheck.py`), not compiled to a binary stream.
- `prims.c`   The 22 primitives OPENING.TXT calls (STRSCLEAR GRPCLS TIMER1 PARC LOAD EFC PIC PTBK PTLD PTLA PTCLR
               PTGT PTX PTMF PTPLT EDTX TXLC TXOPEN TXCLOSE TXFACE TXT TXA), the print/direct hooks, and native
               versions of the ENDING.COM calls PARC(2,5/6/9/10/11/14/15/16/17).
- `main.c`    Entry point: init, splash (TITLE3L/R from OP.LBX), run OPENING, closing note when MAINEVNT is requested.
- `pt1.c`     Now also keeps the raw record numbering (masks and palettes count) used by PTX/PTMF/PTPLT.
- `tools/bbtrace.py`  Host-side trace that mirrors `bb.c` statement by statement. `OPENING.TXT` runs to
               `LOAD("MAINEVNT")` (461 primitive calls, 1515 line steps) with the expected argument values.

## Not verified
Nothing in this tree has been compiled or run on a PSP. `bb.c` logic was checked only through `bbtrace.py`.

## Stubbed or approximate
- Sound: MUSIC and PLAY are not bound (silent no-ops).
- Any primitive without an implementation is a silent no-op; `bb_last_unimplemented()` names the last one.
- LOAD of any script other than the running one ends the run (MAINEVNT is not wired up yet).
- Text windows: frame, size (46 bytes x 100 px for every type), face placement and 20 px line step are guesses,
  not the WIDTEXT/WIDFREAM geometry. No window-open animation, no per-character text feed. Double-byte text is skipped.
- Font is the 8x8 ASCII table from PM2.EXE drawn 8x16.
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
