/* namein.c - NAMEIN.COM, the new-game input child (family name, daughter's name, birthdays, father's age, blood type).
 *
 * Flow = MAINLP.ASM of KOSO9 (the English NAMEIN.COM has the same main loop; checked against its machine code):
 *   0 family name -> 1 daughter's first name -> 2 daughter's birthday -> 3 father's age -> 4 father's birthday -> 5 blood type
 * Cancel goes one step back (from step 0 it starts step 0 again); the first screen can be skipped (the game then keeps the
 * defaults PARAINIT set). The result is written like PARAWRITE / MAIN_F_NAMEIN_SET (KOSO/CHILD.ASM): P_BORTHYEAR/MONTH/DAY
 * and P_NENREI of the girl (index 0, age 10) and the father (index 1), P_BLOOD, NAME_FIRST (daughter), NAME_FAMILY.
 *
 * Sources: KOSO9/MAINLP.ASM (flow, father's birth year rule, FATHER_BORTH_D_CHK), WIDNAME.ASM (screens, buttons: 12 x 5 key grid at
 * column 17 + 4 n, row 210.. / the English build puts it at y 200, 16 x 20 pixel keys, function row at y 310), WIDBORTH.ASM (12 months
 * as a 3 x 4 grid of calendars, 25 columns / 86 lines apart, Feb 29 cannot be chosen), WIDBLOOD.ASM (0 A, 1 B, 2 O, 3 AB),
 * WIDAGE.ASM (age must be 10 or more, two digits). The English letter / symbol key tables and the 15 character limit, the
 * 17 byte name buffers and the empty-name refusal were read from the machine code of the English NAMEIN.COM.
 *
 * Deviations (pad instead of mouse and keyboard):
 *   - D-pad moves the key cursor, CIRCLE presses a key, CROSS is backspace, START is "Done", TRIANGLE cancels (right mouse button),
 *     SELECT on the first screen skips the whole input (the PLUS key in the original). Keyboard typing is not read.
 *   - age: two digits, one highlighted; LEFT/RIGHT choose the digit, UP/DOWN change it (tens 1..9, units 0..9, wrapping), so the\n *     value is always 10..99 like WIDAGE; instead of the digit pad. CIRCLE accepts.
 *   - calendar: the cursor walks day by day (LEFT/RIGHT), week by week (UP/DOWN), month by month (L/R triggers), CIRCLE accepts.
 *   - the colour overlap between the family and daughter name colours (COLOR_OL) and the fade-in are not done; the text colours are
 *     palette 15 (normal) and 14 (highlight), guessed from the source constants. The mini number font is a 3 x 5 pattern drawn doubled.
 *   - the "Kanji" tab is not done (the guardian star text is not a gap: WIDBORTH.ASM never uses DSP_SEIZA). Forbidden names (a Japanese list) are not checked.
 *   - weekdays come from cal_week_check() (VAL_WEEK) when the calendar is ready, else from a Gregorian formula.
 * 400 LINE ADAPTATION: the original screen is 480 lines (40 line wood bars FRMNAMEU / FRMNAMED above and below the 400 line picture).
 * Here the bars are not drawn, the picture is shown whole, and all positions are 400 line values measured on the English screens.
 * Text is the 8x16 English font of PM2.EXE (gfx.c); letters sit bare on the panel; the calendar ground is the FRMBORT picture colour.
 * Not verified: nothing compiled into the game or run (gcc -fsyntax-only only). Positions follow the source constants.
 */
#include "namein.h"
#include "bb.h"
#include "calendar.h"
#include "game.h"
#include "gfx.h"
#include "log.h"
#include "platform.h"
#include "pointer.h"
#include "prims.h"
#include "pt1.h"
#include "symtab.h"

enum { COL_BACK = 10, COL_TEXT = 15, COL_HI = 14, COL_DARK = 8 };
enum { NAME_MAX = 15 };                           /* the English code refuses a key at length >= 15 */

