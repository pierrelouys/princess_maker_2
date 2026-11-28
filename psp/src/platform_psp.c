/* platform_psp.c - native PSP backend of platform.h: input, timing, present. The screen is a render target in VRAM drawn by the GE (gfx_ge.c);
 * present() only adds the final pass (CLUT16 read of the surface, scaled to 435x272) and swaps. */
#include "platform.h"
#include "pmd.h"
#include "music.h"
#include "gfx.h"
#include "log.h"
#include "perf.h"

#include <pspkernel.h>
#include <pspaudio.h>
#include <pspiofilemgr.h>
#include <pspdisplay.h>
#include <pspctrl.h>
#include <pspgu.h>
#include <psputils.h>

void gfxge_init_gu(void);              /* gfx_ge.c */
void gfxge_present_commands(void);
void gfxge_swap(void);

static u64 g_start_us;
static u32 g_pad_now, g_pad_prev, g_edge;
static u32 g_last_present_ms;

static int exit_cb(int arg1, int arg2, void *common)
{
    (void)arg1; (void)arg2; (void)common;
    plog("exit callback fired (HOME/exit requested)");
    log_flush();
    sceKernelExitGame();
    return 0;
}

static int cb_thread(SceSize args, void *argp)
{
    int id;
    (void)args; (void)argp;
    id = sceKernelCreateCallback("exit", exit_cb, NULL);
    plog("callback thread: created callback id=0x%08X", (unsigned)id);
    sceKernelRegisterExitCallback(id);
    sceKernelSleepThreadCB();
    return 0;
}

static u64 now_us(void)
{
    return (u64)sceKernelGetSystemTimeWide();
}

int psp_mem_start(void);                /* mem_psp.c: measure the heap end once, before the big allocations below */

void plat_init(void)
{
    int th;

    psp_mem_start();

    th = sceKernelCreateThread("exit_thread", cb_thread, 0x11, 0xFA0, 0, NULL);
    plog("plat_init: exit thread create th=0x%08X", (unsigned)th);
    if (th >= 0) sceKernelStartThread(th, 0, NULL);

    sceCtrlSetSamplingCycle(0);
    sceCtrlSetSamplingMode(PSP_CTRL_MODE_DIGITAL);

    plog("plat_init: gfx_clut=%p", (void *)gfx_clut);
    gfxge_init_gu();

    g_start_us = now_us();
    g_pad_now = g_pad_prev = g_edge = 0;
    gfx_dirty = 1;
}

/* The frame list was written by gfx_ge.c while the game drew; this adds the final pass (surface -> CLUT16 -> 435x272), ends
 * the list, waits for the GE and for vblank, and swaps. */
static void present(void)
{
    static int n_present;
    n_present++;
    PERF_ENTER(PF_DRAW);
    gfxge_present_commands();
    PERF_LEAVE();
    PERF_ENTER(PF_GPU);
    sceGuSync(GU_SYNC_FINISH, GU_SYNC_WHAT_DONE);
    PERF_LEAVE();
    PERF_ENTER(PF_VSYNC);
    sceDisplayWaitVblankStart();
    PERF_LEAVE();
    PERF_ENTER(PF_PRESENT);
    gfxge_swap();
    PERF_LEAVE();
    PERF_COUNT(PC_PRESENTS, 1);
    if (log_enabled() && (n_present <= 3 || n_present % 300 == 0)) plog("present #%d", n_present);
    gfx_dirty = 0;
    g_last_present_ms = (u32)(now_us() / 1000);
}

static void read_pad(void)
{
    SceCtrlData pad;
    PERF_ENTER(PF_INPUT);
    g_pad_prev = g_pad_now;
    if (sceCtrlPeekBufferPositive(&pad, 1) > 0) g_pad_now = pad.Buttons;
    g_edge |= g_pad_now & ~g_pad_prev;
    PERF_LEAVE();
}

void plat_frame(void)
{
    read_pad();
    if (gfx_dirty) present();
    else { PERF_ENTER(PF_VSYNC); sceDisplayWaitVblankStart(); PERF_LEAVE(); }
    perf_frame();
}

void plat_flush(void)
{
    u32 ms = (u32)(now_us() / 1000);
    if (gfx_dirty && ms - g_last_present_ms >= 16) {
        read_pad();
        present();
        perf_frame();
    }
}

