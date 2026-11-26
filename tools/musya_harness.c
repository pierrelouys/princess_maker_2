/* musya_harness.c - host render of src/musya.c (stage 1) with the real fs.c, gfx.c and pt1.c: loads a map from the data
 * folder and writes a PPM of the screen. The palette is read from the copy inside PM2.EXE like game.c does.
 * Build (from the repo root):
 *   gcc -std=gnu99 -Isrc -o /tmp/musya_h tools/musya_harness.c src/musya.c src/fs.c src/gfx.c src/pt1.c src/gaiji.c src/font_fallback.c
 *   /tmp/musya_h data/ out.ppm [type bank_sw loc_x loc_y girl_x girl_y dir pal]            (Mr Violet) */
#include "musya.h"
#include "bb.h"
#include "fs.h"
#include "gfx.h"
#include "pt1.h"
#include "symtab.h"
#include <stdarg.h>
#include <stdlib.h>
#include <string.h>
#include <stdio.h>
s16 g_var[VAR_WORDS];
void symtab_bind(const PrimEntry *t) { (void)t; }
void plog(const char *f, ...) { va_list a; va_start(a, f); fputs("[log] ", stderr); vfprintf(stderr, f, a); fputc('\n', stderr); va_end(a); }
void loadscr_release(void) {}
const char *plat_data_dir(void) { return "data/"; }
int plat_list_dir(const char *path, int (*cb)(const char *name, int is_dir, void *ud), void *ud) { (void)path; (void)cb; (void)ud; return -1; }
static Bank pal;
static void pal_load(void) {
    static const u8 SIG[12] = { 0x04, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x62, 0 };
    u32 n = 0, i, off; int recs = 0;
    u8 *d = fs_read_loose("PM2.EXE", &n);
    if (!d) { fprintf(stderr, "no PM2.EXE\n"); exit(1); }
    for (i = 0; i + 12 <= n; i++) {
        if (d[i] != 0x04 || memcmp(d + i, SIG, 12) != 0) continue;
        off = i;
        while (recs < 16 && off + 12 <= n) { u32 c = (u32)(d[off + 10] | (d[off + 11] << 8)); off += 12 + c; recs++; }
        bank_append(&pal, d + i, off - i);
        break;
    }
    free(d);
}
void game_palet_set(int rec) {
    const PalRec *pr; u8 rgb[16][3];
    if (!pal.npal) pal_load();
    pr = bank_rec_pal(&pal, rec);
    if (!pr) { fprintf(stderr, "no palette %d\n", rec); return; }
    gfx_hsb_palette(pr->hsb, rgb); gfx_palette_set(rgb);
    fprintf(stderr, "palette %d set\n", rec);
}
int main(int argc, char **argv) {
    int a[8] = { 1, 127, 0, 50, 4, 10, 0, 1 }, i, x, y;
    FILE *f;
    if (argc < 3) return 1;
    if (fs_init(argv[1]) != 0) { fprintf(stderr, "fs_init failed\n"); return 1; }
    for (i = 0; i < 8 && 3 + i < argc; i++) a[i] = atoi(argv[3 + i]);
    gfx_init();
    musya_init();
    game_palet_set(a[7]);
    for (y = 0; y < 400; y++) for (x = 0; x < 640; x++) gfx_fb[y][x] = 0;
    musya_view(a[0], a[1], a[2], a[3], a[4], a[5], a[6]);
    f = fopen(argv[2], "wb"); fprintf(f, "P6\n640 400\n255\n");
    for (y = 0; y < 400; y++) for (x = 0; x < 640; x++) {
        fwrite(gfx_palette_get()[gfx_fb[y][x] & 15], 1, 3, f);
    }
    fclose(f);
    return 0;
}