/* ---------------------------------------------------------------- input */
static u32 wait_press(void)
{
    u32 e;
    do { plat_frame(); e = plat_pressed(); } while (!e);
    return e;
}
/* Same, but also returns (with e = 0) when the pointer moved; the caller then picks the item under it (MSCSRT: every name entry
 * window of the original runs with the mouse cursor on). */
static u32 wait_press_ptr(int *mx, int *my)
{
    u32 e;
    for (;;) {
        plat_frame();
        e = plat_pressed();
        if (e) return e;
        if (pointer_moved(mx, my)) return 0;
    }
}

/* ---------------------------------------------------------------- palette (WIDNAME.ASM COLOR_OL, WIDNAME_SET FEDIN) */
static int g_pal = 14;                           /* palette record on screen: 14 father (family name, ages), 15 daughter */
static int g_fade_pending;                       /* FEDIN after the first screen is drawn */

static void ticks_wait(int n)
{
    u32 end = plat_ticks60() + (u32)n;
    while ((int)(plat_ticks60() - end) < 0) plat_frame();
}

static void pal_show(int rec)
{
    u8 p[16][3];
    if (game_palette_rec(rec, p) == 0) gfx_palette_set(p);
}

/* COLOR_OL: the screen takes the palette of the old side, holds it 60 ticks (TMVWAT 60*1), then PLTOLT runs 22 steps of one tick
 * to the new side's palette (PLTOLS 2 -> 0). 1 = father -> daughter (14 -> 15), 2 = daughter -> father (15 -> 14). */
static void color_ol(int to_rec)
{
    u8 a[16][3], b[16][3], cur[16][3];
    int i, c, k;
    if (g_pal == to_rec) return;
    if (game_palette_rec(g_pal, a) || game_palette_rec(to_rec, b)) { g_pal = to_rec; return; }
    gfx_palette_set(a);
    ticks_wait(60);
    for (i = 1; i <= 22; i++) {
        for (c = 0; c < 16; c++) for (k = 0; k < 3; k++) cur[c][k] = (u8)(a[c][k] + (b[c][k] - a[c][k]) * i / 22);
        gfx_palette_set(cur);
        ticks_wait(1);
    }
    gfx_palette_set(b);
    g_pal = to_rec;
}

/* the palette each stage of namein_run wants (MAINLP: family 14, girl name 15, girl birthday 15, age 14, father birthday 14, blood 15) */
static const int STAGE_PAL[6] = { 14, 15, 15, 14, 14, 15 };

static void fade_in_once(void)
{
    const Sym *e;
    if (!g_fade_pending) return;
    g_fade_pending = 0;
    e = symtab_find("EFC");
    if (e && e->fn) { R_AX = 0; e->fn(); }          /* FEDIN */
}

/* ---------------------------------------------------------------- frames */
static Bank g_fl, g_fr;
static void put_rec0(const Bank *b)
{
    const Pat *p = bank_rec_pat(b, 0);
    if (p && p->pix) gfx_put(p, p->xb * 8, p->y, 0);
}
static void frame_load(const char *l, const char *r)
{
    bank_clear(&g_fl); bank_clear(&g_fr);
    if (prims_load_pt1(&g_fl, l)) plog("NAMEIN: %s missing", l);
    if (prims_load_pt1(&g_fr, r)) plog("NAMEIN: %s missing", r);
}
static int g_bg = COL_BACK;                      /* colour of the panel / calendar ground, sampled from the frame pictures */
static void frame_put(void)
{
    put_rec0(&g_fl); put_rec0(&g_fr);
    g_bg = gfx_pixel(130, 190);                  /* inside the panel, clear of the corner ornaments */
}
/* The screen is 400 lines here; the original is 480 with a 40 line wood bar above and below (FRMNAMEU / FRMNAMED). Those bars
 * are not drawn: the 400 line picture is shown whole, and every y below is a 400 line coordinate (the 480 value minus 40). */
