/* gfx.h - logical 640x400 indexed-colour screen (16 colours) and drawing helpers. */
#ifndef PM2_GFX_H
#define PM2_GFX_H
#include "common.h"
#include "pt1.h"

extern u8  gfx_fb[GFX_H][GFX_W];
extern u32 gfx_clut[256];       /* ABGR8888 (16-byte aligned), entries 16..255 are black */
extern int gfx_dirty;

void gfx_init(void);
void gfx_clear(int color);
void gfx_put(const Pat *p, int x, int y, int masked);          /* x,y in pixels */
int  gfx_get(Pat *out, int x_px, int y, int w_px, int h);       /* snapshot of the screen */
void gfx_box(int x1, int y1, int x2, int y2, int color);        /* inclusive, pixels */
void gfx_hline(int x1, int x2, int y, int color);
void gfx_text(int x, int y, const char *s, int color, int outline);
int  gfx_text_w(const char *s);
void gfx_text_mask(int x, int y, const char *s, u8 *dst, int w, int h);   /* glyph pixels = 1 in a byte buffer, not the screen */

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
