/* musya_walk_harness.c - host test of the walking of src/musya.c (WWMUSYA 3) with the real fs.c, gfx.c and pt1.c.
 * A virtual 60 Hz clock and a scripted pad replace platform.c; the harness calls the WWMUSYA primitive exactly like
 * RPGRUN / RPGLOP do (1 start, 2 times, 3 walk) and prints the registers it returns, then writes the screen as a PPM.
 * Build (from the repo root):
 *   gcc -std=gnu99 -Isrc -o /tmp/musya_w tools/musya_walk_harness.c src/musya.c src/fs.c src/gfx.c src/pt1.c src/gaiji.c src/font_fallback.c
 *   /tmp/musya_w data/ out.ppm [type]                                                                       (Mr Indigo) */
#include "musya.h"
#include "bb.h"
#include "fs.h"
#include "gfx.h"
#include "pt1.h"
#include "platform.h"
#include "symtab.h"
#include <stdarg.h>
#include <stdlib.h>
#include <string.h>
#include <stdio.h>
s16 g_var[VAR_WORDS];
static PrimFn g_wwmusya;
void symtab_bind(const PrimEntry *t) { for (; t->name; t++) if (!strcmp(t->name, "WWMUSYA")) g_wwmusya = t->fn; }
const Sym *symtab_find(const char *n) { (void)n; return NULL; }
void plog(const char *f, ...) { va_list a; va_start(a, f); fputs("[log] ", stderr); vfprintf(stderr, f, a); fputc('\n', stderr); va_end(a); }
void loadscr_release(void) {}
const char *plat_data_dir(void) { return "data/"; }
int plat_list_dir(const char *path, int (*cb)(const char *name, int is_dir, void *ud), void *ud) { (void)path; (void)cb; (void)ud; return -1; }
int game_randam(int max) { return max; }               /* never below the pick-up chance */
static u32 g_clock;
static u32 (*g_pad)(u32);
u32 plat_ticks60(void) { return g_clock; }
void plat_frame(void) { g_clock++; }
u32 plat_buttons(void) { return g_pad(g_clock); }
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

static u32 pad_script(u32 t)
{
    if (t < 150) return PM2_BTN_RIGHT;                                   /* walk east */
    if (t < 260) return PM2_BTN_DOWN;                                    /* south */
    if (t < 330) return PM2_BTN_LEFT | PM2_BTN_UP;                       /* diagonal */
    return 0;                                                            /* stand until the time is out */
}
static void call(int ax, int bx, int cx, int dx, int si, int di, int bp)
{
    R_AX = (s16)ax; R_BX = (s16)bx; R_CX = (s16)cx; R_DX = (s16)dx; R_SI = (s16)si; R_DI = (s16)di; R_BP = (s16)bp;
    g_wwmusya();
}
int main(int argc, char **argv)
{
    int type = argc > 3 ? atoi(argv[3]) : 1, x, y;
    FILE *f;
    if (argc < 3) return 1;
    if (fs_init(argv[1]) != 0) { fprintf(stderr, "fs_init failed\n"); return 1; }
    gfx_init(); musya_init();
    g_pad = pad_script;
    for (y = 0; y < 400; y++) for (x = 0; x < 640; x++) gfx_fb[y][x] = 0;
    game_palet_set(1);
    call(1, type, 0, 50, 4, 10, 127);                                    /* WWMUSYA(1,type,locx,locy,girlx,girly,banks) */
    call(2, 400, 400, 0, 0, 0, 0);                                       /* WWMUSYA(2, day, night) */
    call(3, 1, 0, 0, 0, 0, 0);                                           /* WWMUSYA(3, 1): walk in the daylight */
    printf("status=%d map x=%d y=%d dir=%d grand=%d orig=(%d,%d) left=%d\n", R_AX, R_BX, R_CX, R_DX, R_SI, R_DI, R_BP, (int)g_clock);
    call(23, 0, 0, 0, 0, 0, 0);
    printf("time left after the walk: %d (0 = timed out)\n", R_BX);
    f = fopen(argv[2], "wb"); fprintf(f, "P6\n640 400\n255\n");
    for (y = 0; y < 400; y++) for (x = 0; x < 640; x++) fwrite(gfx_palette_get()[gfx_fb[y][x] & 15], 1, 3, f);
    fclose(f);
    return 0;
}
