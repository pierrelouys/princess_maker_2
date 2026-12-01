/* wingrp.c - parameter graph windows. See wingrp.h.
 *
 * Script side: the script fills IGRP_TBL1[] (names, string handles), IGRP_TBL2[] (types), IGRP_TBL3[] (values, or string
 * handles for PROFILE), IGRP_CNT, IGRP_X (in 8 pixel columns), IGRP_Y (pixels), then calls one opener with a window type
 * (1..5, colour set of the name column) and a handle (1..5). GRPUPD(handle, row, value) later changes one row.
 *
 * Geometry (WIDFREAM.ASM, X counts 8 pixel columns, Y counts pixels):
 *   graph window  24 columns wide, 16 * rows + 16 high; row n at y + 8 + 16 * n, first column x + 1
 *                 name box 9 columns, value box (3 digits), bar area 88 pixels (value / 10, rounded up), 10 ticks
 *   gold window   20 columns, 19 * rows + 16; rows at y + 9 + 19 * n, first column x + 2, name 8 + value 7 columns
 *   profile       26 columns, 18 * rows + 18; rows at y + 10 + 18 * n; name at column 1, text at column 9
 *   proportion    graph window with a 64 pixel bar (value / 400) and a "148.00" value
 *   status        20 columns, 18 * 7 + 20 high, seven fixed rows (two %, one points, four flag colours)
 * The bar is the picture of EFECT3.ASM EF_BAR_LINE: an 11 line high gradient bar, a 33 pixel end piece, an empty track
 * and a cap column.
 *
 * Original behaviour kept on purpose:
 *  - The update table of handle h starts at word 8 * h of one flat table of 40 words (handles are 1 based, so the first 8
 *    words are never used). A window of 10 rows with handle 1 therefore writes into the first two words of handle 2's table.
 *    WORD_FILL in HANDLE_ASSIGN always clears 0 words (its count is read from the never written word 0), so opening a
 *    window does not clear its table; it is overwritten row by row.
 *  - The row number of GRPUPD is not checked against the row count of the window.
 *  - HANDLE_LOAD writes the stored position and row count back into IGRP_X, IGRP_Y, IGRP_CNT.
 *  - Text is printed with OR (VTXPOR): glyph pixels become (background OR colour).
 * Deviations: handle 5 uses words 40..47 of a table that is long enough (the original runs into the next variables);
 * GRPUPD on a handle that was never opened is ignored; window type is clamped to 1..5; STATUS takes (type, handle) from AX,
 * BX as BBCTOOL3.ASM documents (the code leaves DX, CX undefined).
 * Corner ornaments: wingrp_kazari() (WID_KAZARI). Not done: the icon window WIDGR_ARMS (called by PRICON), face frame art (SSFACE) is only
 * tried, the mini font of the values (the 8x16 stand-in font is used), the pattern
 * bank side effects of GR_OPEN (C1PATBNK / C1PATCLR), IGRP_TBL5 (not used by WIDGRAP.ASM; the English scripts fill it).
 */
#include "wingrp.h"
#include "bb.h"
#include "fs.h"
#include "gaiji.h"
#include "game.h"
#include "helpers.h"
#include "gfx.h"
#include "loadscr.h"
#include "log.h"
#include "pt1.h"
#include "symtab.h"

enum { HANDLE_DIM = 5, UPDATE_DIM = 8, ROWS_MAX = 10, BACK_MAX = 32, UPD_WORDS = (HANDLE_DIM + 1) * UPDATE_DIM };

/* WIDFREAM.ASM colours: frame lines (highlight, light grey, dark grey, black) */
static const u8 GAWA_NORMAL[4] = { 15, 8, 7, 0 };       /* W_COL1..4 */
static const u8 GAWA_GOLD[4]   = { 14, 3, 4, 0 };       /* W3_COL1..4 */
static const u8 COL_G1[5] = { 5, 4, 3, 9, 6 };          /* W_COL_G1: name column, checker colour 1 per window type */
static const u8 COL_G2[5] = { 6, 5, 5, 7, 10 };         /* W_COL_G2 */
enum {
    COL_TEXT1 = 4, COL_TEXT2 = 0,                       /* W_COL6, W_COL7: frame fill checker */
    COL_BARBG = 5, COL_VALUE = 0, COL_LINE = 6,         /* W_COL8, W_COL9, W_COL10 */
    COL_GOLDNAME = 5, COL_GOLD1 = 0, COL_GOLD2 = 4,     /* W_COL_GOLDNAME, W_COL_GOLD1, W_COL_GOLD2 */
    LAMP_UP = 13, LAMP_DOWN = 10, LAMP_OFF = 7,
    TXT = 15, STS_TXT = 1, STS_OFF = 4
};

/* ---------------------------------------------------------------- script cells */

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
static void cset(Cell *c, int i, int v) { if (i >= 0 && i < c->n) c->p[i] = (s16)v; }

/* ---------------------------------------------------------------- window state (WIDGRAP.ASM data) */

typedef struct { int used, type, x, y, cnt; } Hdl;
static Hdl g_h[HANDLE_DIM + 1];
static s16 g_upd[UPD_WORDS + 16];
static int g_type, g_handle, g_updbase;

static Pat g_back[BACK_MAX];
static int g_nback, g_backup_on, g_back_warned, g_gaiji_warned;

/* ---------------------------------------------------------------- background save / restore (BACK_SAVE / BACK_LOAD) */

