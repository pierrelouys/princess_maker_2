# Recompilation indicator

**64.9% of the game recompiled**

- Scripts: **98.4%** of 19,992 primitive calls in 258 scripts run natively
- Native source: **31.5%** of 87,272 lines in 170 PC-9801 assembly files ported

Headline = average of the two. Full counts 1, partial counts 0.5, missing 0. Static analysis of the source tree (`tools/recompile_indicator.py`); nothing is compiled or run by the indicator.

How to read it: only wired scripts (the ones that can run in the port, `WIRED` in `src/prims.c`) count in the script half; an unwired script counts 0 however complete its primitives are. The number moves by wiring in more scripts and by closing the gaps inside the wired ones, in that order of priority (`docs/WORKFLOW.md`, Priorities).

## Scripts

Wired into the port: 253 of 258 scripts (19,892 of 19,992 calls). Primitives bound: 104 full, 2 partial.

| Wired script | Primitive calls | Of which native |
|---|---|---|
| EEALLE | 351 | 100% |
| EECALC | 11 | 100% |
| EEGIRB | 76 | 99% |
| EEGIRC | 84 | 99% |
| EEGIRL | 75 | 99% |
| EESTAF | 188 | 85% |
| EETN03 | 312 | 100% |
| EETN04 | 310 | 100% |
| EETN07 | 47 | 100% |
| EETN08 | 174 | 100% |
| EETN09 | 308 | 100% |
| EETNMT | 11 | 100% |
| EEWE01 | 60 | 100% |
| EEWE02 | 51 | 100% |
| EEWE03 | 45 | 100% |
| EEWE04 | 41 | 100% |
| EEWE05 | 39 | 100% |
| EEWEDD | 76 | 100% |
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
| EEWK74 | 143 | 99% |
| EEWORK | 43 | 100% |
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
| EVNT028 | 106 | 100% |
| EVNT029 | 287 | 99% |
| EVNT030 | 96 | 100% |
| EVNT031 | 113 | 100% |
| EVNT032 | 193 | 100% |
| EVNT033 | 256 | 99% |
| EVNT034 | 250 | 99% |
| EVNT035 | 130 | 100% |
| EVNT036 | 42 | 100% |
| EVNT039 | 67 | 100% |
| EVNT041 | 61 | 100% |
| EVNT042 | 167 | 100% |
| EVNT042S | 1 | 100% |
| EVNT043S | 1 | 100% |
| EVNT044 | 77 | 100% |
| EVNT045 | 61 | 100% |
| EVNT046 | 60 | 100% |
| EVNT047 | 55 | 100% |
| EVNT048 | 102 | 100% |
| EVNT049 | 78 | 100% |
| EVNT051 | 196 | 99% |
| EVNT052 | 55 | 100% |
| EVNTBSIN | 28 | 84% |
| EVNTBSN2 | 88 | 100% |
| EVNTBSN3 | 53 | 95% |
| JOB000 | 68 | 99% |
| JOB001 | 92 | 99% |
| JOB002 | 91 | 99% |
| JOB003 | 87 | 99% |
| JOB004 | 85 | 99% |
| JOB005 | 97 | 99% |
| JOB006 | 94 | 99% |
| JOB007 | 89 | 99% |
| JOB008 | 97 | 99% |
| JOB009 | 101 | 100% |
| JOB010 | 116 | 100% |
| JOB011 | 89 | 99% |
| JOB012 | 94 | 99% |
| JOB013 | 85 | 99% |
| JOB014 | 91 | 99% |
| OPENING | 332 | 97% |
| RPG000 | 126 | 100% |
| RPG001 | 97 | 100% |
| RPG002 | 88 | 100% |
| RPG003 | 214 | 100% |
| RPGCMP | 171 | 100% |
| RPGDWN | 73 | 100% |
| RPGLOP | 175 | 100% |
| RPGMEN | 255 | 99% |
| RPGMNS | 309 | 100% |
| RPGRUN | 55 | 100% |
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
| MAINEVNT | 82 | 100% |
| MAINLOOP | 283 | 99% |
| PARAINIT | 116 | 97% |
| RUNNING | 40 | 100% |
| SCNCASTL | 255 | 100% |
| SCNDEATH | 60 | 100% |
| SCNGIRL | 300 | 100% |
| SCNKENKO | 51 | 100% |
| SCNKYUSO | 184 | 100% |
| SCNSYUGO | 226 | 100% |
| SCNVACAN | 113 | 100% |
| SSKYUSO | 20 | 100% |
| SSALEND | 40 | 100% |
| SSBATL | 214 | 98% |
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
| SSEV022 | 219 | 99% |
| SSEV023 | 184 | 99% |
| SSRUNS | 420 | 99% |
| SSTOUR | 143 | 99% |
| SSARTS | 241 | 97% |
| SSCOOK | 224 | 99% |
| TRG000 | 97 | 99% |
| TRG001 | 98 | 99% |
| TRG002 | 93 | 99% |
| TRG003 | 98 | 99% |
| TRG004 | 101 | 100% |
| TRG005 | 94 | 99% |
| TRG006 | 91 | 99% |
| TRG007 | 92 | 99% |
| TRG008 | 97 | 99% |
| TRG009 | 93 | 99% |
| TEST | 62 | 96% |
| TEST02 | 268 | 100% |
| TEST04 | 13 | 100% |
| TEST05 | 5 | 100% |

