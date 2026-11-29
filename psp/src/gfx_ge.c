/* gfx_ge.c - PSP backend of gfx_backend.h: the Graphics Engine draws everything; there is no CPU renderer on the PSP.
 * Plan and step list: docs/GE-RENDERER-PLAN.md.
 *
 * Step 2 (this file): the screen surface, the frame and the final pass.
 *   - The 640x400 screen surface lives in VRAM as an RGBA4444 render target (stride 640). A pixel is the palette index
 *     0..15 in the R nibble (colour = idx * 17 -> R4 = idx); G, B stay 0, A is 15 (the free 4-bit stencil nibble of a
 *     4444 target, GE-Overview "Feature set" / ge-overview "Pixel pipeline"). Nothing else is in VRAM but the two
 *     480x272 display buffers (RGB565) and the unused depth buffer: textures, CLUT, vertices and the display list are RAM.
 *   - A frame is one GU_DIRECT list: the GE runs while the game writes it (libgu-Overview 2.1 / 3.1). gfxb_* calls open
 *     it on demand; the platform's present() ends it with the final pass (gfxge_present_commands) and syncs.
 *   - The final pass reads the surface as a CLUT16 texture (image-formats: "cast" a render target; GE-Overview: shift
 *     and mask pick the bits), CLUT format 8888 with shift 0 mask 0x0F, 16 entries from gfx_clut. A palette change or fade
 *     only rewrites those 16 entries. It is drawn in 64 px wide strips (ge-overview "Framebuffers and memory") scaled
 *     to 435x272 and centred in the 480x272 display buffer.
 *   - Fills are untextured sprites (RECTANGLES, raster-pipeline "Sprites") in 64 px strips, through mode, blend,
 *     dither and alpha test off.
 * Everything else (put, copy, text, ...) is still a stub that logs its name once: steps 3 onwards.
 * Not compiled or run: derived from the documents and the libgu source of pspsdk.zip. */
#include <stdint.h>
#include <string.h>
#include <stdio.h>
#include <malloc.h>
#include "gfx_backend.h"
#include "log.h"
#include "perf.h"

#include <pspkernel.h>
#include <pspdisplay.h>
#include <pspgu.h>
#include <psputils.h>

#define GE_SURF_W        GFX_W
#define GE_SURF_H        GFX_H
#define GE_VRAM_BASE     0x04000000u
#define GE_DISP_BUF1     0x044000u        /* second 480x272 RGB565 buffer (stride 512: 0x44000 bytes each) */
#define GE_SCREEN_OFS    0x088000u        /* screen surface 640x400x2 = 0x7D000 bytes, ends at 0x105000 */
#define GE_DEPTH_OFS     0x1FE000u        /* never written (depth test off); only so libgu has a pointer */
#define GE_LIST_WORDS    32768
#define GE_LIST_LIMIT    (GE_LIST_WORDS * 4 - 8192)   /* bytes: flush when a frame's list gets this long */
#define GE_STRIP         64
#define GE_FINAL_X       22               /* 435 x 272 centred in 480 x 272 */
#define GE_FINAL_W       435
#define GE_FINAL_H       272

static unsigned int __attribute__((aligned(16))) g_list[GE_LIST_WORDS];
static int   g_open;                      /* a GU_DIRECT list is being written */
static void *g_back;                      /* back buffer (VRAM offset) the final pass draws to */
static unsigned g_flushes;
static int g_mode;                        /* 0 = fill state (no texture), 1 = put state (T8 swizzled, fixed CLUT, alpha test) */
static u32 __attribute__((aligned(16))) g_put_clut[32];   /* 0..15 = colour idx*17 opaque, 16 = transparent */
static int g_put_clut_ok;
static int g_cur_slot;                    /* VRAM slot the draw buffer points at (0 = screen); reset by every list start */
static int g_logic;                       /* GU_COLOR_LOGIC_OP is on: 0 off, 1 OR (text_or), 2 XOR (box_xor) */
static u32 g_sync_gen = 1;                /* bumped whenever the GE is known to be idle (sync, swap): a saved area used in this generation may still be in the open list */

const u8 *ge_texcache_bitmap(const u8 *src, int stride, int x0, int sw, int h, int *pitch);
const u8 *ge_texcache_get(const u8 *pix, int w, int h, const u8 *mask, int masked, int strip, int *pitch);
void ge_texcache_new_gen(void);
void ge_texcache_drop(const u8 *pix);
void ge_texcache_log(void);
void ge_texcache_stats(char *b, unsigned n);                /* list overflow flushes (the CPU waits for the GE) */

typedef struct { u32 c; s16 x, y, z, pad; } VCol;             /* GU_COLOR_8888 | GU_VERTEX_16BIT | GU_TRANSFORM_2D, 12 bytes */
typedef struct { u16 u, v; s16 x, y, z; } VTex;               /* GU_TEXTURE_16BIT | GU_VERTEX_16BIT | GU_TRANSFORM_2D, 10 bytes */
#define STUB(name) do { static int seen_; if (!seen_) { seen_ = 1; plog("ge: stub " name); } } while (0)
#define VT_COL (GU_COLOR_8888 | GU_VERTEX_16BIT | GU_TRANSFORM_2D)
#define VT_TEX (GU_TEXTURE_16BIT | GU_VERTEX_16BIT | GU_TRANSFORM_2D)

/* ---- libgu set-up (called by plat_init, once) -------------------------------------------------------------------- */

void gfxge_init_gu(void)
{
    int r = sceGuInit();
    plog("ge: sceGuInit rc=%d list=%p", r, (void *)g_list);
    r = sceGuStart(GU_DIRECT, g_list);
    plog("ge: sceGuStart rc=%d", r);
    sceGuDrawBuffer(GU_PSM_5650, (void *)0, 512);
    sceGuDispBuffer(480, 272, (void *)GE_DISP_BUF1, 512);
    sceGuDepthBuffer((void *)GE_DEPTH_OFS, 512);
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
    sceGuDisable(GU_DITHER);
    sceGuDisable(GU_ALPHA_TEST);
    sceGuDisable(GU_TEXTURE_2D);
    sceGuFinish();
    sceGuSync(GU_SYNC_FINISH, GU_SYNC_WHAT_DONE);
    g_back = (void *)0;
    g_open = 0;
    sceDisplayWaitVblankStart();
    sceGuDisplay(GU_TRUE);
    plog("ge: GU ready (screen surface RGBA4444 at VRAM +0x%X, stride %d)", GE_SCREEN_OFS, GE_SURF_W);
}

/* ---- the frame list ---------------------------------------------------------------------------------------------- */

/* State for drawing into the screen surface. sceGuStart re-sends the back buffer pointer, so this runs after every start. */
static void surface_state(void)
{
    sceGuDrawBufferList(GU_PSM_4444, (void *)GE_SCREEN_OFS, GE_SURF_W);
    sceGuScissor(0, 0, GE_SURF_W, GE_SURF_H);
    sceGuDisable(GU_TEXTURE_2D);
    sceGuDisable(GU_BLEND);
    sceGuDisable(GU_DITHER);
    sceGuDisable(GU_ALPHA_TEST);
    sceGuDisable(GU_COLOR_LOGIC_OP);
    sceGuPixelMask(0);
    g_logic = 0;
    g_cur_slot = 0;
    g_mode = 0;
}

static void list_open(void)
{
    if (g_open) return;
    sceGuStart(GU_DIRECT, g_list);
    surface_state();
    g_open = 1;
}

/* End the open list (if any), wait for the GE. After this nothing the list read is in use: texture cache entries may go. */
void gfxge_sync(void)
{
    if (g_open) {
        PERF_ENTER(PF_GPU);
        sceGuFinish();
        sceGuSync(GU_SYNC_FINISH, GU_SYNC_WHAT_DONE);
        PERF_LEAVE();
        g_open = 0;
    }
    g_sync_gen++;
    ge_texcache_new_gen();
}

/* A frame's list has a fixed size and cannot wrap: when it gets long, end it, wait for the GE, start again at the top. */
/* ---- GE stage timing for the perf line (only while the log is on) ----------------------------------------------------
 * The final pass is cut into stages: the list is finished and waited for after each one, and the wait is charged to that stage
 * (GE busy time of the stage, in microseconds, summed per perf report). The extra syncs only exist while logging; they make the
 * stages run one after the other, which is also what a single list does. Stages: game = everything the game drew this frame,
 * trim = slot 2 surface moved out for the filter buffers, pass1 = box / catmull H pass, final = the last pass up to the swap,
 * restore = slot 2 surface moved back after the swap. */
enum { ST_GAME, ST_TRIM, ST_PASS1, ST_FINAL, ST_RESTORE, ST_N };
static const char *const ST_NAME[ST_N] = { "game", "trim", "pass1", "final", "restore" };
static u32 g_st_us[ST_N], g_st_n[ST_N], g_st_max[ST_N];
static u32 g_trims, g_restores, g_presents_f, g_slot2_busy;
static int g_prof;                                 /* this frame is timed */
static const char *const FLT_TXT[] = { "nearest", "linear", "box", "blend", "catmull" };

static u32 now_us32(void) { return (u32)sceKernelGetSystemTimeLow(); }

static void stage_cut(int st)                      /* the list so far is run to the end and its time charged to `st` */
{
    u32 t0, dt;
    if (!g_prof || !g_open) return;
    PERF_ENTER(PF_GPU);
    t0 = now_us32();
    sceGuFinish();
    sceGuSync(GU_SYNC_FINISH, GU_SYNC_WHAT_DONE);
    dt = now_us32() - t0;
    PERF_LEAVE();
    g_open = 0;
    g_sync_gen++;
    ge_texcache_new_gen();
    g_st_us[st] += dt; g_st_n[st]++;
    if (dt > g_st_max[st]) g_st_max[st] = dt;
}