static void panel_clear(void) { gfx_box(118, 124, 517, 338, g_bg); }

static void message(const char *s, int x, int y, int line_clear)
{
    if (line_clear) gfx_box(x, y, x + 40 * 8, y + 17, g_bg);
    gfx_text(x, y, s, COL_TEXT, 0);
}
static void message_c(const char *s, int y)      /* centred on the panel (middle x = 317) */
{
    gfx_text(317 - gfx_text_w(s) / 2, y, s, COL_TEXT, 0);
}

/* ---------------------------------------------------------------- script variables */
static s16 *svar(const char *name)
{
    const Sym *s = symtab_find(name);
    return (s && s->is_data) ? &g_var[s->addr] : NULL;
}
static void sset(const char *name, int idx, int v)
{
    s16 *p = svar(name);
    if (p) p[idx] = (s16)v; else plog("NAMEIN: variable %s missing", name);
}

/* ---------------------------------------------------------------- name screen */
static const char LET[60 + 1] =   /* key n = column (n-1)/5, row (n-1)%5; the English table, read column by column */
    "AGMSY" "BHNTZ" "CIOU-" "DJPV*" "EKQW+" "FLRX." "agmsy" "bhntz" "ciou(" "djpv)" "ekqw'" "flrx`";
static const char SYM_ROWS[5][13] = { "!@#$%^&*()-_", "+=[]{};:~<>,", "...../?\\|...", "............", ".0123456789." };
static int key_char(int mode, int c, int r)
{
    if (mode == 0) return LET[c * 5 + r];
    return SYM_ROWS[r][c];
}

static const char *FUNC_NAME[4] = { "Done", "Back", "Letters", "Symbols" };
static const int   FUNC_X[4]    = { 137, 200, 264, 337 };   /* measured on the English build: bare words, no buttons */
#define KEY_X(c) (145 + 32 * (c))                         /* glyph left; the letters sit directly on the panel */
#define KEY_Y(r) (198 + (r) * 85 / 4)                      /* 21.25 line pitch */
#define FUNC_Y   309

static void key_draw(int mode, int c, int r, int sel)
{
    int x = KEY_X(c), y = KEY_Y(r), ch = key_char(mode, c, r);
    char s[2];
    gfx_box(x - 4, y - 1, x + 11, y + 17, sel ? COL_HI : g_bg);
    if (ch == '.' && mode == 1) return;                    /* unused symbol slot */
    s[0] = (char)ch; s[1] = 0;
    gfx_text(x, y, s, sel ? COL_BACK : COL_TEXT, 0);
}
static void func_draw(int i, int sel, int mode)
{
    int x = FUNC_X[i], w = gfx_text_w(FUNC_NAME[i]);
    int on = (i == 2 && mode == 0) || (i == 3 && mode == 1);
    gfx_box(x - 3, FUNC_Y - 1, x + w + 2, FUNC_Y + 17, sel ? COL_HI : g_bg);
    gfx_text(x, FUNC_Y, FUNC_NAME[i], sel ? COL_BACK : (on ? COL_HI : COL_TEXT), 0);
}
static void keys_draw(int mode, int sc, int sr)   /* sr 5 = function row, sc = function index */
{
    int c, r, i;
    for (c = 0; c < 12; c++) for (r = 0; r < 5; r++) key_draw(mode, c, r, sr < 5 && sc == c && sr == r);
    for (i = 0; i < 4; i++) func_draw(i, sr == 5 && sc == i, mode);
}
static void name_draw(const char *buf, int len)          /* the typed name, centred above the prompt */
{
    gfx_box(124, 130, 511, 148, g_bg);
    if (len > 0) gfx_text(317 - len * 4, 130, buf, COL_HI, 0);
}

