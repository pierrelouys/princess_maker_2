/* mainscr.c - the main game screen. See mainscr.h.
 *
 * WWFRAME(n) is WID_FULL_FREAM (WIDFULL.ASM) over PT_FRMFULL (PICTUER.ASM):
 *   1  the girl's room: FRMMAINL, FRMMAINR, FRMMAINM (three full-height slabs, 160 + 176 + 304 px), then the
 *      room picture P001..P006 chosen by ROOM_PIC at (46 columns, 34 px)
 *   2  the journey frame: FRMMSYAL and FRMMSYAR, then the HP/MP picture FXHPMP and the gold figure
 *   50 the HP/MP picture only (used by the RPG part)
 *   100 only reports the number of the frame on screen (answer in AX)
 * Frames 3 to 7 (festivals, vacation) are not drawn here in the original either: PT_FRMFULL leaves for any
 * number above 2, the scripts for those events draw their own frames.
 * A part is put at the origin stored in its PT1 record, masked if the record has a mask.
 */
#include "bb.h"
#include "fs.h"
#include "gfx.h"
#include "loadscr.h"
#include "log.h"
#include "mainscr.h"
#include "pt1.h"
#include "symtab.h"

#define ROOM_PIC_X  46      /* PICMYROOMXX: columns of 8 pixels */
#define ROOM_PIC_Y  34
#define ROOM_PIC_MAX 6      /* PICMAX */

static int g_frame;         /* NOW_FREAM_NUMBER */

/* Load name.PT1 and append it to the bank, like C1PATLDA. Returns 0 when the file was read. */
static int ms_load(Bank *b, const char *name)
{
    char fn[24];
    u32 n = 0;
    u8 *d;
    int rc;
    snprintf(fn, sizeof(fn), "%s.PT1", name);
    d = fs_read(fn, &n);
    if (!d) { plog("mainscr: %s not found", fn); return -1; }
    rc = bank_append(b, d, n);
    free(d);
    return rc;
}

/* Put part num of the bank at the origin stored in its record (PATTAN_PUT / C1PATPUT). */
static void ms_put(const Bank *b, int num)
{
    const Pat *p;
    if (num < 0 || num >= b->npat) return;
    p = &b->pat[num];
    if (p->pix) gfx_put(p, p->xb * 8, p->y, p->mask != NULL);
}

void mainscr_title_bars(void)
{
    Bank b;
    memset(&b, 0, sizeof(b));
    if (ms_load(&b, "FRMMAINU") == 0 && b.npat > 0 && b.pat[0].pix) gfx_put(&b.pat[0], 0, 0, b.pat[0].mask != NULL);
    bank_clear(&b);
    if (ms_load(&b, "FRMMAIND") == 0 && b.npat > 0 && b.pat[0].pix) gfx_put(&b.pat[0], 0, GFX_H - 40, b.pat[0].mask != NULL);
    bank_clear(&b);
}

static void frame_room(void)
{
    Bank b;
    const Sym *rp = symtab_find("ROOM_PIC");
    int pic = (rp && rp->is_data) ? g_var[rp->addr] : 0;
    memset(&b, 0, sizeof(b));
    ms_load(&b, "FRMMAINL");
    ms_load(&b, "FRMMAINR");
    ms_load(&b, "FRMMAINM");
    ms_put(&b, 0);
    ms_put(&b, 1);
    ms_put(&b, 2);
    bank_clear(&b);

    if (pic >= 0 && pic < ROOM_PIC_MAX) {       /* the picture on the wall of the room: P001..P006 */
        char nm[8];
        snprintf(nm, sizeof(nm), "P%03d", pic + 1);
        if (ms_load(&b, nm) == 0 && b.npat > 0) {
            const Pat *p = &b.pat[0];
            if (p->pix) gfx_put(p, ROOM_PIC_X * 8, ROOM_PIC_Y, p->mask != NULL);
        }
        bank_clear(&b);
    }
}

/* PT_P_UNIT with NUM1 = 0 (gold): record 0 of FXUNIT at byte column xb, pixel row y, origin of the record ignored
 * (PATTAN_PTX), not masked. profwin.c does the same for the profile window. */
static void put_gold_unit(int xb, int y)
{
    Bank b;
    const Pat *p;
    memset(&b, 0, sizeof(b));
    if (ms_load(&b, "FXUNIT") == 0) {
        p = bank_rec_pat(&b, 0);
        if (p && p->pix) gfx_put(p, xb * 8, y, 0);
    }
    bank_clear(&b);
}

/* full = 1: PT_FRMFULL_5 (frame 2) puts FXHPMP records 0, 1, 2; full = 0: PT_FRMFULL_RPG_HPMP (frame 50) puts record 0 only */
static void put_hpmp(int full)
{
    Bank b;
    memset(&b, 0, sizeof(b));
    ms_load(&b, "FXHPMP");
    ms_put(&b, 0);
    if (full) {
        ms_put(&b, 1);
        ms_put(&b, 2);
    }
    bank_clear(&b);
    put_gold_unit(77, 107);     /* PT_FRMFULL_5 / PT_FRMFULL_RPG_HPMP: XX1 = 77, YY1 = 107 */
}

static void frame_journey(void)
{
    Bank b;
    memset(&b, 0, sizeof(b));
    ms_load(&b, "FRMMSYAL");
    ms_load(&b, "FRMMSYAR");
    ms_put(&b, 0);
    ms_put(&b, 1);
    bank_clear(&b);
    put_hpmp(1);
}

static void p_WWFRAME(void)
{
    int n = (u16)R_AX;
    loadscr_release();
    if (n == 100) { R_AX = (s16)g_frame; return; }
    g_frame = n;
    if (n == 50)      put_hpmp(0);
    else if (n == 1)  frame_room();
    else if (n == 2)  frame_journey();
    /* 3..7: nothing, as in PT_FRMFULL */
}

