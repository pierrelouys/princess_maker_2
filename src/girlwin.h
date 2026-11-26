/* girlwin.h - the girl picture of the main screen: WWGIRL(function, ...).
 *
 * Ported from KOSO4/WIDGIRL.ASM, the PT_GIRL_* routines of KOSO4/PICTUER.ASM and the WWGIRL wrapper of
 * KOSO/BBCTOOL3.ASM.
 */
#ifndef PM2_GIRLWIN_H
#define PM2_GIRLWIN_H
#include "common.h"

void girlwin_pic(int fn, int n); /* PIC(1..5): room picture n, girl picture damaged / normal (smooth or direct) */
void girlwin_init(void);        /* resolves the script variables and binds WWGIRL; needs symtab_load() */

#endif