static void back_free(void)
{
    int i;
    for (i = 0; i < g_nback; i++) pat_free(&g_back[i]);
    g_nback = 0;
}

static void back_begin(void)            /* WIDGRAPOPEN */
{
    back_free();
    g_backup_on = 1;
}

static void back_save(int xc, int y, int wc, int h)
{
    if (!g_backup_on) return;
    if (g_nback >= BACK_MAX) {
        if (!g_back_warned) { g_back_warned = 1; plog("wingrp: more than %d saved areas, extra ones are not restored", BACK_MAX); }
        return;
    }
    if (gfx_get(&g_back[g_nback], xc * 8, y, wc * 8, h) == 0) g_nback++;
}

static void back_load(void)             /* WIDGRAPCLOSE: newest first */
{
    int i;
    if (!g_backup_on) return;
    for (i = g_nback - 1; i >= 0; i--) gfx_put(&g_back[i], g_back[i].xb * 8, g_back[i].y, 0);
    back_free();
    g_backup_on = 0;
}

/* ---------------------------------------------------------------- drawing helpers */

static void boxc(int x1c, int y1, int x2c, int y2, int col) { gfx_box(x1c * 8, y1, x2c * 8 + 7, y2, col); }   /* BOXPAL */
static void hl(int x1, int x2, int y, int th, int col) { gfx_box(x1, y, x2, y + th - 1, col); }                /* DLINEH */
static void vl(int x, int y1, int y2, int col) { gfx_box(x, y1, x, y2, col); }                                 /* DLINEV */

static void checker(int x1c, int y1, int x2c, int y2, int c1, int c2)      /* BOXMCH */
{
    gfx_checker(x1c * 8, y1, x2c * 8 + 7, y2, c2, c1);
}

/* Text with OR (VTXPOR): the glyph pixels get (background | colour). The glyph shape is found by drawing it in colour 15
 * on a cleared strip and then putting the strip back. Gaiji codes (0xF0xx labels of the English build, gaiji.c) are drawn
 * as 16x16 glyphs; any other double-byte code keeps its width and stays empty. */
static void text_or(int x, int y, const char *s, int color)
{
    char buf[80];
    int n = 0, i;
    if (!s) return;
    for (i = 0; s[i] && n < 78; i++) {
        u8 ch = (u8)s[i];
        if (ch >= 0x20 && ch < 0x7F) buf[n++] = (char)ch;
        else if (gaiji_glyph(ch, (u8)s[i + 1])) { buf[n++] = (char)ch; buf[n++] = s[i + 1]; i++; }   /* 16 px = two cells */
        else if (((ch >= 0x81 && ch <= 0x9F) || (ch >= 0xE0 && ch <= 0xFC)) && s[i + 1]) {
            buf[n++] = ' '; buf[n++] = ' '; i++;
            if (!g_gaiji_warned) { g_gaiji_warned = 1; plog("wingrp: label with double-byte characters is left blank (no glyphs yet)"); }
        } else if (ch >= 0x80) buf[n++] = ' ';
    }
    buf[n] = 0;
    if (n == 0) return;
    gfx_text_or(x, y, buf, color);
}

/* WID_GAWA with the checker fill (BASE_FLAME / WID_FLAME_GOLD): x in columns, wc columns wide, h pixels high */
static void frame(int xc, int y, int wc, int h, const u8 c[4])
{
    int x1 = xc * 8, x2 = (xc + wc) * 8 - 1, vy1 = y, vy2 = y + h - 1, by = y + h - 4;     /* WID_GAWA (WIDFREAM.ASM 2289): VY1 = y + 3 + h - (6 + 1) = y + h - 4, rows h-4..h-1 */
    checker(xc, y, xc + wc - 1, y + h - 1, COL_TEXT1, COL_TEXT2);
    hl(x1, x2, y,     1, c[3]);
    hl(x1, x2, y + 1, 1, c[0]);
    hl(x1, x2, y + 2, 1, c[1]);
    hl(x1, x2, y + 3, 1, c[2]);
    hl(x1, x2, by,     1, c[0]);
    hl(x1, x2, by + 1, 1, c[1]);
    hl(x1, x2, by + 2, 1, c[2]);
    hl(x1, x2, by + 3, 1, c[3]);
    vl(x1,     vy1,     vy2,     c[3]);
    vl(x1 + 1, vy1 + 1, vy2 - 1, c[0]);
    vl(x1 + 2, vy1 + 2, vy2 - 2, c[1]);
    vl(x1 + 3, vy1 + 3, vy2 - 3, c[2]);
    vl(x2 - 3, vy1 + 3, vy2 - 3, c[0]);
    vl(x2 - 2, vy1 + 2, vy2 - 2, c[1]);
    vl(x2 - 1, vy1 + 1, vy2 - 1, c[2]);
    vl(x2,     vy1,     vy2,     c[3]);
}

static void open_frame(int xc, int y, int wc, int h, const u8 c[4])       /* BACK_SAVE, then the frame */
{
    back_save(xc, y, wc, h);
    frame(xc, y, wc, h, c);
}

/* ---------------------------------------------------------------- EF_BAR_LINE (EFECT3.ASM) */

typedef struct { u8 h, c1; int8_t c2; } BarRow;       /* c2 < 0: plain line; else dotted c1 / c2 (DLINEHBT) */
#define SOLID -1
static int g_bar_end;

