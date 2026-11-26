/* dsksel_harness.c - host check of src/dsksel.c with the real gfx.c; frame and text are stubs. Writes a PPM of the window.
 * Build (from src/): printf '#include "common.h"\nu8 *fs_read_loose(const char *n, u32 *s){(void)n;(void)s;return 0;}\n' > stub.c
 *   gcc -I. -o harness ../tools/dsksel_harness.c stub.c dsksel.c gfx.c gaiji.c font_fallback.c pt1.c && ./harness out.ppm   (Mr Teal) */
#include "dsksel.h"
#include "gfx.h"
#include "platform.h"
#include "pt1.h"
#include <assert.h>
static u32 g_script[64]; static int g_n, g_i;
void plat_frame(void) {}
u32 plat_pressed(void) { return g_i < g_n ? g_script[g_i++] : PM2_BTN_CROSS; }
void loadscr_release(void) {}
void plog(const char *f, ...) { (void)f; }
void wingrp_frame_gold(int xc, int y, int wc, int h) {
    int x, yy;
    for (yy = y; yy < y + h; yy++) for (x = xc * 8; x < (xc + wc) * 8; x++) gfx_fb[yy][x] = ((x + yy) & 1) ? 0 : 4;
    gfx_box(xc * 8, y, (xc + wc) * 8 - 1, y, 14); gfx_box(xc * 8, y + h - 1, (xc + wc) * 8 - 1, y + h - 1, 14);
    gfx_box(xc * 8, y, xc * 8, y + h - 1, 14); gfx_box((xc + wc) * 8 - 1, y, (xc + wc) * 8 - 1, y + h - 1, 14);
}
void wingrp_text_or_col(int x, int y, const char *s, int col) { gfx_text(x, y, s, col ? 15 : 15, 0); }
int main(int argc, char **argv) {
    char b[40]; int x, y, r;
    gfx_init();
    for (y = 0; y < 400; y++) for (x = 0; x < 640; x++) gfx_fb[y][x] = 2;
    dsksel_side_lines(1);
    dsksel_open();
    dsksel_header("No.", "   Date", "   Name");
    dsksel_set(1, 1200, 4, 2, 2, "Olive Oyl"); dsksel_show(1);
    dsksel_set(3, 1203, 12, 6, 30, "Name that is much too long for it"); dsksel_show(3);
    dsksel_print(2, "diskcheck......");
    dsksel_print(11, "Quit");
    dsksel_date_text(b, sizeof b, 1200, 4, 2, 2); assert(strcmp(b, "1200/ 4/ 2(Tue)") == 0);
    dsksel_row_xy(1, &x, &y); assert(x == 24 && y == 182);
    dsksel_row_xy(11, &x, &y); assert(x == 392 && y == 162);
    /* pad: DOWN DOWN, DOWN, CIRCLE -> slot 4 */
    g_script[0] = PM2_BTN_DOWN; g_script[1] = PM2_BTN_DOWN; g_script[2] = PM2_BTN_DOWN; g_script[3] = PM2_BTN_CIRCLE; g_n = 4; g_i = 0;
    r = dsksel_select(); assert(r == 4);
    g_script[0] = PM2_BTN_RIGHT; g_script[1] = PM2_BTN_CIRCLE; g_n = 2; g_i = 0;
    r = dsksel_select(); assert(r == 11);
    g_script[0] = PM2_BTN_LEFT; g_script[1] = PM2_BTN_CIRCLE; g_n = 2; g_i = 0;
    r = dsksel_select(); assert(r == 4);
    FILE *f = fopen(argv[1], "wb"); fprintf(f, "P6\n640 400\n255\n");
    static const unsigned char pal[16][3] = {{0,0,0},{200,60,60},{40,90,40},{240,200,40},{70,70,110},{150,90,40},{60,160,160},{190,190,190},{110,110,110},{250,120,120},{120,250,120},{250,250,120},{120,120,250},{250,120,250},{240,240,60},{255,255,255}};
    for (y = 0; y < 400; y++) for (x = 0; x < 640; x++) fwrite(pal[gfx_fb[y][x] & 15], 1, 3, f);
    fclose(f);
    g_script[0] = PM2_BTN_CROSS; g_n = 1; g_i = 0; r = dsksel_select(); assert(r == -1);
    dsksel_close();
    for (y = 0; y < 400; y++) for (x = 0; x < 640; x++) assert(gfx_fb[y][x] == 2);
    puts("harness ok");
    return 0;
}
