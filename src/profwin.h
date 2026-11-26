/* profwin.h - the profile window of the main screen: WWPROF 1..8.
 *
 * Ported from KOSO4/WIDPROF.ASM (the window functions), the PT_PROFILE_* / PT_RPGPROF_* / PUT_NUMBER / PUT_MIDNUM /
 * PROFILE_ICON_PUT routines of KOSO4/PICTUER.ASM and the WWPROF wrapper of KOSO/BBCTOOL3.ASM.
 */
#ifndef PM2_PROFWIN_H
#define PM2_PROFWIN_H
#include "common.h"

void profwin_init(void);                /* resolve the variables, bind WWPROF */

#endif
