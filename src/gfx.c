/* gfx.c - software drawing into the indexed frame buffer. */
#include "perf.h"
#include "gfx.h"
#include "fs.h"
#include "gaiji.h"

extern const u8 g_font_fallback[96 * 8];
static u8 g_font[96 * 8];
static int g_font_ok;

/* The 640x400 screen is drawn onto the 480x272 PSP display at about 0.68x with linear filtering, so an
 * 8 px cell is about 5 px wide. In the stock glyphs the middle stem of m and w is one pixel between one
 * pixel gaps and vanishes, so m reads as n. Stem pattern 01101101 keeps all three stems visible. */
static void font_patch(void)
{
    static const u8 GM[8] = { 0x00, 0x00, 0x7F, 0x6D, 0x6D, 0x6D, 0x6D, 0x00 };
    static const u8 GW[8] = { 0x00, 0x00, 0x6D, 0x6D, 0x6D, 0x6D, 0x7F, 0x00 };
    memcpy(g_font + ('m' - 0x20) * 8, GM, 8);
    memcpy(g_font + ('w' - 0x20) * 8, GW, 8);
}
u8  gfx_fb[GFX_H][GFX_W] __attribute__((aligned(16)));   /* the screen surface */
u32 gfx_clut[256] __attribute__((aligned(16)));
int gfx_dirty = 1;

/* The off-screen surfaces (GFX_VIRT, GFX_PLANE_A, GFX_PLANE_B) and the current drawing target. */
static u8 g_surf_mem[GFX_NSURF - 1][GFX_H][GFX_W];
static u8 (*g_tgt)[GFX_W] = gfx_fb;
static int g_tgt_id = GFX_SCREEN;
#define DIRTY() do { if (g_tgt_id == GFX_SCREEN) gfx_dirty = 1; } while (0)

static u8 (*surf_ptr(int id))[GFX_W]
{
    if (id == GFX_CUR) return g_tgt;
    if (id <= GFX_SCREEN || id >= GFX_NSURF) return gfx_fb;
    return g_surf_mem[id - 1];
}

int gfx_set_target(int surf)
{
    int prev = g_tgt_id;
    if (surf == GFX_CUR || surf < 0 || surf >= GFX_NSURF) return prev;
    g_tgt_id = surf;
    g_tgt = surf_ptr(surf);
    return prev;
}

static u8  g_base[16][3];
static int g_level = 256, g_white = 0;

/* PC-AT/VGA default palette recovered earlier for the PT1 viewer (docs/resource-formats.md). */
static const u8 DEFAULT_PAL[16][3] = {
    {0x00,0x00,0x00},{0xDF,0xEF,0xFF},{0xBA,0xCF,0xFF},{0x86,0x9A,0xEF},
    {0x51,0x51,0xAA},{0x24,0x24,0x86},{0x00,0x00,0x51},{0x65,0x65,0x65},
    {0xCB,0xCB,0xCB},{0xDF,0x34,0x00},{0x00,0x00,0xFF},{0xAE,0x9A,0xFF},
    {0x00,0xCB,0x00},{0xEF,0xCF,0x45},{0x00,0xEF,0xFF},{0xFF,0xFF,0xFF}
};

static void hsb_rgb(int h, int s, int v, u8 *r, u8 *g, u8 *b);

static void refresh(void)
{
    int i;
    for (i = 0; i < 16; i++) {
        int c[3], k;
        for (k = 0; k < 3; k++) {
            int v = g_base[i][k] * g_level / 256;
            v += (255 - v) * g_white / 256;
            if (v < 0) v = 0;
            if (v > 255) v = 255;
            c[k] = v;
        }
        gfx_clut[i] = 0xFF000000u | ((u32)c[2] << 16) | ((u32)c[1] << 8) | (u32)c[0];
    }
    for (i = 16; i < 256; i++) gfx_clut[i] = 0xFF000000u;
    gfx_dirty = 1;
}

