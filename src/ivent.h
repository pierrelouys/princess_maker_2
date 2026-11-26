/* ivent.h - the event picture window: WWIVENT(function, type, ...).
 *
 * Ported from KOSO4/WIDIVENT.ASM, with WID_FRAME_IVENT_SMALL / _LARGE of KOSO4/WIDFREAM.ASM, PT_MINI_FRAME of
 * KOSO4/PICTUER.ASM and the WWIVENT wrapper of KOSO/BBCTOOL3.ASM. Owner: see docs/AGENTS.md.
 */
#ifndef PM2_IVENT_H
#define PM2_IVENT_H
#include "common.h"

void ivent_init(void);          /* binds WWIVENT; needs symtab_load() */

#endif
