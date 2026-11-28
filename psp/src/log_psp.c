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
#include "buildinfo.h"

#define LOG_FILE "pm2_log.txt"

static int g_on;                    /* logging enabled */
static int g_open;                  /* the file was created (truncated) this run */
static int g_wd_started;
static SceUID g_main_tid = -1;      /* only the main thread is charged to the perf bucket "log" */
static char g_stage[64] = "boot";
static volatile int g_hb_count;

/* plog() only copies the line into a RAM buffer (a few microseconds). A low-priority thread writes the buffer to the
 * file in one open/append/close every ~100 ms, and log_flush() does it at once (exit paths, Settings log off). Before
 * this every line was its own open/write/close over host0 (about 10 ms each), which stalled the main thread. */
#define LOGBUF 65536
static char g_buf[LOGBUF], g_out[LOGBUF];
static int g_len, g_dropped;
static SceUID g_sema = -1, g_flush_sema = -1;

/* The I/O manager keeps a current directory PER THREAD (SceIoCwd, pspiofilemgr_kernel.h), so the relative path
 * "pm2_log.txt" only resolves on the main thread: from the watchdog or flush thread sceIoOpen fails. The file is
 * therefore opened once on the main thread (log_set_enabled) and the handle, which is valid in every thread, is used. */
static SceUID g_fd = -1;

static void file_append(const char *buf, int n)
{
    if (g_fd >= 0) sceIoWrite(g_fd, buf, n);
}

void log_flush(void)
{
    int n, dropped;
    if (g_sema < 0) return;
    sceKernelWaitSema(g_flush_sema, 1, NULL);          /* one writer at a time keeps the lines in order */
    sceKernelWaitSema(g_sema, 1, NULL);
    n = g_len; dropped = g_dropped;
    memcpy(g_out, g_buf, (size_t)n);
    g_len = 0; g_dropped = 0;
    sceKernelSignalSema(g_sema, 1);
    if (dropped) n += snprintf(g_out + n, 64, "[log buffer full: %d lines lost]\n", dropped);
    if (n > 0) file_append(g_out, n);
    sceKernelSignalSema(g_flush_sema, 1);
}

static void sink_write(const char *buf, int n)
{
    if (g_sema < 0) { file_append(buf, n); return; }
    sceKernelWaitSema(g_sema, 1, NULL);
    if (g_len + n <= LOGBUF - 64) { memcpy(g_buf + g_len, buf, (size_t)n); g_len += n; }
    else g_dropped++;
    sceKernelSignalSema(g_sema, 1);
}

static int flush_thread(SceSize args, void *argp)
{
    (void)args; (void)argp;
    for (;;) { sceKernelDelayThread(100000); log_flush(); }
    return 0;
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
            g_fd = sceIoOpen(LOG_FILE, PSP_O_WRONLY | PSP_O_CREAT | PSP_O_TRUNC, 0777);
            if (g_fd < 0) return;
            g_open = 1;
        }
        if (g_on) return;
        g_on = 1;
        plog("build: %s", pm2_build_stamp());                 /* first line of every log */
        plog("log: on (file %s, relative to the current directory)", LOG_FILE);
        if (g_sema < 0) {
            g_sema = sceKernelCreateSema("pm2_log_q", 0, 1, 1, NULL);
            g_flush_sema = sceKernelCreateSema("pm2_log_f", 0, 1, 1, NULL);
            if (g_sema < 0 || g_flush_sema < 0) { g_sema = -1; }
            else {
                SceUID ft = sceKernelCreateThread("pm2_log_fl", flush_thread, 0x60, 0x4000, 0, NULL);
                if (ft >= 0) sceKernelStartThread(ft, 0, NULL);
            }
        }
        if (!g_wd_started) {
            SceUID th = sceKernelCreateThread("pm2_log_wd", wd_thread, 0x30, 0x4000, 0, NULL);
            if (th >= 0) { sceKernelStartThread(th, 0, NULL); g_wd_started = 1; }
            else plog("watchdog thread create failed: 0x%08X", (unsigned)th);
        }
        perf_set_enabled(1);
    } else {
        if (g_on) { plog("log: off (Settings)"); log_flush(); }
        perf_set_enabled(0);
        g_on = 0;
    }
}

void log_init(void)
{
    g_main_tid = sceKernelGetThreadId();
    log_set_enabled(g_set.log);
}