void gfx_init(void)
{
    memset(gfx_fb, 0, sizeof(gfx_fb));
    memset(g_surf_mem, 0, sizeof(g_surf_mem));
    g_tgt = gfx_fb; g_tgt_id = GFX_SCREEN;
    gfx_default_palette();
    memcpy(g_font, g_font_fallback, sizeof(g_font));    /* text works before any game file is read */
    font_patch();
    g_font_ok = 1;
}

void gfx_default_palette(void) { gfx_palette_set(DEFAULT_PAL); }

void gfx_palette_set(const u8 pal[16][3])
{
    memcpy(g_base, pal, sizeof(g_base));
    refresh();
}

void gfx_palette_entry(int idx, int hue, int sat, int bright)
{
    if (idx < 0 || idx > 15) return;
    hsb_rgb(hue, sat, bright, &g_base[idx][0], &g_base[idx][1], &g_base[idx][2]);
    refresh();
}

const u8 (*gfx_palette_get(void))[3] { return (const u8 (*)[3])g_base; }

void gfx_set_fade(int level256, int white256)
{
    g_level = level256;
    g_white = white256;
    refresh();
}

/* DOS/V build: the palette goes through the 6 bit VGA DAC (0..63), shown as 8 bit by (v << 2) | (v >> 4). Checked against a
 * DOS screenshot of the status screen: the DOS colours 81, 134, 170, 239, 203, 223 ... are these values, not the 4 bit
 * multiples of 17 of the PC-98 palette (85, 136, 170, 238, 204, 221 ...). */
static int quant(float c)
{
    int q = (int)(c * 63.0f + 0.5f);
    if (q < 0) q = 0;
    if (q > 63) q = 63;
    return (q << 2) | (q >> 4);
}

static void hsb_rgb(int h, int s, int v, u8 *r, u8 *g, u8 *b)
{
    float H, S = (float)s / 100.0f, V = (float)v / 100.0f, f, p, q, t, R = 0, G = 0, B = 0;
    int i;

    if (S > 1.0f) S = 1.0f;
    if (V > 1.0f) V = 1.0f;
    h %= 360;
    if (h < 0) h += 360;
    H = (float)h / 60.0f;
    i = (int)H;
    f = H - (float)i;
    p = V * (1.0f - S);
    q = V * (1.0f - S * f);
    t = V * (1.0f - S * (1.0f - f));
    switch (i) {
    case 0: R = V; G = t; B = p; break;
    case 1: R = q; G = V; B = p; break;
    case 2: R = p; G = V; B = t; break;
    case 3: R = p; G = q; B = V; break;
    case 4: R = t; G = p; B = V; break;
    default: R = V; G = p; B = q; break;
    }
    *r = (u8)quant(R); *g = (u8)quant(G); *b = (u8)quant(B);
}

/* Record layout (PLTTBL.ASM): L half {hue[8], contrast[8], brightness[8]}, then H half.
 * Hardware slot for each of the 16 entries: PHDP0L = 0,9..15 then PHDP0H = 8,1..7. */
void gfx_hsb_palette(const u16 hsb[48], u8 out[16][3])
{
    static const u8 HARD[16] = { 0, 9, 10, 11, 12, 13, 14, 15, 8, 1, 2, 3, 4, 5, 6, 7 };
    int j;
    for (j = 0; j < 16; j++) {
        int half = j >> 3, k = j & 7, base = half * 24;
        hsb_rgb(hsb[base + k], hsb[base + 8 + k], hsb[base + 16 + k],
                &out[HARD[j]][0], &out[HARD[j]][1], &out[HARD[j]][2]);
    }
}

static void gfx_clear_impl(int color)
{
    memset(g_tgt, color & 15, sizeof(gfx_fb));
    DIRTY();
}

