/* anime.c - the animation window WWANIME (KOSO4/WIDANIME.ASM, frames from WIDFREAM.ASM, called from BBCTOOL3.ASM).
 *
 * The scripts (SSEV022, SSBT02..18, SSARTS, SSCOOK, SSDANC, ...) open a framed window, load a background picture and
 * animation patterns into a pattern bank, then draw each frame into an off-screen "virtual VRAM" plane and copy it to
 * the screen: WWANIME(7|13|17, ...) put a pattern into the plane, WWANIME(5) copies the plane to the window.
 *
 *  1 open (save background, frame)      2 close (restore background)        3 load picture (bank 0, cleared)
 *  4 put BG (pattern 0 into the plane)  5 plane -> screen                   6 add-load patterns (current load bank)
 *  7 pattern put (masked) x,y,n         8 plane background area -> bank 6   9 close to bank 6
 * 10 set transfer offset/size x,y,sx,sy 11 load picture into bank           12 add-load patterns into bank
 * 13 pattern put from bank (masked)     14 open without frame               15 copy rect inside the plane
 * 16 open at location x,y (no save)     17 pattern put from bank, offset by the record origin
 * Types: 0 small (40x128 bytes/px at 4,200), 1 large (54x180 at 13,64), 2 large2 (same, picture base y 30).
 * Units: x in 8 pixel columns, y in pixels. Plane A (type 0) and plane B (types 1, 2) are separate.
 *
 * Deviations: the planes are 640x400 (the originals are 42 and 60 bytes wide); the corner ornaments of the frame are not
 * drawn (BASE_FLAME has none); BACKLOAD for the large types copies back whatever the script left in the plane at (0,0).
 * Waits (TMVST7, 2 ticks) are kept. After each pattern call the current pattern bank is the last bank the call used
 * (P_BANK), as in the original. Fn 9 puts record 0 of bank 6 (the original uses the stale NUM, set by the last GET). */
#include <stdlib.h>
#include <string.h>
#include "anime.h"
#include "bb.h"
#include "gfx.h"
#include "loadscr.h"
#include "log.h"
#include "platform.h"
#include "prims.h"
#include "pt1.h"
#include "symtab.h"
#include "wingrp.h"

enum { NTYPE = 3, BACK2_BANK = 6, ANIME_BANK = 0 };

static u8 g_plane[2][GFX_H][GFX_W];

static const int TBLXP[NTYPE] = { 4, 13, 13 },   TBLYP[NTYPE] = { 200, 64, 64 };
static const int TBLXL[NTYPE] = { 40, 54, 54 },  TBLYL[NTYPE] = { 128, 180, 180 };
static const int TBL_BSY1[NTYPE] = { 0, 0, 30 }, TBL_BSY2[NTYPE] = { 200, 0, 0 };
static const int TBL_WBG[NTYPE] = { 2, 2, 2 },   TBL_WCPY[NTYPE] = { 2, 2, 2 };

static int g_type;
static int g_ivx, g_ivy;            /* WIDIVEXP/YP: window area on the screen */
static int g_frx, g_fry;            /* frame origin */
static int g_bkx, g_bky, g_bkxl, g_bkyl;   /* saved background area */
static int g_movx, g_movy, g_movsx, g_movsy;   /* transfer offset and size */
static int g_bx1, g_by1, g_bx2, g_by2;      /* picture bases */
static int g_wbg = 5, g_wcrt = 5;
static int g_loadbank = ANIME_BANK;         /* LOADPAT_BANKNUM */

static u8 (*plane(void))[GFX_W] { return g_plane[g_type == 0 ? 0 : 1]; }

static void wait_since(u32 t0, int ticks)
{
    int rest = ticks - (int)(plat_ticks60() - t0);
    if (rest > 0) prims_wait_button(rest);
}

