# Recompilation indicator

**55.5% of the game recompiled**

- Scripts: **82.9%** of 19,992 primitive calls in 258 scripts run natively
- Native source: **28.2%** of 87,272 lines in 170 PC-9801 assembly files ported

Headline = average of the two. Full counts 1, partial counts 0.5, missing 0. Static analysis of the source tree (`tools/recompile_indicator.py`); nothing is compiled or run by the indicator.

How to read it: only wired scripts (the ones that can run in the port, `WIRED` in `src/prims.c`) count in the script half; an unwired script counts 0 however complete its primitives are. The number moves by wiring in more scripts and by closing the gaps inside the wired ones, in that order of priority (`docs/AGENTS.md`, Priorities).

## Scripts

Wired into the port: 226 of 258 scripts (17,182 of 19,992 calls). Primitives bound: 93 full, 8 partial.

| Wired script | Primitive calls | Of which native |
|---|---|---|
| EEALLE | 351 | 100% |
| EECALC | 11 | 82% |
| EEGIRB | 76 | 92% |
| EEGIRC | 84 | 93% |
| EEGIRL | 75 | 92% |
| EESTAF | 188 | 79% |
| EETN03 | 312 | 100% |
| EETN04 | 310 | 100% |
| EETN07 | 47 | 99% |
| EETN08 | 174 | 100% |
| EETN09 | 308 | 100% |
| EETNMT | 11 | 95% |
| EEWE01 | 60 | 100% |
| EEWE02 | 51 | 100% |
| EEWE03 | 45 | 100% |
| EEWE04 | 41 | 100% |
| EEWE05 | 39 | 100% |
| EEWEDD | 76 | 99% |
| EEWK01 | 74 | 98% |
| EEWK02 | 76 | 98% |
| EEWK03 | 71 | 98% |
| EEWK04 | 70 | 98% |
| EEWK05 | 70 | 98% |
| EEWK06 | 55 | 97% |
| EEWK07 | 63 | 98% |
| EEWK08 | 59 | 97% |
| EEWK09 | 56 | 97% |
| EEWK10 | 54 | 97% |
| EEWK11 | 56 | 97% |
| EEWK12 | 56 | 97% |
| EEWK13 | 60 | 98% |
| EEWK14 | 61 | 98% |
| EEWK15 | 55 | 97% |
| EEWK16 | 56 | 97% |
| EEWK17 | 55 | 97% |
| EEWK18 | 56 | 97% |
| EEWK19 | 55 | 97% |
| EEWK20 | 56 | 97% |
| EEWK21 | 58 | 97% |
| EEWK22 | 57 | 97% |
| EEWK23 | 60 | 98% |
| EEWK24 | 53 | 97% |
| EEWK25 | 50 | 97% |
| EEWK26 | 52 | 97% |
| EEWK27 | 52 | 97% |
| EEWK28 | 51 | 97% |
| EEWK29 | 51 | 97% |
| EEWK30 | 51 | 97% |
| EEWK31 | 51 | 97% |
| EEWK32 | 50 | 97% |
| EEWK33 | 50 | 97% |
| EEWK34 | 50 | 97% |
| EEWK35 | 48 | 97% |
| EEWK36 | 51 | 97% |
| EEWK37 | 51 | 97% |
| EEWK38 | 50 | 97% |
| EEWK39 | 63 | 98% |
| EEWK40 | 68 | 98% |
| EEWK41 | 68 | 98% |
| EEWK42 | 62 | 98% |
| EEWK43 | 54 | 97% |
| EEWK44 | 52 | 97% |
| EEWK45 | 53 | 97% |
| EEWK46 | 54 | 97% |
| EEWK47 | 64 | 98% |
| EEWK48 | 64 | 98% |
| EEWK49 | 57 | 97% |
| EEWK50 | 57 | 97% |
| EEWK51 | 54 | 97% |
| EEWK52 | 56 | 97% |
| EEWK53 | 57 | 97% |
| EEWK54 | 58 | 97% |
| EEWK55 | 75 | 98% |
| EEWK56 | 69 | 98% |
| EEWK57 | 54 | 97% |
| EEWK58 | 55 | 97% |
| EEWK59 | 55 | 97% |
| EEWK60 | 55 | 97% |
| EEWK61 | 63 | 98% |
| EEWK62 | 55 | 97% |
| EEWK63 | 50 | 97% |
| EEWK64 | 55 | 97% |
| EEWK65 | 52 | 97% |
| EEWK66 | 51 | 97% |
| EEWK67 | 50 | 97% |
| EEWK68 | 63 | 98% |
| EEWK69 | 63 | 98% |
| EEWK70 | 60 | 98% |
| EEWK71 | 67 | 98% |
| EEWK72 | 63 | 98% |
| EEWK73 | 67 | 98% |
| EEWK74 | 143 | 98% |
| EEWORK | 43 | 93% |
| EVE4243S | 1 | 100% |
| EVNT003 | 51 | 100% |
| EVNT004 | 49 | 100% |
| EVNT005 | 131 | 100% |
| EVNT006 | 60 | 100% |
| EVNT007 | 69 | 100% |
| EVNT008 | 69 | 100% |
| EVNT010 | 80 | 100% |
| EVNT011 | 74 | 100% |
| EVNT013 | 67 | 100% |
| EVNT015 | 438 | 100% |
| EVNT016 | 36 | 100% |
| EVNT017 | 51 | 100% |
| EVNT020 | 124 | 100% |
| EVNT021 | 29 | 100% |
| EVNT022 | 20 | 100% |
| EVNT023 | 14 | 100% |
| EVNT025 | 32 | 100% |
| EVNT026 | 159 | 100% |
| EVNT028 | 106 | 96% |
| EVNT029 | 287 | 97% |
| EVNT030 | 96 | 98% |
| EVNT031 | 113 | 96% |
| EVNT032 | 193 | 98% |
| EVNT033 | 256 | 98% |
| EVNT034 | 250 | 96% |
| EVNT035 | 130 | 97% |
| EVNT036 | 42 | 100% |
| EVNT039 | 67 | 100% |
| EVNT041 | 61 | 100% |
| EVNT042 | 167 | 100% |
| EVNT042S | 1 | 100% |
| EVNT043S | 1 | 100% |
| EVNT044 | 77 | 100% |
| EVNT045 | 61 | 100% |
| EVNT046 | 60 | 100% |
| EVNT047 | 55 | 96% |
| EVNT048 | 102 | 92% |
| EVNT049 | 78 | 97% |
| EVNT052 | 55 | 100% |
| EVNTBSIN | 28 | 48% |
| EVNTBSN2 | 88 | 98% |
| EVNTBSN3 | 53 | 80% |
| OPENING | 332 | 95% |
| RPG000 | 126 | 64% |
| RPG001 | 97 | 70% |
| RPG002 | 88 | 70% |
| RPG003 | 214 | 66% |
| RPGCMP | 171 | 92% |
| RPGDWN | 73 | 99% |
| RPGLOP | 175 | 89% |
| RPGMEN | 255 | 97% |
| RPGMNS | 309 | 94% |
| RPGRUN | 55 | 72% |
| RPY01N | 3 | 100% |
| RPY02N | 2 | 100% |
| RPY03N | 3 | 100% |
| RPY04N | 3 | 100% |
| RPY05N | 3 | 100% |
| RPY06N | 3 | 100% |
| RPY07N | 3 | 100% |
| RPY08N | 3 | 100% |
| RPY09N | 3 | 100% |
| RPZ01N | 4 | 100% |
| RPZ02N | 0 | 0% |
| RPZ03N | 4 | 100% |
| RPZ04N | 3 | 100% |
| RPZ05N | 4 | 100% |
| RPZ06N | 3 | 100% |
| RPZ07N | 3 | 100% |
| RPZ08N | 3 | 100% |
| RPZ09N | 1 | 100% |
| RPZ10N | 4 | 100% |
| RPZ11N | 4 | 100% |
| RPZ12N | 0 | 0% |
| RPZ13N | 2 | 100% |
| RPZ14N | 3 | 100% |
| RPZ15N | 4 | 100% |
| RPZ16N | 1 | 100% |
| RPZ17N | 3 | 100% |
| RPZ18N | 3 | 100% |
| RPZ19N | 1 | 100% |
| RPZ20N | 3 | 100% |
| RPZ21N | 2 | 100% |
| RPZ22N | 2 | 100% |
| RPZ23N | 2 | 100% |
| RPZ24N | 0 | 0% |
| RPZ25N | 0 | 0% |
| KAIMONO | 255 | 100% |
| KRYORIYA | 72 | 100% |
| MAINBORN | 208 | 100% |
| MAINEVNT | 82 | 99% |
| MAINLOOP | 283 | 97% |
| PARAINIT | 116 | 94% |
| RUNNING | 40 | 100% |
| SCNCASTL | 255 | 100% |
| SCNDEATH | 60 | 100% |
| SCNGIRL | 300 | 100% |
| SCNKENKO | 51 | 100% |
| SCNSYUGO | 226 | 94% |
| SCNVACAN | 113 | 100% |
| SSKYUSO | 20 | 100% |
| SSALEND | 40 | 98% |
| SSBATL | 214 | 97% |
| SSBFIN | 120 | 97% |
| SSBT02 | 1 | 100% |
| SSBT03 | 1 | 100% |
| SSBT04 | 4 | 100% |
| SSBT05 | 1 | 100% |
| SSBT06 | 1 | 100% |
| SSBT07 | 1 | 100% |
| SSBT08 | 1 | 100% |
| SSBT09 | 2 | 100% |
| SSBT10 | 1 | 100% |
| SSBT11 | 1 | 100% |
| SSBT12 | 1 | 100% |
| SSBT13 | 1 | 100% |
| SSBT14 | 1 | 100% |
| SSBT15 | 1 | 100% |
| SSBT16 | 1 | 100% |
| SSBT17 | 1 | 100% |
| SSBT18 | 1 | 100% |
| SSDANC | 308 | 98% |
| SSEV022 | 219 | 97% |
| SSEV023 | 184 | 97% |
| SSRUNS | 420 | 99% |
| SSTOUR | 143 | 99% |
| SSARTS | 241 | 96% |
| SSCOOK | 224 | 98% |
| TEST | 62 | 92% |
| TEST02 | 268 | 100% |
| TEST04 | 13 | 100% |
| TEST05 | 5 | 100% |

