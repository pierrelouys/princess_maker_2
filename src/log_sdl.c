/* log_sdl.c - generic implementation of log.h: lines to pm2_log.txt in the working folder (relative path). */
#include <stdarg.h>
#include <stdio.h>
#include <string.h>
#include "log.h"
#include "platform.h"
#include "settings.h"
#include "buildinfo.h"

static FILE *g_f;
static int g_on;
static int g_stamped;
void plog(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
static char g_stage[64] = "boot";

void log_set_enabled(int on)
{
    if (on && !g_f) g_f = fopen("pm2_log.txt", "w");
    g_on = on && g_f != NULL;
    if (g_on && !g_stamped) { g_stamped = 1; plog("build: %s", pm2_build_stamp()); }   /* first line of every log */
}

int log_enabled(void) { return g_on; }
void log_flush(void) {}

void log_init(void)
{
    log_set_enabled(g_set.log);
}

void plog(const char *fmt, ...)
{
    char buf[512];
    va_list ap;
    if (!g_on) return;
    va_start(ap, fmt);
    vsnprintf(buf, sizeof(buf), fmt, ap);
    va_end(ap);
    fprintf(g_f, "[%7u] %s\n", (unsigned)(plat_time_us() / 1000u), buf);
    fflush(g_f);
}

void log_stage(const char *name)
{
    strncpy(g_stage, name ? name : "?", sizeof(g_stage) - 1);
    g_stage[sizeof(g_stage) - 1] = 0;
}
