/* itemwin.h - the multi-item window of KOSO4/WIDMULT.ASM (+ the multi-item frames of WIDFREAM.ASM), owned by Mr Brown.
 * Primitives bound here: ITEMPRN (1..6), ITEMST, ITEMSLCT. The pad replaces the mouse. See itemwin.c. */
#ifndef PM2_ITEMWIN_H
#define PM2_ITEMWIN_H
#include "common.h"

void itemwin_init(void);    /* resolves ITEMID_TBL1..7 / ITEMID_CNT / ISITM and binds the primitives; needs symtab_load() */

#endif
