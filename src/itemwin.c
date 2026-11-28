/* itemwin.c - the multi-item window (ITEMPRN / ITEMST / ITEMSLCT). See itemwin.h.
 *
 * Source: KOSO4/WIDMULT.ASM (logic), KOSO4/WIDFREAM.ASM (frames), KOSO/BBCTOOL3.ASM (the three wrappers).
 * Script side: ITEMID_TBL1[n] name (string handle), TBL2 icon number, TBL3 gold, TBL4 text 1 (handle), TBL5 value 1,
 * TBL6 text 2 (handle), TBL7 value 2, ITEMID_CNT items. Result in ISITM: item index (0-based, over all pages),
 * -1 = cancel, -2 = "Weapon off" box, -3 = "Armor off" box.
 *
 *   ITEMSLCT(type)   open, select, close (restore the background); ISITM = result.
 *   ITEMST(type)     open, select, restore the background but leave the chosen cell on screen; ISITM = result.
 *                    ITEMST(99) removes that cell again (BACK_SLCT_LOAD) and sets ISITM = 0.
 *   ITEMPRN(1,type)  open a display only (no selection; the cancel box is not drawn).
 *   ITEMPRN(2)       close (restore everything).
 *   ITEMPRN(3,x,y)   position of the type 5 cell (x in 8 pixel columns, y in pixels); default 54,120.
 *   ITEMPRN(4,f)     cancel box on / off.      ITEMPRN(5,f)  "Weapon off" / "Armor off" boxes on / off.
 *   ITEMPRN(6,f)     keep the current page between opens on / off (either way the current page is reset to 0 now).
 * Types: 1 tools/weapons (19x62 cells), 2 forging, 3 part-time job, 4 rest/training (16x42 cells, two columns),
 * 5 tools at a free position (one cell). Per page: 12, 16, 16, 10, 1 cells. More items than that: pages and a
 * "Go back" / "More items" pair of boxes after the cancel box.
 *
 * Pad replaces the mouse: D-pad = move to the nearest box in that direction, CIRCLE = choose (the box blinks white twice,
 * 6 ticks each), CROSS = cancel always (the original's right button, WIDMAIN_3, escapes with or without the cancel box), L / R trigger = page.
 *
 * Deviations / not verified (nothing compiled, nothing run; positions follow the source constants):
 *  - The corner ornaments (KAZA_PT_NUM 4, WID_KAZARI) are drawn by wingrp_kazari() on every frame_fill, also on the small cancel /
 *    page boxes (BOX_H high); whether the original puts them on those boxes too is not checked. Unverified: nothing was run.
 *  - The mini font is not available: gold, values and labels use the 8x16 font. Gold gets a "G" as unit mark; the label of
 *    a parameter and its value are drawn as one string ("Str +5").
 *  - The frame bottom border is at y+h-4..y+h-1 as in WIDFREAM.ASM (wingrp.c draws it 3 pixels higher).
 *  - Box captions are put at (x+1 column, y+8) instead of the original centred position.
 *  - Items beyond 5 pages are ignored (PAGE_RECTBL has 5 entries). Cells outside the 640x400 screen are clipped.
 */
#include "itemwin.h"
#include "bb.h"
#include "fs.h"
#include "gfx.h"
#include "log.h"
#include "platform.h"
#include "pointer.h"
#include "pt1.h"
#include "symtab.h"
#include "wingrp.h"

enum {
    MAX_SLOTS = 16, MAX_PAGES = 5,
    CELL_W_A = 19, CELL_H_A = 62,           /* type 1, 5 */
    CELL_W_B = 16, CELL_H_B = 42,           /* types 2..4 */
    BOX_W = 11, BOX_H = 32,                 /* hit test size of the cancel / expand / function boxes */
    BOX_DRAW_W = 12,                        /* WD_CANC_SIZE_X */
    SAVE_W = 13, SAVE_H = 38,               /* saved area of a box */
    FUNC_X = 2, FUNC_Y = 160,
    BLINK_TICKS = 6,
    COL6 = 4
};

enum { K_ITEM, K_CANCEL, K_BACK, K_MORE, K_FUNC0, K_FUNC1 };

typedef struct { int kind, x, y, w, h; } Slot;     /* x in 8 pixel columns, y, w (columns), h in pixels */