static void list_room(void)
{
    list_open();
    if (sceGuCheckList() < GE_LIST_LIMIT) return;
    gfxge_sync();
    g_flushes++;
    if (g_flushes <= 3 || g_flushes % 100 == 0) plog("ge: list full, flush #%u", g_flushes);
    list_open();
}

static void logic_off(void)
{
    if (g_logic) { sceGuDisable(GU_COLOR_LOGIC_OP); g_logic = 0; }
}

/* One filled rectangle in the surface the draw buffer points at, x2 / y2 exclusive, clipped. No list_room, no bind. */
static void fill_col(int x1, int y1, int x2, int y2, u32 col, int xor_op);
static void fill_raw(int x1, int y1, int x2, int y2, int idx)
{
    fill_col(x1, y1, x2, y2, 0xFF000000u | (u32)((idx & 15) * 17), 0);
}

/* col is ABGR8888 (R8 = nibble * 17). xor_op: XOR the colour into the target (GU_COLOR_LOGIC_OP, alpha 0 in col so the stencil nibble stays 15). */
static void fill_col(int x1, int y1, int x2, int y2, u32 col, int xor_op)
{
    VCol *v;
    int n = 0, x, nstrip;
    if (x1 < 0) x1 = 0;
    if (y1 < 0) y1 = 0;
    if (x2 > GE_SURF_W) x2 = GE_SURF_W;
    if (y2 > GE_SURF_H) y2 = GE_SURF_H;
    if (x1 >= x2 || y1 >= y2) return;
    if (g_mode != 0) { sceGuDisable(GU_TEXTURE_2D); sceGuDisable(GU_ALPHA_TEST); g_mode = 0; }
    if (xor_op) { if (g_logic != 2) { sceGuEnable(GU_COLOR_LOGIC_OP); sceGuLogicalOp(GU_XOR); g_logic = 2; } }
    else logic_off();
    nstrip = (x2 - 1) / GE_STRIP - x1 / GE_STRIP + 1;
    v = (VCol *)sceGuGetMemory((int)(sizeof(VCol) * 2 * (unsigned)nstrip));
    for (x = x1; x < x2; ) {
        int xe = (x / GE_STRIP + 1) * GE_STRIP;
        if (xe > x2) xe = x2;
        v[n].c = col; v[n].x = (s16)x;  v[n].y = (s16)y1; v[n].z = 0; v[n].pad = 0; n++;
        v[n].c = col; v[n].x = (s16)xe; v[n].y = (s16)y2; v[n].z = 0; v[n].pad = 0; n++;
        x = xe;
    }
    sceGuDrawArray(GU_SPRITES, VT_COL, n, 0, v);
}

/* ---- surfaces (step 5) --------------------------------------------------------------------------------------------- */
/* The four 640x400 surfaces (screen, virtual VRAM, two animation planes) are render targets. VRAM has room for GE_SURF_SLOTS
 * of them beside the display buffers (slot 0 = the screen, always resident). A surface that does not fit lives in a RAM
 * backing store (RGBA4444, stride 640) and is block-copied (sceGuCopyImage, 16 bit, VRAM <-> RAM; block-transfers page) into
 * a slot when it is drawn on or copied from, the least recently used slot going out. The GE does all of it in the frame
 * list, in order with the drawing; the CPU never touches a surface. A surface that was never drawn on is cleared to colour 0
 * when it first gets a slot. */
#define GE_SURF_SLOTS    3
#define GE_SLOT_BYTES    0x7D000u
static int  g_slot_of[GFX_NSURF] = { 0, -1, -1, -1 };
static int  g_slot_surf[GE_SURF_SLOTS] = { GFX_SCREEN, -1, -1 };
static u32  g_slot_tick[GE_SURF_SLOTS];
static u32  g_tick;
static u8  *g_backing[GFX_NSURF];
static u8   g_valid[GFX_NSURF];            /* the surface has contents (in a slot or in its backing) */
static u8   g_dirty[GFX_NSURF];            /* the slot holds newer contents than the backing (drawn on since the last copy either way): an eviction copies only then */
static u8  *g_bounce;
static unsigned g_swaps_out, g_swaps_in, g_clears_in;

static void *vram_of(int slot) { return (void *)(uintptr_t)(GE_VRAM_BASE + GE_SCREEN_OFS + (unsigned)slot * GE_SLOT_BYTES); }

static void transfer(int sx, int sy, int w, int h, int srcw, void *src, int dx, int dy, int destw, void *dst)
{
    sceGuCopyImage(GU_PSM_4444, sx, sy, w, h, srcw, src, dx, dy, destw, dst);
    sceGuTexSync();                                    /* a block transfer runs alongside drawing (block-transfers, texture-cache) */
}

/* Saved areas: a transfer runs alongside drawing (block-transfers page), so draws before it may not have landed in VRAM yet (get) and draws
 * after it may run while it is still in flight or be overwritten by it (put). The GE has no in-list barrier for that, so the list is
 * finished and synced before and after the transfer: the GE is idle around it. Only window open / close pay this (a few per second at most). */
static void transfer_barrier(int sx, int sy, int w, int h, int srcw, void *src, int dx, int dy, int destw, void *dst)
{
    gfxge_sync();
    list_open();
    transfer(sx, sy, w, h, srcw, src, dx, dy, destw, dst);
    gfxge_sync();
}

/* The slot the surface is in, bringing it in first when needed; `keep` is a slot that must not be evicted (-1 = none). */
static int ensure(int surf, int keep)
{
    int slot, i;
    if (surf <= GFX_SCREEN || surf >= GFX_NSURF) return 0;
    slot = g_slot_of[surf];
    if (slot < 0) {
        slot = -1;
        for (i = 1; i < GE_SURF_SLOTS; i++) if (g_slot_surf[i] < 0) { slot = i; break; }
        if (slot < 0) {
            for (i = 1; i < GE_SURF_SLOTS; i++)
                if (i != keep && (slot < 0 || g_slot_tick[i] < g_slot_tick[slot])) slot = i;
            {
                int out = g_slot_surf[slot];
                if (g_dirty[out] || !g_backing[out]) {
                    if (!g_backing[out]) {
                        g_backing[out] = (u8 *)memalign(16, GE_SURF_W * GE_SURF_H * 2);
                        if (!g_backing[out]) plog("ge: surface backing alloc failed");
                    }
                    if (g_backing[out]) { transfer(0, 0, GE_SURF_W, GE_SURF_H, GE_SURF_W, vram_of(slot), 0, 0, GE_SURF_W, g_backing[out]); g_dirty[out] = 0; }
                }
                g_slot_of[out] = -1;
                g_swaps_out++;
            }
        }
        g_slot_surf[slot] = surf;
        g_slot_of[surf] = slot;
        if (g_valid[surf] && g_backing[surf]) {
            transfer(0, 0, GE_SURF_W, GE_SURF_H, GE_SURF_W, g_backing[surf], 0, 0, GE_SURF_W, vram_of(slot));
            g_dirty[surf] = 0;
            g_swaps_in++;
        } else {
            sceGuDrawBufferList(GU_PSM_4444, (void *)(uintptr_t)(GE_SCREEN_OFS + (unsigned)slot * GE_SLOT_BYTES), GE_SURF_W);
            g_cur_slot = slot;
            fill_raw(0, 0, GE_SURF_W, GE_SURF_H, 0);
            g_valid[surf] = 1;
            g_dirty[surf] = 1;
            g_clears_in++;
        }
    }
    g_slot_tick[slot] = ++g_tick;
    return slot;
}

/* Point the draw buffer at the surface. Call after list_room() (a list start resets the draw buffer to the screen). */
static void bind(int surf)
{
    int slot = ensure(surf, -1);
    g_valid[surf] = 1;
    g_dirty[surf] = 1;
    if (slot != g_cur_slot) {
        sceGuDrawBufferList(GU_PSM_4444, (void *)(uintptr_t)(GE_SCREEN_OFS + (unsigned)slot * GE_SLOT_BYTES), GE_SURF_W);
        g_cur_slot = slot;
    }
}

static void fill(int surf, int x1, int y1, int x2, int y2, int idx)
{
    list_room();
    bind(surf);
    fill_raw(x1, y1, x2, y2, idx);
}


/* ---- saved areas (step 7) ---------------------------------------------------------------------------------------- */
/* gfx_get() = a block transfer VRAM -> RAM (block-transfers page: 16 bit, any RAM or VRAM address, 16-byte aligned base); the CPU
 * never reads the screen back. The saved rectangle is RGBA4444 in main RAM, pitch = the Pat's width, and stays in RAM (never
 * VRAM). gfx_put() of a saved Pat = the transfer in the other direction. The Pat's `pix` is the malloc block that holds it, so
 * pat_free() / free() work unchanged and `pix != NULL` still means "has an image"; a registry maps that pointer to the 16-byte
 * aligned data. Nobody may read `pix` of a saved Pat on the CPU (girlwin.c canvas was converted; prims.c telop_put only reads
 * bank records PTGT made, see docs/TODO.md). Transfers are in the frame list in order with the drawing, followed by TEXSYNC
 * (transfer()). D-cache: the block is written back AND invalidated before the GE writes it, so no dirty line of the CPU can land
 * on top of the transferred data later. Freeing a block that the open list may still use syncs first. */
#define GE_SAVED_MAX 192
typedef struct { const u8 *key; u8 *data; int w, h; u32 gen; } Saved;
static Saved g_saved[GE_SAVED_MAX];
static int g_nsaved;
static unsigned g_saved_gets, g_saved_puts, g_saved_syncs;

static int saved_find(const u8 *pix)
{
    int i;
    for (i = g_nsaved - 1; i >= 0; i--) if (g_saved[i].key == pix) return i;
    return -1;
}

