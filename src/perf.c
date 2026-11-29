/* perf.c - see perf.h. */
#include "perf.h"
#include "platform.h"
#include "log.h"
#include "music.h"
#ifdef PSP
#include <pspkernel.h>
#include <malloc.h>
#endif

int g_perf_on;

static const char *const NAME[PF_N] = {
    "other", "input", "blit", "text", "pt1", "io", "upload", "draw", "gpu", "vsync", "present", "audio_sync", "log"
};

#define DEPTH 16
static u32 g_acc[PF_N];
static u32 g_cnt[PC_N];
static int g_stack[DEPTH];
static int g_depth, g_cur;
static u32 g_last, g_win, g_run, g_frames;
static volatile u32 g_a_synth, g_a_wait;        /* written by the audio thread only, never reset */
static u32 g_a_synth0, g_a_wait0;
static volatile u32 g_s_seq, g_s_core, g_s_wait;     /* SAS thread, same rules */
static u32 g_s_seq0, g_s_core0, g_s_wait0;

void perf_set_enabled(int on)
{
    if (on && !g_perf_on) {
        u32 now = plat_time_us();
        memset(g_acc, 0, sizeof(g_acc));
        memset(g_cnt, 0, sizeof(g_cnt));
        g_depth = 0;
        g_cur = PF_OTHER;
        g_last = g_win = g_run = now;
        g_frames = 0;
        g_a_synth0 = g_a_synth;
        g_a_wait0 = g_a_wait;
        g_s_seq0 = g_s_seq; g_s_core0 = g_s_core; g_s_wait0 = g_s_wait;
        g_perf_on = 1;
    } else if (!on) {
        g_perf_on = 0;
    }
}

void perf_enter(int b)
{
    u32 now = plat_time_us();
    g_acc[g_cur] += now - g_last;
    g_last = now;
    if (g_depth < DEPTH) g_stack[g_depth] = g_cur;
    g_depth++;
    g_cur = b;
}

void perf_leave(void)
{
    u32 now;
    if (g_depth <= 0) return;          /* entered while the measurement was off */
    now = plat_time_us();
    g_acc[g_cur] += now - g_last;
    g_last = now;
    g_depth--;
    g_cur = g_depth < DEPTH ? g_stack[g_depth] : PF_OTHER;
}

void perf_count(int c, u32 n) { g_cnt[c] += n; }

void perf_sas(u32 seq_us, u32 core_us, u32 wait_us)
{
    if (!g_perf_on) return;
    g_s_seq += seq_us;
    g_s_core += core_us;
    g_s_wait += wait_us;
}

void perf_audio(u32 synth_us, u32 wait_us)
{
    if (!g_perf_on) return;
    g_a_synth += synth_us;
    g_a_wait += wait_us;
}

/* x / (10 * frames) rounded: microseconds summed over the window -> hundredths of a ms per frame. Cumulative
 * rounding in report() makes the printed buckets add up to the printed total exactly. */
static u32 hund(u64 us, u32 frames) { return (u32)((us + 5ull * frames) / (10ull * frames)); }

#ifdef PSP
int psp_mem_sample(u32 *total_free, u32 *top_block, u32 *in_use, u32 *arena);   /* psp/src/mem_psp.c (mallinfo + sbrk, as nh_psp) */
void psp_ge_stats(char *b, unsigned n);                                          /* psp/src/gfx_ge.c: texture cache, list flushes, surfaces, saved areas */
#endif

static void mem_text(char *b, size_t n)
{
#ifdef PSP
    u32 fr, top, used, arena;
    if (psp_mem_sample(&fr, &top, &used, &arena)) {         /* heap block: what malloc has left, not the partition outside it */
        snprintf(b, n, "heap_free=%u.%u MB (%u B) top_block=%u B in_use=%u B arena=%u B | partition_free=%u KB",
                 fr >> 20, ((fr & 0xFFFFFu) * 10u) >> 20, fr, top, used, arena, (u32)(sceKernelTotalFreeMemSize() / 1024));
    } else {                                                /* calibration failed: kernel figures only (outside the heap block) */
        snprintf(b, n, "heap_free=unavailable partition_free=%u KB partition_max_block=%u KB",
                 (u32)(sceKernelTotalFreeMemSize() / 1024), (u32)(sceKernelMaxFreeMemSize() / 1024));
    }
    {
        size_t l = strlen(b);
        if (l + 4 < n) { b[l++] = ' '; b[l++] = '|'; b[l++] = ' '; b[l] = 0; psp_ge_stats(b + l, (unsigned)(n - l)); }
    }
#else
    b[0] = 0;
    (void)n;
#endif
}

