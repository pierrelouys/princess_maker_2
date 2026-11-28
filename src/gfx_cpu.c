/* gfx_cpu.c - CPU backend of gfx_backend.h (generic / SDL target only; the PSP draws on the GE, psp/src/gfx_ge.c).
 * The drawing code is the former software renderer of gfx.c, moved unchanged apart from taking the surface as an argument. */
#include "gfx_backend.h"
#include "gfx_cpu.h"

u8 gfx_fb[GFX_H][GFX_W] __attribute__((aligned(16)));   /* the screen surface */
static u8 g_surf_mem[GFX_NSURF - 1][GFX_H][GFX_W];

static u8 (*surf_ptr(int id))[GFX_W]
{
    if (id <= GFX_SCREEN || id >= GFX_NSURF) return gfx_fb;
    return g_surf_mem[id - 1];
}

void gfxb_pix_free(const u8 *pix) { (void)pix; }

void gfxb_init(void)
{
    memset(gfx_fb, 0, sizeof(gfx_fb));
    memset(g_surf_mem, 0, sizeof(g_surf_mem));
}

void gfxb_clear(int surf, int color)
{
    memset(surf_ptr(surf), color & 15, sizeof(gfx_fb));
}

void gfxb_put(int surf, const Pat *p, int x, int y, int masked, const int *clip)
{
    u8 (*T)[GFX_W] = surf_ptr(surf);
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
        u8 *dst = &T[y + row][0];
        if (msk) {
            for (col = x0; col < x1; col++)
                if (!msk[col]) dst[x + col] = src[col];
        } else {
            for (col = x0; col < x1; col++) dst[x + col] = src[col];
        }
    }
}

int gfxb_get(int surf, Pat *out, int x_px, int y, int w_px, int h)
{
    u8 (*T)[GFX_W] = surf_ptr(surf);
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
            if (sx >= 0 && sx < GFX_W) out->pix[(size_t)row * (size_t)w_px + (size_t)col] = T[sy][sx];
        }
    }
    return 0;
}

void gfxb_box(int surf, int x1, int y1, int x2, int y2, int color)
{
    u8 (*T)[GFX_W] = surf_ptr(surf);
    int y, x;
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 >= GFX_W) x2 = GFX_W - 1;
    if (y2 >= GFX_H) y2 = GFX_H - 1;
    for (y = y1; y <= y2; y++)
        for (x = x1; x <= x2; x++) T[y][x] = (u8)(color & 15);
}

void gfxb_copy(int ssurf, int sx, int sy, int dsurf, int dx, int dy, int w, int h)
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
    if (S == D && dy > sy) { for (y = h - 1; y >= 0; y--) memmove(&D[dy + y][dx], &S[sy + y][sx], (size_t)w); }
    else for (y = 0; y < h; y++) memmove(&D[dy + y][dx], &S[sy + y][sx], (size_t)w);
}

/* PIC 13 (OVLAP) one dissolve step. Row y of the rectangle (counted from its top) uses the mask byte
 * ror8(m4[y & 3], y & 7); bit 7 of it is the leftmost pixel of each group of 8 (counted from the left of the rectangle).
 * A pixel is copied where its bit is set. */
void gfxb_copy_masked(int ssurf, int sx, int sy, int dsurf, int dx, int dy, int w, int h, const u8 m4[4])
{
    u8 (*S)[GFX_W] = surf_ptr(ssurf);
    u8 (*D)[GFX_W] = surf_ptr(dsurf);
    int x, y;
    if (w <= 0 || h <= 0 || sx < 0 || sy < 0 || dx < 0 || dy < 0) return;
    if (sx + w > GFX_W) w = GFX_W - sx;
    if (dx + w > GFX_W) w = GFX_W - dx;
    if (sy + h > GFX_H) h = GFX_H - sy;
    if (dy + h > GFX_H) h = GFX_H - dy;
    for (y = 0; y < h; y++) {
        unsigned r = (unsigned)(y & 7);
        unsigned b = m4[y & 3];
        u8 mask = (u8)(((b >> r) | (b << (8 - r))) & 0xFF);
        if (!mask) continue;
        for (x = 0; x < w; x++)
            if (mask & (0x80 >> (x & 7))) D[dy + y][dx + x] = S[sy + y][sx + x];
    }
}

void gfxb_checker(int surf, int x1, int y1, int x2, int y2, int c_odd, int c_even)
{
    u8 (*T)[GFX_W] = surf_ptr(surf);
    int x, y;
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 >= GFX_W) x2 = GFX_W - 1;
    if (y2 >= GFX_H) y2 = GFX_H - 1;
    for (y = y1; y <= y2; y++)
        for (x = x1; x <= x2; x++) T[y][x] = (u8)((((x + y) & 1) ? c_odd : c_even) & 15);
}

void gfxb_box_xor(int surf, int x1, int y1, int x2, int y2, int mask)
{
    u8 (*T)[GFX_W] = surf_ptr(surf);
    int x, y;
    if (x1 > x2) { int t = x1; x1 = x2; x2 = t; }
    if (y1 > y2) { int t = y1; y1 = y2; y2 = t; }
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 >= GFX_W) x2 = GFX_W - 1;
    if (y2 >= GFX_H) y2 = GFX_H - 1;
    for (y = y1; y <= y2; y++)
        for (x = x1; x <= x2; x++) T[y][x] ^= (u8)(mask & 15);
}

int gfxb_pixel(int surf, int x, int y)
{
    if (x < 0 || x >= GFX_W || y < 0 || y >= GFX_H) return 0;
    return surf_ptr(surf)[y][x];
}

void gfxb_bits_put(int surf, const u8 *src, int stride, int w, int h, int dx, int dy, int bitmask, int on, int off)
{
    u8 (*T)[GFX_W] = surf_ptr(surf);
    int r, c;
    for (r = 0; r < h; r++) {
        int y = dy + r;
        if (y < 0 || y >= GFX_H) continue;
        for (c = 0; c < w; c++) {
            int x = dx + c;
            int g = src ? src[(size_t)r * (size_t)stride + (size_t)c] != 0 : 0;
            if (x < 0 || x >= GFX_W) continue;
            T[y][x] = (u8)((T[y][x] & ~bitmask) | (g ? on : off));
        }
    }
}

void gfxb_glyph(int surf, int x, int y, const u8 *rows, int w, int color, int rop)
{
    u8 (*T)[GFX_W] = surf_ptr(surf);
    int r, c;
    for (r = 0; r < 16; r++) {
        unsigned bits = (w == 16) ? (((unsigned)rows[r * 2] << 8) | rows[r * 2 + 1]) : rows[r];
        unsigned top = (w == 16) ? 0x8000u : 0x80u;
        int py = y + r;
        if (py < 0 || py >= GFX_H) continue;
        for (c = 0; c < w; c++) {
            int px = x + c;
            if (!(bits & (top >> c)) || px < 0 || px >= GFX_W) continue;
            if (rop == GFXB_ROP_OR) T[py][px] = (u8)((T[py][px] | color) & 15);
            else T[py][px] = (u8)color;
        }
    }
}
