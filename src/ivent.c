/* ivent.c - the event picture window WWIVENT (WIDIVENT.ASM). See ivent.h.
 *
 * A small framed picture box that the event scripts (EVNTnnn, SS*, KAIMONO, ...) open over the main screen to show
 * an event picture (E001, L003, ...) and close again to restore what was under it.
 *
 *   WWIVENT(1, type, "name")                 open: save the area under the window, draw the frame, draw the picture
 *   WWIVENT(2, type)                         close: put the saved area back
 *   WWIVENT(3, type, "name")                 open without saving the area under it
 *   WWIVENT(4, type)                         close (diskload): does nothing in the original (its code is commented out)
 *   WWIVENT(5, type, x, y)                   move the window of that type (x in 8 pixel columns, y in pixels)
 *   WWIVENT(6, type, bank, lbank, "name")    open like 1, saving into bank, loading through bank lbank
 *   WWIVENT(7, type, bank)                   close like 2, restoring from bank
 * type 0 = small, 1 = large; anything above 1 does nothing (CMP BX,MAX_WIDTYPE / JNB), as does a function outside 1..7.
 *
 * Geometry (tables TBLXP/TBLYP/TBLXL/TBLYL, WID_LOCATION), x and widths in 8 pixel columns, y and heights in pixels:
 *   picture    at (xp, yp), size (xl, yl): small 25 x 128 at (10, 200), large 35 x 180 at (10, 200)
 *   frame      at (xp - 2, yp - 8): FRM04 for small, FRM03 for large (PT_MINI_FRAME frame 4 / 3), put as record 0
 *   saved area at (xp - 2, yp - 8), size (xl + 4, yl + 16)
 * Banks: the saved area goes into the "save" bank (default 6, record 0, after a clear); the frame and the picture are
 * loaded through the "load" bank (default 4; each load clears it first, as PT_PATTERN_LD and PT_MINI_FRAME do through
 * FILE_INIT / C1PATCLR). Functions 6 and 7 use the banks the script names for that one call and then go back to 6 / 4.
 * These are the same banks PTBK / PTGT / PTX of the scripts use (prims.c), so a script that fills bank n itself sees
 * what the original would see. Closing puts record 0 of the save bank back at the origin it was taken from.
 *
 * Deviations: a bank number outside the port's 0..31 is ignored (the original has 16-bit numbers and no check).
 * A missing picture file leaves the frame empty and is logged. The picture and frame are put plain, not masked
 * (PATTAN_PTX). Not verified: nothing compiled into the game or run; positions follow the source constants.
 */
#include "ivent.h"
#include "bb.h"
#include "gfx.h"
#include "loadscr.h"
#include "log.h"
#include "prims.h"
#include "pt1.h"
#include "symtab.h"

enum { BANK_LOAD_DEF = 4, BANK_SAVE_DEF = 6, MAX_WIDTYPE = 2 };

static int g_xp[MAX_WIDTYPE] = { 10, 10 };      /* TBLXP */
static int g_yp[MAX_WIDTYPE] = { 200, 200 };    /* TBLYP */
static const int g_xl[MAX_WIDTYPE] = { 25, 35 };    /* TBLXL */
static const int g_yl[MAX_WIDTYPE] = { 128, 180 };  /* TBLYL */
static int g_now_load = BANK_LOAD_DEF;          /* NOWLOAD_BANK */
static int g_now_save = BANK_SAVE_DEF;          /* NOWSAVE_BANK */

/* BACKSAVE: clear the save bank, then copy the screen area under the window into it. */
static void back_save(int t)
{
    Bank *b = prims_bank(g_now_save);
    Pat p;
    if (!b) return;
    bank_clear(b);
    if (gfx_get(&p, (g_xp[t] - 2) * 8, g_yp[t] - 8, (g_xl[t] + 4) * 8, g_yl[t] + 16) == 0)
        if (bank_add_pat(b, &p)) pat_free(&p);
}

/* BACKLOAD: put record 0 of the save bank back where it was taken from. */
static void back_load(void)
{
    Bank *b = prims_bank(g_now_save);
    const Pat *p;
    if (!b) return;
    p = bank_rec_pat(b, 0);
    if (p && p->pix) gfx_put(p, p->xb * 8, p->y, 0);
}

/* PT_MINI_FRAME 3 or 4, then PICLOAD: both go through the load bank, which is cleared before each file. */
static void draw_window(int t, const char *name)
{
    Bank *b = prims_bank(g_now_load);
    const Pat *p;
    if (!b) return;

    bank_clear(b);
    prims_load_pt1(b, t == 1 ? "FRM03" : "FRM04");
    p = bank_rec_pat(b, 0);
    if (p && p->pix) gfx_put(p, (g_xp[t] - 2) * 8, g_yp[t] - 8, 0);

    bank_clear(b);
    if (name && name[0]) prims_load_pt1(b, name);
    p = bank_rec_pat(b, 0);
    if (p && p->pix) gfx_put(p, g_xp[t] * 8, g_yp[t], 0);
    else plog("WWIVENT: picture '%s' not drawn", name ? name : "(null)");
}

static void ivent_open(int t, const char *name)        { back_save(t); draw_window(t, name); }
static void ivent_open_nosave(int t, const char *name) { draw_window(t, name); }

static void p_WWIVENT(void)
{
    int fn = (u16)R_AX, t = (u16)R_BX;
    int cx = (s16)R_CX, dx = (s16)R_DX;
    const char *name;

    if (t >= MAX_WIDTYPE || fn < 1 || fn > 7) return;
    loadscr_release();
    prims_flush_text();
    name = (fn == 1 || fn == 3 || fn == 6) ? bb_str((u16)R_SI) : NULL;

    switch (fn) {
    case 1: ivent_open(t, name); break;
    case 2: back_load(); break;
    case 3: ivent_open_nosave(t, name); break;
    case 4: break;                                      /* IVENT_WID_CLOS_DLD: only a commented-out call */
    case 5: g_xp[t] = cx; g_yp[t] = dx; break;          /* IVENT_WID_LOC */
    case 6:
        g_now_load = dx; g_now_save = cx;
        ivent_open(t, name);
        g_now_load = BANK_LOAD_DEF; g_now_save = BANK_SAVE_DEF;
        break;
    case 7:
        g_now_save = cx;
        back_load();
        g_now_save = BANK_SAVE_DEF;
        break;
    }
}

static const PrimEntry TABLE[] = {
    { "WWIVENT", p_WWIVENT },
    { NULL, NULL }
};

void ivent_init(void)
{
    g_xp[0] = g_xp[1] = 10; g_yp[0] = g_yp[1] = 200;
    g_now_load = BANK_LOAD_DEF; g_now_save = BANK_SAVE_DEF;
    symtab_bind(TABLE);
}
