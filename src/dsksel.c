/* dsksel.c - the data select window of the DSKTOOL child, reached by PARC(2,2..9) from SCNSYUGO (save and load).
 *
 * Ported from KOSO11/WIDDATSL.ASM. Function numbers (KOSO11/MAINLP.ASM): 2 open, 3 close, 4 set item, 5 show item,
 * 6 header, 7 select, 8 print text, 9 side menu lines. Frame: WID_FLAME_DSKTOOL -> BASE_LDSV_FLM (gold frame, KOSO4/WIDFREAM.ASM).
 *
 * Layout (all constants are the WD_INI_* values of WIDDATSL.ASM; x in 8 pixel columns unless a name says dot):
 *   list window   column 1, y 146, 45 columns x 251 pixels; 10 rows of 20 pixels (+ the header row), first text row y 162
 *   side menu     column 47, y 146, 16 columns x (20 * lines + 29) pixels; text at column 49, y 162 + 20 * row
 *   text columns  number 3, date 8, name 24 (the list columns are 0, 5, 21 from column 3)
 *   table lines   4 pixel wide lines in colours 4, 15, 8, 4 (list) and 2 pixel lines in colour 4 (side menu)
 *   cursor        beveled box in colours 14 / 3 / 4, 24 pixels high (list: 343 wide, side menu: 112 wide)
 *
 * Deviations from the original (all because the port has no mouse, no pattern buffer and no second plane):
 *  - SLCT (PARC(2,7)): the pad moves the cursor (UP / DOWN through slots 1..10 and the side items, LEFT / RIGHT between the list and
 *    the side menu), CIRCLE chooses, CROSS cancels (the right mouse button). The mouse picks the row under the pointer; with no
 *    pointer the cursor starts on slot 1 at open and keeps its place between calls, as the pointer would.
 *  - The cursor and the window areas are saved with gfx_get() and put back with gfx_put() instead of pattern banks 0 and 1.
 *  - The corner ornaments (KAZA_PT_NUM 12) come from wingrp_kazari(); put on both the list window and the side menu (the original
 *    frame routine for each is not checked). Unverified.
 *  - The text is the 8x16 stand-in font; a double-byte character in a name draws as blanks (text_or in wingrp.c).
 *  - The name is cut at 20 bytes (CUT_NAME_LEN); the original joins "first" "・" "family" before the cut, the port takes the
 *    joined text that its own FFDISK(3) hands over.
 *  - The saved area of the side menu is at least 67 pixels high, as the original saves it before it computes the frame height
 *    (OPEN runs WIDAREA_BACK first, with the default 67), and is taller when the script asks for more than 2 lines.
 * Not verified: nothing compiled into a running game; positions are untested on the PSP screen.
 */
#include "dsksel.h"
#include "gfx.h"
#include "loadscr.h"
#include "log.h"
#include "platform.h"
#include "pointer.h"
#include "pt1.h"
#include "wingrp.h"

enum {
    WIN_X = 1, WIN_Y = 146, WIN_XL = 45, WIN_YL = 251,              /* WD_INI_X1 .. WD_INI_YL */
    OFS_X = 2, OFS_Y = 16, HIGHT = 20,                              /* item text offset, row height */
    CUROF_X = 1, CUROF_Y = 10,                                      /* cursor offset */
    H_OFS_DOT_X = 12, H_OFS_Y = 12,                                 /* table offset */
    NUMB_X = 0, DATE_X = 5, NAME_X = 21,                            /* columns from the item origin */
    CUR_DOT_XL = 294 + 49, CUR_YL = 24,
    CUR_SD_DOT_XL = 112, CUR_SD_YL = 24,
    CUR_BAK_XL = 44, CUR_BAK_YL = 30, CUR_BAK_SD_XL = 16, CUR_BAK_SD_YL = 30,
    SD_X = 47, SD_Y = 146, SD_XL = 16, SD_YL = 67,
    SD_OFS_X = 2, SD_OFS_Y = 16, SD_HIGHT = 20, SD_CUROF_X = 1, SD_CUROF_Y = 10,
    SD_H_OFS_DOT_X = 11, SD_H_OFS_Y = 13, SD_H_DOT_LEN_X = 105,
    H_DOT_LEN_X = 294 + 40, H_D_LOC_1_X = 40, H_D_LOC_2_X = 124 + 40,
    SLOTS = 10, SIDE_MAX = 6, NAME_LEN = 40, MESSAGE_LEN = 40, CUT_NAME_LEN = 20,
    HED_BANG_LEN = 6, HED_DATE_LEN = 20, HED_NAME_LEN = 20,
    COL_CUR_H = 14, COL_CUR = 3, COL_CUR_B = 4,
    CHR_COLOR = 15,                                                 /* CHR_COLOR DW 1 on the PC-98; the English DOS build draws these characters in
                                                                     * colour 15 (checked on a DOS screenshot: bright text on the 0 / 4 checker; 1 or
                                                                     * 1 OR 4 gave the pink dithered text) */
    OFF = -1
};