static int bar_seg(int x, int y, int len, const BarRow *rows, int n)
{
    int i, t, px, x2 = x + len - 1, end = (x2 > g_bar_end);
    if (end) x2 = g_bar_end;
    for (i = 0; i < n; i++) {
        for (t = 0; t < rows[i].h; t++) {
            if (rows[i].c2 == SOLID) hl(x, x2, y + t, 1, rows[i].c1);
            else for (px = x; px <= x2; px++) gfx_box(px, y + t, px, y + t, (px & 1) ? rows[i].c2 : rows[i].c1);
        }
        y += rows[i].h;
    }
    return end;
}

#define NR(a) ((int)(sizeof(a) / sizeof((a)[0])))
static const BarRow R_A[] = { {1,10,SOLID},{1,5,SOLID},{1,10,SOLID},{1,3,SOLID},{1,15,SOLID},{1,3,SOLID},{3,10,SOLID},{1,5,SOLID},{1,10,SOLID} };
static const BarRow R_B[] = { {1,10,SOLID},{1,5,SOLID},{7,10,SOLID},{1,5,SOLID},{1,10,SOLID} };
static const BarRow R_C[] = { {1,10,SOLID},{1,5,SOLID},{7,5,SOLID},{1,5,SOLID},{1,10,SOLID} };
static const BarRow R_D[] = { {1,4,SOLID},{1,5,SOLID},{7,6,5},{1,5,SOLID},{1,4,SOLID} };
static const BarRow R_E[] = { {1,5,SOLID},{1,5,SOLID},{7,6,SOLID},{1,5,SOLID},{1,5,SOLID} };
static const BarRow R_F[] = { {1,6,SOLID},{1,5,SOLID},{7,6,0},{1,5,SOLID},{1,6,SOLID} };
static const BarRow R_G[] = { {1,0,SOLID},{1,5,SOLID},{7,6,0},{1,5,SOLID},{1,6,SOLID} };
static const BarRow R_I[] = { {1,0,SOLID},{1,5,6},{7,6,0},{1,5,6},{1,6,SOLID} };
static const BarRow R_J[] = { {1,0,SOLID},{1,6,SOLID},{7,6,0},{1,6,SOLID},{1,6,SOLID} };
static const BarRow R_K[] = { {1,0,SOLID},{1,0,SOLID},{7,6,0},{1,6,SOLID},{1,6,SOLID} };
static const BarRow R_CAP[] = { {11,4,SOLID} };

typedef struct { const BarRow *rows; int n, len; } TailSeg;
static const TailSeg TAIL[] = {
    { R_B, NR(R_B), 1 }, { R_C, NR(R_C), 2 }, { R_D, NR(R_D), 2 }, { R_E, NR(R_E), 2 }, { R_F, NR(R_F), 3 },
    { R_G, NR(R_G), 4 }, { R_G, NR(R_G), 3 }, { R_I, NR(R_I), 4 }, { R_J, NR(R_J), 12 }
};

/* x, y: start; maxlen: width of the track; len: bar length (pixels) */
static void bar_line(int x, int y, int maxlen, int len)
{
    int xx = x, i, endl;
    g_bar_end = x + maxlen - 1;
    if (len != 0) {
        if (bar_seg(xx, y, len, R_A, NR(R_A))) return;
        xx += len;
        for (i = 0; i < NR(TAIL); i++) {
            if (bar_seg(xx, y, TAIL[i].len, TAIL[i].rows, TAIL[i].n)) return;
            xx += TAIL[i].len;
        }
    }
    endl = g_bar_end - xx;
    if (endl < 0) return;
    if (endl != 0) {
        bar_seg(xx, y, endl, R_K, NR(R_K));
        if (len == 0) return;
    }
    bar_seg(g_bar_end, y, 1, R_CAP, NR(R_CAP));
}

/* ---------------------------------------------------------------- one graph row (WIDFREAM.ASM) */

static int type_index(int type) { return (type < 1 ? 1 : (type > 5 ? 5 : type)) - 1; }
static int cut999(int v) { return v < 0 ? 0 : (v > 999 ? 999 : v); }           /* PARA_UP_CUT */

static void gr_row_frame(int wx, int wy, int n, int type)     /* WID_FLAME_GRPONE */
{
    int t = type_index(type), lx = wx + 1, row = wy + 8 + 16 * n, i, x;
    checker(lx, row, lx + 8, row + 15, COL_G1[t], COL_G2[t]);
    boxc(lx + 8, row, lx + 11, row + 15, COL_VALUE);
    boxc(lx + 11, row, lx + 21, row + 15, COL_BARBG);
    boxc(lx, row + 15, lx + 21, row + 15, COL_LINE);
    x = (lx + 11) * 8 + 7;
    for (i = 0; i < 10; i++, x += 8) vl(x, row + 11, row + 14, 1);
}

static void gr_bar(int wx, int wy, int n, int value, int scale, int shift, int dotxl)      /* GRP_DRAW */
{
    int lx = wx + 1, row = wy + 8 + 16 * n;
    unsigned v = (u16)value;
    int len = (int)(v / (unsigned)scale) + ((v % (unsigned)scale) ? 1 : 0);
    if (len > dotxl) len = dotxl;
    bar_line((lx + shift) * 8, row + 2, dotxl, len);
}

