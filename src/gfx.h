/* gfx.h - logical 640x400 indexed-colour screen (16 colours) and drawing helpers. */
#ifndef PM2_GFX_H
#define PM2_GFX_H
#include "common.h"
#include "pt1.h"

extern u32 gfx_clut[256];       /* ABGR8888 (16-byte aligned), entries 16..255 are black */
extern int gfx_dirty;           /* the shown screen changed (set by every drawing call on the screen target; modules may set it too) */

void gfx_init(void);
void gfx_clear(int color);
void gfx_put(const Pat *p, int x, int y, int masked);          /* x,y in pixels */
int  gfx_get(Pat *out, int x_px, int y, int w_px, int h);       /* snapshot of the screen */
void gfx_box(int x1, int y1, int x2, int y2, int color);        /* inclusive, pixels */
void gfx_hline(int x1, int x2, int y, int color);
void gfx_text(int x, int y, const char *s, int color, int outline);
int  gfx_text_w(const char *s);
void gfx_text_mask(int x, int y, const char *s, u8 *dst, int w, int h);   /* glyph pixels = 1 in a byte buffer, not the screen */

/* Drawing surfaces. Every drawing call above (gfx_put, gfx_box, gfx_text, gfx_clear, gfx_get, ...) and every call below that
 * does not name a surface works on the current target. The screen is the surface that is shown. The others are off-screen
 * 640x400 planes (virtual VRAM of PIC 8..13, the animation planes of WWANIME). Nothing outside gfx.c / the target's
 * backend (gfx_backend.h) may touch pixel memory: all drawing goes through these calls, so a target can keep the surfaces anywhere
 * (the PSP keeps them on the GE). */
enum { GFX_CUR = -1, GFX_SCREEN = 0, GFX_VIRT, GFX_PLANE_A, GFX_PLANE_B, GFX_NSURF };
int  gfx_set_target(int surf);                                   /* returns the previous target; GFX_CUR just returns it */
void gfx_copy(int ssurf, int sx, int sy, int dsurf, int dx, int dy, int w, int h);   /* pixel rectangle, clipped, overlap safe */
void gfx_copy_masked(int ssurf, int sx, int sy, int dsurf, int dx, int dy, int w, int h, const u8 m4[4]);   /* dissolve step, see gfx.c */
void gfx_put_clip(const Pat *p, int x, int y, int masked, const int clip[4]);    /* gfx_put limited to clip = {x1, y1, x2, y2} inclusive */
void gfx_checker(int x1, int y1, int x2, int y2, int c_odd, int c_even);        /* inclusive; colour c_odd where (x + y) is odd */
void gfx_box_xor(int x1, int y1, int x2, int y2, int mask);                      /* inclusive; pixel ^= mask */
int  gfx_pixel(int x, int y);                                                    /* palette index at a pixel of the target, 0 outside */
void gfx_text_or(int x, int y, const char *s, int color);                        /* glyph pixels become (old | color), the rest stays */
/* dst = (dst & ~bitmask) | (src nonzero ? on : off), per pixel; src = NULL counts as all zero; src is a w x h byte array
 * with row pitch `stride` (CPU memory, read by the caller's data only). on/off must lie inside bitmask. */
void gfx_bits_put(const u8 *src, int stride, int w, int h, int dx, int dy, int bitmask, int on, int off);

/* palette */
void gfx_default_palette(void);
void gfx_hsb_palette(const u16 hsb[48], u8 out[16][3]);         /* PLTSET record -> RGB */
void gfx_palette_entry(int idx, int hue, int sat, int bright);   /* one hardware colour */
void gfx_palette_set(const u8 pal[16][3]);                      /* new base palette */
const u8 (*gfx_palette_get(void))[3];
void gfx_set_fade(int level256, int white256);                   /* 256 = normal / 0 = none */

/* font (8x8 ANK glyphs read from PM2.EXE, drawn 8x16) */
int  font_load(const char *exe_name);
int  font_ready(void);

#endif
