/* iconwin.c - the icon parameter window (weapon / armour box of the equipment screens). See iconwin.h.
 *
 * Script side (MAINLOOP *SHOW_EQUIP): IGRP_TBL1[n] = name (string handle), IGRP_TBL2[n] = ICON number (a plain number),
 * IGRP_TBL3[n] = description (string handle), IGRP_TBL4[n] = row label (string handle, "Weapon" / "Armor"),
 * IGRP_CNT rows, IGRP_X (8 pixel columns), IGRP_Y (pixels), then PRICON(1, 1).
 *
 * PRICON ignores both arguments: WIDGR_ARMS does no HANDLE_ASSIGN (so the window has no handle and no update call),
 * it only does BACK_SAVE (through the frame) and draws. GR_CLOSE restores the screen, because the saved area goes into
 * the list of wingrp.c (wingrp_open_frame).
 *
 * Geometry. Two assembly files define the same names with different values, so they are not mixed up here:
 *   WIDGRAP.ASM (window size): ICON_SIDE_XL 26 = width in columns; height = ICON_NAME_HIGHT 36 * rows + 8 + 8.
 *   WIDFREAM.ASM (rows):       ICON_SIDE_XL 1 = first column, ICON_SIDE_YL 10 = first row, ICON_NAME_HIGHT 36 = row step.
 * A row n, with lx = IGRP_X + 1 and ly = IGRP_Y + 10 + 36 n, draws in this order (WID_FRAME_ICON_PARA):
 *   label at (lx, ly); the icon at (lx + 4, ly); the name at (lx + 8, ly); the description at (lx + 8, ly + 18).
 * Text is colour 15 printed with OR (VTXPOR), size 0. The icon is drawn after the label, as in the original, so a label
 * wider than 4 columns is overdrawn by it.
 * The frame is WID_FRAME_PROFILE, which is BASE_FLAME: the same frame as the profile window.
 *
 * Icon numbers (ICON_PUT, KOSO5/ICON.ASM): 0 draws nothing; 1..87 are records 0..86 of ICON.PT1; 98.. are records 87..;
 * 88..97 came from a second file (ICON88) that this data set does not have, so they draw nothing. This is the same
 * mapping as schedule.c (its table is private there, so it is repeated here, not shared).
 *
 * Deviations: the row count is limited to 0..10 (the original does not check; 11 rows would run off the 400 line screen);
 * ICON.PT1 is read when the window opens and freed again at once (it is the big file; the PSP has little memory).
 * Not verified: nothing compiled into the game or run; positions follow the source constants.
 */
#include "iconwin.h"
#include "bb.h"
#include "fs.h"
#include "gfx.h"
#include "loadscr.h"
#include "log.h"
#include "pt1.h"
#include "symtab.h"
#include "wingrp.h"

enum {
    WIN_XL = 26,                    /* WIDGRAP.ASM ICON_SIDE_XL: window width, columns */
    WIN_ROW_H = 36,                 /* ICON_NAME_HIGHT */
    WIN_SIDE_Y = 8 + 8,             /* ICON_SIDE_YL + ICON_SIDE_YEL of WIDGRAP.ASM */
    ROW_X0 = 1,                     /* WIDFREAM.ASM ICON_SIDE_XL: first column */
    ROW_Y0 = 10,                    /* WIDFREAM.ASM ICON_SIDE_YL: first row */
    ICON_DX = 4, TEXT_DX = 8, TEXT_DY2 = 18,
    ROWS_MAX = 10
};

typedef struct { s16 *p; int n; } Cell;
static Cell T1, T2, T3, T4, CNT, GX, GY;
static s16 g_zero[16];
static int g_ok;

static Cell cell(const char *name)
{
    Cell c;
    const Sym *s = symtab_find(name);
    if (s && s->is_data && s->size >= 1) { c.p = &g_var[s->addr]; c.n = s->size; }
    else { c.p = g_zero; c.n = 1; g_ok = 0; }
    return c;
}
static int cget(const Cell *c, int i) { return (i >= 0 && i < c->n) ? c->p[i] : 0; }

/* ICON_PUT number -> record of ICON.PT1, or -1 for "draw nothing" */
static int icon_record(int icon)
{
    if (icon <= 0) return -1;
    if (icon >= 98) return icon - 98 + 87;
    if (icon >= 88) return -1;
    return icon - 1;
}

/* the icon pictures; one bank for the rows of one window */
static int icons_load(Bank *b)
{
    u32 n = 0;
    u8 *d = fs_read("ICON.PT1", &n);
    int ok;
    memset(b, 0, sizeof(*b));
    if (!d) { plog("iconwin: ICON.PT1 not found"); return 0; }
    ok = (bank_append(b, d, n) == 0);
    free(d);
    return ok;
}

static void icon_put(const Bank *b, int icon, int xc, int y)
{
    const Pat *pt;
    int rec = icon_record(icon);
    if (rec < 0) return;
    pt = bank_rec_pat(b, rec);
    if (pt && pt->pix) gfx_put(pt, xc * 8, y, 0);
}

/* WIDGR_ARMS -> WID_ICON_OPEN */
static void icon_window_open(void)
{
    int wx = cget(&GX, 0), wy = cget(&GY, 0), cnt = cget(&CNT, 0), i;
    Bank bank;
    int have;
    if (cnt < 0) cnt = 0;
    if (cnt > ROWS_MAX) cnt = ROWS_MAX;
    loadscr_release();
    wingrp_open_frame(wx, wy, WIN_XL, WIN_ROW_H * cnt + WIN_SIDE_Y);        /* BACK_SAVE + WID_FRAME_PROFILE */
    if (cnt == 0) return;
    have = icons_load(&bank);
    for (i = 0; i < cnt; i++) {
        int lx = wx + ROW_X0, ly = wy + ROW_Y0 + WIN_ROW_H * i;
        wingrp_text_or(lx * 8, ly, bb_str((u16)cget(&T4, i)));                  /* label */
        if (have) icon_put(&bank, cget(&T2, i), lx + ICON_DX, ly);              /* icon */
        wingrp_text_or((lx + TEXT_DX) * 8, ly, bb_str((u16)cget(&T1, i)));      /* name */
        wingrp_text_or((lx + TEXT_DX) * 8, ly + TEXT_DY2, bb_str((u16)cget(&T3, i)));   /* description */
    }
    if (have) bank_clear(&bank);
}

static void p_PRICON(void) { icon_window_open(); }

static const PrimEntry TABLE[] = {
    { "PRICON", p_PRICON },
    { NULL, NULL }
};

void iconwin_init(void)
{
    g_ok = 1;
    T1 = cell("IGRP_TBL1"); T2 = cell("IGRP_TBL2"); T3 = cell("IGRP_TBL3"); T4 = cell("IGRP_TBL4");
    CNT = cell("IGRP_CNT"); GX = cell("IGRP_X"); GY = cell("IGRP_Y");
    if (!g_ok) plog("iconwin_init: IGRP_* cells INCOMPLETE");
    symtab_bind(TABLE);
}
