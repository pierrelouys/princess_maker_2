/* girlwin.c - WWGIRL (WIDGIRL.ASM, PT_GIRL_* of PICTUER.ASM). See girlwin.h.
 *
 *   WWGIRL(1, age, body, face, breast, dress, dameg)  direct put with the given values
 *   WWGIRL(2)  put the girl from the script variables, put mode 1 (dissolve in the original)
 *   WWGIRL(3)  the same, put mode 0 (plain copy)
 *   WWGIRL(4)  only the back wall (room picture, or the bed wall when GIRL_DAMEG is 1), put mode 1
 *   WWGIRL(5)  the same, put mode 0
 *   WWGIRL(6)  answer in AX: the age of the body picture now shown (PIC_NOW_GIRL_BODY_AGE, 0 until the first full put)
 *   WWGIRL(7)  normal <-> damaged put with the smooth mode (the area the other picture leaves behind is cleaned)
 *   WWGIRL(8)  only the face, from P_NENREI and GIRL_FACE
 * Script variables read (GIRL_CHECK): P_NENREI (age), GIRL_BODY 1..2, GIRL_FACE 1..5, GIRL_BREAST 0..1, GIRL_DAMEG 0..1,
 * DRESS_NUM; ROOM_PIC chooses the picture on the wall (P001..P006).
 *
 * How the original draws. The girl is composed in a virtual VRAM area (ARA001, 38 columns x 400 lines) and then copied to
 * the screen at column 20, line 0. Every part is put with an offset of -20 columns, i.e. at its own stored origin
 * minus the area origin, so in screen terms each part simply lands at the origin stored in its PT1 record, clipped to the
 * area. This file does the same with a canvas that is a copy of the screen rectangle: parts are put at their own origins,
 * clipped to the canvas, and the canvas is put back. Order of parts, full girl (PT_GIRL_FULL):
 *   wall FRMMAINM (plain), the wall picture P00n at (46, 34), body GIRLaaAb, breast GIRLaaBb (when breast = 1), face
 *   GIRLaaFf, dress DRhXaaAb and dress breast DRhXaaBb (see the dress rules below); parts masked, wall not.
 *   aa = age 10..17, b = body 1..2, f = face 1..5, h = dress in hex.
 * Damaged girl (PT_GIRL_DAMEG): the area is 60 columns x 200 lines (screen columns 20..79, lines 200..399): the lower half
 * of the slabs FRMMAINM and FRMMAINR, then the sleeping girl GIRL10X1 (masked); copied to (20, 200).
 * Face only (PT_GIRL_FACEONLY): the face part over a copy of the screen rectangle columns 29..45, lines 0..175.
 * Smooth mode: after a normal put the lower half of FRMMAINR is put at (58, 200) before the copy; after a damaged put the
 * wall FRMMAINM and the wall picture are put over the screen first.
 *
 * Checks (CHECK_BODY, CHECK_DRESS, then the clamps of GIRL_PUT): at age 10 face 5 becomes 1; up to age 14 breast and dress
 * breast are 0; a dress of 0 or above 11 becomes 1; then per dress: dress body forced to 1 for dresses 1 3 5 6 7 9 10 11
 * (dress 2 only up to age 12), dress breast forced to 0 for 3 4 8 9 10, and the dress dropped (0) up to age 12 for 5 and 7,
 * 13 for 6 and 10, 14 for 8 and 11. Clamps: age 10..17, body 1..2, face 1..5, breast 0..1, dress 0..11, dress body 1..2,
 * dress breast 0..1. A dress of 2 with dress breast 1 draws only the dress breast.
 *
 * Deviations: the dissolve of the put mode 1 (OVLAP) and the fade out / in of the smooth mode (FEDOUT / FEDIN) are not
 * done: the picture is copied at once. A part file that does not exist for a combination is skipped (logged by the loader).
 * A function number outside 1..8 does nothing (the original falls into function 1). Not verified: nothing compiled into
 * the game or run.
 */
#include "girlwin.h"
#include "bb.h"
#include "gfx.h"
#include "loadscr.h"
#include "log.h"
#include "prims.h"
#include "pt1.h"
#include "symtab.h"

enum { PICMAX = 6, ROOM_PIC_X = 46, ROOM_PIC_Y = 34 };

/* WD_GIRL_* of WIDGIRL.ASM */
static int wd_age = 10, wd_body = 1, wd_face = 1, wd_breast = 0, wd_dameg = 0;
static int wd_dress = 0, wd_dress_body = 0, wd_dress_breast = 0;
static int g_now_body_age;      /* PIC_NOW_GIRL_BODY_AGE */
static int g_smooth;            /* GIRL_LL_MODE */

