/* main.c - PSP entry point: initialise, show the title splash, run OPENING.TXT. */
#include <pspkernel.h>
#include <unistd.h>
#include "log.h"
#include "common.h"
#include "fs.h"
#include "gfx.h"
#include "pt1.h"
#include "platform.h"
#include "symtab.h"
#include "bb.h"
#include "prims.h"

PSP_MODULE_INFO("PM2PORT", 0, 1, 0);
PSP_MAIN_THREAD_ATTR(THREAD_ATTR_USER);

/* Message screen using the ROM-derived 8x16 font. Used for start-up and end-of-slice notes. */
static void note(const char *l1, const char *l2)
{
    gfx_clear(0);
    gfx_default_palette();
    gfx_set_fade(256, 0);
    if (l1) gfx_text(24, 160, l1, 15, 0);
    if (l2) gfx_text(24, 184, l2, 7, 0);
    plat_frame();
}

/* Title picture: TITLE3L and TITLE3R are the two halves of one 640x400 image. */
static void splash(void)
{
    static Bank b;
    int i;
    u8 rgb[16][3];

    bank_clear(&b);
    {
        static const char *HALF[2] = { "TITLE3L.PT1", "TITLE3R.PT1" };
        for (i = 0; i < 2; i++) {
            u32 n = 0;
            u8 *d = fs_read(HALF[i], &n);
            int brc;
            if (!d) { plog("splash: %s not readable, skipping splash", HALF[i]); return; }
            brc = bank_append(&b, d, n);
            plog("splash: %s size=%u bank_append rc=%d npat=%d npal=%d", HALF[i], (unsigned)n, brc, b.npat, b.npal);
            free(d);
        }
    }
    if (b.npat < 1) { plog("splash: no patterns, skipping"); return; }
    plog("splash: drawing %d patterns", b.npat);

    gfx_clear(0);
    gfx_set_fade(0, 0);
    if (b.npal > 0) { gfx_hsb_palette(b.pal[0].hsb, rgb); gfx_palette_set(rgb); }
    else gfx_default_palette();
    for (i = 0; i < b.npat; i++) gfx_put(&b.pat[i], b.pat[i].xb * 8, b.pat[i].y, 0);

    for (i = 1; i <= 20; i++) { gfx_set_fade(256 * i / 20, 0); plat_frame(); }
    prims_wait_button(60 * 4);
    for (i = 19; i >= 0; i--) { gfx_set_fade(256 * i / 20, 0); plat_frame(); }
    bank_clear(&b);
    gfx_clear(0);
    gfx_default_palette();
    gfx_set_fade(256, 0);
}

int main(void)
{
    char cwd[160];
    int rc;

    log_init();
    plog("main: start");
    log_stage("plat_init");
    plat_init();
    plog("main: plat_init returned");
    log_stage("gfx_init");
    gfx_init();
    plog("main: gfx_init returned");

    log_stage("fs_init");
    if (!getcwd(cwd, sizeof(cwd))) strcpy(cwd, "?");
    rc = fs_init(DATA_DIR);
    plog("main: fs_init(\"%s\") rc=%d cwd=%s", DATA_DIR, rc, cwd);
    if (rc) {
        plog("main: STOP - LIBINDEX.DIR not found in any candidate folder (see fs_init lines above)");
        note("Game files not found: LIBINDEX.DIR", cwd);
        prims_wait_button(60 * 60 * 10);
        plat_exit();
        return 0;
    }
    log_stage("font_load");
    rc = font_load("PM2.EXE");
    plog("main: font_load rc=%d ready=%d", rc, font_ready());
    log_stage("symtab_load");
    rc = symtab_load("PM2.EXE");
    plog("main: symtab_load rc=%d nsym=%d unbound_before_bind=%d", rc, g_nsym, rc ? -1 : symtab_unbound());
    if (rc) {
        plog("main: STOP - symtab_load failed rc=%d", rc);
        note("PM2.EXE symbol table could not be read.", "The symbol table is taken from the English PM2.EXE.");
        prims_wait_button(60 * 60 * 10);
        plat_exit();
        return 0;
    }

    log_stage("prims_init");
    prims_init();
    bb_init();
    plog("main: prims_init done, unbound=%d", symtab_unbound());
    log_stage("splash");
    splash();
    plog("main: splash returned");

    log_stage("bb_load");
    rc = bb_load("OPENING");
    plog("main: bb_load(OPENING) rc=%d", rc);
    if (rc == 0) {
        log_stage("bb_run");
        bb_run();
        plog("main: bb_run returned, reason='%s' unimpl_count=%d last_unimpl='%s'",
             bb_stop_reason(), bb_unimplemented_count(), bb_last_unimplemented());
    }

    /* The opening hands over to MAINEVNT, which this slice does not run yet. */
    {
        const char *why = bb_stop_reason();
        if (why && strcmp(why, "end of script") != 0 && strncmp(why, "MAINEVNT", 8) != 0)
            note("The opening stopped early:", why);
        else
            note("End of the opening.", "The main game is not part of this build yet.");
    }
    log_stage("final_note");
    plog("main: final note shown, waiting");
    prims_wait_button(60 * 30);
    plog("main: exit");
    plat_exit();
    return 0;
}