static const int AREA_MAX[5] = { 12, 16, 16, 10, 1 };      /* WIDAREA_TBLMAX per page (shown cells) */
static const int LOC1_X[16] = { 2, 21, 40, 59, 2, 21, 40, 59, 59, 59, 59, 59, 40, 40, 40, 40 };
static const int LOC1_Y[16] = { 270, 270, 270, 270, 332, 332, 332, 332, 208, 146, 84, 22, 208, 146, 84, 22 };

static s16 *T[8];                       /* ITEMID_TBL1..7 (index 1..7) */
static s16 *V_CNT, *V_ISITM;
static int T_n[8], g_cnt_n;
static s16 g_zero;

static int g_cancel_en = 1, g_func_en, g_page_keep;
static int g_5x = 54, g_5y = 120;

/* window state */
static int g_open, g_type, g_cnt, g_page, g_pages, g_per_page, g_on_page;
static int g_expand, g_cancel_shown;
static int g_loc_y2[16];
static Pat g_back[MAX_SLOTS + 1 + 2 + 2];
static int g_nback;
static int g_sel_back = -1;             /* index in g_back of the chosen cell (ITEMST) */
static Bank g_icons;
static int g_icons_ok;

/* ------------------------------------------------------------------ layout (mirrored by tools/itemwincheck.py) */

static int cell_w(int type) { return (type == 1 || type == 5) ? CELL_W_A : CELL_W_B; }
static int cell_h(int type) { return (type == 1 || type == 5) ? CELL_H_A : CELL_H_B; }

/* TYPE2LOCCALC: first row of the two-column windows from the item count */
static int type2_start(int cnt)
{
    if (cnt <= 6) return 60 + 48 * 3;
    if (cnt <= 8) return 60 + 48 * 2;
    if (cnt <= 10) return 60 + 48;
    if (cnt <= 12) return 60;
    return 60 - 48;
}

/* LOC_XY: position of location number n (0..15) */
static void loc_xy(int type, int cnt, int n, int *x, int *y)
{
    if (n < 0) n = 0;
    if (n > 15) n = 15;
    if (type == 1) { *x = LOC1_X[n]; *y = LOC1_Y[n]; }
    else if (type == 5) { *x = g_5x; *y = g_5y; }
    else { *x = 46 + 17 * (n & 1); *y = type2_start(cnt) + 48 * (n >> 1); }
}

static int pages_of(int type, int cnt)
{
    int m = AREA_MAX[type - 1], p = cnt / m + ((cnt % m) ? 1 : 0);
    if (p < 1) p = 1;
    if (p > MAX_PAGES) p = MAX_PAGES;
    return p;
}

static int on_page(int type, int cnt, int page)
{
    int m = AREA_MAX[type - 1], n = cnt - page * m;
    if (n > m) n = m;
    if (n < 0) n = 0;
    return n;
}

/* ------------------------------------------------------------------ drawing */

static int cell_val(int t, int i)
{
    if (!T[t] || i < 0 || i >= T_n[t]) return 0;
    return T[t][i];
}

/* WID_GAWA (FLAG_GAWA_FT = 1): x in columns, wc columns, h pixels. col[0..4] = black, highlight, light, dark, COL6 */
static void gawa(int xc, int y, int wc, int h, const int c[5])
{
    int x1 = xc * 8, x2 = (xc + wc) * 8 - 1, i;
    for (i = 0; i < 5; i++) gfx_box(x1, y + i, x2, y + i, c[i]);                      /* top */
    gfx_box(x1, y + h - 5, x2, y + h - 5, c[4]);                                      /* bottom */
    gfx_box(x1, y + h - 4, x2, y + h - 4, c[1]);
    gfx_box(x1, y + h - 3, x2, y + h - 3, c[2]);
    gfx_box(x1, y + h - 2, x2, y + h - 2, c[3]);
    gfx_box(x1, y + h - 1, x2, y + h - 1, c[0]);
    for (i = 0; i < 5; i++) {
        gfx_box(x1 + i, y + i, x1 + i, y + h - 1 - i, c[i]);                          /* left */
        gfx_box(x2 - 4 + i, y + 4 - i, x2 - 4 + i, y + h - 5 + i, c[4 - i]);          /* right */
    }
}

static const int COL_NORMAL[5] = { 0, 15, 8, 7, COL6 };
static const int COL_BLINK[5]  = { 15, 15, 15, 15, 15 };

