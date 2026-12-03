/* settings.c - PM2PORT.CFG, see settings.h. Plain stdio on a relative path (no absolute paths). */
#include "settings.h"

#define CFG_NAME "PM2PORT.CFG"

#ifdef PM2_WEB
#define FILTER_DEFAULT FLT_LINEAR       /* the browser scales: smooth (bilinear) unless the player picks pixelated */
#define LOG_DEFAULT 0                   /* the log file is not kept in the browser (pm2.js), so there is nowhere for it to go */
#elif defined(PSP)
#define FILTER_DEFAULT FLT_LINEAR
#else
#define FILTER_DEFAULT FLT_NEAREST      /* what the SDL build did before the setting existed: whole-number scale, no filter */
#endif
#ifndef LOG_DEFAULT
#define LOG_DEFAULT 1
#endif
static const char *const FLT_NAME[FLT_COUNT] = { "nearest", "linear", "box", "blend", "catmull" };

Settings g_set = { 0, LOG_DEFAULT, 0, FILTER_DEFAULT, 35, 1, 0, 0 };

static int g_mopi_in_file;          /* mopi is a hidden developer key: settings_save writes it back only if the file had it */

static void apply(const char *key, const char *val)
{
    if (!strcmp(key, "audio")) g_set.audio = (!strcmp(val, "gm") || !strcmp(val, "sas")) ? 1 : 0;
    else if (!strcmp(key, "log")) g_set.log = (!strcmp(val, "off") || !strcmp(val, "0")) ? 0 : 1;
    else if (!strcmp(key, "units")) g_set.imperial = !strcmp(val, "imperial") ? 1 : 0;
    else if (!strcmp(key, "filter")) {
        int i;
        for (i = 0; i < FLT_COUNT; i++) if (!strcmp(val, FLT_NAME[i])) g_set.filter = i;
    } else if (!strcmp(key, "bank")) {
        g_set.bank = !strcmp(val, "merlin") ? 1 : 0;
    } else if (!strcmp(key, "mopi")) {
        g_set.mopi = atoi(val) != 0;
        g_mopi_in_file = 1;
    } else if (!strcmp(key, "scroll")) {
        g_set.scroll = !strcmp(val, "smooth") ? 1 : 0;
    } else if (!strcmp(key, "soften")) {
        int v = atoi(val);
        g_set.soften = v < 0 ? 0 : (v > 100 ? 100 : v);
    }
}

void settings_load(void)
{
    char line[96];
    FILE *f;
    g_set.audio = 0;
    g_set.log = LOG_DEFAULT;
    g_set.imperial = 0;
    g_set.filter = FILTER_DEFAULT;
    g_set.soften = 35;
    g_set.scroll = 1;               /* default: smooth text */
    g_set.bank = 0;
    g_set.mopi = 0;
    g_mopi_in_file = 0;
    f = fopen(CFG_NAME, "rb");
    if (!f) return;
    while (fgets(line, sizeof(line), f)) {
        char *eq = strchr(line, '=');
        char *e;
        if (!eq) continue;
        *eq = 0;
        for (e = eq + 1; *e && *e != '\r' && *e != '\n'; e++) {}
        *e = 0;
        apply(line, eq + 1);
    }
    fclose(f);
}

void settings_save(void)
{
    FILE *f = fopen(CFG_NAME, "wb");
    if (!f) return;
    fprintf(f, "audio=%s\r\nlog=%s\r\nunits=%s\r\nfilter=%s\r\nsoften=%d\r\nscroll=%s\r\nbank=%s\r\n", g_set.audio ? "gm" : "fm", g_set.log ? "on" : "off",
            g_set.imperial ? "imperial" : "metric", FLT_NAME[g_set.filter >= 0 && g_set.filter < FLT_COUNT ? g_set.filter : FILTER_DEFAULT], g_set.soften,
            g_set.scroll ? "smooth" : "instant", g_set.bank ? "merlin" : "timgm");
    if (g_mopi_in_file) fprintf(f, "mopi=%d\r\n", g_set.mopi);      /* hidden debug key: kept if the file had it, never added */
    fclose(f);
}