Gaps inside the wired scripts (do these first): primitives that are not fully bound, with their calls in the wired scripts. A partial one may only be partial in functions these scripts never call.

| Primitive | State | Calls | Where |
|---|---|---|---|
| `PIC` | partial | 374 | EEGIRB 1, EEGIRC 1, EEGIRL 1, EESTAF 57, EEWK01 3, EEWK02 3, EEWK03 3, EEWK04 3, EEWK05 3, EEWK06 3, EEWK07 3, EEWK08 3, EEWK09 3, EEWK10 3, EEWK11 3, EEWK12 3, EEWK13 3, EEWK14 3, EEWK15 3, EEWK16 3, EEWK17 3, EEWK18 3, EEWK19 3, EEWK20 3, EEWK21 3, EEWK22 3, EEWK23 3, EEWK24 3, EEWK25 3, EEWK26 3, EEWK27 3, EEWK28 3, EEWK29 3, EEWK30 3, EEWK31 3, EEWK32 3, EEWK33 3, EEWK34 3, EEWK35 3, EEWK36 3, EEWK37 3, EEWK38 3, EEWK39 3, EEWK40 3, EEWK41 3, EEWK42 3, EEWK43 3, EEWK44 3, EEWK45 3, EEWK46 3, EEWK47 3, EEWK48 3, EEWK49 3, EEWK50 3, EEWK51 3, EEWK52 3, EEWK53 3, EEWK54 3, EEWK55 3, EEWK56 3, EEWK57 3, EEWK58 3, EEWK59 3, EEWK60 3, EEWK61 3, EEWK62 3, EEWK63 3, EEWK64 3, EEWK65 3, EEWK66 3, EEWK67 3, EEWK68 3, EEWK69 3, EEWK70 3, EEWK71 3, EEWK72 3, EEWK73 3, EEWK74 3, EVNTBSIN 9, EVNTBSN3 5, OPENING 18, PARAINIT 7, SSARTS 15, SSBATL 1, SSBFIN 6, SSCOOK 4, SSDANC 7, SSEV022 1, SSEV023 1, SSRUNS 12, TEST 5, TEST02 1 |
| `GR_F` | partial | 75 | EVNT029 5, EVNT033 3, EVNT034 3, EVNT051 3, JOB000 1, JOB001 1, JOB002 1, JOB003 1, JOB004 1, JOB005 1, JOB006 1, JOB007 1, JOB008 1, JOB009 1, JOB010 1, JOB011 1, JOB012 1, JOB013 1, JOB014 1, MAINLOOP 5, RPGCMP 1, RPGLOP 1, RPGMEN 5, RPGMNS 3, SSARTS 1, SSBATL 6, SSBFIN 1, SSCOOK 1, SSDANC 4, SSEV022 3, SSEV023 3, SSTOUR 2, TRG000 1, TRG001 1, TRG002 1, TRG003 1, TRG004 1, TRG005 1, TRG006 1, TRG007 1, TRG008 1, TRG009 1 |

Biggest gaps by call count in ALL scripts (most of these scripts are not wired yet; primitive, calls, state):

- `PIC` 374 - partial
- `GR_F` 75 - partial