Gaps inside the wired scripts (do these first): primitives that are not fully bound, with their calls in the wired scripts. A partial one may only be partial in functions these scripts never call.

| Primitive | State | Calls | Where |
|---|---|---|---|
| `WWMUSYA` | partial | 510 | EVNT028 5, EVNT029 10, EVNT030 3, EVNT031 7, EVNT032 5, EVNT033 6, EVNT034 13, EVNT035 6, EVNT047 3, EVNT048 10, EVNT049 3, EVNTBSIN 2, EVNTBSN2 3, EVNTBSN3 7, RPG000 86, RPG001 53, RPG002 48, RPG003 134, RPGCMP 20, RPGDWN 1, RPGLOP 27, RPGMEN 6, RPGMNS 26, RPGRUN 26 |
| `PIC` | partial | 374 | EEGIRB 1, EEGIRC 1, EEGIRL 1, EESTAF 57, EEWK01 3, EEWK02 3, EEWK03 3, EEWK04 3, EEWK05 3, EEWK06 3, EEWK07 3, EEWK08 3, EEWK09 3, EEWK10 3, EEWK11 3, EEWK12 3, EEWK13 3, EEWK14 3, EEWK15 3, EEWK16 3, EEWK17 3, EEWK18 3, EEWK19 3, EEWK20 3, EEWK21 3, EEWK22 3, EEWK23 3, EEWK24 3, EEWK25 3, EEWK26 3, EEWK27 3, EEWK28 3, EEWK29 3, EEWK30 3, EEWK31 3, EEWK32 3, EEWK33 3, EEWK34 3, EEWK35 3, EEWK36 3, EEWK37 3, EEWK38 3, EEWK39 3, EEWK40 3, EEWK41 3, EEWK42 3, EEWK43 3, EEWK44 3, EEWK45 3, EEWK46 3, EEWK47 3, EEWK48 3, EEWK49 3, EEWK50 3, EEWK51 3, EEWK52 3, EEWK53 3, EEWK54 3, EEWK55 3, EEWK56 3, EEWK57 3, EEWK58 3, EEWK59 3, EEWK60 3, EEWK61 3, EEWK62 3, EEWK63 3, EEWK64 3, EEWK65 3, EEWK66 3, EEWK67 3, EEWK68 3, EEWK69 3, EEWK70 3, EEWK71 3, EEWK72 3, EEWK73 3, EEWK74 3, EVNTBSIN 9, EVNTBSN3 5, OPENING 18, PARAINIT 7, SSARTS 15, SSBATL 1, SSBFIN 6, SSCOOK 4, SSDANC 7, SSEV022 1, SSEV023 1, SSRUNS 12, TEST 5, TEST02 1 |
| `PARC` | partial | 121 | EECALC 3, EEGIRB 11, EEGIRC 11, EEGIRL 11, EESTAF 21, EEWORK 4, MAINBORN 1, MAINLOOP 5, OPENING 18, PARAINIT 5, SCNSYUGO 27, TEST 4 |
| `TXF` | partial | 98 | EEALLE 1, EECALC 1, EETNMT 1, EEWEDD 1, EEWK74 2, EEWORK 1, EVNT028 3, EVNT029 3, EVNT030 1, EVNT031 3, EVNT032 2, EVNT033 3, EVNT034 3, EVNT035 2, EVNT047 1, EVNT048 2, EVNT049 1, EVNTBSN2 1, EVNTBSN3 1, MAINEVNT 1, MAINLOOP 6, PARAINIT 1, RPG000 4, RPG001 5, RPG002 4, RPG003 9, RPGCMP 1, RPGLOP 4, RPGMEN 3, RPGMNS 4, SSARTS 1, SSBATL 4, SSBFIN 1, SSCOOK 3, SSDANC 1, SSEV022 6, SSEV023 6, SSTOUR 1 |
| `GR_F` | partial | 47 | EVNT029 5, EVNT033 3, EVNT034 3, MAINLOOP 5, RPGCMP 1, RPGLOP 1, RPGMEN 5, RPGMNS 3, SSARTS 1, SSBATL 6, SSBFIN 1, SSCOOK 1, SSDANC 4, SSEV022 3, SSEV023 3, SSTOUR 2 |
| `WWFRAME` | partial | 14 | EVNT048 1, MAINEVNT 1, PARAINIT 1, RPGDWN 1, RPGMNS 2, RPGRUN 1, SCNSYUGO 1, SCNVACAN 1, SSALEND 2, SSEV022 1, SSEV023 1, TEST 1 |
| `PALET_SETONLY` | partial | 12 | EEALLE 1, EETN03 1, EETN04 1, EETN07 1, EETN08 1, EETN09 1, EEWK74 1, EEWORK 1, RPGRUN 4 |
| `GG_LINE` | not bound | 11 | EVNTBSIN 7, EVNTBSN3 2, RPG003 2 |
| `P98F` | not bound | 7 | EVNT048 2, RPGCMP 2, RPGLOP 3 |
| `XDBG` | partial | 5 | MAINLOOP 3, SCNSYUGO 1, TEST02 1 |
| `PTMFX` | not bound | 4 | EVNTBSIN 2, EVNTBSN3 1, RPGMNS 1 |
| `WAIT2` | not bound | 1 | EVNTBSN3 1 |

