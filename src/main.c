/* main.c - entry point (PSP and generic SDL targets): initialise, then run PARAINIT.TXT (titles, setup, opening, first month). */
#ifdef PSP
#include <pspkernel.h>
#endif
#ifdef PM2_SDL
#include <SDL.h>              /* renames main to SDL_main where the platform needs it */
#endif
#include <unistd.h>
#include "log.h"
#include "common.h"
#include "fs.h"
#include "gfx.h"
#include "gaiji.h"
#include "pt1.h"
#include "platform.h"
#include "symtab.h"
#include "bb.h"
#include "prims.h"
#include "loadscr.h"
#include "settings.h"

#ifdef PSP
PSP_MODULE_INFO("PM2PORT", 0, 1, 0);
PSP_MAIN_THREAD_ATTR(THREAD_ATTR_USER);
#endif

/* Message screen using the ROM-derived 8x16 font. Used for start-up and end-of-slice notes. */
static void note(const char *l1, const char *l2)
{
    loadscr_release();
    gfx_clear(0);
    gfx_default_palette();
    gfx_set_fade(256, 0);
    if (l1) gfx_text(24, 160, l1, 15, 0);
    if (l2) gfx_text(24, 184, l2, 7, 0);
    plat_frame();
}

/* START.TXT hands two values to PARAINIT in C1 and C2 (1 = new session, 0 = no skip). */
static void set_start_values(void)
{
    const Sym *c1 = symtab_find("C1"), *c2 = symtab_find("C2");
    if (c1 && c1->is_data) g_var[c1->addr] = 1;
    if (c2 && c2->is_data) g_var[c2->addr] = 0;
}

int main(int argc, char **argv)
{
    char cwd[512];
    int rc;

    (void)argc;
    (void)argv;
    settings_load();                    /* PM2PORT.CFG (relative path); before log_init: it holds log=on/off */
    log_init();
    plog("main: start");
    log_stage("plat_init");
    plat_init();
    plat_set_filter(g_set.filter, g_set.soften);   /* Settings: filtering of the final scale */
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
    gaiji_load("PM2.EXE");      /* 16x16 user-defined characters of the English build (window labels) */
    /* the original's start-up screen: names of the library members, shown while everything is read */
    loadscr_begin();
    fs_preload(loadscr_name);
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
    /* PARAINIT shows the three title pictures itself, sets up the starting date and the daughter, and
     * continues with OPENING and then MAINEVNT. */
    for (;;) {
        set_start_values();
        log_stage("bb_load");
        rc = bb_load("PARAINIT");
        plog("main: bb_load(PARAINIT) rc=%d", rc);
        if (rc == 0) {
            log_stage("bb_run");
            bb_run();
            plog("main: bb_run returned, reason='%s' unimpl_count=%d last_unimpl='%s'",
                 bb_stop_reason(), bb_unimplemented_count(), bb_last_unimplemented());
        }
        /* The scripts leave the game with END after "Return to DOS? Yes" (PARAINIT "Quit", SCNSYUGO "Part for a time"); the original
         * returns to DOS there. This port has no DOS to return to: it goes back to the main menu, i.e. runs PARAINIT again. */
        if (rc != 0 || strcmp(bb_stop_reason(), "END") != 0) break;
        plog("main: END, back to the main menu");
    }

    /* The run ends at the first script that is not wired up yet (see WIRED in prims.c). */
    {
        const char *why = bb_stop_reason();
        char l2[96];
        if (why && strcmp(why, "end of script") != 0 && strcmp(why, "END") != 0 && !strchr(why, ' ')) {
            snprintf(l2, sizeof(l2), "Next script to port: %s", why);
            note("The game reached the end of the ported part.", l2);
        } else if (why && *why) {
            note("The run stopped:", why);
        } else {
            note("End of the ported part.", "The main game is not part of this build yet.");
        }
    }
    log_stage("final_note");
    plog("main: final note shown, waiting");
    prims_wait_button(60 * 30);
    plog("main: exit");
    plat_exit();
    return 0;
}