static int var_get(const char *name, int def)
{
    const Sym *s = symtab_find(name);
    return (s && s->is_data) ? (int)g_var[s->addr] : def;
}

static int clampi(int v, int lo, int hi) { return v < lo ? lo : (v > hi ? hi : v); }

/* ---------------------------------------------------------------- canvas: a copy of a screen rectangle */

/* A canvas is a rectangle of the screen that parts are put into, clipped to it. It used to be a CPU copy of the rectangle (gfx_get)
 * that was composed on and put back; the pixels of a saved area are not readable on the PSP (the GE keeps them), so the parts
 * are drawn straight on the target with gfx_put_clip(). Nothing is presented in between, so the result is the same. */
typedef struct { int x0, y0, w, h; } Cv;

static int cv_open(Cv *c, int xc, int y, int wc, int h)
{
    c->x0 = xc * 8; c->y0 = y; c->w = wc * 8; c->h = h;
    return 0;
}

/* put s at its own stored origin (screen coordinates), clipped to the canvas */
static void cv_put(Cv *c, const Pat *s, int masked)
{
    int clip[4];
    if (!s || !s->pix) return;
    clip[0] = c->x0; clip[1] = c->y0; clip[2] = c->x0 + c->w - 1; clip[3] = c->y0 + c->h - 1;
    gfx_put_clip(s, s->xb * 8, s->y, masked && s->mask != NULL, clip);
}

static void cv_close(Cv *c) { (void)c; }

/* load name.PT1 into a private bank, put its first image on the canvas and free it again */
static void put_file(Cv *c, const char *name, int masked)
{
    Bank b;
    memset(&b, 0, sizeof(b));
    if (prims_load_pt1(&b, name) == 0) cv_put(c, bank_rec_pat(&b, 0), masked);
    bank_clear(&b);
}

/* the same, straight onto the screen (the smooth mode cleaning) */
static void put_file_screen(const char *name, int masked)
{
    Bank b;
    const Pat *p;
    memset(&b, 0, sizeof(b));
    if (prims_load_pt1(&b, name) == 0 && (p = bank_rec_pat(&b, 0)) != NULL && p->pix)
        gfx_put(p, p->xb * 8, p->y, masked);
    bank_clear(&b);
}

/* The wall picture P00n has its own origin 0,0 in the file: it is put at PICMYROOMXX / PICMYROOMYY (46 columns, 34), as PIC(1) does,
 * not at the stored origin (which lies outside the canvas). */
static void put_room_pic_cv(Cv *c)
{
    int pic = var_get("ROOM_PIC", 0);
    char nm[8];
    Bank b;
    const Pat *p;
    if (pic < 0 || pic >= PICMAX) return;
    snprintf(nm, sizeof(nm), "P%03d", pic + 1);
    memset(&b, 0, sizeof(b));
    if (prims_load_pt1(&b, nm) == 0 && (p = bank_rec_pat(&b, 0)) != NULL && p->pix) {
        Pat q = *p;
        q.xb = ROOM_PIC_X; q.y = ROOM_PIC_Y;
        cv_put(c, &q, 0);
    }
    bank_clear(&b);
}

static void put_room_pic_screen(void)
{
    int pic = var_get("ROOM_PIC", 0);
    char nm[8];
    Bank b;
    const Pat *p;
    if (pic < 0 || pic >= PICMAX) return;
    snprintf(nm, sizeof(nm), "P%03d", pic + 1);
    memset(&b, 0, sizeof(b));
    if (prims_load_pt1(&b, nm) == 0 && (p = bank_rec_pat(&b, 0)) != NULL && p->pix)
        gfx_put(p, ROOM_PIC_X * 8, ROOM_PIC_Y, 0);
    bank_clear(&b);
}

/* ---------------------------------------------------------------- checks of WIDGIRL.ASM */

static void check_body(void)
{
    if (wd_age <= 10 && wd_face == 5) wd_face = 1;
    if (wd_age <= 14) { wd_breast = 0; wd_dress_breast = 0; }
}

