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
u8  gfx_fb[GFX_H][GFX_W] __attribute__((aligned(16)));   /* the PSP GE reads it directly as a texture */
u32 gfx_clut[256] __attribute__((aligned(16)));
int gfx_dirty = 1;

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

static int quant(float c)
{
    int q = (int)(c * 15.0f + 0.5f);
    if (q < 0) q = 0;
    if (q > 15) q = 15;
    return q * 17;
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
    memset(gfx_fb, color & 15, sizeof(gfx_fb));
    gfx_dirty = 1;
}

static void gfx_put_impl(const Pat *p, int x, int y, int masked)
{
    int w, row, col, x0, x1, y0, y1;
    if (!p || !p->pix) return;
    w = p->wb * 8;
    x0 = x < 0 ? -x : 0;
    y0 = y < 0 ? -y : 0;
    x1 = (x + w > GFX_W) ? GFX_W - x : w;
    y1 = (y + p->h > GFX_H) ? GFX_H - y : p->h;
    for (row = y0; row < y1; row++) {
        const u8 *src = p->pix + (size_t)row * (size_t)w;
        const u8 *msk = (masked && p->mask) ? p->mask + (size_t)row * (size_t)w : NULL;
        u8 *dst = &gfx_fb[y + row][0];
        if (msk) {
            for (col = x0; col < x1; col++)
                if (!msk[col]) dst[x + col] = src[col];
        } else {
            for (col = x0; col < x1; col++) dst[x + col] = src[col];
        }
    }
    gfx_dirty = 1;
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
            if (sx >= 0 && sx < GFX_W) out->pix[(size_t)row * (size_t)w_px + (size_t)col] = gfx_fb[sy][sx];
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
        for (x = x1; x <= x2; x++) gfx_fb[y][x] = (u8)(color & 15);
    gfx_dirty = 1;
}

static void gfx_text_impl(int x, int y, const char *s, int color, int outline);   /* defined with the font code below */

void gfx_clear(int color) { PERF_ENTER(PF_BLIT); gfx_clear_impl(color); PERF_LEAVE(); }

void gfx_put(const Pat *p, int x, int y, int masked)
{
    PERF_ENTER(PF_BLIT);
    if (p && p->pix) { PERF_COUNT(PC_BLITS, 1); PERF_COUNT(PC_PIXELS, (u32)(p->wb * 8) * (u32)p->h); }
    gfx_put_impl(p, x, y, masked);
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
    free(d);
    return found ? 0 : -1;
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
    if (x >= 0 && x < GFX_W && y >= 0 && y < GFX_H) gfx_fb[y][x] = (u8)c;
}

static void glyph(int x, int y, int ch, int color)
{
    const u8 *g;
    int r, c;
    if (ch < 0x20 || ch > 0x7F) ch = '?';
    g = g_font + (ch - 0x20) * 8;
    for (r = 0; r < 16; r++) {
        u8 bits = g[r >> 1];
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
    if (!g_font_ok) return;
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
    gfx_dirty = 1;
}