static int g_side = 2;                       /* LINE_KOMOKU_SD (default 2; the scripts set 1) */
static int g_open;
static int g_cur;                            /* the pad's cursor: slot 1..10, side item 11.. */
static int g_cur_back = OFF;                 /* CUR_BACK_NUM: the item whose cursor is on the screen, OFF = none */
static int g_last_slot = 1;
static Pat g_back_win, g_back_side, g_back_cur;
static int g_cur_bx, g_cur_by;               /* where g_back_cur was taken */

static int  g_year[SLOTS], g_month[SLOTS], g_week[SLOTS], g_day[SLOTS];
static char g_name[SLOTS][NAME_LEN + 2];
static char g_hed_bang[HED_BANG_LEN + 2], g_hed_date[HED_DATE_LEN + 2], g_hed_name[HED_NAME_LEN + 2];

static const char *const WEEK[7] = { "Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat" };

/* ---------------------------------------------------------------- pure rules */

/* LOC_XY: text origin of slot 1..10 (list) or side item 11.. ; 0 is the header row of the list. */
void dsksel_row_xy(int num, int *x, int *y)
{
    if (num <= SLOTS) {
        *x = (WIN_X + OFS_X) * 8;
        *y = num * HIGHT + WIN_Y + OFS_Y;
    } else {
        *x = (SD_X + SD_OFS_X) * 8;
        *y = (num - SLOTS - 1) * SD_HIGHT + SD_Y + SD_OFS_Y;
    }
}

/* EDIT_DATE: year in 4, month and day in 2, each padded with spaces ("zero to space"), then the weekday. 15 characters. */
void dsksel_date_text(char *out, size_t n, int year, int month, int week, int day)
{
    const char *w = (week >= 0 && week < 7) ? WEEK[week] : "   ";
    snprintf(out, n, "%4d/%2d/%2d(%s)", year % 10000, month % 100, day % 100, w);
}

/* Pad move: UP / DOWN walk 1..10 and on into the side items; RIGHT from the list goes to the first side item, LEFT from the side
 * menu goes back to last_slot (the last list slot the cursor was on). Returns the new item. */
int dsksel_move(int cur, int buttons, int side_lines, int last_slot)
{
    int total = SLOTS + (side_lines > 0 ? side_lines : 0);
    if (buttons & PM2_BTN_UP)   { if (cur > 1) cur--; }
    if (buttons & PM2_BTN_DOWN) { if (cur < total) cur++; }
    if (buttons & PM2_BTN_RIGHT) { if (cur <= SLOTS && side_lines > 0) cur = SLOTS + 1; }
    if (buttons & PM2_BTN_LEFT)  { if (cur > SLOTS) cur = last_slot; }
    if (cur < 1) cur = 1;
    if (cur > total) cur = total;
    return cur;
}

/* ---------------------------------------------------------------- drawing */

static void hline(int x1, int x2, int y, int col) { gfx_box(x1, y, x2, y, col); }          /* DLINEH, width 1 */
static void vline(int x, int y1, int y2, int col) { gfx_box(x, y1, x, y2, col); }          /* DLINEV, width 1 */