static void check_dress(void)
{
    if ((u16)wd_dress > 11 || wd_dress == 0) wd_dress = 1;
    switch (wd_dress) {
    case 1:  wd_dress_body = 1; break;
    case 2:  if (wd_age <= 12) wd_dress_body = 1; break;
    case 3:  wd_dress_body = 1; wd_dress_breast = 0; break;
    case 4:  wd_dress_breast = 0; break;
    case 5:  wd_dress_body = 1; if (wd_age <= 12) wd_dress = 0; break;
    case 6:  wd_dress_body = 1; if (wd_age <= 13) wd_dress = 0; break;
    case 7:  wd_dress_body = 1; if (wd_age <= 12) wd_dress = 0; break;
    case 8:  wd_dress_breast = 0; if (wd_age <= 14) wd_dress = 0; break;
    case 9:  wd_dress_body = 1; wd_dress_breast = 0; break;
    case 10: wd_dress_body = 1; wd_dress_breast = 0; if (wd_age <= 13) wd_dress = 0; break;
    case 11: wd_dress_body = 1; if (wd_age <= 14) wd_dress = 0; break;
    }
}

/* GIRL_CHECK: take the values from the script variables */
static void girl_check(void)
{
    wd_age = var_get("P_NENREI", 10);
    wd_body = var_get("GIRL_BODY", 1);
    wd_face = var_get("GIRL_FACE", 1);
    wd_breast = var_get("GIRL_BREAST", 0);
    wd_dameg = var_get("GIRL_DAMEG", 0);
    wd_dress = var_get("DRESS_NUM", 0);
    wd_dress_body = wd_body;
    wd_dress_breast = wd_breast;
    check_body();
    check_dress();
}

/* ---------------------------------------------------------------- the pictures */

static void part_name(char *out, size_t n, const char *kind, int age, int sel)
{
    snprintf(out, n, "GIRL%02d%s%d", age, kind, sel);
}

static void put_girl_parts(Cv *c)
{
    char nm[16];
    part_name(nm, sizeof(nm), "A", wd_age, wd_body);
    put_file(c, nm, 1);
    if (wd_breast != 0) { part_name(nm, sizeof(nm), "B", wd_age, wd_body); put_file(c, nm, 1); }
    part_name(nm, sizeof(nm), "F", wd_age, wd_face);
    put_file(c, nm, 1);

    if (wd_dress == 2 && wd_dress_breast == 1) {
        snprintf(nm, sizeof(nm), "DR%XX%02dB%d", wd_dress, wd_age, wd_dress_body);
        put_file(c, nm, 1);
    } else {
        if (wd_dress != 0) {
            snprintf(nm, sizeof(nm), "DR%XX%02dA%d", wd_dress, wd_age, wd_dress_body);
            put_file(c, nm, 1);
        }
        if (wd_dress != 0 && wd_dress_breast != 0) {
            snprintf(nm, sizeof(nm), "DR%XX%02dB%d", wd_dress, wd_age, wd_dress_body);
            put_file(c, nm, 1);
        }
    }
}

/* PT_GIRL_WALL: the middle slab and the wall picture */
static void put_wall(Cv *c)
{
    put_file(c, "FRMMAINM", 0);
    put_room_pic_cv(c);
}

/* PT_GIRL_WALL60X: the lower halves of the middle and the right slab (the canvas clips to lines 200..399) */
static void put_wall60(Cv *c)
{
    put_file(c, "FRMMAINM", 0);
    put_file(c, "FRMMAINR", 0);
}

/* GIRL_DAMEG_CLR (smooth mode after a normal put): the lower half of the right slab, put on the screen before the copy */
static void clean_right_slab(void)
{
    Cv r;
    if (cv_open(&r, 58, 200, 22, 200) != 0) return;
    put_file(&r, "FRMMAINR", 0);
    cv_close(&r);
}

/* GIRL_NORMAL_CLR (smooth mode after a damaged put): the middle slab and the wall picture, put on the screen */
static void clean_middle_slab(void)
{
    put_file_screen("FRMMAINM", 0);
    put_room_pic_screen();
}

static void girl_full(void)
{
    Cv c;
    wd_age = clampi(wd_age, 10, 17);
    wd_body = clampi(wd_body, 1, 2);
    wd_face = clampi(wd_face, 1, 5);
    wd_breast = clampi(wd_breast, 0, 1);
    wd_dress = clampi(wd_dress, 0, 11);
    wd_dress_body = clampi(wd_dress_body, 1, 2);
    wd_dress_breast = clampi(wd_dress_breast, 0, 1);

    g_now_body_age = wd_age;
    if (cv_open(&c, 20, 0, 38, 400) != 0) return;
    put_wall(&c);
    put_girl_parts(&c);
    if (g_smooth) clean_right_slab();
    cv_close(&c);
}

static void girl_dameg(void)
{
    Cv c;
    /* The clean-up used to run after the parts were composed on the canvas copy and was then covered by the canvas put-back
     * inside the canvas rectangle. The parts are drawn straight on the screen now, so it runs first: outside the rectangle it
     * acts as before, inside it is covered by the parts (deviation: pixels the parts do not cover show the cleaned slab
     * instead of the old screen). */
    if (g_smooth) clean_middle_slab();
    if (cv_open(&c, 20, 200, 60, 200) != 0) return;
    put_wall60(&c);
    put_file(&c, "GIRL10X1", 1);                    /* PT_GIRL_SLEEP_BED */
    cv_close(&c);
}