/* returns 0 = ok (buf, *len set), 1 = skip, 2 = cancel */
static int name_select(const char *msg, int can_skip, char *out, int *outlen)
{
    char buf[NAME_MAX + 2];
    int len = 0, mode = 0, c = 0, r = 0, sc = -1, sr = -1;
    memset(buf, 0, sizeof(buf));
    panel_clear();
    message(msg, 162, 166, 0);
    name_draw(buf, len);
    keys_draw(mode, c, r);
    fade_in_once();
    plat_text_mode(1);
    pointer_show(1);
    (void)pointer_moved(NULL, NULL);
    for (;;) {
        u32 e;
        int nc = c, nr = r, tc, mx, my;
        if (c != sc || r != sr) {                        /* the cursor follows the pad's choice */
            sc = c; sr = r;
            if (r == 5) pointer_set(FUNC_X[c] + 4, FUNC_Y + 4); else pointer_set(KEY_X(c) + 2, KEY_Y(r) + 4);
        }
        for (;;) {                                       /* wait for a button, a typed letter or a pointer move */
            plat_frame();
            e = plat_pressed();
            tc = plat_text_char();
            if (pointer_moved(&mx, &my)) {
                int hc = -1, hr = -1, i;
                if (my >= KEY_Y(0) - 1 && my < KEY_Y(4) + 18 && mx >= KEY_X(0) - 12 && mx < KEY_X(11) + 20) {
                    hc = (mx - (KEY_X(0) - 12)) / 32; hr = (my - (KEY_Y(0) - 1)) * 4 / 85;
                    if (hc > 11) hc = 11;
                    if (hr > 4) hr = 4;
                    if (!(mx - KEY_X(hc) >= -4 && mx - KEY_X(hc) <= 11)) hc = hr = -1;
                } else if (my >= FUNC_Y - 1 && my <= FUNC_Y + 17) {
                    for (i = 0; i < 4; i++)
                        if (mx >= FUNC_X[i] - 3 && mx <= FUNC_X[i] + gfx_text_w(FUNC_NAME[i]) + 2) { hc = i; hr = 5; }
                }
                if (hr >= 0 && (hc != c || hr != r)) { c = hc; r = hr; sc = c; sr = r; keys_draw(mode, c, r); }
            }
            if (e || tc) break;
        }
        nc = c; nr = r;
        if (tc >= 0x21 && tc < 0x7F && len < NAME_MAX) { buf[len++] = (char)tc; buf[len] = 0; name_draw(buf, len); }
        if (e & PM2_BTN_UP)    { if (r > 0) nr = r - 1; }
        if (e & PM2_BTN_DOWN)  { if (r < 5) nr = r + 1; }
        if (e & PM2_BTN_LEFT)  { if (r == 5) nc = (c + 3) % 4; else nc = (c + 11) % 12; }
        if (e & PM2_BTN_RIGHT) { if (r == 5) nc = (c + 1) % 4; else nc = (c + 1) % 12; }
        if (nr != r || nc != c) {
            if (nr == 5 && r < 5) nc = nc / 3;           /* grid column -> function button */
            else if (nr < 5 && r == 5) nc = nc * 3 + 1;  /* function button -> grid column */
            c = nc; r = nr;
            keys_draw(mode, c, r);
        }
        if (e & PM2_BTN_CROSS) { if (len > 0) { len--; buf[len] = 0; name_draw(buf, len); } }
        if (e & PM2_BTN_TRIANGLE) { plat_text_mode(0); pointer_show(0); return 2; }
        if ((e & PM2_BTN_SELECT) && can_skip) { plat_text_mode(0); pointer_show(0); return 1; }
        if ((e & PM2_BTN_START) || ((e & PM2_BTN_CIRCLE) && r == 5 && c == 0)) {
            if (len == 0) continue;                      /* WID_CHECK: an empty name is refused */
            memcpy(out, buf, (size_t)len + 1); *outlen = len;
            plat_text_mode(0); pointer_show(0);
            return 0;
        }
        if (e & PM2_BTN_CIRCLE) {
            if (r == 5) {
                if (c == 1) { if (len > 0) { len--; buf[len] = 0; name_draw(buf, len); } }
                else if (c == 2 && mode != 0) { mode = 0; keys_draw(mode, c, r); }
                else if (c == 3 && mode != 1) { mode = 1; keys_draw(mode, c, r); }
            } else {
                int ch = key_char(mode, c, r);
                if (!(mode == 1 && ch == '.') && len < NAME_MAX) { buf[len++] = (char)ch; buf[len] = 0; name_draw(buf, len); }
            }
        }
    }
}

