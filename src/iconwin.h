/* iconwin.h - the icon parameter window: PRICON(win_type, handle).
 *
 * Ported from KOSO/BBCTOOL3.ASM (PRICON), KOSO4/WIDGRAP.ASM (WIDGR_ARMS, WID_ICON_OPEN) and
 * KOSO4/WIDFREAM.ASM (WID_FRAME_ICON_PARA, ICONLOC). Owner: Mr Azur (see docs/AGENTS.md).
 */
#ifndef PM2_ICONWIN_H
#define PM2_ICONWIN_H
#include "common.h"

void iconwin_init(void);        /* resolves the IGRP_* cells and binds PRICON; needs symtab_load() */

#endif
