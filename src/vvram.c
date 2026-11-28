/* vvram.c - virtual VRAM for PIC 8..13.
 *  8: screen -> virtual rect   9: virtual -> screen rect   10: virtual -> virtual rect
 *     args BX,CX = source x (byte columns), y; DX,SI = dest x, y; DI,BP = size x (bytes), y.
 * 11: drawing target = virtual plane   12: drawing target = screen again
 * 13: OVLAP dissolve of a virtual rect onto the screen (same args as 8..10).
 * Deviation: the original virtual plane is 40 bytes wide (320 px); here it is a full 640x400 buffer.
 * 11 makes the virtual plane the drawing target (gfx_set_target) and 12 makes the screen the target again; the screen
 * keeps being what is shown meanwhile (the old code swapped the pixels, so it showed the plane while it was the target). */
#include <string.h>
#include "vvram.h"
#include "bb.h"
#include "gfx.h"
#include "platform.h"
#include "prims.h"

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

static void move(int src, int dst, const Rect *r)
{
    if (r->w <= 0 || r->h <= 0) return;
    gfx_copy(src, r->sx, r->sy, dst, r->dx, r->dy, r->w, r->h);
}

/* the screen is what is shown; the virtual plane is a surface of its own. While it is the drawing target, "screen" in
 * the calls below is still the shown screen and "virtual" is the plane being drawn to. */
static int screen(void) { return GFX_SCREEN; }
static int virt(void)   { return GFX_VIRT; }

static void dissolve(const Rect *r)
{
    u8 mp[4], mp2[4], MORG = 0x88;
    int outer, inner, i;
    if (r->w <= 0 || r->h <= 0) return;
    for (i = 0; i < 4; i++) mp[i] = mp2[i] = MORG;      /* MORG = 10001000b, all four bytes */
    for (outer = 0; outer < 4; outer++) {
        for (inner = 0; inner < 4; inner++) {
            prims_wait_button(6);                        /* OVLP_TIME = 6 ticks */
            /* every row uses the mask byte rotated once more than the row above (see gfx_copy_masked) */
            gfx_copy_masked(virt(), r->sx, r->sy, screen(), r->dx, r->dy, r->w, r->h, mp);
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
        if (!g_on) { gfx_set_target(GFX_VIRT); g_on = 1; }
        break;
    case 12:
        if (g_on) { gfx_set_target(GFX_SCREEN); g_on = 0; gfx_dirty = 1; }
        break;
    case 13: clip(&r); dissolve(&r); break;
    default: break;
    }
}