/* ---------------------------------------------------------------- calendars */
/* Numbers are printed with the 8x16 text font like the original's day numbers (a 13 line pitch makes the rows overlap in
 * the blank lines of the glyphs, as on the original screen). */
static void number(int x, int y, int v, int ndig, int col, int blank_zero)
{
    char s[8];
    int i, d;
    for (i = ndig - 1; i >= 0; i--) {
        d = v % 10; v /= 10;
        if (blank_zero && d == 0 && v == 0 && i < ndig - 1) continue;
        s[0] = (char)('0' + d); s[1] = 0;
        gfx_text(x + i * 8, y, s, col, 0);
    }
}

static int month_days(int y, int m)
{
    static const u8 md[12] = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };
    int leap = (y % 4 == 0) && (y % 100 != 0 || y % 400 == 0);
    return md[m - 1] + (m == 2 && leap);
}
static int first_week(int y, int m)        /* weekday of the 1st, 0 = Sunday */
{
    if (cal_ready()) {
        s16 *vy = svar("VAL_YEAR"), *vm = svar("VAL_MONTH"), *vd = svar("VAL_DAY"), *vw = svar("VAL_WEEK");
        if (vy && vm && vd && vw) {
            *vy = (s16)y; *vm = (s16)m; *vd = 1;
            cal_week_check();
            return ((*vw % 7) + 7) % 7;
        }
    }
    {   /* Sakamoto */
        static const int t[12] = { 0, 3, 2, 5, 0, 3, 5, 1, 4, 6, 2, 4 };
        int yy = m < 3 ? y - 1 : y;
        return (yy + yy / 4 - yy / 100 + yy / 400 + t[m - 1] + 1) % 7;
    }
}

typedef struct { int year, month, days, week; } Mon;
static Mon g_mon[12];
static Bank g_week;

/* Layout measured on the English screen, 400 line coordinates: 3 x 4 months, 190 px / 85 lines apart. Year at the top left of a
 * block, the month number below it, the weekday header picture (FRMBWEEK) right of them, then up to 6 week rows 13 lines apart.
 * Day cells are 24 px wide, numbers right aligned in them. */
static void mon_origin(int i, int *x, int *y) { *x = 50 + 190 * (i % 3); *y = 36 + 85 * (i / 3); }
static void day_cell(int i, int d, int *x, int *y)
{
    int ox, oy, pos = g_mon[i].week + d - 1;
    mon_origin(i, &ox, &oy);
    *x = ox + 24 * (pos % 7) - 1; *y = oy + 8 + 13 * (pos / 7);
}
static void day_draw(int i, int d, int sel)
{
    int x, y, pos = g_mon[i].week + d - 1, col = (pos % 7 == 0) ? 13 : COL_TEXT;
    day_cell(i, d, &x, &y);
    gfx_box(x + 2, y + 1, x + 23, y + 14, sel ? COL_HI : g_bg);
    number(x + (d < 10 ? 10 : 2), y - 2, d, d < 10 ? 1 : 2, sel ? COL_BACK : col, 0);
}
static void cal_draw_all(int sy, int sm)
{
    int i, d;
    const Pat *wp = bank_rec_pat(&g_week, 0);
    for (i = 0; i < 12; i++) {
        int ox, oy, y = sy, m = sm + i;
        while (m > 12) { m -= 12; y++; }
        g_mon[i].year = y; g_mon[i].month = m; g_mon[i].days = month_days(y, m); g_mon[i].week = first_week(y, m);
        mon_origin(i, &ox, &oy);
        if (wp && wp->pix) gfx_put(wp, ox - 2, oy - 5, 0);
        number(ox - 33, oy, y, 4, COL_TEXT, 0);
        number(ox - 17, oy + 13, m, 2, COL_TEXT, 1);
        for (d = 1; d <= g_mon[i].days; d++) day_draw(i, d, 0);
    }
}