/* TXBOX / BOXMCH: checker of colours 4 and 0 over x columns [xc, xc + len), 16 pixels high */
static void txbox(int xc, int y, int len)
{
    int xa = xc * 8, xb = (xc + len) * 8 - 1;
    if (len <= 0) return;
    gfx_checker(xa, y, xb, y + 15, 0, 4);
}

static void put_text(int x, int y, const char *s) { if (s && *s) wingrp_text_or_col(x, y, s, CHR_COLOR); }

static int side_h(void) { return g_side * SD_HIGHT + 29; }

static void table_lines(void)
{
    /* KOUMOKU_HYO */
    int x1 = WIN_X * 8 + H_OFS_DOT_X, y1 = WIN_Y + H_OFS_Y;
    int x2 = x1 + H_DOT_LEN_X - 1, y2 = (SLOTS + 1) * HIGHT + y1;
    int vy1 = y1 + 1, vy2 = y2 + 2;
    static const u8 C4[4] = { 4, 15, 8, 4 };
    int xs[4], k, i;
    xs[0] = x1 - 3; xs[1] = x1 + H_D_LOC_1_X; xs[2] = x1 + H_D_LOC_2_X; xs[3] = x1 + H_DOT_LEN_X - 1;
    for (k = 0; k < 4; k++)
        for (i = 0; i < 4; i++) vline(xs[k] + i, vy1, vy2, C4[i]);
    for (k = 0; k < SLOTS + 2; k++)
        for (i = 0; i < 4; i++) hline(x1, x2, y1 + k * HIGHT + i, C4[i]);
}

static void side_lines_draw(void)
{
    /* SIDEMENU_HYO: 2 pixel lines in colour 4 */
    int x1 = SD_X * 8 + SD_H_OFS_DOT_X, y1 = SD_Y + SD_H_OFS_Y;
    int x2 = x1 + SD_H_DOT_LEN_X - 1, y2 = g_side * SD_HIGHT + y1;
    int k, i;
    for (i = 0; i < 2; i++) {
        vline(x1 - 1 + i, y1, y2 + 1, 4);
        vline(x1 + SD_H_DOT_LEN_X - 1 + i, y1, y2 + 1, 4);
    }
    for (k = 0; k < g_side + 1; k++)
        for (i = 0; i < 2; i++) hline(x1, x2, y1 + k * SD_HIGHT + i, 4);
}

/* CURSOLE_XY: top-left (pixels) and size of the cursor box and of the area it saves */
static void cursor_geom(int num, int *cx, int *cy, int *dotxl, int *yl, int *bx, int *bwc, int *bh)
{
    if (num <= SLOTS) {
        *cx = (WIN_X + CUROF_X) * 8 - 1;
        *cy = num * HIGHT + WIN_Y + CUROF_Y;
        *dotxl = CUR_DOT_XL; *yl = CUR_YL;
        *bwc = CUR_BAK_XL; *bh = CUR_BAK_YL;
    } else {
        *cx = (SD_X + SD_CUROF_X) * 8 - 1;
        *cy = (num - SLOTS - 1) * SD_HIGHT + SD_Y + SD_CUROF_Y;
        *dotxl = CUR_SD_DOT_XL; *yl = CUR_SD_YL;
        *bwc = CUR_BAK_SD_XL; *bh = CUR_BAK_SD_YL;
    }
    *bx = *cx + 1 - 8;                     /* CURSOLE_BACK: WID_CUR_X - 1 columns */
}

