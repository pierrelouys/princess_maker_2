/* helpers.h - small script helper primitives of KOSO/BBCTOOL.ASM, BBCTOOL3.ASM and the English build's PM2.EXE.
 *
 * Bound from its own table: CVT_LENGTH, CVT_WEIGHT, CK_LVL, CK_GUARA, STRLEN, TXTSZ, FREE, XDBG.
 */
#ifndef PM2_HELPERS_H
#define PM2_HELPERS_H
#include "common.h"

void helpers_init(void);                    /* read UNITS from PM2.CNF, bind the primitives; needs symtab_load() */
int  helpers_imperial(void);                /* 1 if PM2.CNF has UNITS = 1 (inches and pounds), else 0 */

#endif