/* 0 = ok (year, month, day), 2 = cancel. who 1 = father, 2 = daughter */
static int date_select(int who, int sy, int sm, int *oy, int *om, int *od)
{
    int mi = 0, d = 1, smi = -1, sd = -1;
    char hdr[24];
    frame_load("FRMBORTL", "FRMBORTR");
    bank_clear(&g_week);
    prims_load_pt1(&g_week, "FRMBWEEK");
    frame_put();
    g_bg = gfx_pixel(100, 200);                  /* the calendar ground comes from the FRMBORT pictures */
    cal_draw_all(sy, sm);
    message(who == 2 ? "Please select your daughter's birthday." : "Please select your birthday.", 208, 8, 0);
    day_draw(mi, d, 1);
    pointer_show(1);
    (void)pointer_moved(NULL, NULL);
    for (;;) {
        u32 e;
        int ni = mi, nd = d, step = 0, hx, hy;
        if (mi != smi || d != sd) { int cx, cy; smi = mi; sd = d; day_cell(mi, d, &cx, &cy); pointer_set(cx + 12, cy + 4); }
        gfx_box(24, 8, 112, 20, 0);            /* current date in black boxes at the top left: year, month, day */
        snprintf(hdr, sizeof(hdr), "%d", g_mon[mi].year);
        gfx_text(26, 4, hdr, COL_TEXT, 0);
        gfx_box(116, 8, 136, 20, 0);
        snprintf(hdr, sizeof(hdr), "%d", g_mon[mi].month);
        gfx_text(118, 4, hdr, COL_TEXT, 0);
        gfx_box(144, 8, 164, 20, 0);
        snprintf(hdr, sizeof(hdr), "%d", d);
        gfx_text(146, 4, hdr, COL_TEXT, 0);
        e = wait_press_ptr(&hx, &hy);
        if (!e) {                                /* pointer moved: the day cell under it becomes the selection */
            int i, dd, cx, cy;
            for (i = 0; i < 12; i++)
                for (dd = 1; dd <= g_mon[i].days; dd++) {
                    day_cell(i, dd, &cx, &cy);
                    if (hx >= cx + 2 && hx <= cx + 23 && hy >= cy + 1 && hy <= cy + 14) { ni = i; nd = dd; }
                }
            if (ni != mi || nd != d) { day_draw(mi, d, 0); mi = ni; d = nd; smi = mi; sd = d; day_draw(mi, d, 1); }
            continue;
        }
        if (e & (PM2_BTN_TRIANGLE | PM2_BTN_CROSS)) { pointer_show(0); return 2; }
        if (e & PM2_BTN_LEFT) step = -1;
        if (e & PM2_BTN_RIGHT) step = 1;
        if (e & PM2_BTN_UP) step = -7;
        if (e & PM2_BTN_DOWN) step = 7;
        if (e & PM2_BTN_LTRIGGER) { if (ni > 0) { ni--; nd = nd < g_mon[ni].days ? nd : g_mon[ni].days; } }
        if (e & PM2_BTN_RTRIGGER) { if (ni < 11) { ni++; nd = nd < g_mon[ni].days ? nd : g_mon[ni].days; } }
        if (step) {
            nd += step;
            if (nd < 1) { if (ni > 0) { ni--; nd += g_mon[ni].days; } else nd = d; }
            else if (nd > g_mon[ni].days) { if (ni < 11) { nd -= g_mon[ni].days; ni++; } else nd = d; }
            if (nd < 1) nd = 1;
        }
        if (ni != mi || nd != d) {
            day_draw(mi, d, 0);
            mi = ni; d = nd;
            day_draw(mi, d, 1);
        }
        if ((e & (PM2_BTN_CIRCLE | PM2_BTN_START)) && !(g_mon[mi].month == 2 && d == 29)) {
            *oy = g_mon[mi].year; *om = g_mon[mi].month; *od = d;
            pointer_show(0);
            return 0;
        }
    }
}

