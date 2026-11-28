/* music.c - picks the backend for PLAY / MUSIC. See music.h. */
#include "music.h"
#include "pmd.h"
#include "sas.h"
#include "fs.h"
#include "log.h"
#include "settings.h"

static int g_mode = MUSIC_FM;
static int g_track;             /* last PLAY number that is still meant to be sounding, 0 = none (stopped or faded) */
static int g_cur;               /* last PLAY number started; PLAY of the same number is ignored, like the driver */

int music_sas_available(void) { return sas_available(); }
int music_mode(void)          { return g_mode; }

void music_init(void)
{
    g_mode = g_set.audio == 1 ? MUSIC_SAS : MUSIC_FM;       /* settings.c read PM2PORT.CFG already */
    if (g_mode == MUSIC_SAS) {
        if (!sas_available() || sas_open() != 0) { plog("music: SAS not available, using FM"); g_mode = MUSIC_FM; }
    }
    if (g_mode == MUSIC_FM) pmd_init();
    plog("music: backend at start-up = %s", g_mode == MUSIC_SAS ? "SAS (General MIDI)" : "FM (PMD)");
}

void music_shutdown(void)
{
    pmd_shutdown();
    sas_close();
}

int music_enabled(void) { return g_mode == MUSIC_SAS ? sas_enabled() : pmd_enabled(); }

void music_play(int n)
{
    if (!((n >= 1 && n <= 31) || (n >= 1001 && n <= 1007))) return;
    if (n == g_cur) return;
    g_cur = n;
    g_track = n;
    plog("music: play %d (%s)", n, g_mode == MUSIC_SAS ? "SAS" : "FM");
    if (g_mode == MUSIC_SAS) sas_play(n); else pmd_play(n);
}

void music_stop(void)
{
    g_cur = 0;
    g_track = 0;
    if (g_mode == MUSIC_SAS) sas_stop(); else pmd_stop();
}

void music_fade(void)
{
    plog("music: fade out");
    g_cur = 0;
    g_track = 0;
    if (g_mode == MUSIC_SAS) sas_fade(); else pmd_fade();
}

void music_effect(int n)
{
    if (g_mode == MUSIC_FM) pmd_effect(n);
}

int music_set_mode(int mode)
{
    int again = g_track;
    if (mode == MUSIC_SAS && !sas_available()) mode = MUSIC_FM;
    if (mode == g_mode) return g_mode;

    if (g_mode == MUSIC_SAS) { sas_stop(); sas_close(); }
    else { pmd_stop(); pmd_shutdown(); }

    if (mode == MUSIC_SAS) {
        if (sas_open() == 0) g_mode = MUSIC_SAS;
        else { plog("music: SAS did not start, staying on FM"); g_mode = MUSIC_FM; pmd_init(); }
    } else {
        g_mode = MUSIC_FM;
        pmd_init();
    }
    plog("music: backend switched to %s (track %d is carried over)", g_mode == MUSIC_SAS ? "SAS (General MIDI)" : "FM (PMD)", again);
    g_cur = 0;
    g_track = 0;
    g_set.audio = g_mode == MUSIC_SAS ? 1 : 0;
    settings_save();
    if (again) music_play(again);       /* carry on with the same track in the new backend */
    return g_mode;
}
