/* schedule.h - the schedule window of the main loop: SCHD_OPEN, SCHD_ICON, SCHD_CLOSE.
 *
 * Ported from KOSO4/WIDSCHED.ASM (the window), the PT_SCHED_* / PUT_NUMBER / PT_S_MID_NUMBER routines of
 * KOSO4/PICTUER.ASM, WID_FLAME_SCHED of KOSO4/WIDFREAM.ASM, ICON_PUT of KOSO5/ICON.ASM and the wrappers of
 * KOSO/BBCTOOL3.ASM. Owner: Mr Yellow (see docs/AGENTS.md).
 */
#ifndef PM2_SCHEDULE_H
#define PM2_SCHEDULE_H
#include "common.h"

void schedule_init(void);       /* resolve SCH_STARTDAY / SCH_ENDDAY / SCH_COUNT and bind the three primitives */

/* the window routines, for other modules */
void schedule_open(int start_day, int start_week, int end_day, int month, int year);   /* WIDSCHD_OPEN */
void schedule_close(void);                                                             /* WIDSCHD_CLOSE */
void schedule_set_icon(int start_day, int end_day, int icon);                          /* WIDSCHD_SET_ICON; icon -1 clears */

#endif