static void report(u32 now)
{
    u32 acc[PF_N], cnt[PC_N], frames = g_frames, total = now - g_win, s0, w0, q0, c0, v0;
    u64 cum = 0;
    u32 prev_h = 0, sum_h = 0;
    char line[1024], mem[480];
    int i, n;

    g_acc[g_cur] += now - g_last;       /* close the open interval */
    memcpy(acc, g_acc, sizeof(acc));
    memcpy(cnt, g_cnt, sizeof(cnt));
    s0 = g_a_synth - g_a_synth0; g_a_synth0 = g_a_synth;
    w0 = g_a_wait - g_a_wait0;   g_a_wait0 = g_a_wait;
    q0 = g_s_seq - g_s_seq0;     g_s_seq0 = g_s_seq;
    c0 = g_s_core - g_s_core0;   g_s_core0 = g_s_core;
    v0 = g_s_wait - g_s_wait0;   g_s_wait0 = g_s_wait;
    memset(g_acc, 0, sizeof(g_acc));
    memset(g_cnt, 0, sizeof(g_cnt));
    g_frames = 0;
    g_last = g_win = now;               /* the log call below is charged to the next window */
    if (!frames || !total) return;

    mem_text(mem, sizeof(mem));
    n = snprintf(line, sizeof(line), "[PM2-DIAG] perf: t=%us fps=%u.%u | ms/frame: total=%u.%02u",
                 (unsigned)((now - g_run) / 1000000u), (unsigned)((u64)frames * 10000000ull / total / 10u),
                 (unsigned)(((u64)frames * 10000000ull / total) % 10u),
                 (unsigned)(hund(total, frames) / 100u), (unsigned)(hund(total, frames) % 100u));
    for (i = 0; i < PF_N; i++) {
        u32 h;
        cum += acc[i];
        h = hund(cum, frames);
        sum_h += h - prev_h;
        n += snprintf(line + n, sizeof(line) - (size_t)n, " %s=%u.%02u", NAME[i],
                      (unsigned)((h - prev_h) / 100u), (unsigned)((h - prev_h) % 100u));
        if (n >= (int)sizeof(line)) n = (int)sizeof(line) - 1;
        prev_h = h;
    }
    (void)sum_h;                        /* == hund(total) because cum == total */
    n += snprintf(line + n, sizeof(line) - (size_t)n,
                  " | steps=%u.%u blits=%u.%u kpx=%u.%u reads=%u (%u KB) presents=%u"
                  " | audio thread (not in total) ms/s: synth=%u.%u wait=%u.%u | %s",
                  (unsigned)(cnt[PC_STEPS] / frames), (unsigned)((cnt[PC_STEPS] * 10u / frames) % 10u),
                  (unsigned)(cnt[PC_BLITS] / frames), (unsigned)((cnt[PC_BLITS] * 10u / frames) % 10u),
                  (unsigned)(cnt[PC_PIXELS] / 1000u / frames), (unsigned)((cnt[PC_PIXELS] / 100u / frames) % 10u),
                  (unsigned)cnt[PC_READS], (unsigned)(cnt[PC_READ_BYTES] >> 10), (unsigned)cnt[PC_PRESENTS],
                  (unsigned)((u64)s0 * 10000ull / total / 10u), (unsigned)((u64)s0 * 10000ull / total % 10u),
                  (unsigned)((u64)w0 * 10000ull / total / 10u), (unsigned)((u64)w0 * 10000ull / total % 10u), mem);
    /* which backend is making the sound, and the SAS thread's cost when it is (ms of thread time per second) */
    n += snprintf(line + n, sizeof(line) - (size_t)n, " | music=%s", music_mode() == MUSIC_GM ? MUSIC_GM_TAG : "FM");
#ifdef PSP
    if (music_mode() == MUSIC_GM && n < (int)sizeof(line))
        n += snprintf(line + n, sizeof(line) - (size_t)n, " sas thread ms/s: seq=%u.%u core=%u.%u wait=%u.%u",
                      (unsigned)((u64)q0 * 10000ull / total / 10u), (unsigned)((u64)q0 * 10000ull / total % 10u),
                      (unsigned)((u64)c0 * 10000ull / total / 10u), (unsigned)((u64)c0 * 10000ull / total % 10u),
                      (unsigned)((u64)v0 * 10000ull / total / 10u), (unsigned)((u64)v0 * 10000ull / total % 10u));
#endif
    plog("%s", line);
}

void perf_frame(void)
{
    u32 now;
    if (!g_perf_on) return;
    g_frames++;
    now = plat_time_us();
    if (now - g_win >= 1000000u) report(now);
}