static void frame_fill(int xc, int y, int wc, int h)        /* BASE_MLUT_FLAME: checker, then the border */
{
    gfx_checker(xc * 8, y, (xc + wc) * 8 - 1, y + h - 1, 0, COL6);
    gawa(xc, y, wc, h, COL_NORMAL);
    wingrp_kazari(4, xc, y, wc, h, 15);         /* KAZA_PT_NUM 4, WID_KAZARI */
}

static void icons_open(void)
{
    u32 n = 0;
    u8 *d;
    if (g_icons_ok) return;
    memset(&g_icons, 0, sizeof(g_icons));
    d = fs_read("ICON.PT1", &n);
    if (!d) { plog("itemwin: ICON.PT1 not found"); return; }
    if (bank_append(&g_icons, d, n) == 0) g_icons_ok = 1;
    free(d);
}

static void icons_close(void)
{
    if (g_icons_ok) bank_clear(&g_icons);
    g_icons_ok = 0;
}

static void icon_put(int icon, int xc, int y)      /* ICON_PUT: 1..87 -> record icon-1; 98.. -> icon-98+87; others nothing */
{
    const Pat *pt;
    int rec;
    if (!g_icons_ok || icon <= 0 || (icon >= 88 && icon <= 97)) return;
    rec = (icon >= 98) ? icon - 98 + 87 : icon - 1;
    pt = bank_rec_pat(&g_icons, rec);
    if (pt && pt->pix) gfx_put(pt, xc * 8, y, 0);
}

static void put_text(int xc, int y, const char *s) { wingrp_text_or(xc * 8, y, s); }

static void put_param(int xc, int y, const char *label, int value)
{
    char b[64];
    snprintf(b, sizeof(b), "%s %+d", label ? label : "", value);
    put_text(xc, y, b);
}

/* draw the contents of the item cell at (x, y) for table index i (WID_FRAME_MULT_*) */
static void cell_content(int type, int x, int y, int i)
{
    int icon = cell_val(2, i), gold = cell_val(3, i), v1 = cell_val(5, i), v2 = cell_val(7, i);
    const char *name = bb_str((u16)cell_val(1, i));
    const char *t1 = bb_str((u16)cell_val(4, i)), *t2 = bb_str((u16)cell_val(6, i));
    char b[32];
    snprintf(b, sizeof(b), "%dG", gold);
    icon_put(icon, x + 1, y + 5);
    if (type == 1 || type == 5) {
        put_text(x + 5, y + 5, name);
        put_text(x + 5, y + 22, b);
        put_param(x + 1, y + 39, t1, v1);
        if (v2 != 0) put_param(x + 8, y + 39, t2, v2);
    } else if (type == 2) {
        put_text(x + 6, y + 5, name);
        if (t1 && t1[0]) { put_text(x + 6, y + 21, t1); }
        else put_text(x + 6, y + 22, b);
    } else if (type == 3) {
        put_text(x + 6, y + 5, name);
        put_text(x + 6, y + 22, b);
    } else {
        put_text(x + 6, y + 5, name);
        put_text(x + 6, y + 21, t1);
    }
}

/* ------------------------------------------------------------------ slots and saved areas */

static Slot g_slot[MAX_SLOTS + 5];
static int g_nslot;

static void add_slot(int kind, int x, int y, int w, int h)
{
    if (g_nslot >= (int)(sizeof(g_slot) / sizeof(g_slot[0]))) return;
    g_slot[g_nslot].kind = kind; g_slot[g_nslot].x = x; g_slot[g_nslot].y = y;
    g_slot[g_nslot].w = w; g_slot[g_nslot].h = h;
    g_nslot++;
}

static void back_free(void)
{
    int i;
    for (i = 0; i < g_nback; i++) pat_free(&g_back[i]);
    g_nback = 0;
    g_sel_back = -1;
}

/* the saved area of every shown box, in the order of ALL_AREA_BACK; g_back[i] matches g_slot[i] while i < g_nback
 * (cells first, then cancel, expand pair, function pair; a pair uses two entries and two slots) */
static void back_save_at(int x, int y, int w, int h)
{
    Pat p;
    if (g_nback >= (int)(sizeof(g_back) / sizeof(g_back[0]))) return;
    if (gfx_get(&p, x * 8, y, w * 8, h) != 0) memset(&p, 0, sizeof(p));
    g_back[g_nback++] = p;
}

