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
 *   - age: UP/DOWN +-1, LEFT/RIGHT +-10, instead of the digit pad (the same 10..99 range), CIRCLE accepts.
 *   - calendar: the cursor walks day by day (LEFT/RIGHT), week by week (UP/DOWN), month by month (L/R triggers), CIRCLE accepts.
 *   - the colour overlap between the family and daughter name colours (COLOR_OL) and the fade-in are not done; the text colours are
 *     palette 15 (normal) and 14 (highlight), guessed from the source constants. The mini number font is a 3 x 5 pattern drawn doubled.
 *   - the guardian star text of the English build and the "Kanji" tab are not done. Forbidden names (a Japanese list) are not checked.
 *   - weekdays come from cal_week_check() (VAL_WEEK) when the calendar is ready, else from a Gregorian formula.
 * Not verified: nothing compiled into the game or run (gcc -fsyntax-only only). Positions follow the source constants.
 */
#include "namein.h"
#include "bb.h"
#include "calendar.h"
#include "game.h"
#include "gfx.h"
#include "log.h"
#include "platform.h"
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
static void frame_put(void) { put_rec0(&g_fl); put_rec0(&g_fr); }
static void panel_clear(void) { gfx_box(120, 152, 511, 328, COL_BACK); }   /* ALL_MES_CLEAR: columns 15..63, lines 152..328 */

