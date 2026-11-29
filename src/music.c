/* music.c - picks the backend for PLAY / MUSIC. See music.h. */
#include "music.h"
#include "pmd.h"
#include "gm.h"
#include "fs.h"
#include "log.h"
#include "settings.h"

static int g_mode = MUSIC_FM;
static int g_track;             /* last PLAY number that is still meant to be sounding, 0 = none (stopped or faded) */
static int g_cur;               /* last PLAY number started; PLAY of the same number is ignored, like the driver */

int music_gm_available(void) { return gm_available(); }
int music_mode(void)          { return g_mode; }

void music_init(void)
{
    g_mode = g_set.audio == 1 ? MUSIC_GM : MUSIC_FM;       /* settings.c read PM2PORT.CFG already */
    if (g_mode == MUSIC_GM) {
        if (!gm_available() || gm_open() != 0) { plog("music: " MUSIC_GM_NAME " not available, using FM"); g_mode = MUSIC_FM; }
    }
    if (g_mode == MUSIC_FM) pmd_init();
    pmd_effect_external(g_mode == MUSIC_GM);
    plog("music: backend at start-up = %s", g_mode == MUSIC_GM ? MUSIC_GM_NAME : "FM (PMD)");
}

void music_shutdown(void)
{
    pmd_shutdown();
    gm_close();
}

int music_enabled(void) { return g_mode == MUSIC_GM ? gm_enabled() : pmd_enabled(); }

void music_play(int n)
{
    if (!((n >= 1 && n <= 31) || (n >= 1001 && n <= 1007))) return;
    if (n == g_cur) return;
    g_cur = n;
    g_track = n;
    plog("music: play %d (%s)", n, g_mode == MUSIC_GM ? MUSIC_GM_TAG : "FM");
    if (g_mode == MUSIC_GM) gm_play(n); else pmd_play(n);
}

void music_stop(void)
{
    g_cur = 0;
    g_track = 0;
    if (g_mode == MUSIC_GM) gm_stop(); else pmd_stop();
}

void music_fade(void)
{
    plog("music: fade out");
    g_cur = 0;
    g_track = 0;
    if (g_mode == MUSIC_GM) gm_fade(); else pmd_fade();
}

void music_effect(int n)
{
    plog("music: effect %d (%s)", n, g_mode == MUSIC_GM ? MUSIC_GM_TAG : "FM");
    pmd_effect(n);      /* FM: mixed in pmd_mix(); SAS: pmd_effect_external(1) lets sas.c add it to its output */
}

int music_reload_bank(void)
{
    int again = g_track;
    if (g_mode != MUSIC_GM) return 0;
    gm_stop(); gm_close();
    if (gm_open() != 0) return -1;
    g_cur = 0; g_track = 0;
    plog("music: sound bank %d loaded (track %d is carried over)", g_set.bank, again);
    if (again) music_play(again);
    return 0;
}

int music_set_mode(int mode)
{
    int again = g_track;
    if (mode == MUSIC_GM && !gm_available()) mode = MUSIC_FM;
    if (mode == g_mode) return g_mode;

    if (g_mode == MUSIC_GM) { gm_stop(); gm_close(); }
    else { pmd_stop(); pmd_shutdown(); }

    if (mode == MUSIC_GM) {
        if (gm_open() == 0) g_mode = MUSIC_GM;
        else { plog("music: " MUSIC_GM_NAME " did not start, staying on FM"); g_mode = MUSIC_FM; pmd_init(); }
    } else {
        g_mode = MUSIC_FM;
        pmd_init();
    }
    pmd_effect_external(g_mode == MUSIC_GM);
    plog("music: backend switched to %s (track %d is carried over)", g_mode == MUSIC_GM ? MUSIC_GM_NAME : "FM (PMD)", again);
    g_cur = 0;
    g_track = 0;
    g_set.audio = g_mode == MUSIC_GM ? 1 : 0;
    settings_save();
    if (again) music_play(again);       /* carry on with the same track in the new backend */
    return g_mode;
}
