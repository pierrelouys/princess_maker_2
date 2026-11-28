/* ending.h - the edit-buffer functions of ENDING.COM (KOSO10/MAINLP.ASM, EDTTEXT.ASM, PRNTEXT.ASM).
 *
 * PARC(2, function, ...) after PARC(1,"ENDING.COM") reaches child_run() in prims.c. The opening credits functions
 * (5, 9, 10, 11, 14..17) stay there; this file holds the others the ending screens use:
 *   3  print the buffer (check print)           4  ending text 1: print the buffer on the screen
 *   6  centre the buffer lines (width)          8  cut the buffer lines at the right edge (width)
 *  12  staff roll: scroll a virtual plane      13 staff roll: print the buffer into a virtual plane (sub 1..3)
  18  ending text 2: typewriter display        19 number of lines for 18
 *
 */
#ifndef PM2_ENDING_H
#define PM2_ENDING_H
#include "common.h"

void ending_note(int fn, int sub, int p1, int p2, int p3);   /* called for every function: remembers text position (5), line height (11), roll parameters (9, 10) */
int  ending_run(int fn, int sub);            /* 1 = handled here */

/* the rules, for tests and for other modules */
int  ending_reflow(const char *src, int n, int width, int center, char *dst, int cap);   /* EDT_CENTER (center=1) / EDT_RIGHTCUT; returns the length written */
int  ending_cell_ticks(int weight);          /* the pause after a 16 pixel cell of the typewriter, from its weight (VRM_IMAGE_CHK) */

#endif
