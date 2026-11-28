/* settings.c - PM2PORT.CFG, see settings.h. Plain stdio on a relative path (no absolute paths). */
#include "settings.h"

#define CFG_NAME "PM2PORT.CFG"

Settings g_set = { 0, 1, 0 };

static void apply(const char *key, const char *val)
{
    if (!strcmp(key, "audio")) g_set.audio = !strcmp(val, "sas") ? 1 : 0;
    else if (!strcmp(key, "log")) g_set.log = (!strcmp(val, "off") || !strcmp(val, "0")) ? 0 : 1;
    else if (!strcmp(key, "units")) g_set.imperial = !strcmp(val, "imperial") ? 1 : 0;
}

void settings_load(void)
{
    char line[96];
    FILE *f;
    g_set.audio = 0;
    g_set.log = 1;
    g_set.imperial = 0;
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
    fprintf(f, "audio=%s\r\nlog=%s\r\nunits=%s\r\n", g_set.audio ? "sas" : "fm", g_set.log ? "on" : "off",
            g_set.imperial ? "imperial" : "metric");
    fclose(f);
}
