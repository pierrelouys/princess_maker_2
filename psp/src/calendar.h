/* calendar.h - game calendar rules (port of KOSO4/WIDCLEND.ASM and the CLENDER dispatch in KOSO/BBCTOOL3.ASM).
 *
 * Only the date arithmetic lives here. Drawing the calendar window is a separate, not yet ported part.
 * All state is read from and written to the script variables (VAL_YEAR, VAL_MONTH, ...), like the original.
 */
#ifndef PM2_CALENDAR_H
#define PM2_CALENDAR_H
#include "common.h"

void cal_init(void);                        /* resolve the script variables; needs symtab_load() first */
int  cal_ready(void);                       /* 1 if every variable the rules need exists in the symbol table */

void cal_week_check(void);                  /* WEEK_CHK:   VAL_WEEK from year, month, day */
void cal_season_check(void);                /* CHK_SEASON: TM_SEASON and the FLG_* day flags */
void cal_setup(void);                       /* CLENDER(6) / part of CLENDER(8): week + season */
void cal_update(void);                      /* CLENDER(3): advance one day, season, birthdays, ages */
void cal_next_month(int out[4]);            /* CLENDER(4): year, month, last day, first weekday of next month */
int  cal_age(int by, int bm, int bd);       /* CLENDER(5): age on VAL_YEAR/VAL_MONTH/VAL_DAY */
void cal_today(int out[4]);                 /* CLENDER(11): last day of month, next date, next weekday, special day */

#endif