/* GIRL_PUT */
static void girl_put(void)
{
    if (wd_dameg == 1) girl_dameg();
    else girl_full();
}

/* GIRL_PUT_FACEONLY */
static void girl_put_faceonly(void)
{
    Cv c;
    char nm[16];
    wd_age = clampi(var_get("P_NENREI", 10), 10, 17);
    wd_face = clampi(var_get("GIRL_FACE", 1), 1, 5);
    if (cv_open(&c, 29, 0, 17, 176) != 0) return;
    part_name(nm, sizeof(nm), "F", wd_age, wd_face);
    put_file(&c, nm, 1);
    cv_close(&c);
}

/* WID_GIRL_WALL: only the back wall (PT_GIRL_WALLX, or PT_GIRL_BEDX when GIRL_DAMEG is not 0) */
static void girl_wall(void)
{
    Cv c;
    if (var_get("GIRL_DAMEG", 0) != 0) {
        if (cv_open(&c, 20, 200, 60, 200) != 0) return;
        put_wall60(&c);
    } else {
        if (cv_open(&c, 20, 0, 38, 400) != 0) return;
        put_wall(&c);
    }
    cv_close(&c);
}

static void p_WWGIRL(void)
{
    int fn = (u16)R_AX;
    if (fn < 1 || fn > 8) return;
    if (fn == 6) { R_AX = (s16)g_now_body_age; return; }
    loadscr_release();
    prims_flush_text();

    switch (fn) {
    case 1:                                         /* WID_GIRL_DIRECT */
        wd_age = (s16)R_BX; wd_body = (s16)R_CX; wd_face = (s16)R_DX;
        wd_breast = (s16)R_SI; wd_dress = (s16)R_DI; wd_dameg = (s16)R_BP;
        wd_dress_body = wd_body; wd_dress_breast = wd_breast;
        check_body();
        check_dress();
        girl_put();
        break;
    case 2: case 3:                                 /* WID_GIRL_DRAW (put mode only changes the dissolve) */
        girl_check();
        girl_put();
        break;
    case 4: case 5:
        girl_wall();
        break;
    case 7:                                         /* WID_GIRL_SMOOTH */
        girl_check();
        g_smooth = 1;
        girl_put();
        g_smooth = 0;
        break;
    case 8:
        girl_put_faceonly();
        break;
    }
}

/* PIC(1..5) of KOSO4/PICTUER.ASM (PICTUR_01N .. PICTUR_05N), used next to WWGIRL:
 *   PIC(1, n)   my room picture n (file P001..P006, PICMAX = 6; n out of range does nothing), first pattern put at
 *               (PICMYROOMXX = 46 columns, PICMYROOMYY = 34) in pattern-put overlap mode 1 (a dissolve).
 *   PIC(2), (3) PT_GIRL_DAMEG / PT_GIRL_FULL with GIRL_LL_MODE = 1 (smooth); PIC(4), (5) the same direct.
 * PIC(2..5) draw with the values that WWGIRL(1) or WWGIRL(2) left in WD_*.
 * Deviation: the dissolve of PIC(1) is not done; the picture is put at once. */
void girlwin_pic(int fn, int n)
{
    loadscr_release();
    prims_flush_text();
    switch (fn) {
    case 1: {
        Bank b;
        const Pat *p;
        char nm[8];
        if (n < 0 || n >= PICMAX) return;
        snprintf(nm, sizeof(nm), "P%03d", n + 1);
        memset(&b, 0, sizeof(b));
        if (prims_load_pt1(&b, nm) == 0 && (p = bank_rec_pat(&b, 0)) != NULL && p->pix)
            gfx_put(p, ROOM_PIC_X * 8, ROOM_PIC_Y, 0);
        bank_clear(&b);
        break;
    }
    case 2: g_smooth = 1; girl_dameg(); g_smooth = 0; break;
    case 3: g_smooth = 1; girl_full(); g_smooth = 0; break;
    case 4: girl_dameg(); break;
    case 5: girl_full(); break;
    default: break;
    }
}

static const PrimEntry TABLE[] = {
    { "WWGIRL", p_WWGIRL },
    { NULL, NULL }
};

void girlwin_init(void)
{
    g_now_body_age = 0;
    g_smooth = 0;
    symtab_bind(TABLE);
}