/* gfxb_put of a saved Pat: 1 = handled. */
static int put_saved(int surf, const Pat *p, int x, int y, const int *clip)
{
    int i, cx1 = 0, cy1 = 0, cx2 = GE_SURF_W, cy2 = GE_SURF_H, vx1, vx2, vy1, vy2, ds;
    Saved *sv;
    if (g_nsaved == 0 || (i = saved_find(p->pix)) < 0) return 0;
    sv = &g_saved[i];
    if (clip) {
        if (clip[0] > cx1) cx1 = clip[0];
        if (clip[1] > cy1) cy1 = clip[1];
        if (clip[2] + 1 < cx2) cx2 = clip[2] + 1;
        if (clip[3] + 1 < cy2) cy2 = clip[3] + 1;
    }
    vx1 = x > cx1 ? x : cx1;  vx2 = x + sv->w < cx2 ? x + sv->w : cx2;
    vy1 = y > cy1 ? y : cy1;  vy2 = y + sv->h < cy2 ? y + sv->h : cy2;
    if (vx1 >= vx2 || vy1 >= vy2) return 1;
    list_room();
    ds = ensure(surf, -1);
    g_valid[surf] = 1;
    g_dirty[surf] = 1;
    transfer_barrier(vx1 - x, vy1 - y, vx2 - vx1, vy2 - vy1, sv->w, sv->data, vx1, vy1, GE_SURF_W, vram_of(ds));
    sv->gen = 0;                                       /* the GE is idle: nothing of the open list reads this block */
    g_saved_puts++;
    return 1;
}

int gfxb_get(int surf, Pat *out, int x_px, int y, int w_px, int h)
{
    size_t bytes;
    u8 *raw, *data;
    int sx0, sy0, sx1, sy1, ss;
    memset(out, 0, sizeof(*out));
    if (surf < 0 || surf >= GFX_NSURF || w_px <= 0 || h <= 0) return -1;
    w_px = (w_px + 7) & ~7;
    if (g_nsaved >= GE_SAVED_MAX) { static int seen; if (!seen) { seen = 1; plog("ge: saved areas full (%d)", GE_SAVED_MAX); } return -1; }
    bytes = (size_t)w_px * (size_t)h * 2u;
    raw = (u8 *)malloc(bytes + 16);
    if (!raw) { plog("ge: saved area alloc failed (%u bytes)", (unsigned)bytes); return -1; }
    data = (u8 *)(((uintptr_t)raw + 15u) & ~(uintptr_t)15u);
    sx0 = x_px < 0 ? 0 : x_px;             sy0 = y < 0 ? 0 : y;
    sx1 = x_px + w_px > GE_SURF_W ? GE_SURF_W : x_px + w_px;
    sy1 = y + h > GE_SURF_H ? GE_SURF_H : y + h;
    if (sx0 != x_px || sy0 != y || sx1 != x_px + w_px || sy1 != y + h) memset(data, 0, bytes);     /* outside the surface = index 0, as the CPU renderer did */
    sceKernelDcacheWritebackInvalidateRange(data, (unsigned)bytes);       /* before the GE writes it, so no dirty CPU line lands on top later */
    if (sx0 < sx1 && sy0 < sy1) {
        list_room();
        ss = ensure(surf, -1);
        transfer_barrier(sx0, sy0, sx1 - sx0, sy1 - sy0, GE_SURF_W, vram_of(ss), sx0 - x_px, sy0 - y, w_px, data);
    }
    g_saved[g_nsaved].key = raw; g_saved[g_nsaved].data = data;
    g_saved[g_nsaved].w = w_px;  g_saved[g_nsaved].h = h;
    g_saved[g_nsaved].gen = 0;
    g_nsaved++;
    g_saved_gets++;
    out->pix = raw;
    out->xb = x_px / 8; out->y = y; out->wb = w_px / 8; out->h = h;
    return 0;
}

/* ---- put ---------------------------------------------------------------------------------------------------------- */

static void put_state(void)
{
    if (g_mode == 1) return;
    logic_off();
    if (!g_put_clut_ok) {
        int i;
        for (i = 0; i < 16; i++) g_put_clut[i] = 0xFF000000u | (u32)(i * 17);
        g_put_clut[16] = 0;
        sceKernelDcacheWritebackRange(g_put_clut, sizeof g_put_clut);
        g_put_clut_ok = 1;
    }
    sceGuEnable(GU_TEXTURE_2D);
    sceGuTexMode(GU_PSM_T8, 0, 0, 1);
    sceGuClutMode(GU_PSM_8888, 0, 0xFF, 0);
    sceGuClutLoad(4, g_put_clut);                     /* 32 entries = 4 blocks of 8 */
    sceGuTexFunc(GU_TFX_REPLACE, GU_TCC_RGBA);
    sceGuTexFilter(GU_NEAREST, GU_NEAREST);
    sceGuTexWrap(GU_CLAMP, GU_CLAMP);
    sceGuAlphaFunc(GU_GREATER, 0, 0xFF);
    sceGuEnable(GU_ALPHA_TEST);
    g_mode = 1;
}

static int pow2_ge(int n) { int p = 8; while (p < n) p <<= 1; return p; }

void gfxb_pix_free(const u8 *pix)
{
    int i = g_nsaved ? saved_find(pix) : -1;
    if (i >= 0) {
        if (g_saved[i].gen == g_sync_gen) { gfxge_sync(); g_saved_syncs++; }     /* the open list may still transfer from / into it */
        g_saved[i] = g_saved[--g_nsaved];
        return;
    }
    ge_texcache_drop(pix);
}

void gfxb_put(int surf, const Pat *p, int x, int y, int masked, const int *clip)
{
    int w, h, cx1 = 0, cy1 = 0, cx2 = GE_SURF_W, cy2 = GE_SURF_H, vx1, vx2, vy1, vy2, s;
    if (!p || !p->pix) return;
    if (surf < 0 || surf >= GFX_NSURF) return;
    w = p->wb * 8; h = p->h;
    if (w <= 0 || h <= 0) return;
    if (put_saved(surf, p, x, y, clip)) return;      /* a gfx_get() area: block transfer RAM -> VRAM */
    if (h > 512) { STUB("put (Pat taller than 512)"); return; }
    if (clip) {
        if (clip[0] > cx1) cx1 = clip[0];
        if (clip[1] > cy1) cy1 = clip[1];
        if (clip[2] + 1 < cx2) cx2 = clip[2] + 1;
        if (clip[3] + 1 < cy2) cy2 = clip[3] + 1;
    }
    vx1 = x > cx1 ? x : cx1;  vx2 = x + w < cx2 ? x + w : cx2;
    vy1 = y > cy1 ? y : cy1;  vy2 = y + h < cy2 ? y + h : cy2;
    if (vx1 >= vx2 || vy1 >= vy2) return;
    vx1 -= x; vx2 -= x; vy1 -= y; vy2 -= y;           /* visible part in Pat coordinates */
    for (s = vx1 / GE_STRIP; s <= (vx2 - 1) / GE_STRIP; s++) {
        int a = vx1 > s * GE_STRIP ? vx1 : s * GE_STRIP, b = vx2 < (s + 1) * GE_STRIP ? vx2 : (s + 1) * GE_STRIP, pitch;
        const u8 *d = ge_texcache_get(p->pix, w, h, p->mask, masked, s, &pitch);
        VTex *v;
        if (!d) { STUB("put (texture cache out of memory)"); return; }
        list_room();
        bind(surf);
        put_state();
        sceGuTexImage(0, pow2_ge(pitch), pow2_ge(h), pitch, d);
        v = (VTex *)sceGuGetMemory((int)(sizeof(VTex) * 2));
        v[0].u = (u16)(a - s * GE_STRIP); v[0].v = (u16)vy1; v[0].x = (s16)(x + a); v[0].y = (s16)(y + vy1); v[0].z = 0;
        v[1].u = (u16)(b - s * GE_STRIP); v[1].v = (u16)vy2; v[1].x = (s16)(x + b); v[1].y = (s16)(y + vy2); v[1].z = 0;
        sceGuDrawArray(GU_SPRITES, VT_TEX, 2, 0, v);
    }
}

/* ---- the final pass and the swap (called by platform_psp.c present()) ------------------------------------------- */

/* Filters of the final scale (Settings, gfxge_set_filter). Nearest and bilinear are one pass of the surface to the screen. The three
 * others come from the old experiment builds, ported to this renderer; the GE does every step (the CPU only builds the tap lists of
 * the Catmull-Rom filter once):
 *   BOX      pass 1: the surface (CLUT16) at exactly 1/2 into a 320 x 200 RGBA8888 buffer; the bilinear tap of an exact 2:1 scale
 *            lands on a texel corner, so it is a 2 x 2 average and the dither collapses to its tone. Pass 2: that buffer stretched
 *            (bilinear) to 435 x 272.
 *   BLEND    the sharp bilinear picture, then the BOX buffer over it with weight soften / 100 (blend factors GU_FIX): 0 = sharp
 *            (shimmers), 100 = BOX. A hand made two level "trilinear" (real GU mipmaps: no, T16 / CLUT levels cannot be averaged).
 *   CATMULL  separable Catmull-Rom stretched by 1 / 0.675 (a real low-pass, about 6 texels wide: it removes the 1 pixel dither
 *            checker; the negative lobes keep edges and text sharp). Pass H: surface -> 432 x 400 RGB565 buffer; pass V: that
 *            buffer -> the screen (432 x 270 at 24, 1). Each pass is 5 full-width sprites, one per tap offset -2..2 (weight = vertex
 *            alpha), accumulated by blending: group A (centre, dest factor 0, so no clear), group N (negative lobes, reverse
 *            subtract), group B (the others, add). See "Catmull-Rom as a handful of big sprites" below for why.
 * The intermediate buffers live in the memory of slot 2 (VRAM has no other room): a surface resident there goes to its RAM backing
 * before the passes and comes back right after the swap (trim_slot2 / restore_slot2); nothing is copied when the slot is empty.
 * Deviation from the old Catmull build: its intermediate and screen were RGBA8888; here the display buffer is RGB565 and the 432 x 400
 * buffer is RGB565 too (RGBA8888 would not fit), so each accumulation step rounds to 5 / 6 bits. */
