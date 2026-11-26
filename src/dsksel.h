/* dsksel.h - the data select window of the DSKTOOL child (save / load list): PARC(2,2..9).
 *
 * Ported from KOSO11/WIDDATSL.ASM (window, table, cursor, text positions), KOSO11/MAINLP.ASM (the function numbers) and
 * WID_FLAME_DSKTOOL / BASE_LDSV_FLM of KOSO4/WIDFREAM.ASM (the frame). Owner: Mr Teal (see docs/AGENTS.md).
 * The pad replaces the mouse. Slots are numbered 1..10; the side menu items are 11 and up; -1 is cancel.
 */
#ifndef PM2_DSKSEL_H
#define PM2_DSKSEL_H
#include "common.h"

void dsksel_open(void);                    /* PARC(2,2)  WIDDTSLC_OPEN */
void dsksel_close(void);                   /* PARC(2,3)  WIDDTSLC_CLOSE */
void dsksel_set(int num, int year, int month, int week, int day, const char *name);   /* PARC(2,4) WIDDTSLC_PARASET */
void dsksel_show(int num);                 /* PARC(2,5)  WIDDTSLC_PARASHOW */
void dsksel_header(const char *no, const char *date, const char *name);              /* PARC(2,6) WIDDTSLC_HEADER */
int  dsksel_select(void);                  /* PARC(2,7)  WIDDTSLC_SLCT: slot 1..10, side item 11.., or -1 */
void dsksel_print(int num, const char *msg);   /* PARC(2,8) WIDDTSLC_PRINT */
void dsksel_side_lines(int n);             /* PARC(2,9)  WIDDTSLC_SIDEM_LIN */

/* Pure rules, exported so the host tests can pin them (tools/dskselcheck.py mirrors them). */
void dsksel_row_xy(int num, int *x, int *y);                     /* LOC_XY: text origin in pixels of slot / side item `num` (0 = header) */
void dsksel_date_text(char *out, size_t n, int year, int month, int week, int day);   /* EDIT_DATE: "YYYY/MM/DD(Www)" */
int  dsksel_move(int cur, int buttons, int side_lines, int last_slot);   /* pad move of the cursor, see dsksel.c */

#endif