/* MOVEVR between byte-column rectangles; src/dst are planes or the screen */
static void move(u8 (*src)[GFX_W], int sx, int sy, u8 (*dst)[GFX_W], int dx, int dy, int wb, int h)
{
    int y, w = wb * 8;
    sx *= 8; dx *= 8;
    if (w <= 0 || h <= 0 || sx < 0 || dx < 0 || sy < 0 || dy < 0) return;
    if (sx + w > GFX_W) w = GFX_W - sx;
    if (dx + w > GFX_W) w = GFX_W - dx;
    if (sy + h > GFX_H) h = GFX_H - sy;
    if (dy + h > GFX_H) h = GFX_H - dy;
    if (w <= 0 || h <= 0) return;
    if (src == dst && dy > sy) { for (y = h - 1; y >= 0; y--) memmove(&dst[dy + y][dx], &src[sy + y][sx], (size_t)w); }
    else for (y = 0; y < h; y++) memmove(&dst[dy + y][dx], &src[sy + y][sx], (size_t)w);
    if (dst == gfx_fb) gfx_dirty = 1;
}

/* pattern put into the plane; clip = optional pixel rectangle (the PUTBG view) */
static void put_plane(const Pat *p, int x, int y, int masked, const int *clip)
{
    u8 (*pl)[GFX_W] = plane();
    int w, row, col;
    if (!p || !p->pix) return;
    w = p->wb * 8;
    for (row = 0; row < p->h; row++) {
        int dy = y + row;
        const u8 *src = p->pix + (size_t)row * (size_t)w;
        const u8 *msk = (masked && p->mask) ? p->mask + (size_t)row * (size_t)w : NULL;
        if (dy < 0 || dy >= GFX_H) continue;
        if (clip && (dy < clip[1] || dy > clip[3])) continue;
        for (col = 0; col < w; col++) {
            int dx = x + col;
            if (dx < 0 || dx >= GFX_W) continue;
            if (clip && (dx < clip[0] || dx > clip[2])) continue;
            if (msk && msk[col]) continue;
            pl[dy][dx] = src[col];
        }
    }
}

static Bank *bank(int n) { return prims_bank(n); }

static void load_into(int bn, const char *name, int clear)
{
    Bank *b = bank(bn);
    if (!b) return;
    prims_select_bank(bn);
    if (clear) bank_clear(b);
    if (name && name[0] && prims_load_pt1(b, name)) plog("WWANIME: '%s' not loaded", name);
}

static void open_no_frame(void)
{
    int t = g_type;
    g_ivx = TBLXP[t]; g_frx = g_ivx - 1; g_bkx = g_ivx - 1;
    g_ivy = TBLYP[t]; g_fry = g_ivy - 8; g_bky = g_ivy - 8;
    g_movsx = TBLXL[t]; g_bkxl = TBLXL[t] + 2;
    g_movsy = TBLYL[t]; g_bkyl = TBLYL[t] + 16;
    g_bx1 = 0; g_by1 = TBL_BSY1[t]; g_bx2 = 0; g_by2 = TBL_BSY2[t];
    g_wbg = TBL_WBG[t]; g_wcrt = TBL_WCPY[t];
    g_movx = g_movy = 0;
}

static void draw_frame(void)
{
    int small = (g_type == 0);
    wingrp_frame_normal(g_frx, g_fry, small ? 42 : 56, small ? 144 : 196);
}

static void backsave(void) { move(gfx_fb, g_bkx, g_bky, plane(), g_bx2, g_by2, g_bkxl, g_bkyl); }
static void backload(void) { move(plane(), g_bx2, g_by2, gfx_fb, g_bkx, g_bky, g_bkxl, g_bkyl); }

static void put_bg(void)
{
    u32 t0 = plat_ticks60();
    Bank *b = bank(g_loadbank);
    const Pat *p = b ? bank_rec_pat(b, 0) : NULL;
    int clip[4];
    clip[0] = (g_bx1 + g_movx) * 8;               clip[1] = g_by1 + g_movy;
    clip[2] = (g_bx1 + g_movx + g_movsx) * 8 - 1; clip[3] = g_by1 + g_movy + g_movsy - 1;
    prims_select_bank(g_loadbank);
    put_plane(p, (g_bx1 + g_movx) * 8, g_by1 + g_movy, 0, clip);
    wait_since(t0, g_wbg);
}

static void plane_to_crt(void)
{
    u32 t0 = plat_ticks60();
    move(plane(), g_bx1 + g_movx, g_by1 + g_movy, gfx_fb, g_ivx + g_movx, g_ivy + g_movy, g_movsx, g_movsy);
    wait_since(t0, g_wcrt);
}