static void back_load_one(int i)
{
    if (i < 0 || i >= g_nback || !g_back[i].pix) return;
    gfx_put(&g_back[i], g_back[i].xb * 8, g_back[i].y, 0);
}

static void back_load_all(void)                 /* BACK_LOAD: in reverse order */
{
    int i;
    for (i = g_nback - 1; i >= 0; i--) back_load_one(i);
    back_free();
}

static void box_caption(const Slot *s, const char *txt) { put_text(s->x + 1, s->y + 8, txt); }

static void draw_slot(int si, int hilite)
{
    const Slot *s = &g_slot[si];
    gawa(s->x, s->y, s->kind == K_ITEM ? cell_w(g_type) : BOX_DRAW_W, s->kind == K_ITEM ? cell_h(g_type) : BOX_H,
         hilite ? COL_BLINK : COL_NORMAL);
}

static const char *box_text(int kind)
{
    switch (kind) {
    case K_CANCEL: return "Cancel";
    case K_BACK:   return "Go back";
    case K_MORE:   return "More items";
    case K_FUNC0:  return "Weapon off";
    default:       return "Armor off";
    }
}

/* draw (or redraw after a page change) the item cells of the current page */
static void draw_page(void)
{
    int i, x, y, w = cell_w(g_type), h = cell_h(g_type);
    int base = g_page * g_per_page;
    for (i = 0; i < g_per_page; i++) back_load_one(i);                      /* clean cell areas, then the new ones */
    for (i = 0; i < g_on_page; i++) {
        loc_xy(g_type, g_cnt, i, &x, &y);
        frame_fill(x, y, w, h);
        cell_content(g_type, x, y, base + i);
    }
}

static void build_slots(void)
{
    int n = g_on_page, loc, x, y, i;
    g_nslot = 0;
    for (i = 0; i < n; i++) { loc_xy(g_type, g_cnt, i, &x, &y); add_slot(K_ITEM, x, y, cell_w(g_type), cell_h(g_type)); }
    loc = on_page(g_type, g_cnt, 0);        /* the boxes stay where page 0 put them (PAGE_RECMAX[0]) */
    if (g_cancel_shown) { loc_xy(g_type, g_cnt, loc, &x, &y); add_slot(K_CANCEL, x + 5, y + 6, BOX_W, BOX_H); loc++; }
    if (g_expand) {
        loc_xy(g_type, g_cnt, loc, &x, &y);
        add_slot(K_BACK, x + 5, y - 6, BOX_W, BOX_H);
        add_slot(K_MORE, x + 5, y - 6 + 34, BOX_W, BOX_H);
    }
    if (g_func_en) {
        add_slot(K_FUNC0, FUNC_X, FUNC_Y, BOX_W, BOX_H);
        add_slot(K_FUNC1, FUNC_X, FUNC_Y + 34, BOX_W, BOX_H);
    }
}

/* ALL_AREA_BACK + WIDSHOW + the boxes. cancel_ok = 0 forces the cancel box off (ITEMPRN 1) */
static void win_open(int type, int cancel_ok)
{
    int i, x, y;
    if (g_open) { back_load_all(); g_open = 0; }
    icons_close();
    if (type < 1 || type > 5) { plog("itemwin: window type %d", type); return; }
    g_type = type;
    g_cnt = (V_CNT && *V_CNT > 0) ? *V_CNT : 0;
    g_pages = pages_of(type, g_cnt);
    g_per_page = AREA_MAX[type - 1];
    if (!g_page_keep || g_page >= g_pages) g_page = 0;
    g_on_page = on_page(type, g_cnt, g_page);
    g_expand = g_pages > 1;
    g_cancel_shown = g_cancel_en && cancel_ok;
    back_free();
    for (i = 0; i < g_per_page; i++) { loc_xy(type, g_cnt, i, &x, &y); back_save_at(x, y, cell_w(type), cell_h(type)); }
    build_slots();
    for (i = 0; i < g_nslot; i++) {
        const Slot *s = &g_slot[i];
        if (s->kind == K_ITEM) continue;
        back_save_at(s->x, s->y, SAVE_W, SAVE_H);
    }
    icons_open();
    draw_page();
    for (i = 0; i < g_nslot; i++) {
        const Slot *s = &g_slot[i];
        if (s->kind == K_ITEM) continue;
        frame_fill(s->x, s->y, BOX_DRAW_W, BOX_H);
        box_caption(s, box_text(s->kind));
    }
    g_open = 1;
}