/* ---------------------------------------------------------------- age and blood type */
static int age_select(int *age)
{
    int d[2], sel = 0, i, a = *age, ssel = -1;
    char s[2];
    if (a < 10) a = 10;
    if (a > 99) a = 99;
    d[0] = a / 10; d[1] = a % 10;
    frame_load("FRMNAMEL", "FRMNAMER");
    frame_put();
    panel_clear();
    message_c("Please enter your age.", 166);
    pointer_show(1);
    (void)pointer_moved(NULL, NULL);
    for (;;) {
        u32 e;
        int hx, hy;
        if (sel != ssel) { ssel = sel; pointer_set(291 + sel * 29 + 6, 232); }
        gfx_box(280, 222, 360, 256, g_bg);
        for (i = 0; i < 2; i++) {                 /* the highlighted digit is the one UP / DOWN change */
            int x = 291 + i * 29;
            gfx_box(x, 226, x + 23, 252, i == sel ? COL_HI : g_bg);
            s[0] = (char)('0' + d[i]); s[1] = 0;
            gfx_text(x + 8, 231, s, i == sel ? COL_BACK : COL_TEXT, 0);
        }
        e = wait_press_ptr(&hx, &hy);
        if (!e) {                                /* pointer over a digit box selects it */
            for (i = 0; i < 2; i++)
                if (hx >= 291 + i * 29 && hx <= 291 + i * 29 + 23 && hy >= 226 && hy <= 252) { sel = i; ssel = i; }
            continue;
        }
        if (e & (PM2_BTN_TRIANGLE | PM2_BTN_CROSS)) { pointer_show(0); return 2; }
        if (e & PM2_BTN_LEFT) sel = 0;
        if (e & PM2_BTN_RIGHT) sel = 1;
        if (e & PM2_BTN_UP)   { d[sel]++; if (d[sel] > 9) d[sel] = sel == 0 ? 1 : 0; }   /* tens 1..9, units 0..9, both wrap */
        if (e & PM2_BTN_DOWN) { d[sel]--; if (d[sel] < (sel == 0 ? 1 : 0)) d[sel] = 9; }
        if (e & (PM2_BTN_CIRCLE | PM2_BTN_START)) { *age = d[0] * 10 + d[1]; pointer_show(0); return 0; }   /* always 10..99, as WIDAGE */
    }
}

static int blood_select(int *blood)
{
    static const char *N[4] = { "A", "B", "O", "AB" };
    static const int X[4] = { 208, 272, 344, 416 };      /* BLOOD_*_XX columns 26, 34, 43, 50 */
    int sel = 0, i, ssel = -1;
    frame_load("FRMNAMEL", "FRMNAMER");
    frame_put();
    panel_clear();
    message_c("Choose your daughter's blood type.", 166);
    pointer_show(1);
    (void)pointer_moved(NULL, NULL);
    for (;;) {
        u32 e;
        int hx, hy;
        if (sel != ssel) { ssel = sel; pointer_set(X[sel] + 6, 234); }
        for (i = 0; i < 4; i++) {
            gfx_box(X[i] - 8, 228, X[i] + 40, 250, i == sel ? COL_HI : g_bg);
            gfx_text(X[i] + (i == 3 ? 0 : 8), 231, N[i], i == sel ? COL_BACK : COL_TEXT, 0);
        }
        e = wait_press_ptr(&hx, &hy);
        if (!e) {                                /* pointer over a blood type box selects it */
            for (i = 0; i < 4; i++)
                if (hx >= X[i] - 8 && hx <= X[i] + 40 && hy >= 228 && hy <= 250) { sel = i; ssel = i; }
            continue;
        }
        if (e & (PM2_BTN_TRIANGLE | PM2_BTN_CROSS)) { pointer_show(0); return 2; }
        if (e & PM2_BTN_LEFT) sel = (sel + 3) % 4;
        if (e & PM2_BTN_RIGHT) sel = (sel + 1) % 4;
        if (e & (PM2_BTN_CIRCLE | PM2_BTN_START)) { *blood = sel; pointer_show(0); return 0; }
    }
}