/* ------------------------------------------------------------------ calendar window (CLENDER 1 / 2 / 6)
 * WIDCLEND.ASM WIDCLEN_SET / WIDCLEN_SHOW / WIDCLEN_DISP over PT_CLEND_* of PICTUER.ASM.
 * The calendar bank is FXCLND, FXBIGN, FXMONTH, FXWEEK, FXNUM, appended in this order, so the raw records are
 *   0 frame (18 columns x 80 rows), 1..10 big digits (4 x 40), 11..22 months (6 x 16), 23..29 weekdays (6 x 16),
 *   30..39 small digits (1 x 16)       (P_NUM_FXCLND, _FXBIGN, _FXMONTH, _FXWEEK, _FXNUM in PICTUER.ASM)
 * Positions are base + offset, base = what CLENDER(6, x, y) stored (x in byte columns, y in pixels, y may be
 * negative: the window then sticks out of the top of the screen). Every put ignores the record's own origin (PTX).
 */
#define CL_FRM   0
#define CL_BIGN  1
#define CL_MONTH (1 + 10)
#define CL_WEEK  (1 + 10 + 12)
#define CL_NUM   (1 + 10 + 12 + 7)

#define CL_YEAR_X  7
#define CL_YEAR_Y  8
#define CL_MONTH_X 1
#define CL_MONTH_Y 32
#define CL_WEEK_X  1
#define CL_WEEK_Y  56
#define CL_DAY_X   9
#define CL_DAY_Y   32

static Bank g_cal;
static int  g_cal_ok;
static int  g_cal_x, g_cal_y;       /* CLEND_BASE_X / CLEND_BASE_Y */

static int cal_load(void)
{
    static const char *const names[] = { "FXCLND", "FXBIGN", "FXMONTH", "FXWEEK", "FXNUM" };
    int i;
    if (g_cal_ok) return 1;
    memset(&g_cal, 0, sizeof(g_cal));
    for (i = 0; i < 5; i++)
        if (ms_load(&g_cal, names[i]) != 0) { bank_clear(&g_cal); return 0; }
    g_cal_ok = 1;
    return 1;
}

/* PATTAN_PTX: raw record rec at byte column xb, pixel row y */
static void cal_put(int rec, int xb, int y)
{
    const Pat *pt = bank_rec_pat(&g_cal, rec);
    if (pt && pt->pix) gfx_put(pt, xb * 8, y, 0);
}

static int var_val(const char *name)
{
    const Sym *s = symtab_find(name);
    return (s && s->is_data) ? (int)(u16)g_var[s->addr] : 0;
}

/* PT_CLEND_YEAR / PUT_NUMBER: clear 4 columns x 16 rows, then the four digits (leading zeros blank) */
static void cal_year(unsigned year)
{
    char s[16];
    int i, xb = g_cal_x + CL_YEAR_X, y = g_cal_y + CL_YEAR_Y;
    gfx_box(xb * 8, y, (xb + 4) * 8 - 1, y + 15, 0);
    snprintf(s, sizeof(s), "%010u", year);
    for (i = 0; i < 9 && s[i] == '0'; i++) s[i] = ' ';
    for (i = 0; i < 4; i++) {
        char c = s[6 + i];
        if (c >= '0' && c <= '9') cal_put(CL_NUM + (c - '0'), xb + i, y);
    }
}

/* PT_CLEND_DAY: below 100 only; the tens digit in the big font, a blank box and a 2 column shift when it is 0 */
static void cal_day(unsigned day)
{
    int xb = g_cal_x + CL_DAY_X, y = g_cal_y + CL_DAY_Y;
    unsigned tens, ones;
    if (day >= 100) return;
    tens = day / 10; ones = day % 10;
    if (tens != 0) {
        cal_put(CL_BIGN + (int)tens, xb, y);
        xb += 4;
    } else {
        gfx_box(xb * 8, y, (xb + 8) * 8 - 1, y + 39, 0);      /* BOXPAL palette 0: 8 columns x 40 rows */
        xb += 2;
    }
    cal_put(CL_BIGN + (int)ones, xb, y);
}

/* WIDCLEN_DISP: year, month, weekday, day (the season is commented out in the original) */
static void cal_disp(void)
{
    int month = var_val("VAL_MONTH"), week = var_val("VAL_WEEK");
    cal_year((unsigned)var_val("VAL_YEAR"));
    if (month >= 1 && month <= 12) cal_put(CL_MONTH + month - 1, g_cal_x + CL_MONTH_X, g_cal_y + CL_MONTH_Y);
    if (week >= 0 && week <= 6)    cal_put(CL_WEEK + week, g_cal_x + CL_WEEK_X, g_cal_y + CL_WEEK_Y);
    cal_day((unsigned)var_val("VAL_DAY"));
}

void mainscr_calendar_loc(int x, int y)         /* PT_CLEND_LOC */
{
    g_cal_x = x;
    g_cal_y = y;
}

void mainscr_calendar(int with_frame)           /* CLENDER(1) = frame + data, CLENDER(2) = data only */
{
    if (!cal_load()) { bb_note_unimplemented("CLENDER:draw (FX*.PT1 missing)"); return; }
    if (with_frame) cal_put(CL_FRM, g_cal_x, g_cal_y);
    cal_disp();
}

static const PrimEntry TABLE[] = {
    { "WWFRAME", p_WWFRAME },
    { NULL, NULL }
};

void mainscr_init(void)
{
    g_frame = 0;
    g_cal_ok = 0;
    g_cal_x = g_cal_y = 0;
    symtab_bind(TABLE);
}