static void gfx_put_impl(const Pat *p, int x, int y, int masked, const int *clip)
{
    int w, row, col, x0, x1, y0, y1;
    if (!p || !p->pix) return;
    w = p->wb * 8;
    x0 = x < 0 ? -x : 0;
    y0 = y < 0 ? -y : 0;
    x1 = (x + w > GFX_W) ? GFX_W - x : w;
    y1 = (y + p->h > GFX_H) ? GFX_H - y : p->h;
    if (clip) {                                   /* clip = {x1, y1, x2, y2} inclusive, in screen pixels */
        if (x0 < clip[0] - x) x0 = clip[0] - x;
        if (y0 < clip[1] - y) y0 = clip[1] - y;
        if (x1 > clip[2] - x + 1) x1 = clip[2] - x + 1;
        if (y1 > clip[3] - y + 1) y1 = clip[3] - y + 1;
    }
    for (row = y0; row < y1; row++) {
        const u8 *src = p->pix + (size_t)row * (size_t)w;
        const u8 *msk = (masked && p->mask) ? p->mask + (size_t)row * (size_t)w : NULL;
        u8 *dst = &g_tgt[y + row][0];
        if (msk) {
            for (col = x0; col < x1; col++)
                if (!msk[col]) dst[x + col] = src[col];
        } else {
            for (col = x0; col < x1; col++) dst[x + col] = src[col];
        }
    }
    DIRTY();
}

static int gfx_get_impl(Pat *out, int x_px, int y, int w_px, int h)
{
    int row;
    memset(out, 0, sizeof(*out));
    if (w_px <= 0 || h <= 0) return -1;
    w_px = (w_px + 7) & ~7;
    out->pix = (u8 *)calloc((size_t)w_px * (size_t)h, 1);
    if (!out->pix) return -1;
    out->xb = x_px / 8; out->y = y; out->wb = w_px / 8; out->h = h;
    for (row = 0; row < h; row++) {
        int sy = y + row, col;
        if (sy < 0 || sy >= GFX_H) continue;
        for (col = 0; col < w_px; col++) {
            int sx = x_px + col;
            if (sx >= 0 && sx < GFX_W) out->pix[(size_t)row * (size_t)w_px + (size_t)col] = g_tgt[sy][sx];
        }
    }
    return 0;
}

static void gfx_box_impl(int x1, int y1, int x2, int y2, int color)
{
    int y, x;
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 >= GFX_W) x2 = GFX_W - 1;
    if (y2 >= GFX_H) y2 = GFX_H - 1;
    for (y = y1; y <= y2; y++)
        for (x = x1; x <= x2; x++) g_tgt[y][x] = (u8)(color & 15);
    DIRTY();
}

static void gfx_text_impl(int x, int y, const char *s, int color, int outline);   /* defined with the font code below */

void gfx_clear(int color) { PERF_ENTER(PF_BLIT); gfx_clear_impl(color); PERF_LEAVE(); }

void gfx_put(const Pat *p, int x, int y, int masked)
{
    PERF_ENTER(PF_BLIT);
    if (p && p->pix) { PERF_COUNT(PC_BLITS, 1); PERF_COUNT(PC_PIXELS, (u32)(p->wb * 8) * (u32)p->h); }
    gfx_put_impl(p, x, y, masked, NULL);
    PERF_LEAVE();
}

void gfx_put_clip(const Pat *p, int x, int y, int masked, const int clip[4])
{
    PERF_ENTER(PF_BLIT);
    if (p && p->pix) { PERF_COUNT(PC_BLITS, 1); PERF_COUNT(PC_PIXELS, (u32)(p->wb * 8) * (u32)p->h); }
    gfx_put_impl(p, x, y, masked, clip);
    PERF_LEAVE();
}

int gfx_get(Pat *out, int x_px, int y, int w_px, int h)
{
    int r;
    PERF_ENTER(PF_BLIT);
    r = gfx_get_impl(out, x_px, y, w_px, h);
    PERF_LEAVE();
    return r;
}

void gfx_box(int x1, int y1, int x2, int y2, int color)
{
    PERF_ENTER(PF_BLIT);
    gfx_box_impl(x1, y1, x2, y2, color);
    PERF_LEAVE();
}

void gfx_text(int x, int y, const char *s, int color, int outline)
{
    PERF_ENTER(PF_TEXT);
    gfx_text_impl(x, y, s, color, outline);
    PERF_LEAVE();
}