static void gr_value(int wx, int wy, int n, int value)        /* WID_FRAME_G_PPARA: three digits, spaces for leading zeros */
{
    char b[8];
    int lx = wx + 1, row = wy + 8 + 16 * n;
    boxc(lx + 8, row, lx + 10, row + 13, COL_VALUE);
    snprintf(b, sizeof(b), "%3d", value);
    text_or((lx + 8) * 8, row, b, TXT);
}

static void gr_lamp(int wx, int wy, int n, int col)           /* FLAME_GRP_ONOFF */
{
    int x = (wx + 1 + 8) * 8, row = wy + 8 + 16 * n;
    hl(x, x + 3 * 8 - 1, row + 14, 2, col);
}

static void gr_name(int wx, int wy, int n, const char *name)  /* WID_FRAME_G_PNAME */
{
    text_or((wx + 1) * 8, wy + 8 + 16 * n, name, TXT);
}

/* ---------------------------------------------------------------- handles */

static int clamp_handle(int h) { unsigned u = (u16)h; return u > HANDLE_DIM ? HANDLE_DIM : (int)u; }
static int rows_of(int cnt) { return cnt < 0 ? 0 : (cnt > ROWS_MAX ? ROWS_MAX : cnt); }

static int upd_idx(int ipnt)
{
    int i = g_updbase + ipnt;
    return (i < 0 || i >= UPD_WORDS + 16) ? -1 : i;
}
static int upd_get(int ipnt) { int i = upd_idx(ipnt); return i < 0 ? 0 : g_upd[i]; }
static void upd_set(int ipnt, int v) { int i = upd_idx(ipnt); if (i >= 0) g_upd[i] = (s16)v; }

static void handle_assign(void)       /* HANDLE_ASSIGN: remember type, position, row count */
{
    g_handle = clamp_handle(g_handle);
    if (g_handle == 0) return;
    g_h[g_handle].used = 1;
    g_h[g_handle].type = g_type;
    g_h[g_handle].x = cget(&GX, 0);
    g_h[g_handle].y = cget(&GY, 0);
    g_h[g_handle].cnt = cget(&CNT, 0);
    g_updbase = g_handle * UPDATE_DIM;
}

static int handle_load(void)          /* HANDLE_LOAD; 0 = ok, -1 = handle never opened */
{
    g_handle = clamp_handle(g_handle);
    if (g_handle == 0) return 0;
    if (!g_h[g_handle].used) { plog("wingrp: update of handle %d that was never opened", g_handle); return -1; }
    g_type = g_h[g_handle].type;
    cset(&GX, 0, g_h[g_handle].x);
    cset(&GY, 0, g_h[g_handle].y);
    cset(&CNT, 0, g_h[g_handle].cnt);
    g_updbase = g_handle * UPDATE_DIM;
    return 0;
}

/* ---------------------------------------------------------------- the windows */

static void graph_rows(int wx, int wy, int rows)              /* WID_PR_OPEN_VAL */
{
    int i;
    for (i = 0; i < rows; i++) {
        int v = cget(&T3, i);
        gr_row_frame(wx, wy, i, g_type);       /* WIDONEGRP draws with WIDTYPE; IGRP_TBL2 is not read here */
        gr_name(wx, wy, i, bb_str((u16)cget(&T1, i)));
        gr_bar(wx, wy, i, cut999(v), 10, 11, 88);
        gr_value(wx, wy, i, cut999(v));
        gr_lamp(wx, wy, i, LAMP_OFF);
        upd_set(i, v);
    }
}

static void win_graph(int type, int handle, int with_frame)   /* WIDGRAP / WIDGRAP_NOFRM */
{
    int wx = cget(&GX, 0), wy = cget(&GY, 0), rows;
    loadscr_release();
    g_type = type; g_handle = handle;
    handle_assign();
    rows = rows_of(cget(&CNT, 0));
    if (with_frame) open_frame(wx, wy, 24, 16 * rows + 16, GAWA_NORMAL);
    graph_rows(wx, wy, rows);
}

static void win_graph_update(int handle, int rec, int value)  /* WIDGRAP_UPD / WIDONEGRP_UPD */
{
    int wx, wy, now;
    g_handle = handle;
    if (handle_load() < 0) return;
    wx = cget(&GX, 0); wy = cget(&GY, 0);
    if (rec < 0 || rec >= ROWS_MAX) return;
    now = upd_get(rec);
    if (value == now) { gr_lamp(wx, wy, rec, LAMP_OFF); return; }
    upd_set(rec, value);
    gr_bar(wx, wy, rec, cut999(value), 10, 11, 88);
    gr_value(wx, wy, rec, cut999(value));
    gr_lamp(wx, wy, rec, value > now ? LAMP_UP : LAMP_DOWN);
}

/* gold: GOLDLOC rows at y + 9 + 19 n, first column x + 2 */
static void gold_value(int wx, int wy, int n, int value)      /* WID_FRAME_GOLD_GOLD (PT_GRP_GOLD: 5 digits and the G mark) */
{
    char b[12];
    int lx = wx + 2, row = wy + 9 + 19 * n;
    boxc(lx + 8, row, lx + 14, row + 15, COL_GOLD1);
    snprintf(b, sizeof(b), "%5u", (unsigned)(u16)value);
    text_or((lx + 8) * 8, row, b, TXT);
    text_or((lx + 13) * 8, row, "G", TXT);
}