enum { FLT_NEAREST, FLT_LINEAR, FLT_BOX, FLT_BLEND, FLT_CATMULL };
static int g_flt = FLT_LINEAR, g_soften = 35;
static int g_slot2_out = -1;                          /* surface that was moved out of slot 2 for the filter buffers */
#define GE_RTT_OFS     (GE_SCREEN_OFS + 2u * GE_SLOT_BYTES)   /* 0x182000, 0x7D000 bytes */
#define BOX_W 320
#define BOX_H 200
#define BOX_BW 512                                    /* 8888 buffer: 512 x 200 x 4 = 0x64000 */
#define CR_SRC_W GE_SURF_W
#define CR_SRC_H GE_SURF_H
#define CR_DST_W 432                                  /* 27 / 40 of the source on both axes */
#define CR_DST_H 270
#define CR_DST_X0 24
#define CR_DST_Y0 1
#define CR_BW 448                                     /* 565 buffer stride: 448 x 400 x 2 = 0x57800 */
#define CR_RATIO 0.675f
#define CR_KRAD (2.0f / CR_RATIO)
#define CR_EDGE 4                                     /* rows below the H buffer filled with a copy of the last row (V taps reach row 403) */
#define CR_SPLIT 216                                  /* output column where the source texture switches from half 0 to half 1 (320 * 0.675) */
enum { G_A, G_N, G_B, NGRP };
typedef struct { float u, v; u32 c; float x, y, z; } VF;           /* GU_TEXTURE_32BITF | GU_COLOR_8888 | GU_VERTEX_32BITF | GU_TRANSFORM_2D */
#define VT_F (GU_TEXTURE_32BITF | GU_COLOR_8888 | GU_VERTEX_32BITF | GU_TRANSFORM_2D)
typedef struct { int k; int g; unsigned a; } CTap;                 /* offset in source texels, blend group, weight * 255 */
static CTap g_ct[5];
static int g_ct_ok;

void gfxge_set_filter(int mode, int soften)
{
    g_flt = (mode >= FLT_NEAREST && mode <= FLT_CATMULL) ? mode : FLT_LINEAR;
    g_soften = soften < 0 ? 0 : (soften > 100 ? 100 : soften);
    plog("ge: final filter mode=%d (0 nearest, 1 linear, 2 box, 3 blend, 4 catmull) soften=%d", g_flt, g_soften);
}

static int final_x(int dx0, int dw, int sx) { return dx0 + (sx * dw + GE_SURF_W / 2) / GE_SURF_W; }

static void src_state(void)                       /* the screen surface as a CLUT16 texture */
{
    sceGuEnable(GU_TEXTURE_2D);
    sceGuTexMode(GU_PSM_T16, 0, 0, 0);
    sceGuClutMode(GU_PSM_8888, 0, 0x0F, 0);
    sceGuClutLoad(2, gfx_clut);                       /* 16 entries = 2 blocks of 8 */
    sceGuTexWrap(GU_CLAMP, GU_CLAMP);
}

/* The surface in 64 px strips scaled into (dx0, dy0, dw, dh): the ten strips of the old final pass. */
static void surf_strips(int dx0, int dw, int dy0, int dh)
{
    int s;
    for (s = 0; s < GE_SURF_W / GE_STRIP; s++) {
        int x0 = s * GE_STRIP;
        int bx = x0 > 0 ? x0 - 8 : 0;                 /* 16-byte aligned base, 8 texels of left neighbour for the filter */
        VTex *v;
        sceGuTexImage(0, 512, 512, GE_SURF_W, (const void *)(uintptr_t)(GE_VRAM_BASE + GE_SCREEN_OFS + (unsigned)bx * 2u));
        v = (VTex *)sceGuGetMemory((int)(sizeof(VTex) * 2));
        v[0].u = (u16)(x0 - bx);              v[0].v = 0;           v[0].x = (s16)final_x(dx0, dw, x0);              v[0].y = (s16)dy0;        v[0].z = 0;
        v[1].u = (u16)(x0 - bx + GE_STRIP);   v[1].v = GE_SURF_H;   v[1].x = (s16)final_x(dx0, dw, x0 + GE_STRIP);   v[1].y = (s16)(dy0 + dh); v[1].z = 0;
        sceGuDrawArray(GU_SPRITES, VT_TEX, 2, 0, v);
    }
}

/* The same buffer in 64 px destination strips. One wide sprite walks whole rows (raster-pipeline, Walking order); a row of the 320 texel
 * RGBA8888 buffer is 80 cache lines of 4 x 8 texels, the cache holds 64 lines (texture-cache: 64 lines of 16 bytes x 8 rows, 16 sets of
 * 4 ways), so every row reloaded its lines (8 x 16 bytes each). A 64 px strip is about 47 texels = 12 lines per row, and they are kept
 * for the 8 rows of a band. Log: BOX final 7.8 ms for this one sprite against 3.2 ms for the whole linear pass in strips. */
static void buf_strips(int sw, int sh, int dx0, int dy0, int dw, int dh)
{
    int x;
    for (x = 0; x < dw; x += GE_STRIP) {
        int x1 = x + GE_STRIP < dw ? x + GE_STRIP : dw;
        VF *v = (VF *)sceGuGetMemory((int)(sizeof(VF) * 2));
        v[0].u = (float)x * (float)sw / (float)dw;  v[0].v = 0.0f;        v[0].c = 0xFFFFFFFFu; v[0].x = (float)(dx0 + x);  v[0].y = (float)dy0;        v[0].z = 0.0f;
        v[1].u = (float)x1 * (float)sw / (float)dw; v[1].v = (float)sh;   v[1].c = 0xFFFFFFFFu; v[1].x = (float)(dx0 + x1); v[1].y = (float)(dy0 + dh); v[1].z = 0.0f;
        sceGuDrawArray(GU_SPRITES, VT_F, 2, 0, v);
    }
}

/* BOX pass 1: the surface at exactly 1/2 into the 320 x 200 RGBA8888 buffer. Leaves the draw buffer on the RTT; the caller points it back. */
static void box_pass1(void)
{
    sceGuDrawBufferList(GU_PSM_8888, (void *)(uintptr_t)GE_RTT_OFS, BOX_BW);
    sceGuScissor(0, 0, BOX_W, BOX_H);
    src_state();
    sceGuTexFunc(GU_TFX_REPLACE, GU_TCC_RGBA);
    sceGuTexFilter(GU_LINEAR, GU_LINEAR);
    surf_strips(0, BOX_W, 0, BOX_H);
}

static void box_tex(void)                         /* the BOX buffer as a texture */
{
    sceGuEnable(GU_TEXTURE_2D);                       /* the final pass had switched texturing off: white screen without this */
    sceGuTexMode(GU_PSM_8888, 0, 0, 0);
    sceGuTexImage(0, 512, 256, BOX_BW, (const void *)(uintptr_t)(GE_VRAM_BASE + GE_RTT_OFS));
    sceGuTexFunc(GU_TFX_REPLACE, GU_TCC_RGB);
    sceGuTexFilter(GU_LINEAR, GU_LINEAR);
    sceGuTexWrap(GU_CLAMP, GU_CLAMP);
}

/* ---- Catmull-Rom taps (from the old RWA3KTD build, platform_psp.c) ---- */
static float cr_k(float x)
{
    if (x < 0.0f) x = -x;
    if (x < 1.0f) return (1.5f * x - 2.5f) * x * x + 1.0f;
    if (x < 2.0f) return ((-0.5f * x + 2.5f) * x - 4.0f) * x + 2.0f;
    return 0.0f;
}

static VF *vf2(VF *v, float u0, float v0, float x0, float y0, float u1, float v1, float x1, float y1, unsigned a)
{
    u32 col = ((u32)a << 24) | 0x00FFFFFFu;
    v[0].u = u0; v[0].v = v0; v[0].c = col; v[0].x = x0; v[0].y = y0; v[0].z = 0.0f;
    v[1].u = u1; v[1].v = v1; v[1].c = col; v[1].x = x1; v[1].y = y1; v[1].z = 0.0f;
    return v + 2;
}

/* Catmull-Rom as a handful of big sprites (Settings "Catmull-Rom").
 * Why it was insanely expensive (pm2_log.txt, perf lines): the old build drew one sprite per output column (pass H, 1 px wide x 400 tall,
 * about 2000 of them) and one per output row with 1-2 taps each (pass V), with blending: ~3500 primitives. The GE walks a sprite row by
 * row (raster-pipeline "Walking order") and moves pixels in 16-byte blocks (texture-cache "Self-texturing"); a 1 px wide sprite pays a
 * fetch + read-modify-write of a whole block for every single pixel row, so the cost is about 860 000 rows of 1 pixel: 160 to 184 ms
 * per present on the PSP (4 ms with the plain bilinear pass).
 * Now: the stretched Catmull-Rom kernel (support +-3 source texels, ratio 27 / 40) is sampled at the integer offsets -2..2 and each
 * offset is ONE sprite over the whole picture (u = x / ratio + k, i.e. a bilinear tap at a constant offset from the pixel centre), so the
 * filter is the same for every output pixel and needs no per-pixel tap table: 5 taps per axis, 3 blend groups, 10 sprites for pass H
 * (two texture halves, 640 > 512) and 5 for pass V, all rows 216 to 432 pixels wide. The kernel is the Catmull-Rom values at the
 * offsets (0.668, 0.215, -0.049) read by the bilinear texture unit, so it is the linear interpolation of the old kernel between the
 * integer offsets: a little softer than the exact per-phase weights of the old build (deviation; no CPU work and no tap memory). */
