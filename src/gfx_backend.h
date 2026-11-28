/* gfx_backend.h - what gfx.c needs from the target's renderer. gfx.c keeps the palette, fade, font, glyph layout, target
 * bookkeeping, dirty flag and perf counters; a backend only draws. Exactly one backend is linked per target:
 *   src/gfx_cpu.c        generic target (SDL): indexed 640x400 planes in RAM, drawn by the CPU
 *   psp/src/gfx_ge.c     PSP: the Graphics Engine draws everything (docs/GE-RENDERER-PLAN.md); there is no CPU renderer there
 * `surf` is always a resolved surface id (GFX_SCREEN, GFX_VIRT, GFX_PLANE_A, GFX_PLANE_B); GFX_CUR never reaches a backend.
 * A backend clips to the 640x400 surface itself. Colours are palette indices 0..15. */
#ifndef PM2_GFX_BACKEND_H
#define PM2_GFX_BACKEND_H
#include "gfx.h"

enum { GFXB_ROP_COPY = 0, GFXB_ROP_OR = 1 };

void gfxb_pix_free(const u8 *pix);                      /* a Pat's pixel memory is about to be freed (texture caches drop it) */
void gfxb_init(void);                                   /* all surfaces to colour 0 */
void gfxb_clear(int surf, int color);
void gfxb_box(int surf, int x1, int y1, int x2, int y2, int color);                 /* inclusive */
void gfxb_put(int surf, const Pat *p, int x, int y, int masked, const int *clip);   /* clip NULL or {x1,y1,x2,y2} inclusive */
int  gfxb_get(int surf, Pat *out, int x_px, int y, int w_px, int h);                /* 0 = ok */
void gfxb_copy(int ssurf, int sx, int sy, int dsurf, int dx, int dy, int w, int h);
void gfxb_copy_masked(int ssurf, int sx, int sy, int dsurf, int dx, int dy, int w, int h, const u8 m4[4]);
void gfxb_checker(int surf, int x1, int y1, int x2, int y2, int c_odd, int c_even);
void gfxb_box_xor(int surf, int x1, int y1, int x2, int y2, int mask);
int  gfxb_pixel(int surf, int x, int y);
void gfxb_bits_put(int surf, const u8 *src, int stride, int w, int h, int dx, int dy, int bitmask, int on, int off);
/* One glyph: w = 8 (rows[0..15], one byte per row, bit 7 = left pixel) or w = 16 (rows[0..31], two bytes per row).
 * The pointer is stable for the life of the font (a backend may key a glyph cache on it). rop COPY: glyph pixels = color,
 * the rest untouched. rop OR: glyph pixels = old | color. */
void gfxb_glyph(int surf, int x, int y, const u8 *rows, int w, int color, int rop);

#endif