static void message(const char *s, int x, int y, int line_clear)
{
    if (line_clear) gfx_box(x, y, x + 40 * 8, y + 17, COL_BACK);
    gfx_text(x, y, s, COL_TEXT, 0);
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
static const int   FUNC_X[4]    = { 136, 200, 264, 336 };

static void key_draw(int mode, int c, int r, int sel)
{
    int x = 136 + 32 * c, y = 200 + 20 * r, ch = key_char(mode, c, r);
    char s[3];
    if (ch == '.' && mode == 1) { gfx_box(x, y, x + 15, y + 19, COL_BACK); return; }
    gfx_box(x, y, x + 15, y + 19, COL_TEXT);
    gfx_box(x + 1, y + 1, x + 14, y + 18, sel ? COL_HI : COL_DARK);
    s[0] = (char)ch; s[1] = 0;
    gfx_text(x + 4, y + 2, s, sel ? COL_BACK : COL_TEXT, 0);
}
static void func_draw(int i, int sel, int mode)
{
    int x = FUNC_X[i], y = 310, w = gfx_text_w(FUNC_NAME[i]);
    int on = sel || (i == 2 && mode == 0) || (i == 3 && mode == 1);
    gfx_box(x, y, x + 47, y + 19, COL_TEXT);
    gfx_box(x + 1, y + 1, x + 46, y + 18, sel ? COL_HI : (on ? 3 : COL_DARK));
    gfx_text(x + (48 - w) / 2, y + 2, FUNC_NAME[i], sel ? COL_BACK : COL_TEXT, 0);
}
static void keys_draw(int mode, int sc, int sr)   /* sr 5 = function row, sc = function index */
{
    int c, r, i;
    for (c = 0; c < 12; c++) for (r = 0; r < 5; r++) key_draw(mode, c, r, sr < 5 && sc == c && sr == r);
    for (i = 0; i < 4; i++) func_draw(i, sr == 5 && sc == i, mode);
}
static void name_draw(const char *buf, int len)
{
    int i;
    char s[2] = { 0, 0 };
    gfx_box(144, 136, 487, 162, COL_BACK);
    for (i = 0; i < NAME_MAX; i++) {
        gfx_hline(200 + 16 * i, 200 + 16 * i + 11, 160, COL_DARK);
        if (i < len) { s[0] = buf[i]; gfx_text(200 + 16 * i + 2, 140, s, COL_HI, 0); }
    }
    if (len < NAME_MAX) gfx_hline(200 + 16 * len, 200 + 16 * len + 11, 160, COL_TEXT);
}

/* returns 0 = ok (buf, *len set), 1 = skip, 2 = cancel */
static int name_select(const char *msg, int can_skip, char *out, int *outlen)
{
    char buf[NAME_MAX + 2];
    int len = 0, mode = 0, c = 0, r = 0;
    memset(buf, 0, sizeof(buf));
    panel_clear();
    message(msg, 160, 168, 0);
    name_draw(buf, len);
    keys_draw(mode, c, r);
    for (;;) {
        u32 e = wait_press();
        int nc = c, nr = r;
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
        if (e & PM2_BTN_TRIANGLE) return 2;
        if ((e & PM2_BTN_SELECT) && can_skip) return 1;
        if ((e & PM2_BTN_START) || ((e & PM2_BTN_CIRCLE) && r == 5 && c == 0)) {
            if (len == 0) continue;                      /* WID_CHECK: an empty name is refused */
            memcpy(out, buf, (size_t)len + 1); *outlen = len;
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
static const u8 DIGIT[10][5] = {
    { 7, 5, 5, 5, 7 }, { 2, 6, 2, 2, 7 }, { 7, 1, 7, 4, 7 }, { 7, 1, 7, 1, 7 }, { 5, 5, 7, 1, 1 },
    { 7, 4, 7, 1, 7 }, { 7, 4, 7, 5, 7 }, { 7, 1, 2, 2, 2 }, { 7, 5, 7, 5, 7 }, { 7, 5, 7, 1, 7 } };
static void digit(int x, int y, int d, int col)
{
    int r, b;
    for (r = 0; r < 5; r++) for (b = 0; b < 3; b++)
        if (DIGIT[d][r] & (4 >> b)) gfx_box(x + b * 2, y + r * 2, x + b * 2 + 1, y + r * 2 + 1, col);
}
static void number(int x, int y, int v, int ndig, int col, int blank_zero)
{
    int i, d;
    for (i = ndig - 1; i >= 0; i--) {
        d = v % 10; v /= 10;
        if (blank_zero && d == 0 && v == 0 && i < ndig - 1) continue;
        digit(x + i * 8, y, d, col);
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

static void mon_origin(int i, int *x, int *y) { *x = (6 + 25 * (i % 3)) * 8; *y = 42 + 86 * (i / 3); }
static void day_cell(int i, int d, int *x, int *y)
{
    int ox, oy, pos = g_mon[i].week + d - 1;
    mon_origin(i, &ox, &oy);
    *x = ox + 24 * (pos % 7); *y = oy + 13 * (pos / 7);
}
static void day_draw(int i, int d, int sel)
{
    int x, y, pos = g_mon[i].week + d - 1, col = (pos % 7 == 0) ? 13 : COL_TEXT;
    day_cell(i, d, &x, &y);
    gfx_box(x, y, x + 23, y + 12, sel ? COL_HI : COL_BACK);
    number(x + 5, y + 1, d, 2, sel ? COL_BACK : col, 1);
}
static void cal_draw_all(int sy, int sm)
{
    int i, d;
    const Pat *wp;
    gfx_box(16, 4, 623, 383, COL_BACK);
    wp = bank_rec_pat(&g_week, 0);
    for (i = 0; i < 12; i++) {
        int ox, oy, y = sy, m = sm + i;
        while (m > 12) { m -= 12; y++; }
        g_mon[i].year = y; g_mon[i].month = m; g_mon[i].days = month_days(y, m); g_mon[i].week = first_week(y, m);
        mon_origin(i, &ox, &oy);
        if (wp && wp->pix) gfx_put(wp, ox, oy - 7, 0);
        number(ox, oy - 19, y, 4, COL_TEXT, 0);
        number(ox + 60, oy - 19, m, 2, COL_TEXT, 1);
        for (d = 1; d <= g_mon[i].days; d++) day_draw(i, d, 0);
    }
}

/* 0 = ok (year, month, day), 2 = cancel. who 1 = father, 2 = daughter */
static int date_select(int who, int sy, int sm, int *oy, int *om, int *od)
{
    int mi = 0, d = 1;
    char hdr[24];
    frame_load("FRMBORTL", "FRMBORTR");
    bank_clear(&g_week);
    prims_load_pt1(&g_week, "FRMBWEEK");
    frame_put();
    cal_draw_all(sy, sm);
    message(who == 2 ? "Please select your daughter's birthday." : "Please select your birthday.", 208, 6, 0);
    day_draw(mi, d, 1);
    for (;;) {
        u32 e = wait_press();
        int ni = mi, nd = d, step = 0;
        if (e & PM2_BTN_TRIANGLE) return 2;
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
        gfx_box(24, 6, 120, 21, COL_BACK);
        snprintf(hdr, sizeof(hdr), "%d/%02d/%02d", g_mon[mi].year, g_mon[mi].month, d);
        gfx_text(24, 6, hdr, COL_HI, 0);
        if ((e & (PM2_BTN_CIRCLE | PM2_BTN_START)) && !(g_mon[mi].month == 2 && d == 29)) {
            *oy = g_mon[mi].year; *om = g_mon[mi].month; *od = d;
            return 0;
        }
    }
}

/* ---------------------------------------------------------------- age and blood type */
static int age_select(int *age)
{
    int a = 30;
    char s[24];
    frame_load("FRMNAMEL", "FRMNAMER");
    frame_put();
    panel_clear();
    message("Please enter your age.", 160, 168, 0);
    for (;;) {
        u32 e;
        gfx_box(300, 230, 400, 262, COL_BACK);
        snprintf(s, sizeof(s), "< %2d >", a);
        gfx_text(320, 240, s, COL_HI, 0);
        e = wait_press();
        if (e & PM2_BTN_TRIANGLE) return 2;
        if ((e & PM2_BTN_UP) && a < 99) a++;
        if ((e & PM2_BTN_DOWN) && a > 10) a--;
        if (e & PM2_BTN_RIGHT) a = a + 10 > 99 ? 99 : a + 10;
        if (e & PM2_BTN_LEFT) a = a - 10 < 10 ? 10 : a - 10;
        if (e & (PM2_BTN_CIRCLE | PM2_BTN_START)) { *age = a; return 0; }
    }
}

static int blood_select(int *blood)
{
    static const char *N[4] = { "A", "B", "O", "AB" };
    static const int X[4] = { 208, 272, 344, 416 };      /* BLOOD_*_XX columns 26, 34, 43, 50 */
    int sel = 0, i;
    frame_load("FRMNAMEL", "FRMNAMER");
    frame_put();
    panel_clear();
    message("Choose your daughter's blood type.", 160, 168, 0);
    for (;;) {
        u32 e;
        for (i = 0; i < 4; i++) {
            gfx_box(X[i] - 8, 232, X[i] + 40, 262, i == sel ? COL_HI : COL_BACK);
            gfx_text(X[i] + (i == 3 ? 0 : 8), 238, N[i], i == sel ? COL_BACK : COL_TEXT, 0);
        }
        e = wait_press();
        if (e & PM2_BTN_TRIANGLE) return 2;
        if (e & PM2_BTN_LEFT) sel = (sel + 3) % 4;
        if (e & PM2_BTN_RIGHT) sel = (sel + 1) % 4;
        if (e & (PM2_BTN_CIRCLE | PM2_BTN_START)) { *blood = sel; return 0; }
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
    if (pal && pal->fn) { R_AX = 14; pal->fn(); }      /* PT_PALET_SETONLY 14: the name entry palette */
    prims_show_screen();

    for (;;) {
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
