/* log_psp.c - PSP implementation of log.h: file log (RELATIVE path pm2_log.txt: the current directory, host0:/
 * under PSPLINK) with a watchdog thread that reports the current stage every 2 s. Off by default only if the
 * settings say so (log=off in PM2PORT.CFG); it can be switched at run time (Settings menu). */
#include <pspkernel.h>
#include <pspiofilemgr.h>
#include <stdarg.h>
#include <stdio.h>
#include <string.h>
#include "log.h"
#include "perf.h"
#include "settings.h"

#define LOG_FILE "pm2_log.txt"

static int g_on;                    /* logging enabled */
static int g_open;                  /* the file was created (truncated) this run */
static int g_wd_started;
static SceUID g_main_tid = -1;      /* only the main thread is charged to the perf bucket "log" */
static char g_stage[64] = "boot";
static volatile int g_hb_count;

static void sink_write(const char *buf, int n)
{
    SceUID fd = sceIoOpen(LOG_FILE, PSP_O_WRONLY | PSP_O_CREAT | PSP_O_APPEND, 0777);
    if (fd < 0) return;
    sceIoWrite(fd, buf, n);
    sceIoClose(fd);
}

void plog(const char *fmt, ...)
{
    char buf[640];
    va_list ap;
    int n, main_thread;
    unsigned ms;

    if (!g_on) return;
    main_thread = (sceKernelGetThreadId() == g_main_tid);
    if (main_thread) PERF_ENTER(PF_LOG);
    ms = (unsigned)(sceKernelGetSystemTimeWide() / 1000);
    n = snprintf(buf, sizeof(buf), "[%7u] ", ms);
    va_start(ap, fmt);
    vsnprintf(buf + n, sizeof(buf) - (size_t)n - 2, fmt, ap);
    va_end(ap);
    n = (int)strlen(buf);
    buf[n++] = '\n';
    buf[n] = 0;
    sink_write(buf, n);
    if (main_thread) PERF_LEAVE();
}

void log_stage(const char *name)
{
    strncpy(g_stage, name ? name : "?", sizeof(g_stage) - 1);
    g_stage[sizeof(g_stage) - 1] = 0;
}

static int wd_thread(SceSize args, void *argp)
{
    (void)args; (void)argp;
    for (;;) {
        sceKernelDelayThread(2000000);
        if (g_on && g_hb_count < 600) {
            g_hb_count++;
            plog("heartbeat %d stage=%s", g_hb_count, g_stage);
        }
    }
    return 0;
}

int log_enabled(void) { return g_on; }

void log_set_enabled(int on)
{
    if (on) {
        if (!g_open) {
            SceUID fd = sceIoOpen(LOG_FILE, PSP_O_WRONLY | PSP_O_CREAT | PSP_O_TRUNC, 0777);
            if (fd < 0) return;
            sceIoClose(fd);
            g_open = 1;
        }
        if (g_on) return;
        g_on = 1;
        plog("log: on (file %s, relative to the current directory)", LOG_FILE);
        if (!g_wd_started) {
            SceUID th = sceKernelCreateThread("pm2_log_wd", wd_thread, 0x30, 0x4000, 0, NULL);
            if (th >= 0) { sceKernelStartThread(th, 0, NULL); g_wd_started = 1; }
            else plog("watchdog thread create failed: 0x%08X", (unsigned)th);
        }
        perf_set_enabled(1);
    } else {
        if (g_on) plog("log: off (Settings)");
        perf_set_enabled(0);
        g_on = 0;
    }
}

void log_init(void)
{
    g_main_tid = sceKernelGetThreadId();
    log_set_enabled(g_set.log);
}