static void cr_init(void)
{
    float w[5], sum = 0.0f;
    unsigned a1, a2, a0;
    int k;
    for (k = -2; k <= 2; k++) { w[k + 2] = cr_k((float)k * CR_RATIO); sum += w[k + 2]; }
    a1 = (unsigned)(w[3] / sum * 255.0f + 0.5f);
    a2 = (unsigned)(-w[4] / sum * 255.0f + 0.5f);
    if (a2 < 1) a2 = 1;
    a0 = 255u - 2u * a1 + 2u * a2;                    /* the weights add up to 255 */
    g_ct[0].k =  0; g_ct[0].g = G_A; g_ct[0].a = a0;
    g_ct[1].k = -2; g_ct[1].g = G_N; g_ct[1].a = a2;
    g_ct[2].k =  2; g_ct[2].g = G_N; g_ct[2].a = a2;
    g_ct[3].k = -1; g_ct[3].g = G_B; g_ct[3].a = a1;
    g_ct[4].k =  1; g_ct[4].g = G_B; g_ct[4].a = a1;
    g_ct_ok = 1;
    plog("ge: catmull taps a0=%u a1=%u a2=%u", a0, a1, a2);
}

/* the three groups in order A (overwrite), N (subtract), B (add) keep the running value in 0..255 */
static void blend_group(int g)
{
    sceGuEnable(GU_BLEND);
    if (g == G_A) sceGuBlendFunc(GU_ADD, GU_SRC_ALPHA, GU_FIX, 0, 0x000000);
    else if (g == G_N) sceGuBlendFunc(GU_REVERSE_SUBTRACT, GU_SRC_ALPHA, GU_FIX, 0, 0xFFFFFF);
    else sceGuBlendFunc(GU_ADD, GU_SRC_ALPHA, GU_FIX, 0, 0xFFFFFF);
}

#define CR_STRIP 64                                   /* destination strip width: 2D drawing is profitable in 64 px strips (ge-overview, Memory performance) */

static void catmull_passes(void)
{
    int g, t, st;
    /* pass H: surface -> 432 x 400 RGB565 (+ CR_EDGE copies of the last row for the V taps), in 64 px destination strips. A strip reads
     * about 95 source texels; its texture base is 16-byte aligned and never beyond column 128, so the 512 wide texture ends at column
     * 640 at the latest and GU_CLAMP clamps at the picture edge exactly (what the two halves did). */
    sceGuDrawBufferList(GU_PSM_5650, (void *)(uintptr_t)GE_RTT_OFS, CR_BW);
    sceGuScissor(0, 0, CR_DST_W, CR_SRC_H + CR_EDGE);
    src_state();
    sceGuTexFunc(GU_TFX_MODULATE, GU_TCC_RGB);        /* colour = texel, alpha = the tap weight in the vertex colour */
    sceGuTexFilter(GU_LINEAR, GU_LINEAR);
    for (g = 0; g < NGRP; g++)
        for (t = 0; t < 5; t++) {
            if (g_ct[t].g != g) continue;
            blend_group(g);
            for (st = 0; st * CR_STRIP < CR_DST_W; st++) {
                float x0 = (float)(st * CR_STRIP), x1 = (float)((st + 1) * CR_STRIP < CR_DST_W ? (st + 1) * CR_STRIP : CR_DST_W);
                float u0 = x0 / CR_RATIO + (float)g_ct[t].k, u1 = x1 / CR_RATIO + (float)g_ct[t].k;
                int bx = (int)(u0 < 0.0f ? 0.0f : u0) - 8;
                VF *v;
                if (bx < 0) bx = 0;
                bx &= ~7;
                if (bx > 128) bx = 128;
                v = (VF *)sceGuGetMemory((int)(sizeof(VF) * 4));
                sceGuTexImage(0, 512, 512, GE_SURF_W, (const void *)(uintptr_t)(GE_VRAM_BASE + GE_SCREEN_OFS + (unsigned)bx * 2u));
                vf2(v, u0 - (float)bx, 0.0f, x0, 0.0f, u1 - (float)bx, (float)CR_SRC_H, x1, (float)CR_SRC_H, g_ct[t].a);
                vf2(v + 2, u0 - (float)bx, (float)CR_SRC_H - 0.5f, x0, (float)CR_SRC_H, u1 - (float)bx, (float)CR_SRC_H - 0.5f, x1, (float)(CR_SRC_H + CR_EDGE), g_ct[t].a);
                sceGuDrawArray(GU_SPRITES, VT_F, 4, 0, v);
            }
        }
    sceGuDisable(GU_BLEND);
    sceGuTexFlush();
    sceGuTexSync();
}

static void catmull_pass_v(void)
{
    int g, t, st;
    sceGuEnable(GU_TEXTURE_2D);                       /* the final pass had switched texturing off: white screen without this */
    sceGuTexMode(GU_PSM_5650, 0, 0, 0);
    sceGuTexImage(0, 512, 512, CR_BW, (const void *)(uintptr_t)(GE_VRAM_BASE + GE_RTT_OFS));
    sceGuTexFunc(GU_TFX_MODULATE, GU_TCC_RGB);
    sceGuTexFilter(GU_LINEAR, GU_LINEAR);
    sceGuTexWrap(GU_CLAMP, GU_CLAMP);
    for (g = 0; g < NGRP; g++)
        for (t = 0; t < 5; t++) {
            if (g_ct[t].g != g) continue;
            blend_group(g);
            for (st = 0; st * CR_STRIP < CR_DST_W; st++) {      /* 64 px destination strips, u is 1 : 1 */
                int a = st * CR_STRIP, b = (st + 1) * CR_STRIP < CR_DST_W ? (st + 1) * CR_STRIP : CR_DST_W;
                VF *v = (VF *)sceGuGetMemory((int)(sizeof(VF) * 2));
                vf2(v, (float)a, (float)g_ct[t].k, (float)(CR_DST_X0 + a), (float)CR_DST_Y0,
                    (float)b, (float)CR_SRC_H + (float)g_ct[t].k, (float)(CR_DST_X0 + b), (float)(CR_DST_Y0 + CR_DST_H), g_ct[t].a);
                sceGuDrawArray(GU_SPRITES, VT_F, 2, 0, v);
            }
        }
    sceGuDisable(GU_BLEND);
}

/* A surface in slot 2 goes to its backing before the filter buffers use that memory (RAM copy by the GE, in the list), and only when
 * the slot holds newer contents than the backing. It is NOT copied back after the swap: the surface simply has no slot until the
 * game uses it again (ensure() brings it in then), so a frame that does not touch it pays nothing. */
static int trim_slot2(void)                        /* 1 = the memory is free to use */
{
    int out = g_slot_surf[2];
    g_slot2_out = -1;
    if (out < 0) return 1;
    g_slot2_busy++;
    if (g_dirty[out] || !g_backing[out]) {
        if (!g_backing[out]) {
            g_backing[out] = (u8 *)memalign(16, GE_SURF_W * GE_SURF_H * 2);
            if (!g_backing[out]) { plog("ge: surface backing alloc failed (filter)"); return 0; }
        }
        transfer(0, 0, GE_SURF_W, GE_SURF_H, GE_SURF_W, vram_of(2), 0, 0, GE_SURF_W, g_backing[out]);
        g_dirty[out] = 0;
        g_trims++;
    }
    g_slot_of[out] = -1;
    g_slot_surf[2] = -1;
    return 1;
}
static void restore_slot2(void)                    /* after the swap: the GE is idle, the filter buffers are dead */
{
    int s = g_slot2_out;
    if (s < 0) return;
    g_slot2_out = -1;
    if (g_slot_surf[2] != s || !g_backing[s]) return;
    list_open();
    transfer(0, 0, GE_SURF_W, GE_SURF_H, GE_SURF_W, g_backing[s], 0, 0, GE_SURF_W, vram_of(2));
    g_restores++;
    stage_cut(ST_RESTORE);
}

/* Ends the frame list: the surface goes through the CLUT16 pass (the selected filter) into the back buffer. Leaves the list finished
 * (sceGuFinish); the caller syncs, waits for vblank and calls gfxge_swap(). */
void gfxge_present_commands(void)
{
    int rtt = g_flt >= FLT_BOX;
    list_open();
    g_prof = log_enabled();
    g_presents_f++;
    stage_cut(ST_GAME);                                           /* what the game drew this frame (timed while logging) */
    list_open();
    if (rtt) {
        if (!trim_slot2()) rtt = 0;                               /* no room for the backing: plain bilinear this frame */
        if (rtt && g_flt == FLT_CATMULL && !g_ct_ok) cr_init();
        stage_cut(ST_TRIM);
        list_open();
    }
    sceGuDisable(GU_ALPHA_TEST);
    logic_off();
    g_mode = 0;
    sceGuTexSync();                                   /* transfers into the screen surface must have landed */
    sceKernelDcacheWritebackRange(gfx_clut, 16 * sizeof(u32));
    if (rtt && g_flt == FLT_CATMULL) catmull_passes();
    else if (rtt) box_pass1();                        /* BOX and BLEND need the half size picture */
    if (rtt) { sceGuTexFlush(); sceGuTexSync(); stage_cut(ST_PASS1); list_open(); }
    sceGuDrawBufferList(GU_PSM_5650, g_back, 512);
    sceGuScissor(0, 0, 480, 272);
    if (rtt) { sceGuTexFlush(); sceGuTexSync(); }
    sceGuDisable(GU_TEXTURE_2D);
    sceGuClearColor(0xFF000000);
    sceGuClear(GU_COLOR_BUFFER_BIT);

    if (rtt && g_flt == FLT_CATMULL) {
        catmull_pass_v();
    } else if (rtt && g_flt == FLT_BOX) {
        box_tex();
        buf_strips(BOX_W, BOX_H, GE_FINAL_X, 0, GE_FINAL_W, GE_FINAL_H);
    } else {
        int f = (g_flt == FLT_NEAREST) ? GU_NEAREST : GU_LINEAR;
        src_state();
        sceGuTexFunc(GU_TFX_REPLACE, GU_TCC_RGBA);
        sceGuTexFilter(f, f);
        surf_strips(GE_FINAL_X, GE_FINAL_W, 0, GE_FINAL_H);
        if (rtt && g_flt == FLT_BLEND && g_soften > 0) {          /* the half size picture over it, weight soften / 100 */
            const unsigned fa = (unsigned)(g_soften * 255 / 100), fb = 255u - fa;
            box_tex();
            sceGuEnable(GU_BLEND);
            sceGuBlendFunc(GU_ADD, GU_FIX, GU_FIX, fa * 0x010101u, fb * 0x010101u);
            buf_strips(BOX_W, BOX_H, GE_FINAL_X, 0, GE_FINAL_W, GE_FINAL_H);
            sceGuDisable(GU_BLEND);
        }
    }
    sceGuDisable(GU_TEXTURE_2D);
    if (g_prof) { stage_cut(ST_FINAL); return; }       /* finished and waited for inside the cut */
    sceGuFinish();
    g_open = 0;
}