static void win_gold(int type, int handle)                    /* WIDGRGOLD */
{
    int wx = cget(&GX, 0), wy = cget(&GY, 0), rows, i;
    loadscr_release();
    g_type = type; g_handle = handle;
    handle_assign();
    rows = rows_of(cget(&CNT, 0));
    open_frame(wx, wy, 20, 19 * rows + 16, GAWA_GOLD);
    for (i = 0; i < rows; i++) {
        int lx = wx + 2, row = wy + 9 + 19 * i;
        boxc(lx, row - 1, lx + 15, row + 16, COL_GOLDNAME);
        boxc(lx + 8, row, lx + 14, row + 15, COL_GOLD1);
        hl((lx + 8) * 8, (lx + 15) * 8 - 1, row + 16, 1, COL_GOLD2);
        text_or(lx * 8, row, bb_str((u16)cget(&T1, i)), TXT);
        gold_value(wx, wy, i, cget(&T3, i));
    }
}

static void win_gold_update(int handle, int rec, int value)   /* WIDGRGOLD_UPD */
{
    g_handle = handle;
    if (handle_load() < 0) return;
    if (rec < 0 || rec >= ROWS_MAX) return;
    gold_value(cget(&GX, 0), cget(&GY, 0), rec, value);
}

/* The EXE's string tables the script reads (DEF_STR_BROOD[], DEF_STR_SIKYU[], DEF_STR_STAR[]) are arrays of data segment pointers in the
 * original. The port keeps no EXE data image, so those cells were 0 and the PROFILE rows for blood type and sign stayed
 * empty. Here the tables are read from PM2.EXE (4 pointers to "A" "B" "O" "AB", then 12 pointers to the signs) and the
 * cells get string handles. */
static void strtab_fill(const char *sym, const u8 *d, u32 n, u32 tab, int cnt, u32 base)
{
    const Sym *y = symtab_find(sym);
    int i;
    if (!y || !y->is_data) return;
    for (i = 0; i < cnt && i < y->size; i++) {
        u32 o = base + (u32)(d[tab + 2 * i] | (d[tab + 2 * i + 1] << 8));
        if (o >= n) continue;
        g_var[y->addr + i] = (s16)bb_str_perm((const char *)d + o);
    }
}

static void strtabs_init(void)
{
    static const u8 SIG[] = { 'A', 0, 'B', 0, 'O', 0, 'A', 'B', 0 };
    u32 n = 0, i;
    u8 *d = fs_read_loose("PM2.EXE", &n);
    if (!d) return;
    for (i = 8; i + 16 + 24 < n; i++) {
        u32 p0, base;
        if (memcmp(d + i, SIG, sizeof(SIG)) != 0) continue;
        p0 = (u32)(d[i - 8] | (d[i - 7] << 8));
        if (p0 > i) continue;
        base = i - p0;                       /* file offset of data segment offset 0 */
        if (d[i - 6] != (u8)(p0 + 2) || d[i - 4] != (u8)(p0 + 4)) continue;   /* the next pointers address B and O */
        strtab_fill("DEF_STR_BROOD", d, n, i - 8, 4, base);
        strtab_fill("DEF_STR_SIKYU", d, n, i + 10, 12, base);
        break;
    }
    /* DEF_STR_STAR[10]: 10 pointers (Sol, The Moon, Mars, Mercury, Jupiter, Venus, Saturn, Uranus, Neptune, Hades) in the data
     * segment, right in front of those strings. Read by SCNSYUGO OPEN_SYUGO (TXA(DEF_STR_STAR[P_SYUGOSEI]) TXT(\":\") = the
     * speaker label of the guardian star's window). The data base is taken from the first pointer, as above. */
    for (i = 20; i + 16 < n; i++) {
        u32 p0, base;
        if (memcmp(d + i, "Sol\0The Moon\0", 13) != 0) continue;
        p0 = (u32)(d[i - 20] | (d[i - 19] << 8));
        if (p0 > i) continue;
        base = i - p0;
        if ((u32)(d[i - 18] | (d[i - 17] << 8)) + base != i + 4) continue;     /* the second pointer addresses \"The Moon\" */
        strtab_fill("DEF_STR_STAR", d, n, i - 20, 10, base);
        break;
    }
    free(d);
}

/* Text of one PROFILE value cell: a text written into the cell by STRCOPY(IGRP_TBL3[i]) (VALSTR / BORTHDAYSTR), a string
 * handle, or NAME_FIRST / NAME_FAMILY (pointers to the name buffers in the original; their buffers are in savedata.c). */
static const char *prof_text(int i)
{
    const char *t;
    const Sym *y;
    if (i >= 0 && i < T3.n) {
        t = game_strvar((int)(T3.p - g_var) + i);
        if (t && *t) return t;
    }
    t = bb_str((u16)cget(&T1, i));
    y = NULL;
    if (strcmp(t, "First name") == 0) y = symtab_find("NAME_FIRST");
    else if (strcmp(t, "Last name") == 0) y = symtab_find("NAME_FAMILY");
    if (y && y->is_data) { t = game_strvar(y->addr); return t ? t : ""; }
    return bb_str((u16)cget(&T3, i));
}

/* STRCOPY(IGRP_TBL3[i]) of the PROFILE script: the cell is a pointer to a string in the original and the text goes to that
 * string. The port stores the text as a handle in the cell; writing the bytes into the cell would overwrite the next cells
 * (a 10 byte date covers the sign and patron rows). Returns 1 when addr is a cell of IGRP_TBL3. */
