/* perf.h - frame-time attribution (main thread). Every microsecond of wall time between two reports is charged to
 * exactly ONE bucket (the innermost one entered; nested buckets are exclusive of their parent), so the ms/frame
 * buckets add up to the total. Anything not inside a bucket is "other" (the Princess BASIC interpreter, primitives,
 * game logic). Only the main thread may enter/leave. Costs next to nothing when off (it follows the log setting:
 * the report goes to the log). Once per second one line is logged:
 *   [PM2-DIAG] perf: t=3s fps=59.9 | ms/frame: total=16.68 other=... | steps=.. blits=.. | audio thread ... | free=...
 */
#ifndef PM2_PERF_H
#define PM2_PERF_H
#include "common.h"

enum {
    PF_OTHER,       /* script interpreter, primitives, game logic: everything not listed below */
    PF_INPUT,       /* reading the pad */
    PF_BLIT,        /* screen drawing: gfx_put / gfx_get / gfx_box / gfx_clear */
    PF_TEXT,        /* gfx_text (glyph drawing) */
    PF_PT1,         /* picture file decoding (bank_append) */
    PF_IO,          /* reading game files (fs_read, fs_read_loose) */
    PF_UPLOAD,      /* screen -> texture copy + cache writeback */
    PF_DRAW,        /* building the GU list */
    PF_GPU,         /* CPU waiting for the GE to finish */
    PF_VSYNC,       /* waiting for vblank (idle) */
    PF_PRESENT,     /* swapping buffers */
    PF_AUDIO_SYNC,  /* main thread waiting for the audio thread to take a request */
    PF_LOG,         /* writing the log */
    PF_N
};

enum { PC_STEPS, PC_BLITS, PC_PIXELS, PC_READS, PC_READ_BYTES, PC_PRESENTS, PC_N };

extern int g_perf_on;

void perf_set_enabled(int on);          /* main thread; on = restart the measurement */
void perf_enter(int bucket);
void perf_leave(void);
void perf_count(int counter, u32 n);
void perf_frame(void);                  /* one frame done (main thread); logs once per second */
void perf_sas(u32 seq_us, u32 core_us, u32 wait_us);   /* SAS audio thread: sequencer / __sceSasCore / blocked in sceAudio */
void perf_audio(u32 synth_us, u32 wait_us);   /* audio thread: time mixing / time blocked in sceAudio */

#define PERF_ENTER(b)    do { if (g_perf_on) perf_enter(b); } while (0)
#define PERF_LEAVE()     do { if (g_perf_on) perf_leave(); } while (0)
#define PERF_COUNT(c, n) do { if (g_perf_on) perf_count((c), (u32)(n)); } while (0)

#endif
