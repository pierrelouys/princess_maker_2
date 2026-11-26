/* schedule.c - the schedule window. See schedule.h.
 *
 * What the original does (WIDSCHED.ASM)
 *  - WIDSCHD_OPEN(day, week, end, month, year): saves the screen under the window (bank 2), puts the frame FXSCHD
 *    (30 x 240 at column 1, row 8), writes year and month, draws every day of the span, then fills
 *    SCH_STARTDAY[] / SCH_ENDDAY[] / SCH_COUNT for the script: the span is cut in lines of about ten days
 *    (a line is closed 3 days early when more than 12 days are left, so that a rest of up to 3 days joins the line before).
 *  - Days sit in a grid of 7 columns (weekday, 0 = Sunday) x rows, 4 columns of 8 px by 32 px each, starting at column 2, row 48.
 *    A day cell = FXSCDAY (cover, clears the icon), then FXSCMSK (silhouette + body, masked), then the day number at
 *    (+2 columns, +14 rows): a single digit in the mid size font FXMIDN, two digits in the small font FXNUM on a cleared box.
 *  - WIDSCHD_SET_ICON(first, last, icon): for each day of the span (at most 32): the icon (ICON_PUT) or, for -1, the cover;
 *    then the day number again on top.
 *  - WIDSCHD_CLOSE puts the saved area back.
 *  - Icon numbers (ICON.ASM): 0 draws nothing; 1..87 are records 0..86 of ICON.PT1; 98.. are records 87..; 88..97 came from a
 *    second file (ICON88) that this data set does not have, so they draw nothing here.
 *  - Year and month use the calendar bank in the original (FXNUM digits, FXMONTH); here the three files are read directly.
 * Original quirks kept: a span that works out to 0 days (end - start + 1 + weekday = 0) draws no days, year or month but still
 * fills the SCH_* variables; the draw loop runs at least once; a first day above the last or a span over 32 days sets no icon.
 * Deviations: the number loop is capped at 62 days (a bad span would otherwise run for 64 K iterations); the pictures are
 * read from the library on first use and kept until SCHD_CLOSE.
 * Not verified: nothing compiled or run; positions follow the source constants, the frame art was not looked at on screen.
 */
#include "schedule.h"
#include "bb.h"
#include "fs.h"
#include "gfx.h"
#include "loadscr.h"
#include "log.h"
#include "pt1.h"
#include "symtab.h"

enum {
    WIN_X1 = 1, WIN_Y1 = 8, WIN_XL = 30, WIN_YL = 240,     /* column (8 px), row, width in columns, height */
    YEAR_X = WIN_X1 + 9, YEAR_Y = WIN_Y1 + 8,
    MONTH_X = WIN_X1 + 15, MONTH_Y = WIN_Y1 + 8,
    DAY_X0 = WIN_X1 + 1, DAY_Y0 = WIN_Y1 + 40,
    DAY_STEP_X = 4, DAY_STEP_Y = 32,
    MAX_DAYS = 62
};

typedef struct { Bank b; int ok; } Pic;

static Pic g_frm, g_msk, g_cov, g_mon, g_num, g_mid, g_icon;
static Pat g_save;                  /* screen under the window */
static int g_open;
static s16 *g_sch_start, *g_sch_end, *g_sch_count;
static int g_sch_n;                 /* words available in the SCH_* arrays */

static int g_start_day, g_start_week, g_end_day;

/* load name.PT1 into p (once); returns 1 if there is something to draw */
static int pic_load(Pic *p, const char *name)
{
    char fn[24];
    u32 n = 0;
    u8 *d;
    if (p->ok) return 1;
    snprintf(fn, sizeof(fn), "%s.PT1", name);
    d = fs_read(fn, &n);
    if (!d) { plog("schedule: %s not found", fn); return 0; }
    if (bank_append(&p->b, d, n) == 0) p->ok = 1;
    free(d);
    return p->ok;
}

static void pic_free(Pic *p) { bank_clear(&p->b); memset(p, 0, sizeof(*p)); }