int wingrp_strcopy(int addr, const char *src)
{
    int i = addr - (int)(T3.p - g_var);
    if (T3.p == g_zero || i < 0 || i >= T3.n) return 0;
    T3.p[i] = (s16)bb_str_temp(src);
    return 1;
}

static void win_profile(int longname)                         /* WIDGRPROFILE / WIDGRLONGNAME */
{
    int wx = cget(&GX, 0), wy = cget(&GY, 0), rows, i;
    loadscr_release();
    rows = rows_of(cget(&CNT, 0));
    /* English DOS build (measured on a DOS screenshot): the frame is 29 columns wide (PROF_FREAM_XL 26 in the PC-98 source)
     * and the value column is 11 columns from the label (PROF_NAIYO_XL 8), because the labels are 10 ASCII characters. */
    open_frame(wx, wy, 29, 18 * rows + 18, GAWA_NORMAL);
    for (i = 0; i < rows; i++) {
        int lx = wx + 1, row = wy + 10 + 18 * i;
        text_or(lx * 8, row, bb_str((u16)cget(&T1, i)), TXT);
        if (!longname) text_or((lx + 11) * 8, row, prof_text(i), TXT);
        else {
            char b[12];
            snprintf(b, sizeof(b), "%5u", (unsigned)(u16)cget(&T3, i));
            text_or((lx + 15) * 8, row, b, TXT);
        }
    }
}

/* proportion: graph row frame, 64 pixel bar (value / 400), value "148.00" in a 6 column box */
static u8 g_prop_ft[ROWS_MAX];        /* IGRP_TBL5[i] = 1 at open: the row is a length shown as feet and inches in imperial units */

static void propr_draw(int wx, int wy, int n, int value)      /* WID_FRAME_P_PGRP + WID_FRAME_P_PPARA */
{
    char b[16];
    unsigned u = (u16)value;
    int lx = wx + 1, row = wy + 8 + 16 * n;
    gr_bar(wx, wy, n, value, 400, 14, 64);
    boxc(lx + 8, row, lx + 13, row + 15, COL_VALUE);
    if (helpers_imperial() && n >= 0 && n < ROWS_MAX && g_prop_ft[n]) {     /* the value is inches * 100: 54.60 -> 4' 6" (DOS build) */
        unsigned in = u / 100;
        snprintf(b, sizeof(b), "%u' %2u\"", in / 12, in % 12);
    } else
    snprintf(b, sizeof(b), "%3u.%02u", u / 100, u % 100);
    text_or((lx + 8) * 8, row, b, TXT);
}

static void win_propr(int type, int handle)                   /* WIDGRPROPR */
{
    int wx, wy, rows, i;
    loadscr_release();
    g_type = type; g_handle = handle;
    handle_assign();
    wx = cget(&GX, 0); wy = cget(&GY, 0);
    rows = rows_of(cget(&CNT, 0));
    open_frame(wx, wy, 24, 16 * rows + 16, GAWA_NORMAL);
    {
        const Sym *t5 = symtab_find("IGRP_TBL5");
        for (i = 0; i < ROWS_MAX; i++)
            g_prop_ft[i] = (t5 && t5->is_data && i < t5->size && g_var[t5->addr + i] == 1) ? 1 : 0;
    }
    for (i = 0; i < rows; i++) {
        gr_row_frame(wx, wy, i, g_type);
        gr_name(wx, wy, i, bb_str((u16)cget(&T1, i)));
        propr_draw(wx, wy, i, cget(&T3, i));
    }
}

static void win_propr_update(int handle, int rec, int value)  /* WIDGRPROPR_UPD */
{
    g_handle = handle;
    if (handle_load() < 0) return;
    if (rec < 0 || rec >= ROWS_MAX) return;
    propr_draw(cget(&GX, 0), cget(&GY, 0), rec, value);
}

static void win_status(int type, int handle)                  /* WIDGR_STATUS / WID_STATUS_OPEN */
{
    int wx, wy, i;
    loadscr_release();
    g_type = type; g_handle = handle;
    handle_assign();
    wx = cget(&GX, 0); wy = cget(&GY, 0);
    open_frame(wx, wy, 20, 18 * 7 + 20, GAWA_NORMAL);
    for (i = 0; i < 7; i++) {
        int lx = wx + 1, row = wy + 10 + 18 * i, v = cget(&T3, i), col = TXT;
        char b[12];
        /* English DOS build: every status line is drawn in the same bright text colour (the flag lines change their text,
         * not their colour: STS_FLAG_OFF_C of the PC-98 source is not used), and the numbers are right aligned at column 19. */
        (void)v;
        text_or(lx * 8, row, bb_str((u16)cget(&T1, i)), col);
        if (i < 2)       { snprintf(b, sizeof(b), "%3u%%", (unsigned)(u16)v); text_or((lx + 14) * 8, row, b, TXT); }
        else if (i == 2) { snprintf(b, sizeof(b), "%4u", (unsigned)(u16)v);   text_or((lx + 13) * 8, row, b, TXT); }
    }
}

