/* wingrp.h - the parameter graph windows: GR_OPEN, GR_CLOSE, GR_F, GRPOPEN, GRPUPD, GOLDOPEN, GOLDUPD, PROFILE,
 * PROPROPEN, PROPRUPD, STATUS, PROLONG.
 *
 * Ported from KOSO4/WIDGRAP.ASM (window logic, handles, update tables), the frame parts of KOSO4/WIDFREAM.ASM
 * (graph / gold / profile / proportion / status frames and colours), KOSO2/EFECT3.ASM (EF_BAR_LINE, the bar picture)
 * and the thin wrappers in KOSO/BBCTOOL3.ASM. Owner: Mr Gray (see docs/AGENTS.md).
 */
#ifndef PM2_WINGRP_H
#define PM2_WINGRP_H
#include "common.h"

void wingrp_init(void);     /* resolves IGRP_* cells and binds the primitives; needs symtab_load() */

/* For other window modules (iconwin.c, Mr Azur): the saved-area list and the text routine of this file.
 * wingrp_open_frame: BACK_SAVE of the area, then the normal frame (WID_GAWA with the checker fill); x in 8 pixel columns,
 * width in columns, y and height in pixels. GR_CLOSE restores the area.
 * wingrp_text_or: text in colour 15 printed with OR (VTXPOR); x and y in pixels. */
void wingrp_open_frame(int xc, int y, int wc, int h);
void wingrp_text_or(int x, int y, const char *s);
/* For dsksel.c (Mr Teal): wingrp_frame_gold = the gold frame (WID_FLAME_GOLD colours, checker fill) with no saved area;
 * wingrp_text_or_col = wingrp_text_or in any colour 0..15. */
void wingrp_frame_gold(int xc, int y, int wc, int h);
void wingrp_text_or_col(int x, int y, const char *s, int color);
/* For anime.c: the normal frame (BASE_FLAME) with no saved area. */
void wingrp_frame_normal(int xc, int y, int wc, int h);

#endif