Biggest gaps by call count in ALL scripts (most of these scripts are not wired yet; primitive, calls, state):

- `WWMUSYA` 510 - partial
- `PIC` 374 - partial
- `TXF` 150 - partial
- `PARC` 127 - partial
- `GR_F` 75 - partial
- `TXCLR` 25 - not bound
- `WWFRAME` 15 - partial
- `PALET_SETONLY` 13 - partial
- `GG_LINE` 11 - not bound
- `P98F` 7 - not bound
- `XDBG` 6 - partial
- `PTMFX` 4 - not bound
- `WAIT2` 1 - not bound

## Native source

| Directory | Files | Lines | Ported |
|---|---|---|---|
| PM2/KOSO | 23 | 14,992 | 31.3% |
| PM2/KOSO10 | 6 | 2,398 | 32.2% |
| PM2/KOSO11 | 11 | 5,492 | 29.7% |
| PM2/KOSO12 | 13 | 4,891 | 0.0% |
| PM2/KOSO2 | 63 | 24,469 | 2.4% |
| PM2/KOSO3 | 10 | 3,905 | 0.0% |
| PM2/KOSO4 | 20 | 16,903 | 55.6% |
| PM2/KOSO5 | 2 | 125 | 31.2% |
| PM2/KOSO6 | 7 | 3,882 | 78.7% |
| PM2/KOSO7 | 5 | 5,716 | 41.8% |
| PM2/KOSO9 | 9 | 4,310 | 46.9% |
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
| PM2/KOSO/DMUSIC.ASM | 533 | partial | music.c | PLAY and MUSIC 1 2 6 8 only (6 on the FM backend only); FM (pmd.c) or General MIDI on the PSP (mmd.c and sasb.c) |
| PM2/KOSO10/EDTTEXT.ASM | 298 | full | ending.c | EDT_CENTER and EDT_RIGHTCUT; breaks at a blank for the English text (assumption) |
| PM2/KOSO10/MAINLP.ASM | 780 | partial | prims.c | ending child functions 3 4 5 6 8 9 10 11 14 15 16 17 18 19 (ending.c holds 3 4 6 8 18 19); 7 12 13 (staff roll) not done |
| PM2/KOSO10/PRNTEXT.ASM | 168 | partial | ending.c | TX2PRN for one byte text only; no two byte characters |
| PM2/KOSO11/MAINLP.ASM | 269 | partial | prims.c | DSKTOOL child: 1 101 102 201 202 203 |
| PM2/KOSO11/WIDCMND.ASM | 454 | partial | prims.c | command window without mouse |
| PM2/KOSO11/WIDDATSL.ASM | 1,268 | full | dsksel.c | data select window of DSKTOOL (PARC(2,2..9)): open close item set / show header select print side menu lines; pad instead of mouse, gold frame from wingrp.c without corner ornaments; not compiled into the game |
| PM2/KOSO2/OVLAP.ASM | 386 | full | vvram.c | 16-step dissolve mask rotation; not compiled |
| PM2/KOSO2/RANDAM.ASM | 195 | full | game.c | same scaling; shuffled bag instead of QRDGET |
| PM2/KOSO4/PICTUER.ASM | 2,775 | partial | prims.c | pattern banks and put; girl face names |
| PM2/KOSO4/TALKER.ASM | 576 | partial | txfeed.c | feed timer only: CHARPUT wait, TKTWAIT, TKTWTIME, TKTCOUNT at 60 ticks/s; text layout and scrolling are done by prims.c from WIDTEXT geometry, demo mode 55 not ported; not compiled |
| PM2/KOSO4/WIDANIME.ASM | 600 | full | anime.c | not compiled |
| PM2/KOSO4/WIDCLEND.ASM | 1,015 | partial | calendar.c | date rules done; calendar window not drawn |
| PM2/KOSO4/WIDFACE.ASM | 75 | partial | prims.c | girl face only |
| PM2/KOSO4/WIDFREAM.ASM | 2,187 | partial | wingrp.c | only the graph / gold / profile / proportion / status frame routines and colours; select / multi-item / disk / schedule frames and corner ornaments not done |
| PM2/KOSO4/WIDFULL.ASM | 67 | partial | mainscr.c | frames 1 2 50 100; gold figure (PT_P_UNIT) missing |
| PM2/KOSO4/WIDGIRL.ASM | 279 | full | girlwin.c | girl picture: direct / draw / wall / face only / smooth, body and dress checks; no dissolve or fade; not compiled into the game |
| PM2/KOSO4/WIDGRAP.ASM | 1,115 | partial | wingrp.c | graph / gold / profile / proportion / status windows with handles and update tables; icon window (WIDGR_ARMS) not done; not compiled |
| PM2/KOSO4/WIDIVENT.ASM | 284 | full | ivent.c | event picture window: open / close / locate / select-bank variants; frame FRM03 / FRM04 via PT_MINI_FRAME; not compiled into the game |
| PM2/KOSO4/WIDMULT.ASM | 1,450 | partial | itemwin.c | multi-item window ITEMSLCT ITEMST ITEMPRN 1..6 with pad input instead of mouse; no corner ornaments or mini font; not compiled |
| PM2/KOSO4/WIDMUSYA.ASM | 835 | partial | musya.c | wrapper state machine, map parameters, day / night palette set, status / time / relocate / redraw / map set; walk, effects, shift, camp, select, map edits, palette cross fade not done; not compiled into the game |
| PM2/KOSO4/WIDPROF.ASM | 223 | full | profwin.c | profile window WWPROF 1..8 with the PT_PROFILE_* / PT_RPGPROF_* / PUT_NUMBER / PUT_MIDNUM routines of PICTUER.ASM; guardian star icon (ICON88) not in the data set; not compiled |
| PM2/KOSO4/WIDSCHED.ASM | 325 | full | schedule.c | window open / close / set icon; frame art and pictures read from the libraries |
| PM2/KOSO4/WIDSLCT.ASM | 1,288 | partial | prims.c | plain native selection window |
| PM2/KOSO4/WIDTEXT.ASM | 1,487 | partial | prims.c | text window frame and text; no feed timer |
| PM2/KOSO4/WIDTOUR.ASM | 1,247 | full | tour.c | all 13 functions of the jump table, the bracket drawing, the shock flash; not compiled |
| PM2/KOSO5/ICON.ASM | 78 | partial | schedule.c | ICON_PUT for the schedule window only; icons 88..97 (ICON88 bank) not in the data set |
| PM2/KOSO6/PARACALC.ASM | 1,021 | full | pcalc.c | all PCALC_* routines; GOLD* helpers are C functions only (GOLDADD prim stays in game.c); not compiled |
| PM2/KOSO6/PARADISK.ASM | 507 | full | savedata.c | save / load / check of the data slots (FFDISK 1..3): the PM2/ver1.02 file read and written byte for byte; checked on 8 real DOS saves (decode, encode, and load into the script variables and save again: identical); not compiled into the game |
| PM2/KOSO6/PARAEDIT.ASM | 857 | full | items.c | all routines: item install / kill / search |
| PM2/KOSO6/PARAMETR.ASM | 1,207 | partial | pcalc.c | PARA_CLEAR only (CLENDER 14); parameter windows and the data layout of PARAMETR.ASM are not ported |
| PM2/KOSO6/UNITSTR.ASM | 134 | partial | prims.c | plain digits instead of full-width padded text |
| PM2/KOSO7/MUSYAE.ASM | 708 | partial | musya.c | function entry and ALL_LOAD folded into musya.c; the 10 step event 50 pick-up (CHK_EVENT50N) and the timer routines not done |
| PM2/KOSO7/VIEWMAP.ASM | 4,073 | partial | musya.c | map / attribute / bank load, view tables, chip + mask + character composition, girl chips, water swap, VIEW_D_ALL; MAP_MOVE, DIR_AJAST, effects, camp, edits, shift not done (5043 lines, about a quarter) |
| PM2/KOSO9/MAINLP.ASM | 246 | full | namein.c | new-game input flow: family name, daughter name, birthdays, father age, blood type, PARAWRITE results; pad instead of mouse; not compiled into the game |
| PM2/KOSO9/NAMEIN.ASM | 185 | full | namein.c | child shell; PARC(1,NAMEIN.COM) runs namein_run() natively |
| PM2/KOSO9/WIDAGE.ASM | 422 | partial | namein.c | age 10..99 by D-pad instead of the digit pad |
| PM2/KOSO9/WIDBLOOD.ASM | 306 | full | namein.c | blood type A/B/O/AB selection |
| PM2/KOSO9/WIDBORTH.ASM | 882 | partial | namein.c | 12 month calendar grid and day selection; mini font replaced by 3x5 digits; guardian star text not done |
| PM2/KOSO9/WIDNAME.ASM | 1,265 | partial | namein.c | name keys (English letters/symbols table from NAMEIN.COM), 15 letter limit, empty name refused; no colour overlap, no forbidden-name list |

To change a state, edit `tools/port-map.csv` and run the tool again.