/* After sceGuSwapBuffers(): the buffer the next final pass draws to. */
void gfxge_swap(void)
{
    static unsigned n;
    g_back = sceGuSwapBuffers();
    g_sync_gen++;
    ge_texcache_new_gen();
    restore_slot2();
    if (++n % 300 == 0) { ge_texcache_log(); plog("ge: surfaces out=%u in=%u cleared=%u", g_swaps_out, g_swaps_in, g_clears_in); plog("ge: saved areas live=%d gets=%u puts=%u free-syncs=%u", g_nsaved, g_saved_gets, g_saved_puts, g_saved_syncs); }
}


void gfxb_init(void) { gfxb_clear(GFX_SCREEN, 0); }
void gfxb_clear(int surf, int color)
{
    if (surf < 0 || surf >= GFX_NSURF) return;
    if (surf != GFX_SCREEN && g_slot_of[surf] < 0) g_valid[surf] = 0;     /* old contents are not needed: no swap in */
    fill(surf, 0, 0, GE_SURF_W, GE_SURF_H, color);
}
void gfxb_box(int surf, int x1, int y1, int x2, int y2, int color)
{
    if (surf < 0 || surf >= GFX_NSURF) return;
    fill(surf, x1, y1, x2 + 1, y2 + 1, color);
}
/* Block copy between surfaces. Source and destination in the same surface and overlapping: the GE's result is neither a forward
 * nor a backward copy (block-transfers page), so the rectangle goes through a RAM bounce buffer (two transfers). */
void gfxb_copy(int ssurf, int sx, int sy, int dsurf, int dx, int dy, int w, int h)
{
    int ss, ds, overlap;
    if (ssurf < 0 || ssurf >= GFX_NSURF || dsurf < 0 || dsurf >= GFX_NSURF) return;
    if (sx < 0) { w += sx; dx -= sx; sx = 0; }
    if (dx < 0) { w += dx; sx -= dx; dx = 0; }
    if (sy < 0) { h += sy; dy -= sy; sy = 0; }
    if (dy < 0) { h += dy; sy -= dy; dy = 0; }
    if (w > GE_SURF_W - sx) w = GE_SURF_W - sx;
    if (w > GE_SURF_W - dx) w = GE_SURF_W - dx;
    if (h > GE_SURF_H - sy) h = GE_SURF_H - sy;
    if (h > GE_SURF_H - dy) h = GE_SURF_H - dy;
    if (w <= 0 || h <= 0) return;
    if (ssurf == dsurf && sx == dx && sy == dy) return;
    list_room();
    ss = ensure(ssurf, -1);
    ds = ensure(dsurf, ss);
    g_valid[dsurf] = 1;
    g_dirty[dsurf] = 1;
    overlap = ss == ds && sx < dx + w && dx < sx + w && sy < dy + h && dy < sy + h;
    if (!overlap) { transfer(sx, sy, w, h, GE_SURF_W, vram_of(ss), dx, dy, GE_SURF_W, vram_of(ds)); return; }
    if (!g_bounce) {
        g_bounce = (u8 *)memalign(16, GE_SURF_W * GE_SURF_H * 2);
        if (!g_bounce) { plog("ge: bounce buffer alloc failed"); return; }
    }
    {
        int bw = (w + 7) & ~7;
        if (bw < 16) bw = 16;
        transfer(sx, sy, w, h, GE_SURF_W, vram_of(ss), 0, 0, bw, g_bounce);
        transfer(0, 0, w, h, bw, g_bounce, dx, dy, GE_SURF_W, vram_of(ds));
    }
}
/* ---- dissolve (step 8) --------------------------------------------------------------------------------------------- */
/* PIC 13 one step: pixel (x, y) of the rectangle is copied where bit (0x80 >> (x & 7)) of ror8(m4[y & 3], y & 7) is set (rows and
 * columns counted from the rectangle's top left, see gfx_cpu.c). Three passes on the destination, the alpha nibble of the 4444 target
 * is the stencil (ge-overview "Pixel pipeline": colour alpha doubles as stencil; 4444 = 4 bits):
 *   A  the 8 x 8 pattern (a one-block T8 texture in the list's memory, REPEAT, CLUT 0 -> A 0, 1 -> A 15) is drawn with a pixel mask
 *      that protects R, G and B, so only the stencil nibble changes (raster-pipeline "Per-pixel operations": write masks exact);
 *   B  the source surface, read as a CLUT16 texture like the final pass (index in the R nibble, identity CLUT), is drawn in 64 px
 *      strips with the stencil test EQUAL 0xFF, so only pixels whose stencil was set to 15 are written (stencil keeps its value);
 *   C  the stencil nibble is set back to 15 over the rectangle (pixel mask again protecting RGB).
 * Source and destination must be different surfaces (a self-texturing draw reads lines at unspecified times, texture-cache page). */
static void tex_state(int wrap);
static void clut01(u32 e0, u32 e1);
static u32 __attribute__((aligned(16))) g_id_clut[16];
static int g_id_clut_ok;

void gfxb_copy_masked(int ssurf, int sx, int sy, int dsurf, int dx, int dy, int w, int h, const u8 m4[4])
{
    int ss, ds, x, y;
    u8 *pat;
    VTex *v;
    if (ssurf < 0 || ssurf >= GFX_NSURF || dsurf < 0 || dsurf >= GFX_NSURF) return;
    if (w <= 0 || h <= 0 || sx < 0 || sy < 0 || dx < 0 || dy < 0) return;
    if (sx + w > GE_SURF_W) w = GE_SURF_W - sx;
    if (dx + w > GE_SURF_W) w = GE_SURF_W - dx;
    if (sy + h > GE_SURF_H) h = GE_SURF_H - sy;
    if (dy + h > GE_SURF_H) h = GE_SURF_H - dy;
    if (w <= 0 || h <= 0) return;
    if (ssurf == dsurf) { STUB("copy_masked (same surface)"); return; }
    list_room();
    ss = ensure(ssurf, -1);
    ds = ensure(dsurf, ss);
    g_valid[dsurf] = 1;
    g_dirty[dsurf] = 1;
    if (ds != g_cur_slot) { sceGuDrawBufferList(GU_PSM_4444, (void *)(uintptr_t)(GE_SCREEN_OFS + (unsigned)ds * GE_SLOT_BYTES), GE_SURF_W); g_cur_slot = ds; }

    /* pass A: pattern into the stencil nibble */
    pat = (u8 *)sceGuGetMemory(144);
    pat = (u8 *)(((uintptr_t)pat + 15u) & ~(uintptr_t)15u);
    for (y = 0; y < 8; y++) {
        unsigned r = (unsigned)y, b = m4[y & 3], mk = ((b >> r) | (b << (8 - r))) & 0xFFu;
        for (x = 0; x < 16; x++) pat[y * 16 + x] = (u8)((mk >> (7 - (x & 7))) & 1u);
    }
    sceKernelDcacheWritebackRange(pat, 128);
    tex_state(GU_REPEAT);
    clut01(0x00000000u, 0xFF000000u);
    sceGuTexImage(0, 16, 8, 16, pat);
    sceGuPixelMask(0x00FFFFFFu);
    for (x = dx; x < dx + w; ) {
        int xe = (x / GE_STRIP + 1) * GE_STRIP;
        if (xe > dx + w) xe = dx + w;
        v = (VTex *)sceGuGetMemory((int)(sizeof(VTex) * 2));
        v[0].u = (u16)(x - dx);  v[0].v = 0;        v[0].x = (s16)x;  v[0].y = (s16)dy;       v[0].z = 0;
        v[1].u = (u16)(xe - dx); v[1].v = (u16)h;   v[1].x = (s16)xe; v[1].y = (s16)(dy + h); v[1].z = 0;
        sceGuDrawArray(GU_SPRITES, VT_TEX, 2, 0, v);
        x = xe;
    }
    sceGuPixelMask(0);

    /* pass B: source through the stencil test */
    if (!g_id_clut_ok) {
        int i;
        for (i = 0; i < 16; i++) g_id_clut[i] = 0xFF000000u | (u32)(i * 17);
        sceKernelDcacheWritebackRange(g_id_clut, sizeof g_id_clut);
        g_id_clut_ok = 1;
    }
    sceGuTexSync();
    logic_off();
    sceGuEnable(GU_TEXTURE_2D);
    sceGuTexMode(GU_PSM_T16, 0, 0, 0);
    sceGuClutMode(GU_PSM_8888, 0, 0x0F, 0);
    sceGuClutLoad(2, g_id_clut);
    sceGuTexFunc(GU_TFX_REPLACE, GU_TCC_RGBA);
    sceGuTexFilter(GU_NEAREST, GU_NEAREST);
    sceGuTexWrap(GU_CLAMP, GU_CLAMP);
    sceGuDisable(GU_ALPHA_TEST);
    sceGuEnable(GU_STENCIL_TEST);
    sceGuStencilFunc(GU_EQUAL, 0xFF, 0xFF);
    sceGuStencilOp(GU_KEEP, GU_KEEP, GU_KEEP);
    g_mode = 5;
    for (x = dx; x < dx + w; ) {
        int xe = (x / GE_STRIP + 1) * GE_STRIP, srcx, bx;
        if (xe > dx + w) xe = dx + w;
        srcx = sx + (x - dx);
        bx = srcx & ~7;                                   /* 16-byte aligned texture base */
        sceGuTexImage(0, 512, 512, GE_SURF_W, (const void *)(uintptr_t)(GE_VRAM_BASE + GE_SCREEN_OFS + (unsigned)ss * GE_SLOT_BYTES + (unsigned)bx * 2u));
        v = (VTex *)sceGuGetMemory((int)(sizeof(VTex) * 2));
        v[0].u = (u16)(srcx - bx);          v[0].v = (u16)sy;       v[0].x = (s16)x;  v[0].y = (s16)dy;       v[0].z = 0;
        v[1].u = (u16)(srcx - bx + xe - x); v[1].v = (u16)(sy + h); v[1].x = (s16)xe; v[1].y = (s16)(dy + h); v[1].z = 0;
        sceGuDrawArray(GU_SPRITES, VT_TEX, 2, 0, v);
        x = xe;
    }
    sceGuDisable(GU_STENCIL_TEST);
    sceGuDisable(GU_TEXTURE_2D);

    /* pass C: stencil nibble back to 15 */
    sceGuPixelMask(0x00FFFFFFu);
    fill_col(dx, dy, dx + w, dy + h, 0xFF000000u, 0);
    sceGuPixelMask(0);
}
/* ---- bit operations (step 6) --------------------------------------------------------------------------------------- */