/* face windows (GR_F 2, 4): frame art from SSFACE if it can be read, portrait at its origin like TXFACE */
static int put_pt1(const char *name, int xb, int y, int masked_default)
{
    Bank b;
    u32 n = 0;
    u8 *d = fs_read(name, &n);
    int ok = 0;
    if (!d) return 0;
    memset(&b, 0, sizeof(b));
    if (bank_append(&b, d, n) == 0 && b.npat > 0 && b.pat[0].pix) {
        gfx_put(&b.pat[0], xb * 8, y, masked_default && b.pat[0].mask != NULL);
        ok = 1;
    }
    free(d);
    bank_clear(&b);
    return ok;
}

static void win_face(const char *pt1)
{
    int fx = cget(&GX, 0), fy = cget(&GY, 0);
    loadscr_release();
    back_save(fx, fy, 16, 140);                              /* the SSFACE frame is 128 x 140: 14 x 120 left its right rope and lower rows on the screen */
    if (!put_pt1("SSFACE.PT1", fx, fy, 1)) frame(fx, fy, 14, 120, GAWA_NORMAL);
    put_pt1(pt1, fx + 1, fy + 8, 0);
}

/* ---------------------------------------------------------------- primitives */

static void p_GR_OPEN(void)  { back_begin(); }
static void p_GR_CLOSE(void) { back_load(); }

static void p_GR_F(void)
{
    int f = (u16)R_AX & 0xFF;
    switch (f) {
    case 1: back_begin(); break;                                                   /* savebank (BX) is not needed */
    case 2: { char n[40]; snprintf(n, sizeof(n), "%s.PT1", bb_str((u16)R_SI)); win_face(n); break; }
    case 3: {                                                                      /* name in a frame */
        int wx = cget(&GX, 0), wy = cget(&GY, 0);
        loadscr_release();
        open_frame(wx, wy, 24, 16 + 16, GAWA_NORMAL);
        gr_name(wx, wy, 0, bb_str((u16)R_SI));
        break; }
    case 4: {                                                                      /* daughter's face, like TXGIRL */
        const Sym *a = symtab_find("P_NENREI");
        int age = (a && a->is_data) ? g_var[a->addr] : 10, face = (s16)R_BX;
        char n[24];
        if (face < 0 || face > 18) face = 0;
        snprintf(n, sizeof(n), "%s%c.PT1", age > 13 ? "FACE14" : "FACE10", 'A' + face);
        win_face(n);
        break; }
    case 5: win_graph((s16)R_BX, (s16)R_CX, 0); break;                             /* no frame */
    case 6: {                                                                      /* name without frame: shadow lines are colour 0, OR draws nothing */
        loadscr_release();
        /* WIDGR_NAME_NOFRM: VTXPOR in colour 0 at y + 2 and y + 1 (the dark shadow), then colour 15 at y. The English build has no
         * planes, so these are plain glyph writes: colour 0 is drawn dark, not OR-ed away (OR with 0 left white on the pale bar). */
        { const char *nm = bb_str((u16)R_SI);
          int nx = cget(&GX, 0) * 8, ny = cget(&GY, 0);
          if (!nm) break;
          gfx_text(nx, ny + 2, nm, 0, 0);
          gfx_text(nx, ny + 1, nm, 0, 0);
          gfx_text(nx, ny, nm, 15, 0); }
        break; }
    default: break;
    }
}

static void p_GRPOPEN(void)   { win_graph((s16)R_AX, (s16)R_BX, 1); }
static void p_GRPUPD(void)    { win_graph_update((s16)R_AX, (s16)R_BX, (s16)R_CX); }
static void p_GOLDOPEN(void)  { win_gold((s16)R_AX, (s16)R_BX); }
static void p_GOLDUPD(void)   { win_gold_update((s16)R_AX, (s16)R_BX, (s16)R_CX); }
static void p_PROFILE(void)   { win_profile(0); }
static void p_PROLONG(void)   { win_profile(1); }
static void p_PROPROPEN(void) { win_propr((s16)R_AX, (s16)R_BX); }
static void p_PROPRUPD(void)  { win_propr_update((s16)R_AX, (s16)R_BX, (s16)R_CX); }
static void p_STATUS(void)    { win_status((s16)R_AX, (s16)R_BX); }

static const PrimEntry TABLE[] = {
    { "GR_OPEN",   p_GR_OPEN },
    { "GR_CLOSE",  p_GR_CLOSE },
    { "GR_F",      p_GR_F },
    { "GRPOPEN",   p_GRPOPEN },
    { "GRPUPD",    p_GRPUPD },
    { "GOLDOPEN",  p_GOLDOPEN },
    { "GOLDUPD",   p_GOLDUPD },
    { "PROFILE",   p_PROFILE },
    { "PROLONG",   p_PROLONG },
    { "PROPROPEN", p_PROPROPEN },
    { "PROPRUPD",  p_PROPRUPD },
    { "STATUS",    p_STATUS },
    { NULL, NULL }
};

void wingrp_init(void)
{
    g_ok = 1;
    T1 = cell("IGRP_TBL1"); T2 = cell("IGRP_TBL2"); T3 = cell("IGRP_TBL3"); T4 = cell("IGRP_TBL4");
    CNT = cell("IGRP_CNT"); GX = cell("IGRP_X"); GY = cell("IGRP_Y");
    (void)T4;
    memset(g_h, 0, sizeof(g_h));
    memset(g_upd, 0, sizeof(g_upd));
    g_nback = 0; g_backup_on = 0; g_back_warned = 0; g_gaiji_warned = 0;
    if (!g_ok) plog("wingrp_init: IGRP_* cells INCOMPLETE");
    strtabs_init();
    symtab_bind(TABLE);
}