/* put raw record rec at byte column xb, pixel row y (C1PATPTX); masked = use the record's mask */
static void pic_put(Pic *p, int rec, int xb, int y, int masked)
{
    const Pat *pt;
    if (!p->ok) return;
    pt = bank_rec_pat(&p->b, rec);
    if (pt && pt->pix) gfx_put(pt, xb * 8, y, masked && pt->mask != NULL);
}

static void load_all(void)
{
    pic_load(&g_frm, "FXSCHD");
    pic_load(&g_msk, "FXSCMSK");
    pic_load(&g_cov, "FXSCDAY");
    pic_load(&g_mon, "FXMONTH");
    pic_load(&g_num, "FXNUM");
    pic_load(&g_mid, "FXMIDN");
}

/* PUT_NUMBER: clear the box (len columns x 16 rows) and draw the last len digits of value, leading zeros blank. */
static void put_number(int xb, int y, unsigned value, int len)
{
    char s[16];
    int i;
    gfx_box(xb * 8, y, (xb + len) * 8 - 1, y + 15, 0);
    snprintf(s, sizeof(s), "%010u", value);
    for (i = 0; i < 9 && s[i] == '0'; i++) s[i] = ' ';          /* STRZTS keeps the last digit */
    for (i = 0; i < len; i++) {
        char c = s[10 - len + i];
        if (c >= '0' && c <= '9') pic_put(&g_num, c - '0', xb + i, y, 0);
    }
}

/* DAY_TO_LOCATE: the cell of a day, in byte columns / pixel rows */
static void day_to_locate(int day, int *lx, int *ly)
{
    unsigned v = ((unsigned)(day - g_start_day) + (unsigned)g_start_week) & 0xFFFFu;
    *lx = (int)(v % 7u) * DAY_STEP_X + DAY_X0;
    *ly = (int)(v / 7u) * DAY_STEP_Y + DAY_Y0;
}

static void clear_icon(int lx, int ly) { pic_put(&g_cov, 0, lx, ly, 0); }

/* DRAW_DAY = PT_SCHED_DAY */
static void draw_day(int lx, int ly, int day)
{
    unsigned d = (unsigned)day & 0xFFFFu;
    pic_put(&g_msk, 0, lx, ly, 1);                          /* record 0 of FXSCMSK is the mask, which maps to the body */
    if (d < 10) pic_put(&g_mid, (int)d, lx + 2, ly + 14, 0);
    else        put_number(lx + 2, ly + 14, d, 2);
}

static void icon_put(int lx, int ly, int icon)
{
    int rec;
    if (icon == 0) return;
    if (icon >= 98)      rec = icon - 98 + 87;
    else if (icon >= 88) return;                            /* ICON88 bank: not in this data set */
    else                 rec = icon - 1;
    if (!pic_load(&g_icon, "ICON")) return;
    pic_put(&g_icon, rec, lx, ly, 0);
}

/* SCHEDULE_DAYS: cut the span in lines for the script */
static void schedule_days(void)
{
    unsigned a = (unsigned)g_start_day & 0xFFFFu, e = (unsigned)g_end_day & 0xFFFFu;
    unsigned x;
    int n = 1;
    if (g_sch_n < 3) return;
    g_sch_start[0] = (s16)a;
    x = (a + 9 + 3) & 0xFFFFu;
    if (!(x < e)) { g_sch_end[0] = (s16)e; goto done; }
    x -= 3;
    g_sch_end[0] = (s16)x;
    n = 2;
    x = (x + 1) & 0xFFFFu;
    g_sch_start[1] = (s16)x;
    x = (x + 9 + 3) & 0xFFFFu;
    if (!(x < e)) { g_sch_end[1] = (s16)e; goto done; }
    x -= 3;
    g_sch_end[1] = (s16)x;
    n = 3;
    x = (x + 1) & 0xFFFFu;
    g_sch_start[2] = (s16)x;
    g_sch_end[2] = (s16)e;
done:
    *g_sch_count = (s16)n;
}

