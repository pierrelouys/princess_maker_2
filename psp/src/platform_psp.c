/* platform_psp.c - native PSP backend of platform.h: GU output of the 16-colour indexed screen, input, timing.
 *
 * The 640x400 screen is kept as 8-bit indices. PSP textures are limited to 512x512, so the
 * screen is uploaded as two 320x400 T8 halves that share one 256-entry CLUT; palette changes
 * only rewrite the CLUT. The picture is scaled to 435x272 (4:2.5 aspect kept) and centred.
 */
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

#define TEX_W 512
#define TEX_H 512
#define STRIPS 5                /* 64-texel strips per 320-texel half */

static unsigned int __attribute__((aligned(16))) g_list[32768];

/* Two 320x400 T8 halves, buffer width 512 (the PSP texture limit). The GE fills them from gfx_fb with sceGuCopyImage,
 * so the CPU copies nothing. One spare row keeps the linear filter at the bottom edge on black. */
static u8 __attribute__((aligned(16))) g_tex[2][TEX_W * (GFX_H + 1)];

typedef struct { float u, v; unsigned int color; float x, y, z; } Vtx;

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

    plog("plat_init: g_list=%p gfx_fb=%p g_tex0=%p g_tex1=%p gfx_clut=%p", (void *)g_list, (void *)gfx_fb, (void *)g_tex[0], (void *)g_tex[1], (void *)gfx_clut);
    {
        int r = sceGuInit();
        plog("plat_init: sceGuInit rc=%d", r);
        r = sceGuStart(GU_DIRECT, g_list);
        plog("plat_init: sceGuStart rc=%d", r);
    }
    sceGuDrawBuffer(GU_PSM_5650, (void *)0, 512);
    sceGuDispBuffer(480, 272, (void *)0x88000, 512);
    sceGuDepthBuffer((void *)0x110000, 512);
    sceGuOffset(2048 - 240, 2048 - 136);
    sceGuViewport(2048, 2048, 480, 272);
    sceGuDepthRange(65535, 0);
    sceGuScissor(0, 0, 480, 272);
    sceGuEnable(GU_SCISSOR_TEST);
    sceGuDisable(GU_DEPTH_TEST);
    sceGuDisable(GU_BLEND);
    sceGuDisable(GU_CULL_FACE);
    sceGuDisable(GU_LIGHTING);
    sceGuDisable(GU_FOG);
    plog("plat_init: GU state set, finishing list");
    sceGuFinish();
    PERF_LEAVE();
    PERF_ENTER(PF_GPU);
    sceGuSync(GU_SYNC_FINISH, GU_SYNC_WHAT_DONE);
    PERF_LEAVE();
    plog("plat_init: list synced");
    sceDisplayWaitVblankStart();
    sceGuDisplay(GU_TRUE);
    plog("plat_init: display on");

    g_start_us = now_us();
    g_pad_now = g_pad_prev = g_edge = 0;
    gfx_dirty = 1;
}

