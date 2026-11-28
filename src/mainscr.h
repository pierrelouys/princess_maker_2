/* mainscr.h - the main game screen: the full screen frame (WWFRAME), and the windows the main loop draws
 * on it (profile WWPROF, girl WWGIRL, event WWIVENT, calendar CLENDER 1/2).
 *
 * Ported from KOSO4/WIDFULL.ASM and PICTUER.ASM (PT_FRMFULL), WIDPROF.ASM, WIDGIRL.ASM, WIDIVENT.ASM and the
 * calendar drawing of WIDCLEND.ASM.
 */
#ifndef PM2_MAINSCR_H
#define PM2_MAINSCR_H
#include "common.h"

void mainscr_init(void);        /* binds WWFRAME (and later the other windows); needs symtab_load() */

/* The title screen of the English build: the 640x480 original has a 40-line bar above and one below its 400-line area
 * (FRMMAINU with the logo, FRMMAIND). The port keeps 640x400, so the bars are put on rows 0..39 and 360..399 and the title's
 * content is moved up by MAINSCR_TITLE_DY to fit between them (prims.c applies it to the title's text and menu only). */
#define MAINSCR_TITLE_DY (-40)
void mainscr_title_bars(void);

void mainscr_calendar_loc(int x, int y);   /* CLENDER(6,x,y): PT_CLEND_LOC, x in byte columns, y in pixels */
void mainscr_calendar(int with_frame);     /* CLENDER(1) with_frame = 1, CLENDER(2) with_frame = 0 */

#endif
