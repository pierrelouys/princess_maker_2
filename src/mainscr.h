/* mainscr.h - the main game screen: the full screen frame (WWFRAME), and the windows the main loop draws
 * on it (profile WWPROF, girl WWGIRL, event WWIVENT, calendar CLENDER 1/2).
 *
 * Ported from KOSO4/WIDFULL.ASM and PICTUER.ASM (PT_FRMFULL), WIDPROF.ASM, WIDGIRL.ASM, WIDIVENT.ASM and the
 * calendar drawing of WIDCLEND.ASM. Owner: Mr Blue (see docs/AGENTS.md).
 */
#ifndef PM2_MAINSCR_H
#define PM2_MAINSCR_H
#include "common.h"

void mainscr_init(void);        /* binds WWFRAME (and later the other windows); needs symtab_load() */

void mainscr_calendar_loc(int x, int y);   /* CLENDER(6,x,y): PT_CLEND_LOC, x in byte columns, y in pixels */
void mainscr_calendar(int with_frame);     /* CLENDER(1) with_frame = 1, CLENDER(2) with_frame = 0 */

#endif
