# Recompilation indicator

**7.5% of the game recompiled**

- Scripts: **4.2%** of 19,992 primitive calls in 258 scripts run natively
- Native source: **10.9%** of 87,272 lines in 170 PC-9801 assembly files ported

Headline = average of the two. Full counts 1, partial counts 0.5, missing 0. Static analysis of the source tree (`tools/recompile_indicator.py`); nothing is compiled or run by the indicator.

## Scripts

Wired into the port: 5 of 258 scripts (1,021 of 19,992 calls). Primitives bound: 36 full, 6 partial.

| Wired script | Primitive calls | Of which native |
|---|---|---|
| OPENING | 332 | 94% |
| MAINBORN | 208 | 82% |
| MAINEVNT | 82 | 85% |
| MAINLOOP | 283 | 62% |
| PARAINIT | 116 | 89% |

Biggest gaps by call count (primitive, calls in all scripts, state):

- `WWMUSYA` 510 - not bound
- `WWANIME` 483 - not bound
- `PIC` 374 - partial
- `TXSLCT` 354 - not bound
- `PTM` 340 - not bound
- `MUSIC` 314 - partial
- `CLENDER` 214 - partial
- `GRPUPD` 210 - not bound
- `WWIVENT` 195 - not bound
- `GR_CLOSE` 165 - not bound
- `GRPOPEN` 158 - not bound
- `TXF` 150 - partial
- `WWPROF` 137 - not bound
- `PARC` 127 - partial
- `ITEMPRN` 113 - not bound
- `GR_OPEN` 100 - not bound
- `GR_F` 75 - not bound
- `STRSTACK` 74 - not bound
- `ITEM_SRCH` 49 - not bound
- `IRAND999X` 48 - not bound

## Native source

| Directory | Files | Lines | Ported |
|---|---|---|---|
| PM2/KOSO | 23 | 14,992 | 31.3% |
| PM2/KOSO10 | 6 | 2,398 | 16.3% |
| PM2/KOSO11 | 11 | 5,492 | 6.6% |
| PM2/KOSO12 | 13 | 4,891 | 0.0% |
| PM2/KOSO2 | 63 | 24,469 | 0.8% |
| PM2/KOSO3 | 10 | 3,905 | 0.0% |
| PM2/KOSO4 | 20 | 16,903 | 19.6% |
| PM2/KOSO5 | 2 | 125 | 0.0% |
| PM2/KOSO6 | 7 | 3,882 | 14.9% |
| PM2/KOSO7 | 5 | 5,716 | 0.0% |
| PM2/KOSO9 | 9 | 4,310 | 0.0% |
| PM2/KOSOIPL | 1 | 189 | 0.0% |

Files counted as ported (from `tools/port-map.csv`):

| File | Lines | State | In | Note |
|---|---|---|---|---|
| PM2/KOSO/BBCOMPIL.ASM | 3,148 | partial | bb.c | interpreter runs script text directly; no debugger or compile pass |
| PM2/KOSO/BBCTOOL.ASM | 999 | partial | prims.c | SLCT SLCTX SLCPOS TXT TIMER etc |
| PM2/KOSO/BBCTOOL2.ASM | 101 | partial | game.c | FFDISK only |
| PM2/KOSO/BBCTOOL3.ASM | 2,699 | partial | prims.c | part of the primitive set |
| PM2/KOSO/BBSYMBL.ASM | 786 | partial | symtab.c | names and kinds from PM2.EXE; bindings by name |
| PM2/KOSO/BBTEXT.ASM | 592 | partial | prims.c | text printing in windows |
| PM2/KOSO/BBUNLOCK.ASM | 524 | partial | bb.c | script unlock and LZ unwrap |
| PM2/KOSO/DMUSIC.ASM | 533 | partial | pmd.c | PLAY and MUSIC 1 2 8 only |
| PM2/KOSO10/MAINLP.ASM | 780 | partial | prims.c | ending child functions 5 6 9 10 11 14 15 16 17 |
| PM2/KOSO11/MAINLP.ASM | 269 | partial | prims.c | DSKTOOL child: 1 101 102 201 202 203 |
| PM2/KOSO11/WIDCMND.ASM | 454 | partial | prims.c | command window without mouse |
| PM2/KOSO2/RANDAM.ASM | 195 | full | game.c | same scaling; shuffled bag instead of QRDGET |
| PM2/KOSO4/PICTUER.ASM | 2,775 | partial | prims.c | pattern banks and put; girl face names |
| PM2/KOSO4/WIDCLEND.ASM | 1,015 | partial | calendar.c | date rules done; calendar window not drawn |
| PM2/KOSO4/WIDFACE.ASM | 75 | partial | prims.c | girl face only |
| PM2/KOSO4/WIDSLCT.ASM | 1,288 | partial | prims.c | plain native selection window |
| PM2/KOSO4/WIDTEXT.ASM | 1,487 | partial | prims.c | text window frame and text; no feed timer |
| PM2/KOSO6/PARACALC.ASM | 1,021 | partial | game.c | GOLDADD only |
| PM2/KOSO6/UNITSTR.ASM | 134 | partial | prims.c | plain digits instead of full-width padded text |

To change a state, edit `tools/port-map.csv` and run the tool again.
