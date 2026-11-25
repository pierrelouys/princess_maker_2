/* log_sdl.c - generic implementation of log.h: lines to pm2_log.txt in the working folder. */
#include <stdarg.h>
#include <stdio.h>
#include <string.h>
#include "log.h"
#include "platform.h"

static FILE *g_f;
static char g_stage[64] = "boot";

void log_init(void)
{
    g_f = fopen("pm2_log.txt", "w");
}

void plog(const char *fmt, ...)
{
    char buf[320];
    va_list ap;
    if (!g_f) return;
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