u32 plat_ticks60(void)
{
    return (u32)((now_us() - g_start_us) * 60ULL / 1000000ULL);
}

u32 plat_buttons(void) { return g_pad_now; }
u32 plat_pressed(void) { u32 e = g_edge; g_edge = 0; return e; }

void plat_exit(void)
{
    music_shutdown();
    plog("plat_exit: GU term, exit game");
    sceGuDisplay(GU_FALSE);
    sceGuTerm();
    log_flush();
    sceKernelExitGame();
}

/* ------------------------------------------------------------------ services for the shared core */

/* the shared button bits are the PSP ones */
typedef char chk_btn_cross[(PM2_BTN_CROSS == PSP_CTRL_CROSS) ? 1 : -1];
typedef char chk_btn_circle[(PM2_BTN_CIRCLE == PSP_CTRL_CIRCLE) ? 1 : -1];
typedef char chk_btn_start[(PM2_BTN_START == PSP_CTRL_START) ? 1 : -1];
typedef char chk_btn_up[(PM2_BTN_UP == PSP_CTRL_UP) ? 1 : -1];
typedef char chk_btn_down[(PM2_BTN_DOWN == PSP_CTRL_DOWN) ? 1 : -1];
typedef char chk_btn_left[(PM2_BTN_LEFT == PSP_CTRL_LEFT) ? 1 : -1];
typedef char chk_btn_right[(PM2_BTN_RIGHT == PSP_CTRL_RIGHT) ? 1 : -1];

u32 plat_time_us(void) { return (u32)sceKernelGetSystemTimeLow(); }

void plat_sleep_us(u32 us) { sceKernelDelayThread(us); }

const char *plat_data_dir(void) { return NULL; }

int plat_list_dir(const char *path, int (*cb)(const char *name, int is_dir, void *ud), void *ud)
{
    SceUID d = sceIoDopen(path);
    SceIoDirent e;
    if (d < 0) return -1;
    memset(&e, 0, sizeof(e));
    while (sceIoDread(d, &e) > 0) {
        int stop = cb(e.d_name, (e.d_stat.st_attr & FIO_SO_IFDIR) != 0, ud);
        memset(&e, 0, sizeof(e));
        if (stop) break;
    }
    sceIoDclose(d);
    return 0;
}

/* audio: a thread that pulls blocks from the music player and hands them to sceAudio */

static s16 g_abuf[PMD_BLOCK * 2] __attribute__((aligned(64)));
static volatile int g_arun;
static volatile int g_aready;       /* 0 = starting, 1 = channel reserved, -1 = failed */
static int g_athread = -1;

static int audio_thread(SceSize args, void *argp)
{
    int ch;
    (void)args;
    (void)argp;
    ch = sceAudioChReserve(PSP_AUDIO_NEXT_CHANNEL, PMD_BLOCK, PSP_AUDIO_FORMAT_STEREO);
    if (ch < 0) { g_aready = -1; return 0; }
    g_aready = 1;
    while (g_arun) {
        u32 t0 = (u32)sceKernelGetSystemTimeLow(), t1, t2;
        pmd_mix(g_abuf, PMD_BLOCK);
        t1 = (u32)sceKernelGetSystemTimeLow();
        sceAudioOutputBlocking(ch, PSP_AUDIO_VOLUME_MAX, g_abuf);
        t2 = (u32)sceKernelGetSystemTimeLow();
        perf_audio(t1 - t0, t2 - t1);       /* this thread is not part of the main-thread total */
    }
    sceAudioChRelease(ch);
    return 0;
}

int plat_audio_open(void)
{
    int tries;
    if (g_athread >= 0) return 0;
    g_arun = 1;
    g_aready = 0;
    g_athread = sceKernelCreateThread("pmd_audio", audio_thread, 0x20, 0x10000, 0, NULL);
    if (g_athread < 0) return -1;
    sceKernelStartThread(g_athread, 0, NULL);
    for (tries = 0; tries < 100 && g_aready == 0; tries++) sceKernelDelayThread(2000);
    if (g_aready <= 0) { g_arun = 0; g_athread = -1; return -1; }
    return 0;
}

void plat_audio_close(void)
{
    if (g_athread < 0) return;
    g_arun = 0;
    sceKernelDelayThread(80000);
    g_athread = -1;
}
