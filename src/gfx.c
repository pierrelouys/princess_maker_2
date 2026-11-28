/* gfx.c - the gfx.h API: palette and fade, font and glyph layout, target bookkeeping, perf counters. The pixels are drawn
 * by the target's backend (gfx_backend.h: CPU on the generic target, the GE on the PSP). */
#include "perf.h"
#include "gfx.h"
#include "gfx_backend.h"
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
u32 gfx_clut[256] __attribute__((aligned(16)));
int gfx_dirty = 1;

/* The current drawing target. The screen is the surface that is shown; the others are off-screen planes. */
static int g_tgt_id = GFX_SCREEN;
#define DIRTY_S(s) do { if ((s) == GFX_SCREEN) gfx_dirty = 1; } while (0)

static int rs(int surf)                                  /* resolve GFX_CUR and out-of-range ids */
{
    if (surf == GFX_CUR) return g_tgt_id;
    if (surf <= GFX_SCREEN || surf >= GFX_NSURF) return GFX_SCREEN;
    return surf;
}

int gfx_set_target(int surf)
{
    int prev = g_tgt_id;
    if (surf == GFX_CUR || surf < 0 || surf >= GFX_NSURF) return prev;
    g_tgt_id = surf;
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

static u8 g_font16[96 * 16];
static int g_font16_real;               /* g_font16 holds the real 8x16 table of PM2.EXE, not the doubled 8x8 one */
static void font16_from8(void)
{
    int ch, r;
    for (ch = 0; ch < 96; ch++)
        for (r = 0; r < 16; r++) g_font16[ch * 16 + r] = g_font[ch * 8 + (r >> 1)];
}

void gfx_init(void)
{
    g_tgt_id = GFX_SCREEN;
    gfxb_init();
    gfx_default_palette();
    memcpy(g_font, g_font_fallback, sizeof(g_font));    /* text works before any game file is read */
    font_patch();
    font16_from8();
    g_font_ok = 1;
    gfx_dirty = 1;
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


void gfx_clear(int color)
{
    PERF_ENTER(PF_BLIT);
    gfxb_clear(g_tgt_id, color);
    DIRTY_S(g_tgt_id);
    PERF_LEAVE();
}

void gfx_put(const Pat *p, int x, int y, int masked)
{
    PERF_ENTER(PF_BLIT);
    if (p && p->pix) { PERF_COUNT(PC_BLITS, 1); PERF_COUNT(PC_PIXELS, (u32)(p->wb * 8) * (u32)p->h); }
    gfxb_put(g_tgt_id, p, x, y, masked, NULL);
    DIRTY_S(g_tgt_id);
    PERF_LEAVE();
}

void gfx_put_clip(const Pat *p, int x, int y, int masked, const int clip[4])
{
    PERF_ENTER(PF_BLIT);
    if (p && p->pix) { PERF_COUNT(PC_BLITS, 1); PERF_COUNT(PC_PIXELS, (u32)(p->wb * 8) * (u32)p->h); }
    gfxb_put(g_tgt_id, p, x, y, masked, clip);
    DIRTY_S(g_tgt_id);
    PERF_LEAVE();
}

int gfx_get(Pat *out, int x_px, int y, int w_px, int h)
{
    int r;
    PERF_ENTER(PF_BLIT);
    r = gfxb_get(g_tgt_id, out, x_px, y, w_px, h);
    PERF_LEAVE();
    return r;
}

void gfx_box(int x1, int y1, int x2, int y2, int color)
{
    PERF_ENTER(PF_BLIT);
    gfxb_box(g_tgt_id, x1, y1, x2, y2, color);
    DIRTY_S(g_tgt_id);
    PERF_LEAVE();
}

void gfx_hline(int x1, int x2, int y, int color) { gfx_box(x1, y, x2, y, color); }

void gfx_copy(int ssurf, int sx, int sy, int dsurf, int dx, int dy, int w, int h)
{
    PERF_ENTER(PF_BLIT);
    ssurf = rs(ssurf); dsurf = rs(dsurf);
    gfxb_copy(ssurf, sx, sy, dsurf, dx, dy, w, h);
    DIRTY_S(dsurf);
    PERF_LEAVE();
}

void gfx_copy_masked(int ssurf, int sx, int sy, int dsurf, int dx, int dy, int w, int h, const u8 m4[4])
{
    PERF_ENTER(PF_BLIT);
    ssurf = rs(ssurf); dsurf = rs(dsurf);
    gfxb_copy_masked(ssurf, sx, sy, dsurf, dx, dy, w, h, m4);
    DIRTY_S(dsurf);
    PERF_LEAVE();
}

void gfx_checker(int x1, int y1, int x2, int y2, int c_odd, int c_even)
{
    PERF_ENTER(PF_BLIT);
    gfxb_checker(g_tgt_id, x1, y1, x2, y2, c_odd, c_even);
    DIRTY_S(g_tgt_id);
    PERF_LEAVE();
}

void gfx_box_xor(int x1, int y1, int x2, int y2, int mask)
{
    PERF_ENTER(PF_BLIT);
    gfxb_box_xor(g_tgt_id, x1, y1, x2, y2, mask);
    DIRTY_S(g_tgt_id);
    PERF_LEAVE();
}

int gfx_pixel(int x, int y) { return gfxb_pixel(g_tgt_id, x, y); }

void gfx_bits_put(const u8 *src, int stride, int w, int h, int dx, int dy, int bitmask, int on, int off)
{
    PERF_ENTER(PF_BLIT);
    gfxb_bits_put(g_tgt_id, src, stride, w, h, dx, dy, bitmask, on, off);
    DIRTY_S(g_tgt_id);
    PERF_LEAVE();
}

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
    /* The English text font: 96 glyphs (0x20..0x7F) of 8x16, 16 bytes each, in PM2.EXE (file offset 0x1D15C in the shipped build).
     * Found by its first two glyphs (space = 16 zero bytes, then '!'), not by offset. The 8x8 table above is the mini font. */
    {
        static const u8 SIG[32] = { 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
                                    0x00,0x00,0x30,0x78,0x78,0x78,0x30,0x30,0x30,0x00,0x30,0x78,0x30,0x00,0x00,0x00 };
        for (i = 0; i + 96 * 16 <= n; i++) {
            if (d[i + 16] == 0x00 && d[i + 18] == 0x30 && memcmp(d + i, SIG, 32) == 0) {
                memcpy(g_font16, d + i, sizeof(g_font16));
                g_font16_real = 1;
                break;
            }
        }
    }
    if (!g_font16_real) font16_from8();      /* the 8x16 glyphs are the 8x8 ones with every row doubled */
    free(d);
    return (found || g_font16_real) ? 0 : -1;
}

/* gfx_text_mask(): the same glyph layout, drawn into a byte buffer instead of the screen */
static u8 *g_sink;
static int g_sink_w, g_sink_h;

static void sink_glyph(int x, int y, const u8 *rows, int w, int color)
{
    int r, c;
    for (r = 0; r < 16; r++) {
        unsigned bits = (w == 16) ? (((unsigned)rows[r * 2] << 8) | rows[r * 2 + 1]) : rows[r];
        unsigned top = (w == 16) ? 0x8000u : 0x80u;
        for (c = 0; c < w; c++) {
            int px = x + c, py = y + r;
            if ((bits & (top >> c)) && px >= 0 && px < g_sink_w && py >= 0 && py < g_sink_h)
                g_sink[(size_t)py * (size_t)g_sink_w + (size_t)px] = (u8)color;
        }
    }
}

static void emit_glyph(int x, int y, const u8 *rows, int w, int color, int rop)
{
    if (g_sink) { sink_glyph(x, y, rows, w, color); return; }
    gfxb_glyph(g_tgt_id, x, y, rows, w, color, rop);
    DIRTY_S(g_tgt_id);
}

/* glyph at *p: a gaiji code (0xF0xx of the English build, gaiji.c) is one 16 px glyph from 2 bytes, anything else is an
 * 8x16 ASCII glyph ('?' outside 0x20..0x7F). */
static const u8 *glyph_at(const char *p, int *w, int *adv)
{
    const u8 *g = gaiji_glyph((u8)p[0], (u8)p[1]);
    int ch;
    if (g) { *w = 16; *adv = 2; return g; }
    ch = (u8)p[0];
    if (ch < 0x20 || ch > 0x7F) ch = '?';
    *w = 8; *adv = 1;
    return g_font16 + (ch - 0x20) * 16;
}

static void text_run(int x, int y, const char *s, int color, int outline, int rop)
{
    const char *p;
    int cx, w, adv;
    const u8 *g;
    if (outline) {
        for (p = s, cx = x; *p; p += adv, cx += w) {
            g = glyph_at(p, &w, &adv);
            emit_glyph(cx - 1, y, g, w, 0, GFXB_ROP_COPY);
            emit_glyph(cx + 1, y, g, w, 0, GFXB_ROP_COPY);
            emit_glyph(cx, y - 1, g, w, 0, GFXB_ROP_COPY);
            emit_glyph(cx, y + 1, g, w, 0, GFXB_ROP_COPY);
        }
    }
    for (p = s, cx = x; *p; p += adv, cx += w) {
        g = glyph_at(p, &w, &adv);
        emit_glyph(cx, y, g, w, color, rop);
    }
}

void gfx_text(int x, int y, const char *s, int color, int outline)
{
    PERF_ENTER(PF_TEXT);
    text_run(x, y, s, color, outline, GFXB_ROP_COPY);
    PERF_LEAVE();
}

/* WIDGRP text with OR (VTXPOR): glyph pixels become (old | colour), the rest stays. */
void gfx_text_or(int x, int y, const char *s, int color)
{
    PERF_ENTER(PF_TEXT);
    text_run(x, y, s, color & 15, 0, GFXB_ROP_OR);
    PERF_LEAVE();
}

/* Draw s with its top left at (x, y) into dst (w x h bytes, row by row); glyph pixels are set to 1. The screen is not touched. */
void gfx_text_mask(int x, int y, const char *s, u8 *dst, int w, int h)
{
    g_sink = dst; g_sink_w = w; g_sink_h = h;
    text_run(x, y, s, 1, 0, GFXB_ROP_COPY);
    g_sink = NULL;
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