static void cursor_pat(int X, int y, int XL, int YL)         /* CURSOLE_PAT */
{
    hline(X, X + XL, y, COL_CUR_H);
    hline(X, X + XL, y + 1, COL_CUR); hline(X, X + XL, y + 2, COL_CUR);
    hline(X, X + XL, y + 1 + YL, COL_CUR_H);
    hline(X, X + XL, y + 2 + YL, COL_CUR); hline(X, X + XL, y + 3 + YL, COL_CUR);
    hline(X, X + XL, y + 4 + YL, COL_CUR_B);
    vline(X,          y + 1, y + 3 + YL, COL_CUR_H);
    vline(X + 1,      y + 1, y + 1 + YL, COL_CUR);
    vline(X + 2,      y + 1, y + 1 + YL, COL_CUR);
    vline(X + XL - 2, y + 3, y + 1 + YL, COL_CUR_H);
    vline(X + XL - 1, y + 1, y + 1 + YL, COL_CUR);
    vline(X + XL,     y + 1, y + 1 + YL, COL_CUR);
    vline(X + XL + 1, y,     y + 4 + YL, COL_CUR_B);
}

static void cursor_restore(void)
{
    if (g_back_cur.pix) gfx_put(&g_back_cur, g_cur_bx, g_cur_by, 0);
    pat_free(&g_back_cur);
}

static void cursor_put(int num)                              /* CURSOLE_PUT */
{
    int cx, cy, dotxl, yl, bx, bwc, bh;
    if (num == g_cur_back) return;
    if (g_cur_back != OFF) cursor_restore();
    if (num != OFF) {
        cursor_geom(num, &cx, &cy, &dotxl, &yl, &bx, &bwc, &bh);
        pat_free(&g_back_cur);
        if (gfx_get(&g_back_cur, bx, cy, bwc * 8, bh) == 0) { g_cur_bx = bx; g_cur_by = cy; }
        cursor_pat(cx, cy, dotxl, yl);
        gfx_dirty = 1;
    }
    g_cur_back = num;
}

/* ---------------------------------------------------------------- the eight functions */

void dsksel_side_lines(int n)
{
    g_side = n < 0 ? 0 : (n > SIDE_MAX ? SIDE_MAX : n);
}

void dsksel_open(void)
{
    int sh;
    loadscr_release();
    g_cur_back = OFF;
    pat_free(&g_back_cur);
    pat_free(&g_back_win); pat_free(&g_back_side);
    /* WIDAREA_BACK runs before the side menu height is recomputed: it saves at least the default 67 pixels */
    sh = side_h() > SD_YL ? side_h() : SD_YL;
    if (WIN_Y + sh > GFX_H) sh = GFX_H - WIN_Y;
    gfx_get(&g_back_win, WIN_X * 8, WIN_Y, WIN_XL * 8, WIN_YL);
    gfx_get(&g_back_side, SD_X * 8, SD_Y, SD_XL * 8, sh);
    wingrp_frame_gold(WIN_X, WIN_Y, WIN_XL, WIN_YL);
    wingrp_frame_gold(SD_X, SD_Y, SD_XL, side_h());
    wingrp_kazari(12, WIN_X, WIN_Y, WIN_XL, WIN_YL, 15);        /* BASE_LDSV_FLM: KAZA_PT_NUM 12 */
    wingrp_kazari(12, SD_X, SD_Y, SD_XL, side_h(), 15);
    table_lines();
    side_lines_draw();
    g_cur = 1; g_last_slot = 1;
    g_open = 1;
}

void dsksel_close(void)
{
    if (!g_open) return;
    cursor_restore();
    g_cur_back = OFF;
    if (g_back_win.pix) gfx_put(&g_back_win, WIN_X * 8, WIN_Y, 0);
    if (g_back_side.pix) gfx_put(&g_back_side, SD_X * 8, SD_Y, 0);
    pat_free(&g_back_win); pat_free(&g_back_side);
    g_open = 0;
}

static void copy_cut(char *dst, size_t cap, const char *src, size_t cut)
{
    size_t n = src ? strlen(src) : 0;
    if (n > cut) n = cut;
    if (n > cap) n = cap;
    memcpy(dst, src ? src : "", n);
    dst[n] = 0;
}

void dsksel_set(int num, int year, int month, int week, int day, const char *name)
{
    int i = num - 1;
    if (i < 0 || i >= SLOTS) { plog("dsksel_set: slot %d out of range", num); return; }
    g_year[i] = year; g_month[i] = month; g_week[i] = week; g_day[i] = day;
    copy_cut(g_name[i], NAME_LEN, name, CUT_NAME_LEN);                 /* EDIT_GIRL_NAME ends the buffer at CUT_NAME_LEN */
}

