/* util.h - small script utility primitives of KOSO/BBCTOOL.ASM and KOSO/BBCTOOL3.ASM (owned by Mr Yellow).
 *
 * Bound from its own table: MOD, IRAND999X, IRNDPAR, VALSTR, BORTHDAYSTR, WAITU, SLCTBAK, STRSTACK.
 * (RANDAM, IRAND2, P1X100 stay in game.c.)
 */
#ifndef PM2_UTIL_H
#define PM2_UTIL_H
#include "common.h"

void util_init(void);                       /* resolve IRND, bind the primitives; needs symtab_load() */

/* for other modules */
int  util_rand999x(int max);                /* RAND999X (KOSO2/RANDAM.ASM): 0..max, max up to 999 */
int  util_slct_bank(void);                  /* value last given to SLCTBAK (0 = default) */
void util_slct_bank_done(void);             /* the select window calls this after SLCT ran: back to the default bank */

#endif