/* Rectangle, inclusive, ordered and clipped to the surface; 0 = nothing to draw. */
static int rect_clip(int *x1, int *y1, int *x2, int *y2)
{
    if (*x1 > *x2) { int t = *x1; *x1 = *x2; *x2 = t; }
    if (*y1 > *y2) { int t = *y1; *y1 = *y2; *y2 = t; }
    if (*x1 < 0) *x1 = 0;
    if (*y1 < 0) *y1 = 0;
    if (*x2 >= GE_SURF_W) *x2 = GE_SURF_W - 1;
    if (*y2 >= GE_SURF_H) *y2 = GE_SURF_H - 1;
    return *x1 <= *x2 && *y1 <= *y2;
}

/* A one-block CLUT (8 entries, 16-byte aligned) in the list's own memory: the GE reads it when it executes the load, so it must
 * not be a buffer the CPU rewrites for the next call. Entries 0 and 1 are set. */
static void clut01(u32 e0, u32 e1)
{
    u32 *c = (u32 *)sceGuGetMemory(48);
    c = (u32 *)(((uintptr_t)c + 15u) & ~(uintptr_t)15u);
    memset(c, 0, 32);
    c[0] = e0; c[1] = e1;
    sceKernelDcacheWritebackRange(c, 32);
    sceGuClutLoad(1, c);
}

static void tex_state(int wrap)
{
    if (g_mode != 3) {
        logic_off();
        sceGuEnable(GU_TEXTURE_2D);
        sceGuTexMode(GU_PSM_T8, 0, 0, 1);
        sceGuClutMode(GU_PSM_8888, 0, 0xFF, 0);
        sceGuTexFunc(GU_TFX_REPLACE, GU_TCC_RGBA);
        sceGuTexFilter(GU_NEAREST, GU_NEAREST);
        sceGuDisable(GU_ALPHA_TEST);
        g_mode = 3;
    }
    sceGuTexWrap(wrap, wrap);
}

/* XOR box: logic op XOR with colour (A 0, R = mask) on the 4444 target: the index nibble flips, the stencil nibble (15) stays. */
void gfxb_box_xor(int surf, int x1, int y1, int x2, int y2, int mask)
{
    if (surf < 0 || surf >= GFX_NSURF) return;
    if (!rect_clip(&x1, &y1, &x2, &y2)) return;
    list_room();
    bind(surf);
    fill_col(x1, y1, x2 + 1, y2 + 1, (u32)((mask & 15) * 17), 1);
}

/* Checker: a 16 x 8 T8 texture of (x + y) & 1 (one swizzled block), REPEAT, sprite UV = screen position, CLUT 0 = c_even, 1 = c_odd.
 * The sample is at the texel centre, so the 1:1 gradient cannot tip it into a neighbour (raster-pipeline "Consequences"). */
static u8 __attribute__((aligned(16))) g_chk_tex[128];
static int g_chk_ok;

void gfxb_checker(int surf, int x1, int y1, int x2, int y2, int c_odd, int c_even)
{
    int x;
    if (surf < 0 || surf >= GFX_NSURF) return;
    if (!rect_clip(&x1, &y1, &x2, &y2)) return;
    if (!g_chk_ok) {
        int tx, ty;
        for (ty = 0; ty < 8; ty++) for (tx = 0; tx < 16; tx++) g_chk_tex[ty * 16 + tx] = (u8)((tx + ty) & 1);
        sceKernelDcacheWritebackRange(g_chk_tex, sizeof g_chk_tex);
        g_chk_ok = 1;
    }
    for (x = x1; x <= x2; ) {
        int xe = (x / GE_STRIP + 1) * GE_STRIP - 1;
        VTex *v;
        if (xe > x2) xe = x2;
        list_room();
        bind(surf);
        tex_state(GU_REPEAT);
        clut01(0xFF000000u | (u32)((c_even & 15) * 17), 0xFF000000u | (u32)((c_odd & 15) * 17));
        sceGuTexImage(0, 16, 8, 16, g_chk_tex);
        v = (VTex *)sceGuGetMemory((int)(sizeof(VTex) * 2));
        v[0].u = (u16)x;        v[0].v = (u16)y1;        v[0].x = (s16)x;        v[0].y = (s16)y1;        v[0].z = 0;
        v[1].u = (u16)(xe + 1); v[1].v = (u16)(y2 + 1);  v[1].x = (s16)(xe + 1); v[1].y = (s16)(y2 + 1); v[1].z = 0;
        sceGuDrawArray(GU_SPRITES, VT_TEX, 2, 0, v);
        x = xe + 1;
    }
}

/* dst = (dst & ~bitmask) | (src nonzero ? on : off). The pixel mask (sceGuPixelMask: 0xAABBGGRR, 1 bits protect, and for a 4444 target
 * the used bits are the high nibble of each channel - pspgu.h) protects everything but the bitmask bits of the R nibble; the strip's
 * CLUT maps texel 0 to `off` and 1 to `on` (src = NULL: no texture, one filled rectangle in `off`). */
void gfxb_bits_put(int surf, const u8 *src, int stride, int w, int h, int dx, int dy, int bitmask, int on, int off)
{
    int c0 = 0, c1 = w, r0 = 0, r1 = h, c;
    u32 pmask = 0xFFFFFF00u | ((((u32)(~bitmask) & 15u) << 4) | 0x0Fu);
    if (surf < 0 || surf >= GFX_NSURF) return;
    if (dx < 0) c0 = -dx;
    if (dy < 0) r0 = -dy;
    if (dx + c1 > GE_SURF_W) c1 = GE_SURF_W - dx;
    if (dy + r1 > GE_SURF_H) r1 = GE_SURF_H - dy;
    if (c0 >= c1 || r0 >= r1) return;
    if (!src) {
        list_room();
        bind(surf);
        sceGuPixelMask(pmask);
        fill_col(dx + c0, dy + r0, dx + c1, dy + r1, 0xFF000000u | (u32)((off & 15) * 17), 0);
        sceGuPixelMask(0);
        return;
    }
    for (c = c0; c < c1; ) {
        int sw = c1 - c, pitch;
        const u8 *d;
        VTex *v;
        if (sw > GE_STRIP) sw = GE_STRIP;
        d = ge_texcache_bitmap(src + (size_t)r0 * (size_t)stride, stride, c, sw, r1 - r0, &pitch);
        if (!d) { STUB("bits_put (texture arena missing)"); return; }
        list_room();
        bind(surf);
        tex_state(GU_CLAMP);
        clut01(0xFF000000u | (u32)((off & 15) * 17), 0xFF000000u | (u32)((on & 15) * 17));
        sceGuTexImage(0, pow2_ge(pitch), pow2_ge(r1 - r0), pitch, d);
        v = (VTex *)sceGuGetMemory((int)(sizeof(VTex) * 2));
        v[0].u = 0;          v[0].v = 0;            v[0].x = (s16)(dx + c);      v[0].y = (s16)(dy + r0);      v[0].z = 0;
        v[1].u = (u16)sw;    v[1].v = (u16)(r1 - r0); v[1].x = (s16)(dx + c + sw); v[1].y = (s16)(dy + r1);      v[1].z = 0;
        sceGuPixelMask(pmask);
        sceGuDrawArray(GU_SPRITES, VT_TEX, 2, 0, v);
        sceGuPixelMask(0);
        c += sw;
    }
}
/* The one documented synced read: end the list, wait for the GE, read one halfword through the uncached mirror (0x40000000 bit).
 * Used rarely (namein.c reads two background colours when it opens). Index = R nibble of the 4444 pixel. */