void dsksel_show(int num)
{
    int i = num - 1, x, y;
    char buf[32];
    if (i < 0 || i >= SLOTS) return;
    dsksel_row_xy(num, &x, &y);
    snprintf(buf, sizeof(buf), "%3d", num);                            /* DSP_BANGO: DECSTR, STRZTS, 3 characters */
    put_text(x + NUMB_X * 8, y, buf);
    txbox(x / 8 + DATE_X, y, 15);                                      /* CLR_1LINE */
    txbox(x / 8 + NAME_X, y, 20);
    if (g_year[i] == 0) return;
    dsksel_date_text(buf, sizeof(buf), g_year[i], g_month[i], g_week[i], g_day[i]);
    put_text(x + DATE_X * 8, y, buf);
    put_text(x + NAME_X * 8, y, g_name[i]);
}

void dsksel_header(const char *no, const char *date, const char *name)
{
    int x, y;
    copy_cut(g_hed_bang, HED_BANG_LEN, no, HED_BANG_LEN);
    copy_cut(g_hed_date, HED_DATE_LEN, date, HED_DATE_LEN);
    copy_cut(g_hed_name, HED_NAME_LEN, name, HED_NAME_LEN);
    dsksel_row_xy(0, &x, &y);
    put_text(x + NUMB_X * 8, y, g_hed_bang);
    put_text(x + DATE_X * 8, y, g_hed_date);
    put_text(x + NAME_X * 8, y, g_hed_name);
}

void dsksel_print(int num, const char *msg)
{
    int x, y;
    char buf[MESSAGE_LEN + 2];
    copy_cut(buf, MESSAGE_LEN, msg, MESSAGE_LEN);
    dsksel_row_xy(num, &x, &y);
    if (num <= SLOTS) x += DATE_X * 8;                                 /* WID_MESS_X = WID_DATE_X on a list row */
    put_text(x, y, buf);
}

int dsksel_select(void)
{
    int result = -2, snapped = -1;
    if (g_cur < 1) g_cur = 1;
    if (g_cur > SLOTS + g_side) g_cur = SLOTS + g_side;
    cursor_put(g_cur);
    pointer_show(1);                                               /* MSCSRT: the data select window runs with the mouse cursor */
    (void)pointer_moved(NULL, NULL);
    while (result == -2) {
        u32 e;
        int n, hx, hy;
        if (g_cur != snapped) {                                    /* the cursor follows the pad's choice */
            int cx, cy, dx, yl, bx, bwc, bh;
            snapped = g_cur;
            cursor_geom(g_cur, &cx, &cy, &dx, &yl, &bx, &bwc, &bh);
            pointer_set(cx + 24, cy + 6);
        }
        plat_frame();
        e = plat_pressed();
        n = dsksel_move(g_cur, (int)e, g_side, g_last_slot);
        if (pointer_moved(&hx, &hy)) {                             /* the row under the pointer takes the cursor */
            int k, cx, cy, dx, yl, bx, bwc, bh;
            for (k = 1; k <= SLOTS + g_side; k++) {
                cursor_geom(k, &cx, &cy, &dx, &yl, &bx, &bwc, &bh);
                if (hx >= cx && hx <= cx + dx && hy >= cy && hy <= cy + yl + 4) { n = k; snapped = k; break; }
            }
        }
        if (n != g_cur) {
            g_cur = n;
            if (g_cur <= SLOTS) g_last_slot = g_cur;
            cursor_put(g_cur);
        }
        if (e & PM2_BTN_CIRCLE) result = g_cur;                        /* the cursor stays on the chosen item */
        else if (e & PM2_BTN_CROSS) { cursor_put(OFF); result = -1; } /* right button: DAT_FILE_NUM = -1, cursor erased */
    }
    pointer_show(0);                                               /* MSCSTP */
    return result;
}