void schedule_open(int start_day, int start_week, int end_day, int month, int year)
{
    unsigned rows_src;
    g_start_day = start_day; g_start_week = start_week; g_end_day = end_day;
    loadscr_release();
    load_all();

    if (g_save.pix) { pat_free(&g_save); memset(&g_save, 0, sizeof(g_save)); }   /* an unclosed window is simply replaced */
    if (gfx_get(&g_save, WIN_X1 * 8, WIN_Y1, WIN_XL * 8, WIN_YL) != 0) memset(&g_save, 0, sizeof(g_save));
    g_open = 1;

    pic_put(&g_frm, 0, WIN_X1, WIN_Y1, 0);                  /* WID_FLAME_SCHED */

    /* DAY_PRINT_SET */
    rows_src = ((unsigned)(end_day - (start_day - 1)) + (unsigned)start_week) & 0xFFFFu;
    if (rows_src != 0) {
        unsigned day = (unsigned)start_day & 0xFFFFu;
        int guard = 0;
        put_number(YEAR_X, YEAR_Y, (unsigned)year & 0xFFFFu, 4);
        pic_put(&g_mon, month - 1, MONTH_X, MONTH_Y, 0);
        do {                                                /* DRAW_ALL_DAYS */
            int lx, ly;
            day_to_locate((int)day, &lx, &ly);
            clear_icon(lx, ly);
            draw_day(lx, ly, (int)day);
            day = (day + 1) & 0xFFFFu;
        } while (day <= ((unsigned)end_day & 0xFFFFu) && ++guard < MAX_DAYS);
    }
    schedule_days();
}

void schedule_close(void)
{
    if (!g_open) return;
    if (g_save.pix) {
        gfx_put(&g_save, g_save.xb * 8, g_save.y, 0);
        pat_free(&g_save);
        memset(&g_save, 0, sizeof(g_save));
    }
    g_open = 0;
    pic_free(&g_icon);          /* the icon file is the big one; the small ones are reused by the next window */
}

void schedule_set_icon(int start_day, int end_day, int icon)
{
    unsigned a = (unsigned)start_day & 0xFFFFu, e = (unsigned)end_day & 0xFFFFu, count, day, i;
    if (a > e) return;
    count = e - a + 1;
    if (count > 32) return;
    day = a;
    for (i = 0; i < count; i++, day++) {
        int lx, ly;
        day_to_locate((int)day, &lx, &ly);
        if (icon == -1) clear_icon(lx, ly);
        else            icon_put(lx, ly, icon);
        draw_day(lx, ly, (int)day);
    }
}

/* ------------------------------------------------------------------ primitives */

static void p_SCHD_OPEN(void)  { schedule_open((s16)R_AX, (s16)R_BX, (s16)R_CX, (s16)R_DX, (s16)R_SI); }
static void p_SCHD_CLOSE(void) { schedule_close(); }
static void p_SCHD_ICON(void)  { schedule_set_icon((s16)R_AX, (s16)R_BX, (s16)R_CX); }

static const PrimEntry TABLE[] = {
    { "SCHD_OPEN",  p_SCHD_OPEN },
    { "SCHD_CLOSE", p_SCHD_CLOSE },
    { "SCHD_ICON",  p_SCHD_ICON },
    { NULL, NULL }
};

static s16 *cells(const char *name, int *n)
{
    const Sym *s = symtab_find(name);
    if (!s || !s->is_data) return NULL;
    if (n) *n = s->size;
    return &g_var[s->addr];
}

void schedule_init(void)
{
    int n1 = 0, n2 = 0;
    g_sch_start = cells("SCH_STARTDAY", &n1);
    g_sch_end   = cells("SCH_ENDDAY", &n2);
    g_sch_count = cells("SCH_COUNT", NULL);
    g_sch_n = (g_sch_start && g_sch_end && g_sch_count) ? (n1 < n2 ? n1 : n2) : 0;
    g_open = 0;
    memset(&g_save, 0, sizeof(g_save));
    if (g_sch_n < 3) plog("schedule_init: SCH_STARTDAY / SCH_ENDDAY / SCH_COUNT missing or too small (%d words)", g_sch_n);
    symtab_bind(TABLE);
}
