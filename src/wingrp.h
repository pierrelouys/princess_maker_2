/* wingrp.h - the parameter graph windows: GR_OPEN, GR_CLOSE, GR_F, GRPOPEN, GRPUPD, GOLDOPEN, GOLDUPD, PROFILE,
 * PROPROPEN, PROPRUPD, STATUS, PROLONG.
 *
 * Ported from KOSO4/WIDGRAP.ASM (window logic, handles, update tables), the frame parts of KOSO4/WIDFREAM.ASM
 * (graph / gold / profile / proportion / status frames and colours), KOSO2/EFECT3.ASM (EF_BAR_LINE, the bar picture)
 * and the thin wrappers in KOSO/BBCTOOL3.ASM.
 */
#ifndef PM2_WINGRP_H
#define PM2_WINGRP_H
#include "common.h"

void wingrp_init(void);
int  wingrp_strcopy(int word_addr, const char *src);   /* STRCOPY into a cell of IGRP_TBL3: 1 = handled */     /* resolves IGRP_* cells and binds the primitives; needs symtab_load() */

/* For other window modules (iconwin.c): the saved-area list and the text routine of this file.
 * wingrp_open_frame: BACK_SAVE of the area, then the normal frame (WID_GAWA with the checker fill); x in 8 pixel columns,
 * width in columns, y and height in pixels. GR_CLOSE restores the area.
 * wingrp_text_or: text in colour 15 printed with OR (VTXPOR); x and y in pixels. */
void wingrp_open_frame(int xc, int y, int wc, int h);
void wingrp_text_or(int x, int y, const char *s);
/* For dsksel.c: wingrp_frame_gold = the gold frame (WID_FLAME_GOLD colours, checker fill) with no saved area;
 * wingrp_text_or_col = wingrp_text_or in any colour 0..15. */
void wingrp_frame_gold(int xc, int y, int wc, int h);
void wingrp_text_or_col(int x, int y, const char *s, int color);
/* For anime.c: the normal frame (BASE_FLAME) with no saved area. */
void wingrp_frame_normal(int xc, int y, int wc, int h);
/* WID_KAZARI (bottom_up = 15) / WID_KAZA2N (bottom_up = 4): corner ornaments, set num = 0 select, 4 multi-item, 12 load / save,
 * drawn over a frame already drawn at the same xc (columns), y, wc (columns), h (pixels). */
void wingrp_kazari(int num, int xc, int y, int wc, int h, int bottom_up);

void wingrp_txf_face(int kind, int arg, int x, int y);   /* TXF 5 / 6 / 8 */
#endif
