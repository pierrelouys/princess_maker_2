/* vvram.c - virtual VRAM for PIC 8..13.
 *  8: screen -> virtual rect   9: virtual -> screen rect   10: virtual -> virtual rect
 *     args BX,CX = source x (byte columns), y; DX,SI = dest x, y; DI,BP = size x (bytes), y.
 * 11: drawing target = virtual plane   12: drawing target = screen again
 * 13: OVLAP dissolve of a virtual rect onto the screen (same args as 8..10).
 * Deviation: the original virtual plane is 40 bytes wide (320 px); here it is a full 640x400 buffer.
 * Drawing code always writes gfx_fb, so 11 swaps the virtual contents into gfx_fb (screen kept aside) and 12 swaps back. */
#include <string.h>
#include "vvram.h"
#include "bb.h"
#include "gfx.h"
#include "platform.h"
#include "prims.h"

static u8 g_virt[GFX_H][GFX_W];
static u8 g_save[GFX_H][GFX_W];
static int g_on;                 /* 1 while the drawing target is the virtual plane */

typedef struct { int sx, sy, dx, dy, w, h; } Rect;

static void clip(Rect *r)
{
    r->sx *= 8; r->dx *= 8; r->w *= 8;
    if (r->w < 0 || r->h < 0) { r->w = r->h = 0; return; }
    if (r->sx < 0 || r->dx < 0 || r->sy < 0 || r->dy < 0) { r->w = r->h = 0; return; }
    if (r->sx + r->w > GFX_W) r->w = GFX_W - r->sx;
    if (r->dx + r->w > GFX_W) r->w = GFX_W - r->dx;
    if (r->sy + r->h > GFX_H) r->h = GFX_H - r->sy;
    if (r->dy + r->h > GFX_H) r->h = GFX_H - r->dy;
}

static void move(u8 (*src)[GFX_W], u8 (*dst)[GFX_W], const Rect *r)
{
    int y;
    if (r->w <= 0 || r->h <= 0) return;
    if (src == dst && r->dy > r->sy) {                 /* overlapping: copy bottom-up */
        for (y = r->h - 1; y >= 0; y--) memmove(&dst[r->dy + y][r->dx], &src[r->sy + y][r->sx], (size_t)r->w);
    } else {
        for (y = 0; y < r->h; y++) memmove(&dst[r->dy + y][r->dx], &src[r->sy + y][r->sx], (size_t)r->w);
    }
}

/* the screen is what is shown: while the virtual plane is the target, the screen copy lives in g_save */
static u8 (*screen(void))[GFX_W] { return g_on ? g_save : gfx_fb; }
static u8 (*virt(void))[GFX_W]   { return g_on ? gfx_fb : g_virt; }

static void dissolve(const Rect *r)
{
    u8 mp[4], mp2[4], MORG = 0x88;
    int outer, inner, y, x, i;
    u8 (*S)[GFX_W] = virt();
    u8 (*D)[GFX_W] = screen();
    for (i = 0; i < 4; i++) mp[i] = mp2[i] = MORG;      /* MORG = 10001000b, all four bytes */
    mp[0] = mp[1] = mp[2] = mp[3] = MORG;
    for (outer = 0; outer < 4; outer++) {
        for (inner = 0; inner < 4; inner++) {
            u8 m[4];
            memcpy(m, mp, 4);
            prims_wait_button(6);                        /* OVLP_TIME = 6 ticks */
            for (y = 0; y < r->h; y++) {
                u8 mask = m[0];
                if (mask) {
                    for (x = 0; x < r->w; x++) {
                        int bit = 0x80 >> (x & 7);       /* byte-aligned: bit 7 = leftmost pixel */
                        if (mask & bit) D[r->dy + y][r->dx + x] = S[r->sy + y][r->sx + x];
                    }
                }
                { u8 t = m[0]; m[0] = m[1]; m[1] = m[2]; m[2] = m[3]; m[3] = t; }
                for (i = 0; i < 4; i++) m[i] = (u8)((m[i] >> 1) | (m[i] << 7));
            }
            { u8 t = mp2[0]; mp2[0] = mp2[1]; mp2[1] = mp2[2]; mp2[2] = mp2[3]; mp2[3] = t; }
            memcpy(mp, mp2, 4);
            gfx_dirty = 1;
        }
        mp2[0] = (u8)((mp2[0] >> 1) | (mp2[0] << 7));
        memcpy(mp, mp2, 4);
    }
    gfx_dirty = 1;
}

void vvram_pic(int fn)
{
    Rect r;
    r.sx = R_BX; r.sy = R_CX; r.dx = R_DX; r.dy = R_SI; r.w = R_DI; r.h = R_BP;
    switch (fn) {
    case 8:  clip(&r); move(screen(), virt(), &r); break;
    case 9:  clip(&r); move(virt(), screen(), &r); gfx_dirty = 1; break;
    case 10: clip(&r); move(virt(), virt(), &r); break;
    case 11:
        if (!g_on) { memcpy(g_save, gfx_fb, sizeof g_save); memcpy(gfx_fb, g_virt, sizeof g_virt); g_on = 1; }
        break;
    case 12:
        if (g_on) { memcpy(g_virt, gfx_fb, sizeof g_virt); memcpy(gfx_fb, g_save, sizeof g_save); g_on = 0; gfx_dirty = 1; }
        break;
    case 13: clip(&r); dissolve(&r); break;
    default: break;
    }
}