static void win_close(void)
{
    if (!g_open) return;
    back_load_all();
    icons_close();
    g_open = 0;
}

/* ------------------------------------------------------------------ pad selection */

static void blink(int si)
{
    int k;
    for (k = 0; k < 2; k++) {
        u32 t;
        draw_slot(si, 1);
        for (t = plat_ticks60() + BLINK_TICKS; (int)(plat_ticks60() - t) < 0;) plat_frame();
        draw_slot(si, 0);
        for (t = plat_ticks60() + BLINK_TICKS; (int)(plat_ticks60() - t) < 0;) plat_frame();
    }
}

/* nearest slot in direction (dx, dy), or -1 */
static int nav(int cur, int dx, int dy)
{
    int best = -1, bd = 0x7FFFFFFF, i;
    int cx = g_slot[cur].x * 8 + g_slot[cur].w * 4, cy = g_slot[cur].y + g_slot[cur].h / 2;
    for (i = 0; i < g_nslot; i++) {
        int sx, sy, ax, ay, d;
        if (i == cur) continue;
        sx = g_slot[i].x * 8 + g_slot[i].w * 4 - cx;
        sy = g_slot[i].y + g_slot[i].h / 2 - cy;
        ax = sx < 0 ? -sx : sx; ay = sy < 0 ? -sy : sy;
        if (dx > 0 && !(sx > 0 && ax >= ay / 2)) continue;
        if (dx < 0 && !(sx < 0 && ax >= ay / 2)) continue;
        if (dy > 0 && !(sy > 0 && ay >= ax / 2)) continue;
        if (dy < 0 && !(sy < 0 && ay >= ax / 2)) continue;
        d = dx ? ax + 2 * ay : ay + 2 * ax;
        if (d < bd) { bd = d; best = i; }
    }
    return best;
}

static void change_page(int delta, int *cur)
{
    int np = g_page + delta;
    if (np < 0 || np >= g_pages) return;
    if (*cur >= 0 && *cur < g_nslot) draw_slot(*cur, 0);
    g_page = np;
    g_on_page = on_page(g_type, g_cnt, g_page);
    draw_page();
    build_slots();
    *cur = g_on_page > 0 ? 0 : (g_nslot > 0 ? 0 : -1);
    if (*cur >= 0) draw_slot(*cur, 1);
}

/* the main loop; returns the ISITM value */
static int win_select_in(int *chosen_slot)
{
    int cur = g_nslot > 0 ? 0 : -1, nx, snapped = -1;
    *chosen_slot = -1;
    if (cur < 0) return -1;
    draw_slot(cur, 1);
    for (;;) {
        u32 e;
        int hx, hy;
        if (cur >= 0 && cur != snapped) {                        /* the cursor follows the pad's choice: middle of the box */
            snapped = cur;
            pointer_set(g_slot[cur].x * 8 + g_slot[cur].w * 4, g_slot[cur].y + g_slot[cur].h / 2);
        }
        plat_frame();
        e = plat_pressed();
        if (pointer_moved(&hx, &hy)) {                           /* the box under the pointer takes the highlight */
            int k;
            for (k = 0; k < g_nslot; k++)
                if (hx >= g_slot[k].x * 8 && hx < (g_slot[k].x + g_slot[k].w) * 8 && hy >= g_slot[k].y && hy < g_slot[k].y + g_slot[k].h) {
                    if (k != cur) { draw_slot(cur, 0); cur = k; snapped = k; draw_slot(cur, 1); }
                    break;
                }
        }
        if (e & PM2_BTN_LTRIGGER) { change_page(-1, &cur); if (cur < 0) return -1; continue; }
        if (e & PM2_BTN_RTRIGGER) { change_page(+1, &cur); if (cur < 0) return -1; continue; }
        nx = -1;
        if (e & PM2_BTN_UP) nx = nav(cur, 0, -1);
        else if (e & PM2_BTN_DOWN) nx = nav(cur, 0, 1);
        else if (e & PM2_BTN_LEFT) nx = nav(cur, -1, 0);
        else if (e & PM2_BTN_RIGHT) nx = nav(cur, 1, 0);
        if (nx >= 0) { draw_slot(cur, 0); cur = nx; draw_slot(cur, 1); continue; }
        if (e & PM2_BTN_CROSS) return -1;           /* WIDMAIN_3: the right button escapes whatever FLAG_CANCEL_EN says */
        if (e & PM2_BTN_CIRCLE) {
            switch (g_slot[cur].kind) {
            case K_ITEM:   blink(cur); *chosen_slot = cur; return g_page * g_per_page + cur;
            case K_CANCEL: blink(cur); return -1;
            case K_BACK:   change_page(-1, &cur); if (cur < 0) return -1; break;
            case K_MORE:   change_page(+1, &cur); if (cur < 0) return -1; break;
            case K_FUNC0:  blink(cur); return -2;
            default:       blink(cur); return -3;
            }
        }
    }
}