static void present(void)
{
    int half;
    const float W = 435.0f, X0 = 22.5f;
    static int n_present;
    static int g_clear_n = 2;
    int verbose;

    n_present++;
    verbose = log_enabled() && ((n_present <= 3) || (n_present % 300 == 0));
    if (verbose) {
        unsigned nz = 0;
        PERF_ENTER(PF_LOG);
        int yy, xx;
        for (yy = 0; yy < GFX_H; yy++)
            for (xx = 0; xx < GFX_W; xx++)
                if (gfx_fb[yy][xx]) nz++;
        plog("present #%d: begin; nonzero_pixels=%u clut[0]=%08X clut[1]=%08X clut[15]=%08X", n_present, nz,
             (unsigned)gfx_clut[0], (unsigned)gfx_clut[1], (unsigned)gfx_clut[15]);
        PERF_LEAVE();
    }

    /* The GE does the whole picture: the CPU only writes gfx_fb back to RAM; the GE copies it into two 512-wide T8
     * textures (sceGuCopyImage moves 16- or 32-bit units only, so the 8-bit pixels go as 16-bit pairs), then draws them
     * through the CLUT, scaled, in strips of 64 source texels. The borders are cleared for the first two frames only
     * (two display buffers); nothing ever draws there. */
    PERF_ENTER(PF_UPLOAD);
    sceKernelDcacheWritebackRange(gfx_fb, sizeof(gfx_fb));
    PERF_LEAVE();

    PERF_ENTER(PF_DRAW);
    {
        int r = sceGuStart(GU_DIRECT, g_list);
        if (verbose) plog("present #%d: sceGuStart rc=%d", n_present, r);
    }
    for (half = 0; half < 2; half++)
        sceGuCopyImage(GU_PSM_5650, half * (320 / 2), 0, 320 / 2, GFX_H, GFX_W / 2, gfx_fb, 0, 0, TEX_W / 2, g_tex[half]);
    sceGuTexSync();
    if (g_clear_n > 0) {
        g_clear_n--;
        sceGuClearColor(0xFF000000);
        sceGuClear(GU_COLOR_BUFFER_BIT);
    }
    sceGuEnable(GU_TEXTURE_2D);
    sceGuTexMode(GU_PSM_T8, 0, 0, 0);
    sceGuClutMode(GU_PSM_8888, 0, 0xFF, 0);
    sceGuClutLoad(32, gfx_clut);
    sceGuTexFunc(GU_TFX_REPLACE, GU_TCC_RGB);
    sceGuTexFilter(GU_LINEAR, GU_LINEAR);
    sceGuTexWrap(GU_CLAMP, GU_CLAMP);
    sceGuColor(0xFFFFFFFF);

    for (half = 0; half < 2; half++) {
        Vtx *v = (Vtx *)sceGuGetMemory(2 * STRIPS * sizeof(Vtx));
        int s;
        for (s = 0; s < STRIPS; s++) {
            const float dx = (W * 0.5f) / (float)STRIPS;
            const float x0 = X0 + (W * 0.5f) * (float)half + dx * (float)s;
            /* GU_TRANSFORM_2D (through mode): u,v are in texels, not 0..1 */
            v[2 * s].u = 64.0f * (float)s;         v[2 * s].v = 0.0f;
            v[2 * s].color = 0xFFFFFFFF;
            v[2 * s].x = x0;                       v[2 * s].y = 0.0f;   v[2 * s].z = 0.0f;
            v[2 * s + 1].u = 64.0f * (float)(s + 1); v[2 * s + 1].v = 400.0f;
            v[2 * s + 1].color = 0xFFFFFFFF;
            v[2 * s + 1].x = x0 + dx;              v[2 * s + 1].y = 272.0f; v[2 * s + 1].z = 0.0f;
        }
        sceGuTexImage(0, TEX_W, TEX_H, TEX_W, g_tex[half]);
        sceGuDrawArray(GU_SPRITES,
                       GU_TEXTURE_32BITF | GU_COLOR_8888 | GU_VERTEX_32BITF | GU_TRANSFORM_2D,
                       2 * STRIPS, 0, v);
    }
    if (verbose) plog("present #%d: draw queued, finishing", n_present);
    sceGuFinish();
    PERF_LEAVE();                       /* draw */
    PERF_ENTER(PF_GPU);
    sceGuSync(GU_SYNC_FINISH, GU_SYNC_WHAT_DONE);
    PERF_LEAVE();
    if (verbose) plog("present #%d: GE finished", n_present);
    PERF_ENTER(PF_VSYNC);
    sceDisplayWaitVblankStart();
    PERF_LEAVE();
    PERF_ENTER(PF_PRESENT);
    sceGuSwapBuffers();
    PERF_LEAVE();
    PERF_COUNT(PC_PRESENTS, 1);
    if (verbose) plog("present #%d: swapped", n_present);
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