void gfx_hline(int x1, int x2, int y, int color) { gfx_box(x1, y, x2, y, color); }

/* ---- font ------------------------------------------------------------ */
int font_ready(void) { return g_font_ok; }

static u8 g_font16[96 * 16];
static int g_font16_ok;

int font_load(const char *exe_name)
{
    static const u8 BANG[8] = { 0x20, 0x70, 0x70, 0x20, 0x20, 0x00, 0x60, 0x00 };
    static const u8 CAPA[8] = { 0x18, 0x3C, 0x66, 0x66, 0x7E, 0x66, 0x66, 0x00 };
    u32 n = 0, i;
    int found = 0;
    u8 *d = fs_read_loose(exe_name, &n);

    if (!d) return -1;      /* built-in glyphs stay */
    /* ASCII table in PM2.EXE: '!' at +1 glyph, 'A' at +33 glyphs from the space glyph. */
    for (i = 8; i + 8 * 96 <= n; i++) {
        if (d[i] == BANG[0] && memcmp(d + i, BANG, 8) == 0 && memcmp(d + i + 32 * 8, CAPA, 8) == 0) {
            memcpy(g_font, d + i - 8, sizeof(g_font));
            font_patch();
            g_font_ok = 1;
            found = 1;
            break;
        }
    }
    /* The English text font: 96 glyphs (0x20..0x7F) of 8x16, 16 bytes each, in PM2.EXE (file offset 0x1D15C in the shipped build).
     * Found by its first two glyphs (space = 16 zero bytes, then '!'), not by offset. The 8x8 table above is the mini font. */
    {
        static const u8 SIG[32] = { 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
                                    0x00,0x00,0x30,0x78,0x78,0x78,0x30,0x30,0x30,0x00,0x30,0x78,0x30,0x00,0x00,0x00 };
        for (i = 0; i + 96 * 16 <= n; i++) {
            if (d[i + 16] == 0x00 && d[i + 18] == 0x30 && memcmp(d + i, SIG, 32) == 0) {
                memcpy(g_font16, d + i, sizeof(g_font16));
                g_font16_ok = 1;
                break;
            }
        }
    }
    free(d);
    return (found || g_font16_ok) ? 0 : -1;
}

/* gfx_text_mask(): the same glyph code drawing into a byte buffer instead of the screen */
static u8 *g_sink;
static int g_sink_w, g_sink_h;

static void put_px(int x, int y, int c)
{
    if (g_sink) {
        if (x >= 0 && x < g_sink_w && y >= 0 && y < g_sink_h) g_sink[(size_t)y * (size_t)g_sink_w + (size_t)x] = (u8)c;
        return;
    }
    if (x >= 0 && x < GFX_W && y >= 0 && y < GFX_H) g_tgt[y][x] = (u8)c;
}

static void glyph(int x, int y, int ch, int color)
{
    const u8 *g;
    int r, c;
    if (ch < 0x20 || ch > 0x7F) ch = '?';
    g = g_font + (ch - 0x20) * 8;
    if (g_font16_ok) g = g_font16 + (ch - 0x20) * 16;
    for (r = 0; r < 16; r++) {
        u8 bits = g_font16_ok ? g[r] : g[r >> 1];
        for (c = 0; c < 8; c++)
            if (bits & (0x80 >> c)) put_px(x + c, y + r, color);
    }
}

/* 16x16 gaiji glyph (gaiji.c): 2 bytes per row, bit 7 of the first byte is the left pixel */
static void glyph16(int x, int y, const u8 *g, int color)
{
    int r, c;
    for (r = 0; r < 16; r++) {
        unsigned bits = ((unsigned)g[r * 2] << 8) | g[r * 2 + 1];
        for (c = 0; c < 16; c++)
            if (bits & (0x8000u >> c)) put_px(x + c, y + r, color);
    }
}