/* masked pattern put, record n of bank bn at (x,y) in byte columns / pixels; ofs = offset by the record origin */
static void ptn_put(int bn, int x, int y, int n, int ofs)
{
    Bank *b = bank(bn);
    const Pat *p = b ? bank_rec_pat(b, n) : NULL;
    x += g_bx1; y += g_by1;
    prims_select_bank(bn);
    if (!p) return;
    if (ofs) put_plane(p, (p->xb + x) * 8, p->y + y, 1, NULL);
    else     put_plane(p, x * 8, y, 1, NULL);
}

static void p_WWANIME(void)
{
    int fn = (u16)R_AX, t = (u16)R_BX;
    int cx = (s16)R_CX, dx = (s16)R_DX, si = (s16)R_SI, di = (s16)R_DI, bp = (s16)R_BP, es = (s16)R_ES;
    const char *name = NULL;

    if (fn < 1 || fn > 17 || t >= NTYPE) return;
    loadscr_release();
    prims_flush_text();
    g_type = t;
    if (fn == 3 || fn == 6 || fn == 11 || fn == 12) name = bb_str((u16)R_SI);

    switch (fn) {
    case 1:  open_no_frame(); if (t == 0) backsave(); draw_frame(); break;
    case 2:  backload(); break;
    case 3:  g_loadbank = ANIME_BANK; load_into(ANIME_BANK, name, 1); break;
    case 4:  put_bg(); break;
    case 5:  plane_to_crt(); break;
    case 6:  load_into(g_loadbank, name, 0); break;
    case 7:  ptn_put(g_loadbank, cx, dx, si, 0); break;
    case 8: {                                       /* plane background area -> bank 6 record 0 */
        Bank *b = bank(BACK2_BANK);
        Pat pt;
        prims_select_bank(BACK2_BANK);
        if (!b) break;
        bank_clear(b);
        memset(&pt, 0, sizeof pt);
        pt.wb = g_bkxl; pt.h = g_bkyl; pt.xb = g_bx2; pt.y = g_by2;
        pt.pix = (u8 *)calloc((size_t)pt.wb * 8 * (size_t)pt.h, 1);
        if (!pt.pix) break;
        { int y; u8 (*pl)[GFX_W] = plane();
          for (y = 0; y < pt.h && g_by2 + y < GFX_H; y++)
              memcpy(pt.pix + (size_t)y * (size_t)pt.wb * 8, &pl[g_by2 + y][g_bx2 * 8], (size_t)pt.wb * 8); }
        if (bank_add_pat(b, &pt)) pat_free(&pt);
        break; }
    case 9: {                                       /* put bank 6 record 0 back at the saved background position */
        Bank *b = bank(BACK2_BANK);
        const Pat *p = b ? bank_rec_pat(b, 0) : NULL;
        prims_select_bank(BACK2_BANK);
        if (p && p->pix) gfx_put(p, g_bkx * 8, g_bky, 0);
        break; }
    case 10: g_movx = cx; g_movy = dx; g_movsx = si; g_movsy = di; break;
    case 11: g_loadbank = ANIME_BANK; load_into(cx, name, 1); break;
    case 12: load_into(cx, name, 0); g_loadbank = ANIME_BANK; break;
    case 13: ptn_put(cx, dx, si, di, 0); g_loadbank = ANIME_BANK; break;
    case 14: open_no_frame(); break;
    case 15: move(plane(), g_bx1 + cx, g_by1 + dx, plane(), g_bx1 + si, g_by1 + di, bp, es); break;
    case 16:
        open_no_frame();
        g_ivx = cx; g_frx = cx - 1; g_bkx = cx - 1;
        g_ivy = dx; g_fry = dx - 8; g_bky = dx - 8;
        draw_frame();
        break;
    case 17: ptn_put(cx, dx, si, di, 1); g_loadbank = ANIME_BANK; break;
    }
}

static const PrimEntry TABLE[] = {
    { "WWANIME", p_WWANIME },
    { NULL, NULL }
};

void anime_init(void)
{
    memset(g_plane, 0, sizeof g_plane);
    g_type = 0; g_loadbank = ANIME_BANK; g_wbg = g_wcrt = 5;
    open_no_frame();
    symtab_bind(TABLE);
}
