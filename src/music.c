/* music.c - picks the backend for PLAY / MUSIC. See music.h. */
#include "music.h"
#include "pmd.h"
#include "sasb.h"
#include "fs.h"
#include "log.h"

#define CFG_NAME "PM2PORT.CFG"

static int g_mode = MUSIC_FM;
static int g_track;             /* last PLAY number that is still meant to be sounding, 0 = none (stopped or faded) */
static int g_cur;               /* last PLAY number started; PLAY of the same number is ignored, like the driver */

static void cfg_load(void)
{
    u32 n = 0;
    u8 *d = fs_read_loose(CFG_NAME, &n);
    if (!d) return;
    if (strstr((const char *)d, "audio=sas")) g_mode = MUSIC_SAS;
    free(d);
}

static void cfg_save(void)
{
    char buf[48];
    int n = snprintf(buf, sizeof(buf), "audio=%s\r\n", g_mode == MUSIC_SAS ? "sas" : "fm");
    if (fs_write_loose(CFG_NAME, buf, (u32)n) != 0) plog("music: cannot write %s", CFG_NAME);
}

int music_sas_available(void) { return sasb_available(); }
int music_mode(void)          { return g_mode; }

void music_init(void)
{
    cfg_load();
    if (g_mode == MUSIC_SAS) {
        if (!sasb_available() || sasb_open() != 0) { plog("music: SAS not available, using FM"); g_mode = MUSIC_FM; }
    }
    if (g_mode == MUSIC_FM) pmd_init();
}

void music_shutdown(void)
{
    pmd_shutdown();
    sasb_close();
}

int music_enabled(void) { return g_mode == MUSIC_SAS ? sasb_enabled() : pmd_enabled(); }

void music_play(int n)
{
    if (!((n >= 1 && n <= 31) || (n >= 1001 && n <= 1007))) return;
    if (n == g_cur) return;
    g_cur = n;
    g_track = n;
    if (g_mode == MUSIC_SAS) sasb_play(n); else pmd_play(n);
}

void music_stop(void)
{
    g_cur = 0;
    g_track = 0;
    if (g_mode == MUSIC_SAS) sasb_stop(); else pmd_stop();
}

void music_fade(void)
{
    g_cur = 0;
    g_track = 0;
    if (g_mode == MUSIC_SAS) sasb_fade(); else pmd_fade();
}

void music_effect(int n)
{
    if (g_mode == MUSIC_FM) pmd_effect(n);
}

int music_set_mode(int mode)
{
    int again = g_track;
    if (mode == MUSIC_SAS && !sasb_available()) mode = MUSIC_FM;
    if (mode == g_mode) return g_mode;

    if (g_mode == MUSIC_SAS) { sasb_stop(); sasb_close(); }
    else { pmd_stop(); pmd_shutdown(); }

    if (mode == MUSIC_SAS) {
        if (sasb_open() == 0) g_mode = MUSIC_SAS;
        else { plog("music: SAS did not start, staying on FM"); g_mode = MUSIC_FM; pmd_init(); }
    } else {
        g_mode = MUSIC_FM;
        pmd_init();
    }
    g_cur = 0;
    g_track = 0;
    cfg_save();
    if (again) music_play(again);       /* carry on with the same track in the new backend */
    return g_mode;
}
