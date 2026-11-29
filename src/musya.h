/* musya.h - the warrior pilgrimage map window: WWMUSYA.
 *
 * Ported from KOSO4/WIDMUSYA.ASM (wrapper) and KOSO7/MUSYAE.ASM + VIEWMAP.ASM (the MUSYAE.COM map engine).
 * Stage 1: state, loading, palettes and the map view. Walking, effects, camp and map edits are not ported yet
 * (see the header of musya.c).
 */
#ifndef PM2_MUSYA_H
#define PM2_MUSYA_H
#include "common.h"

void musya_init(void);      /* binds WWMUSYA; needs symtab_load() */
void musya_dirsl_now_close(void);   /* WIDDIRSL_NOW_CLOSE: the arrow window closes while a text pause / select window runs */

/* load a map and draw the view once (host harness, tools/musya_harness.c) */
void musya_view(int type, int bank_sw, int loc_x, int loc_y, int girl_x, int girl_y, int dir);

#endif