## Native source

| Directory | Files | Lines | Ported |
|---|---|---|---|
| PM2/KOSO | 23 | 14,992 | 31.3% |
| PM2/KOSO10 | 6 | 2,398 | 32.2% |
| PM2/KOSO11 | 11 | 5,492 | 29.7% |
| PM2/KOSO12 | 13 | 4,891 | 0.0% |
| PM2/KOSO2 | 63 | 24,469 | 2.7% |
| PM2/KOSO3 | 10 | 3,905 | 0.0% |
| PM2/KOSO4 | 20 | 16,903 | 58.2% |
| PM2/KOSO5 | 2 | 125 | 31.2% |
| PM2/KOSO6 | 7 | 3,882 | 78.7% |
| PM2/KOSO7 | 5 | 5,716 | 83.6% |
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
| PM2/KOSO/DMUSIC.ASM | 533 | partial | music.c | PLAY and MUSIC 1 2 6 8 only (6 on the FM backend only); FM (pmd.c) or General MIDI on the PSP (mmd.c and sas.c) |
| PM2/KOSO10/EDTTEXT.ASM | 298 | full | ending.c | EDT_CENTER and EDT_RIGHTCUT; breaks at a blank for the English text (assumption) |
| PM2/KOSO10/MAINLP.ASM | 780 | partial | prims.c | ending child functions all handled: 3 4 6 8 18 19 in ending.c (12 / 13 = staff roll: plane text capture and window scroll) |
| PM2/KOSO10/PRNTEXT.ASM | 168 | partial | ending.c | TX2PRN for one byte text only; no two byte characters |
| PM2/KOSO11/MAINLP.ASM | 269 | partial | prims.c | DSKTOOL child: 1 101 102 201 202 203 |
| PM2/KOSO11/WIDCMND.ASM | 454 | partial | prims.c | command window without mouse |
| PM2/KOSO11/WIDDATSL.ASM | 1,268 | full | dsksel.c | data select window of DSKTOOL (PARC(2,2..9)): open close item set / show header select print side menu lines; pad instead of mouse, gold frame from wingrp.c with corner ornaments (set 12) |
| PM2/KOSO2/GRPACS.ASM | 69 | full | prims.c | GRPSRT / GRPEND / GRPCLS only pick VGA or PC-98 VRAM by machine type; on the one native screen GRPCLS is p_GRPCLS (flush windows |
| PM2/KOSO2/OVLAP.ASM | 386 | full | vvram.c | 16-step dissolve mask rotation |
| PM2/KOSO2/RANDAM.ASM | 195 | full | game.c | same scaling; shuffled bag instead of QRDGET |
| PM2/KOSO4/PICTUER.ASM | 2,775 | partial | prims.c | pattern banks and put; girl face names |
| PM2/KOSO4/TALKER.ASM | 576 | partial | txfeed.c | feed timer only: CHARPUT wait, TKTWAIT, TKTWTIME, TKTCOUNT at 60 ticks/s; text layout and scrolling are done by prims.c from WIDTEXT geometry, demo mode 55 not ported |
| PM2/KOSO4/WIDANIME.ASM | 600 | full | anime.c | not compiled |
| PM2/KOSO4/WIDCLEND.ASM | 1,015 | partial | calendar.c | date rules done; calendar window not drawn |
| PM2/KOSO4/WIDFACE.ASM | 75 | partial | prims.c | girl face only |
| PM2/KOSO4/WIDFREAM.ASM | 2,187 | partial | wingrp.c | only the graph / gold / profile / proportion / status frame routines and colours; select / multi-item / disk / schedule frames not done; corner ornaments (WID_KAZARI) done in wingrp_kazari |
| PM2/KOSO4/WIDFULL.ASM | 67 | full | mainscr.c | frames 1 2 50 100 incl. gold figure (PT_P_UNIT) |
| PM2/KOSO4/WIDGIRL.ASM | 279 | full | girlwin.c | girl picture: direct / draw / wall / face only / smooth, body and dress checks; no dissolve or fade |
| PM2/KOSO4/WIDGRAP.ASM | 1,115 | partial | wingrp.c | graph / gold / profile / proportion / status windows with handles and update tables; icon window (WIDGR_ARMS) not done |
| PM2/KOSO4/WIDIVENT.ASM | 284 | full | ivent.c | event picture window: open / close / locate / select-bank variants; frame FRM03 / FRM04 via PT_MINI_FRAME |
| PM2/KOSO4/WIDMULT.ASM | 1,450 | partial | itemwin.c | multi-item window ITEMSLCT ITEMST ITEMPRN 1..6 with pad input instead of mouse; no corner ornaments or mini font |
| PM2/KOSO4/WIDMUSYA.ASM | 835 | full | musya.c | wrapper state machine, walk, effects, shift, camp, select, map edits, day / night palette; musya.c, bound from game_init; not verified in the game |
| PM2/KOSO4/WIDPROF.ASM | 223 | full | profwin.c | profile window WWPROF 1..8 with the PT_PROFILE_* / PT_RPGPROF_* / PUT_NUMBER / PUT_MIDNUM routines of PICTUER.ASM; guardian star icon (ICON88) not in the data set |
| PM2/KOSO4/WIDSCHED.ASM | 325 | full | schedule.c | window open / close / set icon; frame art and pictures read from the libraries |
| PM2/KOSO4/WIDSLCT.ASM | 1,288 | partial | prims.c | plain native selection window |
| PM2/KOSO4/WIDTEXT.ASM | 1,487 | partial | prims.c | text window frame and text; no feed timer |
| PM2/KOSO4/WIDTOUR.ASM | 1,247 | full | tour.c | all 13 functions of the jump table, the bracket drawing, the shock flash |
| PM2/KOSO5/ICON.ASM | 78 | partial | schedule.c | ICON_PUT for the schedule window only; icons 88..97 (ICON88 bank) not in the data set |
| PM2/KOSO6/PARACALC.ASM | 1,021 | full | pcalc.c | all PCALC_* routines; GOLD* helpers are C functions only (GOLDADD prim stays in game.c) |
| PM2/KOSO6/PARADISK.ASM | 507 | full | savedata.c | save / load / check of the data slots (FFDISK 1..3): the PM2/ver1.02 file read and written byte for byte; checked on 8 real DOS saves (decode, encode, and load into the script variables and save again: identical) |
| PM2/KOSO6/PARAEDIT.ASM | 857 | full | items.c | all routines: item install / kill / search |
| PM2/KOSO6/PARAMETR.ASM | 1,207 | partial | pcalc.c | PARA_CLEAR only (CLENDER 14); parameter windows and the data layout of PARAMETR.ASM are not ported |
| PM2/KOSO6/UNITSTR.ASM | 134 | partial | prims.c | plain digits instead of full-width padded text |
| PM2/KOSO7/MUSYAE.ASM | 708 | full | musya.c | function entry and ALL_LOAD folded into musya.c; MAP_MOVE, CHK_EVENT50N and the timers (t5 / t8) done |
| PM2/KOSO7/VIEWMAP.ASM | 4,073 | full | musya.c | map / attribute / bank load, view tables, chip + mask + character composition, girl chips, water swap, VIEW_D_ALL, MAP_MOVE, DIR_AJAST, effects, camp, edits, shift |
| PM2/KOSO9/MAINLP.ASM | 246 | full | namein.c | new-game input flow: family name, daughter name, birthdays, father age, blood type, PARAWRITE results; pad instead of mouse |
| PM2/KOSO9/NAMEIN.ASM | 185 | full | namein.c | child shell; PARC(1,NAMEIN.COM) runs namein_run() natively |
| PM2/KOSO9/WIDAGE.ASM | 422 | partial | namein.c | age 10..99 by D-pad instead of the digit pad |
| PM2/KOSO9/WIDBLOOD.ASM | 306 | full | namein.c | blood type A/B/O/AB selection |
| PM2/KOSO9/WIDBORTH.ASM | 882 | partial | namein.c | 12 month calendar grid and day selection; mini font replaced by 3x5 digits; the guardian star text is not a gap (DSP_SEIZA / LOC_SEIZA_* are declared in WIDBORTH.ASM and never used) |
| PM2/KOSO9/WIDNAME.ASM | 1,265 | partial | namein.c | name keys (English letters/symbols table from NAMEIN.COM), 15 letter limit, empty name refused; no colour overlap, no forbidden-name list |

To change a state, edit `tools/port-map.csv` and run the tool again.