static int win_select(int *chosen_slot)
{
    int r;
    pointer_show(1);                                             /* MSCSRT: the item window runs with the mouse cursor */
    (void)pointer_moved(NULL, NULL);
    r = win_select_in(chosen_slot);
    pointer_show(0);                                             /* MSCSTP */
    return r;
}

/* ------------------------------------------------------------------ primitives */

static void set_result(int v) { if (V_ISITM) *V_ISITM = (s16)v; }

static void p_ITEMSLCT(void)
{
    int sl, r;
    win_open((s16)R_AX, 1);
    if (!g_open) { set_result(-1); return; }
    r = win_select(&sl);
    win_close();
    set_result(r);
}

static void p_ITEMST(void)
{
    int type = (s16)R_AX, sl, r, i, keep = -1;
    if (type == 99) {                           /* WIDMULT2NCLEAR: BACK_SLCT_LOAD */
        if (g_open) { if (g_sel_back >= 0) back_load_one(g_sel_back); back_free(); icons_close(); g_open = 0; }
        set_result(0);
        return;
    }
    win_open(type, 1);
    if (!g_open) { set_result(-1); return; }
    r = win_select(&sl);
    /* BACK_S_LOAD: everything is restored but the chosen cell */
    if (sl >= 0) keep = sl;
    for (i = g_nback - 1; i >= 0; i--) if (i != keep) back_load_one(i);
    g_sel_back = keep;
    if (keep < 0) { back_free(); g_open = 0; }
    icons_close();
    set_result(r);
}

static void p_ITEMPRN(void)
{
    switch ((s16)R_AX) {
    case 1: win_open((s16)R_BX, 0); icons_close(); break;
    case 2: win_close(); break;
    case 3: g_5x = (s16)R_BX; g_5y = (s16)R_CX; break;
    case 4: g_cancel_en = (s16)R_BX != 0; break;
    case 5: g_func_en = (s16)R_BX != 0; break;
    case 6: g_page_keep = (s16)R_BX != 0; g_page = 0; break;
    default: plog("ITEMPRN: sub function %d", (int)(s16)R_AX); break;
    }
}

static const PrimEntry TABLE[] = {
    { "ITEMPRN",  p_ITEMPRN },
    { "ITEMST",   p_ITEMST },
    { "ITEMSLCT", p_ITEMSLCT },
    { NULL, NULL }
};

static s16 *cells(const char *name, int *n)
{
    const Sym *s = symtab_find(name);
    if (!s || !s->is_data || s->size < 1) { if (n) *n = 0; return NULL; }
    if (n) *n = s->size;
    return &g_var[s->addr];
}

void itemwin_init(void)
{
    char nm[16];
    int i, bad = 0;
    for (i = 1; i <= 7; i++) {
        snprintf(nm, sizeof(nm), "ITEMID_TBL%d", i);
        T[i] = cells(nm, &T_n[i]);
        if (!T[i]) bad = 1;
    }
    T[0] = &g_zero; T_n[0] = 1;
    V_CNT = cells("ITEMID_CNT", &g_cnt_n);
    V_ISITM = cells("ISITM", NULL);
    if (bad || !V_CNT || !V_ISITM) plog("itemwin_init: ITEMID_TBL1..7 / ITEMID_CNT / ISITM INCOMPLETE");
    g_open = 0; g_nback = 0; g_icons_ok = 0; g_sel_back = -1;
    g_cancel_en = 1; g_func_en = 0; g_page_keep = 0; g_page = 0; g_5x = 54; g_5y = 120;
    symtab_bind(TABLE);
}