/* Draw s with its top left at (x, y) into dst (w x h bytes, row by row); glyph pixels are set to 1. The screen is not touched. */
void gfx_text_mask(int x, int y, const char *s, u8 *dst, int w, int h)
{
    int dirty = gfx_dirty;
    g_sink = dst; g_sink_w = w; g_sink_h = h;
    gfx_text(x, y, s, 1, 0);
    g_sink = NULL;
    gfx_dirty = dirty;
}

/* Width of a string in pixels: 8 per byte, except a gaiji code (0xF0xx of the English build) which is one 16 px glyph. */
int gfx_text_w(const char *s)
{
    int w = 0;
    while (*s) {
        if (gaiji_glyph((u8)s[0], (u8)s[1])) { w += 16; s += 2; }
        else { w += 8; s++; }
    }
    return w;
}

static void gfx_text_impl(int x, int y, const char *s, int color, int outline)
{
    int cx = x;
    const char *p;
    const u8 *g;
    if (!g_font_ok && !g_font16_ok) return;
    if (outline) {
        for (p = s, cx = x; *p; ) {
            if ((g = gaiji_glyph((u8)p[0], (u8)p[1])) != NULL) {
                glyph16(cx - 1, y, g, 0);
                glyph16(cx + 1, y, g, 0);
                glyph16(cx, y - 1, g, 0);
                glyph16(cx, y + 1, g, 0);
                p += 2; cx += 16;
            } else {
                glyph(cx - 1, y, (u8)*p, 0);
                glyph(cx + 1, y, (u8)*p, 0);
                glyph(cx, y - 1, (u8)*p, 0);
                glyph(cx, y + 1, (u8)*p, 0);
                p++; cx += 8;
            }
        }
    }
    for (p = s, cx = x; *p; ) {
        if ((g = gaiji_glyph((u8)p[0], (u8)p[1])) != NULL) { glyph16(cx, y, g, color); p += 2; cx += 16; }
        else { glyph(cx, y, (u8)*p, color); p++; cx += 8; }
    }
    DIRTY();
}

/* ------------------------------------------------------------------ surfaces, copies and pixel logic
 * Everything the rest of the game used to do by writing gfx_fb directly. */

/* MOVEVR / PIC 8..10: pixel rectangle copy between surfaces. Negative origins are ignored, a rectangle that runs past the
 * edge is shortened (source first, then destination). Overlap inside one surface is handled. */
void gfx_copy(int ssurf, int sx, int sy, int dsurf, int dx, int dy, int w, int h)
{
    u8 (*S)[GFX_W] = surf_ptr(ssurf);
    u8 (*D)[GFX_W] = surf_ptr(dsurf);
    int y;
    if (w <= 0 || h <= 0 || sx < 0 || sy < 0 || dx < 0 || dy < 0) return;
    if (sx + w > GFX_W) w = GFX_W - sx;
    if (dx + w > GFX_W) w = GFX_W - dx;
    if (sy + h > GFX_H) h = GFX_H - sy;
    if (dy + h > GFX_H) h = GFX_H - dy;
    if (w <= 0 || h <= 0) return;
    PERF_ENTER(PF_BLIT);
    if (S == D && dy > sy) { for (y = h - 1; y >= 0; y--) memmove(&D[dy + y][dx], &S[sy + y][sx], (size_t)w); }
    else for (y = 0; y < h; y++) memmove(&D[dy + y][dx], &S[sy + y][sx], (size_t)w);
    if (D == gfx_fb) gfx_dirty = 1;
    PERF_LEAVE();
}

/* PIC 13 (OVLAP) one dissolve step. Row y of the rectangle (counted from its top) uses the mask byte
 * ror8(m4[y & 3], y & 7); bit 7 of it is the leftmost pixel of each group of 8 (counted from the left of the rectangle).
 * A pixel is copied where its bit is set. */
