/* log_psp.c - PSP implementation of log.h: file log with a watchdog thread that reports the current stage every 2 s. */
#include <pspkernel.h>
#include <pspiofilemgr.h>
#include <stdarg.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include "log.h"

#define SINKS 2
static char g_path[SINKS][160];
static int  g_nsink;
static char g_stage[64] = "boot";
static volatile int g_hb_count;

static void sink_write(const char *path, const char *buf, int n, int flags)
{
    SceUID fd = sceIoOpen(path, flags, 0777);
    if (fd < 0) return;
    sceIoWrite(fd, buf, n);
    sceIoClose(fd);
}

static void emit(const char *line, int n)
{
    int i;
    for (i = 0; i < g_nsink; i++)
        sink_write(g_path[i], line, n, PSP_O_WRONLY | PSP_O_CREAT | PSP_O_APPEND);
}

void plog(const char *fmt, ...)
{
    char buf[320];
    va_list ap;
    int n;
    unsigned ms = (unsigned)(sceKernelGetSystemTimeWide() / 1000);

    n = snprintf(buf, sizeof(buf), "[%7u] ", ms);
    va_start(ap, fmt);
    vsnprintf(buf + n, sizeof(buf) - (size_t)n - 2, fmt, ap);
    va_end(ap);
    n = (int)strlen(buf);
    buf[n++] = '\n';
    buf[n] = 0;
    emit(buf, n);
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
        if (g_hb_count < 600) {
            g_hb_count++;
            plog("heartbeat %d stage=%s", g_hb_count, g_stage);
        }
    }
    return 0;
}

void log_init(void)
{
    char cwd[128];
    char first[200];
    int th, i;

    g_nsink = 0;
    if (getcwd(cwd, sizeof(cwd)) && cwd[0]) {
        size_t l = strlen(cwd);
        snprintf(g_path[g_nsink], sizeof(g_path[0]), "%s%spm2_log.txt", cwd, (l && cwd[l - 1] == '/') ? "" : "/");
        g_nsink++;
    } else {
        cwd[0] = 0;
    }
    snprintf(g_path[g_nsink++], sizeof(g_path[0]), "ms0:/pm2_log.txt");

    /* truncate and keep only the sinks that can actually be opened */
    {
        int keep = 0;
        for (i = 0; i < g_nsink; i++) {
            SceUID fd = sceIoOpen(g_path[i], PSP_O_WRONLY | PSP_O_CREAT | PSP_O_TRUNC, 0777);
            if (fd >= 0) {
                sceIoClose(fd);
                if (keep != i) memcpy(g_path[keep], g_path[i], sizeof(g_path[0]));
                keep++;
            }
        }
        g_nsink = keep;
    }

    snprintf(first, sizeof(first), "log start; cwd='%s'; sinks=%d", cwd, g_nsink);
    plog("%s", first);
    for (i = 0; i < g_nsink; i++) plog("sink %d: %s", i, g_path[i]);

    th = sceKernelCreateThread("pm2_log_wd", wd_thread, 0x30, 0x4000, 0, NULL);
    if (th >= 0) sceKernelStartThread(th, 0, NULL);
    else plog("watchdog thread create failed: 0x%08X", (unsigned)th);
}