/* ---------------------------------------------------------------- the flow (MAINLP) */
void namein_run(void)
{
    char fam[NAME_MAX + 2] = "", girl[NAME_MAX + 2] = "";
    int famlen = 0, girllen = 0;
    int gy = 1200, gm = 1, gd = 1, fy = 1170, fm = 1, fd = 1, fage = 30, blood = 0;
    int stage = 0, r;
    const Sym *pal = symtab_find("PALET_SET");

    prims_flush_text();
    gfx_clear(0);
    (void)pal;
    {   /* BLACK, draw, PT_PALET_SETONLY 14 (no NORMIN), FEDIN once the first screen is drawn */
        const Sym *e = symtab_find("EFC");
        if (e && e->fn) { R_AX = 7; e->fn(); }
    }
    g_pal = 14; pal_show(14); g_fade_pending = 1;
    prims_show_screen();

    for (;;) {
        if (stage >= 0 && stage < 6 && STAGE_PAL[stage] != g_pal) color_ol(STAGE_PAL[stage]);
        switch (stage) {
        case 0:
            frame_load("FRMNAMEL", "FRMNAMER"); frame_put();
            r = name_select(" Enter your family name (16 letters).", 1, fam, &famlen);
            if (r == 1) { plog("NAMEIN: skipped"); return; }
            if (r == 0) stage = 1;
            break;
        case 1:
            frame_load("FRMNAMEL", "FRMNAMER"); frame_put();
            r = name_select(" Enter your daughter's first name.", 0, girl, &girllen);
            stage = r == 0 ? 2 : 0;
            break;
        case 2:
            r = date_select(2, 1200, 1, &gy, &gm, &gd);
            stage = r == 0 ? 3 : 1;
            break;
        case 3:
            r = age_select(&fage);
            stage = r == 0 ? 4 : 2;
            break;
        case 4: {
            int sy = gy - fage + 10 - 1;                 /* MAINLP: girl birth year - father age + girl age - 1 */
            r = date_select(1, sy, gm, &fy, &fm, &fd);
            if (r == 0) {
                if (fm == gm && fd < gd) fy++;           /* FATHER_BORTH_D_CHK */
                stage = 5;
            } else stage = 3;
            break;
        }
        case 5:
            r = blood_select(&blood);
            if (r == 0) stage = 6; else stage = 4;
            break;
        default: goto done;
        }
    }
done:
    /* MAIN_F_NAMEIN_SET */
    sset("P_BORTHYEAR", 0, gy); sset("P_BORTHMONTH", 0, gm); sset("P_BORTHDAY", 0, gd); sset("P_NENREI", 0, 10);
    sset("P_BORTHYEAR", 1, fy); sset("P_BORTHMONTH", 1, fm); sset("P_BORTHDAY", 1, fd); sset("P_NENREI", 1, fage);
    sset("P_BLOOD", 0, blood);
    {
        const Sym *a = symtab_find("NAME_FIRST"), *b = symtab_find("NAME_FAMILY");
        if (a && a->is_data) game_set_strvar(a->addr, girl); else plog("NAMEIN: NAME_FIRST missing");
        if (b && b->is_data) game_set_strvar(b->addr, fam); else plog("NAMEIN: NAME_FAMILY missing");
    }
    gfx_clear(0);
    plog("NAMEIN: %s %s, girl %d/%d/%d, father %d/%d/%d age %d, blood %d", girl, fam, gy, gm, gd, fy, fm, fd, fage, blood);
}