/* exports for iconwin.c (see wingrp.h) */
void wingrp_open_frame(int xc, int y, int wc, int h) { open_frame(xc, y, wc, h, GAWA_NORMAL); }
void wingrp_text_or(int x, int y, const char *s) { text_or(x, y, s, TXT); }

/* exports for dsksel.c: the gold frame without the saved-area bookkeeping (the data select window keeps its own
 * saved areas) and text with OR in a chosen colour. */
void wingrp_frame_gold(int xc, int y, int wc, int h) { frame(xc, y, wc, h, GAWA_GOLD); }

/* WID_KAZARI (WIDFREAM.ASM) / WID_KAZA2N: the four corner ornaments of a frame, PT_FRM_KAZARI = PT_P_KAZARI (PICTUER.ASM).
 * Ornament set `num` is records num .. num+3 of FXKAZA.PT1 (FXKAZA is the last file of the pattern bank, so its records are
 * numbered from 0 here): num+0 top left, +1 top right, +2 bottom right, +3 bottom left. Each is put with PATTAN_PTX: at the
 * given byte column and pixel row, the record's own origin ignored, not masked. Frame types: 0 = select (BASE_SLCT_FLM),
 * 4 = multi-item (BASE_MLUT_FLAME), 12 = load / save (BASE_LDSV_FLM).
 * Right column = xc + wc - 2 (VX2 = end - 1); bottom row = y + h - 1 - bottom_up (WID_KAZARI 15, WID_KAZA2N 4). */
static void kazari_put(const Bank *b, int rec, int xb, int y)
{
    const Pat *p = bank_rec_pat(b, rec);
    if (p && p->pix) gfx_put(p, xb * 8, y, 0);
}

void wingrp_kazari(int num, int xc, int y, int wc, int h, int bottom_up)
{
    Bank b;
    u32 n = 0;
    u8 *d = fs_read("FXKAZA.PT1", &n);
    int vx2 = xc + wc - 2, vy2 = y + h - 1 - bottom_up;
    if (!d) { plog("wingrp: FXKAZA.PT1 not found (corner ornaments left out)"); return; }
    memset(&b, 0, sizeof(b));
    if (bank_append(&b, d, n) == 0) {
        kazari_put(&b, num,     xc,  y);
        kazari_put(&b, num + 1, vx2, y);
        kazari_put(&b, num + 2, vx2, vy2);
        kazari_put(&b, num + 3, xc,  vy2);
    }
    free(d);
    bank_clear(&b);
}
void wingrp_frame_normal(int xc, int y, int wc, int h) { frame(xc, y, wc, h, GAWA_NORMAL); }
void wingrp_text_or_col(int x, int y, const char *s, int color) { text_or(x, y, s, color); }

/* TXF(5, "name", x, y) / TXF(6, face, x, y) / TXF(8, star, x, y): WID_TEXT_ONLY_FACE / _FACEGIRL / _FACESYUGO (KOSO4/WIDTEXT.ASM).
 * Face frame at (x byte columns, y) and the portrait one column right and 8 rows down (the source adds 1 and 8).
 * kind 5 = name in SI (".PT1" appended), 6 = daughter's face (FACE10x / FACE14x, as TXGIRL), 8 = guardian star (F187..F196, as TXSYU).
 * The frame is FRM01 (5, 6) or FRM02 (8) of FR.LBX, as the source (it was SSFACE, the harvest festival frame, before). The area
 * under it is saved with back_save like GR_F 2 and comes back at GR_CLOSE. */
void wingrp_txf_face(int kind, int arg, int x, int y)
{
    char n[40];
    if (kind == 5) snprintf(n, sizeof(n), "%s.PT1", bb_str((u16)R_SI));
    else if (kind == 6) {
        const Sym *a = symtab_find("P_NENREI");
        int age = (a && a->is_data) ? g_var[a->addr] : 10;
        if (arg < 0 || arg > 18) arg = 0;
        snprintf(n, sizeof(n), "%s%c.PT1", age > 13 ? "FACE14" : "FACE10", 'A' + arg);
    } else if (kind == 8) {
        if (arg < 0 || arg > 9) return;
        snprintf(n, sizeof(n), "F1%02d.PT1", 87 + arg);
    } else return;
    loadscr_release();
    {   /* PT_MINI_FRAME (KOSO4/PICTUER.ASM): "FRMxx" put unmasked with PATTAN_PTX; WID_FLAME_FACE = FRM01 (TXF 5, 6),
         * WID_FLAME_FACEL = FRM02 (TXF 8). The area saved is the frame's own size. */
        const char *fr = kind == 8 ? "FRM02.PT1" : "FRM01.PT1";
        Bank b;
        u32 fn = 0;
        u8 *fd = fs_read(fr, &fn);
        int wc = 14, h = 120;
        memset(&b, 0, sizeof(b));
        if (fd && bank_append(&b, fd, fn) == 0 && b.npat > 0 && b.pat[0].pix) { wc = b.pat[0].wb; h = b.pat[0].h; }
        back_save(x, y, wc, h);
        if (b.npat > 0 && b.pat[0].pix) gfx_put(&b.pat[0], x * 8, y, 0);
        else frame(x, y, 14, 120, GAWA_NORMAL);
        free(fd);
        bank_clear(&b);
    }
    put_pt1(n, x + 1, y + 8, 0);
}
