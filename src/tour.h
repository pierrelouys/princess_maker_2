/* tour.h - WWTOUR, the tournament bracket (16 entrants, 4 rounds) of the martial arts tournament.
 *
 * Ported from KOSO4/WIDTOUR.ASM (all 13 functions) and the thin wrapper WWTOUR in KOSO/BBCTOOL3.ASM. The name box frame
 * WID_FLAME_TOUR_NAME is BASE_FLAME (KOSO4/WIDFREAM.ASM), i.e. wingrp_frame_normal(). Used by SSTOUR / SSBATL.
 */
#ifndef PM2_TOUR_H
#define PM2_TOUR_H
#include "common.h"

void tour_init(void);       /* binds WWTOUR; needs symtab_load() */

#endif