int gfxb_pixel(int surf, int x, int y)
{
    const volatile u16 *a;
    if (surf < 0 || surf >= GFX_NSURF || x < 0 || y < 0 || x >= GE_SURF_W || y >= GE_SURF_H) return 0;
    gfxge_sync();
    if (g_slot_of[surf] >= 0) a = (const volatile u16 *)(uintptr_t)(0x40000000u | ((GE_VRAM_BASE + GE_SCREEN_OFS + (unsigned)g_slot_of[surf] * GE_SLOT_BYTES) + ((unsigned)y * GE_SURF_W + (unsigned)x) * 2u));
    else if (g_valid[surf] && g_backing[surf]) {
        const u8 *b = g_backing[surf] + ((size_t)y * GE_SURF_W + (size_t)x) * 2u;
        sceKernelDcacheWritebackInvalidateRange(b, 2);
        a = (const volatile u16 *)(uintptr_t)(0x40000000u | (uintptr_t)b);
    } else return 0;
    return *a & 15;
}
/* ---- text (step 4) ------------------------------------------------------------------------------------------------ */
/* Glyph atlas in RAM (never VRAM): one T8 texture, 512 x 256, swizzled in 16 x 8 byte blocks (texture-cache: a swizzled block is
 * exactly one cache line). Every glyph owns a 16 x 16 slot (8 px glyphs use the left half). Texel 0 = transparent, 1 = glyph pixel.
 * A glyph is added the first time it is drawn, keyed by its (stable) `rows` pointer, and never evicted: 96 ASCII + 124 gaiji
 * glyphs of 512 slots. The colour is the CLUT: 16 tiny CLUTs (entry 0 alpha 0, entry 1 = idx * 17), one sceGuClutLoad of one block
 * when the colour changes. Draw = alpha test GREATER 0, texture REPLACE, nearest, 1:1 sprites of 8 x 16 or 16 x 16 pixels (area a
 * power of two, so the plane gradients are exact, raster-pipeline "Consequences"). OR text = GU_COLOR_LOGIC_OP with GU_OR: the
 * glyph colour (A 15, R idx) is ORed with the destination, which keeps A at 15 and ORs the index nibble (raster-pipeline
 * "Per-pixel operations": logic ops are exact on hardware). */
#define GL_W        512
#define GL_H        256
#define GL_SLOTS    ((GL_W / 16) * (GL_H / 16))
#define GL_HASH     2048

static u8 *g_gl_atlas;
static const u8 *g_gl_key[GL_HASH];
static u16 g_gl_slot[GL_HASH];
static int g_gl_n;
static int g_gl_dirty;                    /* a glyph was added since the texture was last set (the GE texture cache must be flushed) */
static int g_gl_color = -1;
static u32 __attribute__((aligned(16))) g_gl_clut[16][8];

static int glyph_slot(const u8 *rows, int w)
{
    unsigned h = (unsigned)(((uintptr_t)rows >> 2) * 2654435761u) % GL_HASH;
    int slot, sx, sy, x, y, bw = w >> 3;
    u8 *base;
    while (g_gl_key[h]) {
        if (g_gl_key[h] == rows) return g_gl_slot[h];
        h = (h + 1) % GL_HASH;
    }
    if (!g_gl_atlas) {
        int i;
        g_gl_atlas = (u8 *)memalign(16, GL_W * GL_H);
        if (!g_gl_atlas) { plog("ge: glyph atlas alloc failed"); return -1; }
        memset(g_gl_atlas, 0, GL_W * GL_H);
        sceKernelDcacheWritebackRange(g_gl_atlas, GL_W * GL_H);
        for (i = 0; i < 16; i++) { memset(g_gl_clut[i], 0, sizeof g_gl_clut[i]); g_gl_clut[i][1] = 0xFF000000u | (u32)(i * 17); }
        sceKernelDcacheWritebackRange(g_gl_clut, sizeof g_gl_clut);
        plog("ge: glyph atlas %dx%d, %d slots", GL_W, GL_H, GL_SLOTS);
    }
    if (g_gl_n >= GL_SLOTS) { STUB("glyph (atlas full)"); return -1; }
    slot = g_gl_n++;
    sx = (slot % (GL_W / 16)) * 16;
    sy = (slot / (GL_W / 16)) * 16;
    base = g_gl_atlas;
    for (y = 0; y < 16; y++)
        for (x = 0; x < w; x++) {
            int px = sx + x, py = sy + y;
            u8 bit = (rows[y * bw + (x >> 3)] >> (7 - (x & 7))) & 1;
            base[(size_t)(py >> 3) * (GL_W / 16) * 128u + (size_t)(px >> 4) * 128u + (size_t)(py & 7) * 16u + (size_t)(px & 15)] = bit;
        }
    /* the 16 x 16 slot is two 16 x 8 blocks (one 16 byte column, two bands): write the whole slot back */
    for (y = 0; y < 16; y += 8) sceKernelDcacheWritebackRange(base + (size_t)((sy + y) >> 3) * (GL_W / 16) * 128u + (size_t)(sx >> 4) * 128u, 128);
    g_gl_dirty = 1;
    g_gl_key[h] = rows;
    g_gl_slot[h] = (u16)slot;
    return slot;
}

static void glyph_state(void)
{
    if (g_mode != 2) {
        sceGuEnable(GU_TEXTURE_2D);
        sceGuTexMode(GU_PSM_T8, 0, 0, 1);
        sceGuClutMode(GU_PSM_8888, 0, 0xFF, 0);
        sceGuTexFunc(GU_TFX_REPLACE, GU_TCC_RGBA);
        sceGuTexFilter(GU_NEAREST, GU_NEAREST);
        sceGuTexWrap(GU_CLAMP, GU_CLAMP);
        sceGuAlphaFunc(GU_GREATER, 0, 0xFF);
        sceGuEnable(GU_ALPHA_TEST);
        g_gl_dirty = 1;
        g_gl_color = -1;
        g_mode = 2;
    }
    if (g_gl_dirty) {                                  /* sceGuTexImage also emits the texture flush */
        sceGuTexImage(0, GL_W, GL_H, GL_W, g_gl_atlas);
        g_gl_dirty = 0;
    }
}

void gfxb_glyph(int surf, int x, int y, const u8 *rows, int w, int color, int rop)
{
    int slot, u0, v0, x1, y1, x2, y2, du = 0, dv = 0;
    VTex *v;
    if (surf < 0 || surf >= GFX_NSURF) return;
    if (!rows || (w != 8 && w != 16)) return;
    x1 = x; y1 = y; x2 = x + w; y2 = y + 16;
    if (x1 < 0) { du = -x1; x1 = 0; }
    if (y1 < 0) { dv = -y1; y1 = 0; }
    if (x2 > GE_SURF_W) x2 = GE_SURF_W;
    if (y2 > GE_SURF_H) y2 = GE_SURF_H;
    if (x1 >= x2 || y1 >= y2) return;
    slot = glyph_slot(rows, w);
    if (slot < 0) return;
    list_room();
    bind(surf);
    glyph_state();
    if (rop == GFXB_ROP_OR) {
        if (g_logic != 1) { sceGuEnable(GU_COLOR_LOGIC_OP); sceGuLogicalOp(GU_OR); g_logic = 1; }
    } else logic_off();
    color &= 15;
    if (color != g_gl_color) { sceGuClutLoad(1, g_gl_clut[color]); g_gl_color = color; }
    u0 = (slot % (GL_W / 16)) * 16;
    v0 = (slot / (GL_W / 16)) * 16;
    v = (VTex *)sceGuGetMemory((int)(sizeof(VTex) * 2));
    v[0].u = (u16)(u0 + du);            v[0].v = (u16)(v0 + dv);             v[0].x = (s16)x1; v[0].y = (s16)y1; v[0].z = 0;
    v[1].u = (u16)(u0 + du + (x2 - x1)); v[1].v = (u16)(v0 + dv + (y2 - y1)); v[1].x = (s16)x2; v[1].y = (s16)y2; v[1].z = 0;
    sceGuDrawArray(GU_SPRITES, VT_TEX, 2, 0, v);
}

/* The ge: part of the [PM2-DIAG] perf line (called from src/perf.c, PSP only; once per report, resets the stage counters). */
void psp_ge_stats(char *b, unsigned n)
{
    char t[96], st[224];
    unsigned i, l = 0;
    ge_texcache_stats(t, sizeof t);
    st[0] = 0;
    for (i = 0; i < ST_N && l < sizeof st - 40; i++)
        l += (unsigned)snprintf(st + l, sizeof st - l, "%s=%u.%02ums(max %u.%02u, n=%u) ", ST_NAME[i],
                                g_st_n[i] ? g_st_us[i] / g_st_n[i] / 1000u : 0u, g_st_n[i] ? (g_st_us[i] / g_st_n[i] / 10u) % 100u : 0u,
                                g_st_max[i] / 1000u, (g_st_max[i] / 10u) % 100u, g_st_n[i]);
    snprintf(b, n, "ge: filter=%s soften=%d presents=%u | GE ms per present by stage: %s| slot2 occupied=%u trims=%u restores=%u (512 KB each) slot2_surf=%d | %s | list_flush=%u surf out=%u in=%u | saved live=%d gets=%u puts=%u",
             FLT_TXT[g_flt >= 0 && g_flt <= FLT_CATMULL ? g_flt : 1], g_soften, g_presents_f, st, g_slot2_busy, g_trims, g_restores, g_slot_surf[2],
             t, g_flushes, g_swaps_out, g_swaps_in, g_nsaved, g_saved_gets, g_saved_puts);
    memset(g_st_us, 0, sizeof g_st_us); memset(g_st_n, 0, sizeof g_st_n); memset(g_st_max, 0, sizeof g_st_max);
    g_trims = g_restores = g_presents_f = g_slot2_busy = 0;
}
