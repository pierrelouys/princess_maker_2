/* loadscr.c - see loadscr.h.
 *
 * Geometry and colours were measured on a screenshot of the original start-up screen (640x480 DOS build, scaled
 * slightly): window about 312 x 100 px, frame of three 1 px lines (white outside, light grey, dark grey) around
 * a black / brown (170,81,81) checkerboard, names in the game font, white, in three columns 96 px apart and four
 * rows 22 px apart, filled left to right then downwards. Placed here on the 640x400 logical screen at the same
 * relative height. The names are the upper-case member names of the libraries.
 */
#include <pspkernel.h>
#include "loadscr.h"
#include "gfx.h"
#include "platform.h"

#define WX     160
#define WY     168
#define WW     312
#define WH     100
#define COLS   3
#define ROWS   4
#define CELLS  (COLS * ROWS)
#define TX     (WX + 8)
#define TY     (WY + 8)
#define COLW   96
#define ROWH   22

static int g_held;
static int g_n;
static u32 g_last_us;

static void paint_interior(void)
{
    int x, y;
    for (y = WY + 3; y <= WY + WH - 4; y++) {
        u8 *row = gfx_fb[y];
        for (x = WX + 3; x <= WX + WW - 4; x++) row[x] = (u8)(((x ^ y) & 1) ? 1 : 0);
    }
    gfx_dirty = 1;
}

static void paint_frame(void)
{
    gfx_box(WX, WY, WX + WW - 1, WY + WH - 1, 15);
    gfx_box(WX + 1, WY + 1, WX + WW - 2, WY + WH - 2, 3);
    gfx_box(WX + 2, WY + 2, WX + WW - 3, WY + WH - 3, 2);
    paint_interior();
}

static void present(int force)
{
    u32 t = sceKernelGetSystemTimeLow();
    if (force || (u32)(t - g_last_us) >= 16000u) {
        g_last_us = t;
        plat_flush();
    }
}

void loadscr_begin(void)
{
    u8 pal[16][3];
    int i;
    if (!font_ready()) return;
    for (i = 0; i < 16; i++) { pal[i][0] = 0; pal[i][1] = 0; pal[i][2] = 0; }
    pal[1][0] = 170; pal[1][1] = 81;  pal[1][2] = 81;
    pal[2][0] = 101; pal[2][1] = 101; pal[2][2] = 101;
    pal[3][0] = 203; pal[3][1] = 203; pal[3][2] = 203;
    pal[15][0] = 255; pal[15][1] = 255; pal[15][2] = 255;
    gfx_palette_set(pal);
    gfx_set_fade(256, 0);
    gfx_clear(0);
    paint_frame();
    g_n = 0;
    g_held = 1;
    present(1);
}

void loadscr_name(const char *name)
{
    int cell;
    char buf[16];
    if (!g_held || !name) return;
    cell = g_n % CELLS;
    if (cell == 0 && g_n > 0) paint_interior();     /* page full: next page */
    snprintf(buf, sizeof(buf), "%.12s", name);
    gfx_text(TX + (cell % COLS) * COLW, TY + (cell / COLS) * ROWH, buf, 15, 0);
    g_n++;
    present(0);
}

int loadscr_held(void) { return g_held; }

void loadscr_release(void)
{
    if (!g_held) return;
    g_held = 0;
    gfx_clear(0);
    gfx_default_palette();
}