void gfx_copy_masked(int ssurf, int sx, int sy, int dsurf, int dx, int dy, int w, int h, const u8 m4[4])
{
    u8 (*S)[GFX_W] = surf_ptr(ssurf);
    u8 (*D)[GFX_W] = surf_ptr(dsurf);
    int x, y;
    if (w <= 0 || h <= 0 || sx < 0 || sy < 0 || dx < 0 || dy < 0) return;
    if (sx + w > GFX_W) w = GFX_W - sx;
    if (dx + w > GFX_W) w = GFX_W - dx;
    if (sy + h > GFX_H) h = GFX_H - sy;
    if (dy + h > GFX_H) h = GFX_H - dy;
    PERF_ENTER(PF_BLIT);
    for (y = 0; y < h; y++) {
        unsigned r = (unsigned)(y & 7);
        unsigned b = m4[y & 3];
        u8 mask = (u8)(((b >> r) | (b << (8 - r))) & 0xFF);
        if (!mask) continue;
        for (x = 0; x < w; x++)
            if (mask & (0x80 >> (x & 7))) D[dy + y][dx + x] = S[sy + y][sx + x];
    }
    if (D == gfx_fb) gfx_dirty = 1;
    PERF_LEAVE();
}

void gfx_checker(int x1, int y1, int x2, int y2, int c_odd, int c_even)
{
    int x, y;
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 >= GFX_W) x2 = GFX_W - 1;
    if (y2 >= GFX_H) y2 = GFX_H - 1;
    PERF_ENTER(PF_BLIT);
    for (y = y1; y <= y2; y++)
        for (x = x1; x <= x2; x++) g_tgt[y][x] = (u8)((((x + y) & 1) ? c_odd : c_even) & 15);
    DIRTY();
    PERF_LEAVE();
}

void gfx_box_xor(int x1, int y1, int x2, int y2, int mask)
{
    int x, y;
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 >= GFX_W) x2 = GFX_W - 1;
    if (y2 >= GFX_H) y2 = GFX_H - 1;
    PERF_ENTER(PF_BLIT);
    for (y = y1; y <= y2; y++)
        for (x = x1; x <= x2; x++) g_tgt[y][x] ^= (u8)(mask & 15);
    DIRTY();
    PERF_LEAVE();
}

int gfx_pixel(int x, int y)
{
    if (x < 0 || x >= GFX_W || y < 0 || y >= GFX_H) return 0;
    return g_tgt[y][x];
}

/* WIDGRP text with OR (VTXPOR). The glyph shape is found by drawing the text in colour 15 on a cleared strip; glyph pixels
 * then get (old | colour) and every other pixel gets its old value back. */
void gfx_text_or(int x, int y, const char *s, int color)
{
    Pat sv;
    int w, r, c, n = (int)strlen(s);
    if (n == 0) return;
    if (gfx_get_impl(&sv, x, y, gfx_text_w(s), 16) != 0) return;
    w = sv.wb * 8;
    gfx_box_impl(x, y, x + w - 1, y + 15, 0);
    gfx_text_impl(x, y, s, 15, 0);
    for (r = 0; r < 16; r++) {
        int sy = y + r;
        if (sy < 0 || sy >= GFX_H) continue;
        for (c = 0; c < w; c++) {
            int sx = x + c;
            u8 old = sv.pix[(size_t)r * (size_t)w + (size_t)c];
            if (sx < 0 || sx >= GFX_W) continue;
            g_tgt[sy][sx] = (u8)((g_tgt[sy][sx] == 15) ? ((old | color) & 15) : old);
        }
    }
    DIRTY();
    pat_free(&sv);
}

void gfx_bits_put(const u8 *src, int stride, int w, int h, int dx, int dy, int bitmask, int on, int off)
{
    int r, c;
    PERF_ENTER(PF_BLIT);
    for (r = 0; r < h; r++) {
        int y = dy + r;
        if (y < 0 || y >= GFX_H) continue;
        for (c = 0; c < w; c++) {
            int x = dx + c;
            int g = src ? src[(size_t)r * (size_t)stride + (size_t)c] != 0 : 0;
            if (x < 0 || x >= GFX_W) continue;
            g_tgt[y][x] = (u8)((g_tgt[y][x] & ~bitmask) | (g ? on : off));
        }
    }
    DIRTY();
    PERF_LEAVE();
}
