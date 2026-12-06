/* platform_web.c - backend of platform.h for the browser (WebAssembly from wasi-sdk's clang, no SDL, no Emscripten). The page is web/index.html
 * and web/pm2.js; see web/README.md.
 *
 * The game's loops block (plat_frame in a while loop), a browser page must not. build.sh runs the module through binaryen's wasm-opt
 * --asyncify, and the one import that may suspend the program is js_yield(): pm2.js unwinds the stack there, lets the browser run
 * (events, audio, canvas), and rewinds.
 *
 * Input comes in through the exported web_* functions (called by pm2.js between frames); the keys are the SDL backend's:
 *   arrows or numpad 8 4 6 2 = D-pad; Z / Space / Enter / Del = CIRCLE; X / Page Down = CROSS; numpad + / ; / Esc = START; Tab held = fast forward (debug builds only, src/fastfwd.h).
 * Mouse and touch: left button = CIRCLE, right button = CROSS. Gamepad (Gamepad API, in pm2.js) arrives as PM2_BTN_* bits.
 * Files: fopen() goes through pm2.js's file store (WASI calls); the game files are copied in by the page and kept in IndexedDB.
 */
#include "platform.h"
#include "gfx.h"
#include "gfx_cpu.h"
#include "pmd.h"
#include "gm.h"
#include "music.h"
#include "log.h"
#include "pointer.h"
#include "settings.h"
#include "fastfwd.h"            /* fastfwd: temporary, see fastfwd.h */

#include <string.h>
#include <stdlib.h>
#include <time.h>

#define WASM_IMPORT(n) __attribute__((import_module("env"), import_name(n)))
#define WASM_EXPORT(n) __attribute__((export_name(n)))

WASM_IMPORT("js_yield")    void js_yield(int ms);                 /* give the browser the thread for about ms (the program is suspended) */
WASM_IMPORT("js_present")  void js_present(void);                 /* copy web_pix() to the canvas */
WASM_IMPORT("js_filter")   void js_filter(int linear);            /* canvas scaling: 0 = pixelated, 1 = smooth */
WASM_IMPORT("js_exit")     void js_exit(void);
WASM_IMPORT("js_list_dir") int  js_list_dir(const char *path, char *buf, int cap);   /* names separated by '\n', folders end with '/'; -1 = no such folder */

#define FRAME_US 16667u

static u32 g_kb, g_gp, g_edge, g_ms;
static u64 g_start_us, g_last_frame_us, g_last_present_us;
static u32 g_pix[GFX_W * GFX_H];


/* ------------------------------------------------------------------ time */

static u64 now_us(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (u64)ts.tv_sec * 1000000u + (u64)ts.tv_nsec / 1000u;
}

u32 plat_time_us(void) { return (u32)now_us(); }
/* The game clock must not depend on the browser's clock resolution: desktop Firefox (tracking protection / fingerprinting resistance)
 * rounds performance.now() to 16..100 ms, so the 60 Hz tick stood still for several frames and then jumped, which broke the timed
 * animation steps. The clock below follows the real one but moves one frame at a time when the real clock did not move during a frame;
 * the time made up this way is taken off the next real step, so the total stays the real elapsed time and it never runs backwards. */
static u64 g_sm_real, g_sm_out, g_sm_fab;
static u64 smooth_us(void)
{
    u64 r = now_us();
    if (r > g_sm_real) {
        u64 d = r - g_sm_real;
        g_sm_real = r;
        g_sm_out += d > g_sm_fab ? d - g_sm_fab : 0;
        g_sm_fab = 0;
    }
    return g_sm_out;
}
static void smooth_frame(void)            /* once per frame, after the frame wait */
{
    u64 before = g_sm_out;
    smooth_us();
    if (g_sm_out == before) { g_sm_out += FRAME_US; g_sm_fab += FRAME_US; }
}
u32 plat_ticks60(void) { return (u32)((fastfwd_us(smooth_us()) * 60u) / 1000000u); }   /* fastfwd */
void plat_sleep_us(u32 us) { js_yield((int)((us + 999u) / 1000u)); }

/* ------------------------------------------------------------------ input */

static int g_text_mode;
#define TEXTQ 32
static char g_textq[TEXTQ];
static int g_textq_r, g_textq_w;
static int g_mx = 320, g_my = 200, g_mmoved, g_mbtn;

void plat_text_mode(int on) { g_text_mode = on; g_textq_r = g_textq_w = 0; }
WASM_EXPORT("web_text_mode") int web_text_mode(void) { return g_text_mode; }   /* 1 while the game wants typed text (name entry): the page shows its keyboard button */
int plat_text_char(void)
{
    int c;
    if (g_textq_r == g_textq_w) return 0;
    c = (unsigned char)g_textq[g_textq_r];
    g_textq_r = (g_textq_r + 1) % TEXTQ;
    return c;
}
void plat_mouse_set(int x, int y) { g_mx = x; g_my = y; g_mmoved = 0; }
int plat_mouse(int *x, int *y)
{
    int m = g_mmoved;
    g_mmoved = 0;
    if (x) *x = g_mx;
    if (y) *y = g_my;
    return m;
}

/* key ids sent by pm2.js (KEYS there must list the same numbers) */
enum { K_UP = 1, K_DOWN, K_LEFT, K_RIGHT, K_ENTER, K_Z, K_SPACE, K_DELETE, K_X, K_PAGEDOWN, K_PLUS, K_ESC, K_F1, K_BACKSPACE, K_TAB };

static u32 key_btn(int k, int text)
{
    if (text) {                 /* typing: letters are text; only the editing keys stay buttons */
        switch (k) {
        case K_UP:        return PM2_BTN_UP;
        case K_DOWN:      return PM2_BTN_DOWN;
        case K_LEFT:      return PM2_BTN_LEFT;
        case K_RIGHT:     return PM2_BTN_RIGHT;
        case K_ENTER:     return PM2_BTN_START;
        case K_ESC:       return PM2_BTN_TRIANGLE;
        case K_BACKSPACE: return PM2_BTN_CROSS;
        default:          return 0;
        }
    }
    switch (k) {                /* as platform_sdl.c: the original keyboard, KOSO2/VPCKEYBO.ASM and VPCKYLC.ASM */
    case K_UP:        return PM2_BTN_UP;
    case K_DOWN:      return PM2_BTN_DOWN;
    case K_LEFT:      return PM2_BTN_LEFT;
    case K_RIGHT:     return PM2_BTN_RIGHT;
    case K_ENTER:
    case K_Z:
    case K_SPACE:
    case K_DELETE:    return PM2_BTN_CIRCLE;
    case K_X:
    case K_PAGEDOWN:  return PM2_BTN_CROSS;
    case K_PLUS:
    case K_ESC:       return PM2_BTN_START;
    default:          return 0;
    }
}

/* 1 when this build has the Tab fast-forward debug aid (pm2.js then maps Tab) */
WASM_EXPORT("web_fastfwd") int web_fastfwd(void)
{
#ifdef PM2_FASTFWD
    return 1;
#else
    return 0;
#endif
}

WASM_EXPORT("web_key") void web_key(int id, int down)
{
#ifdef PM2_FASTFWD
    if (id == K_TAB) { g_ff = down ? 1 : 0; return; }          /* fastfwd: hold Tab (src/fastfwd.h) */
#endif
    if (down) {
        u32 b = key_btn(id, g_text_mode);
        g_kb |= b;
        g_edge |= b;
    } else {
        g_kb &= ~(key_btn(id, 0) | key_btn(id, 1));
    }
}

WASM_EXPORT("web_text") void web_text(int c)
{
    if (c >= 0x21 && c < 0x7F && (g_textq_w + 1) % TEXTQ != g_textq_r) {
        g_textq[g_textq_w] = (char)c;
        g_textq_w = (g_textq_w + 1) % TEXTQ;
    }
}

/* pointer in screen pixels (640x400); mask: bit 0 = left (CIRCLE), bit 1 = right (CROSS) */
WASM_EXPORT("web_mouse") void web_mouse(int x, int y, int mask)
{
    u32 now = (mask & 1 ? PM2_BTN_CIRCLE : 0) | (mask & 2 ? PM2_BTN_CROSS : 0);
    u32 old = g_ms;
    if (x != g_mx || y != g_my) { g_mx = x; g_my = y; g_mmoved = 1; }
    g_ms = now;
    g_edge |= now & ~old;
    (void)g_mbtn;
}

WASM_EXPORT("web_pad") void web_pad(u32 bits)       /* Gamepad API, already as PM2_BTN_* bits */
{
    u32 nw = bits & ~g_gp;
    g_gp = bits;
    g_edge |= nw;
}

u32 plat_buttons(void) { return g_kb | g_gp | g_ms; }
u32 plat_pressed(void) { u32 e = g_edge; g_edge = 0; return e; }

/* ------------------------------------------------------------------ video */

WASM_EXPORT("web_pix") u32 *web_pix(void) { return g_pix; }

static void present(void)
{
    int i;
    const u8 *src = &gfx_fb[0][0];
    pointer_pre_present();                      /* mouse cursor sprite on the screen for this frame only (pointer.c) */
    for (i = 0; i < GFX_W * GFX_H; i++) g_pix[i] = gfx_clut[src[i]] | 0xFF000000u;
    pointer_post_present();
    js_present();
    gfx_dirty = 0;
    g_last_present_us = now_us();
}

void plat_init(void)
{
    g_start_us = now_us();
    g_sm_real = g_start_us; g_sm_out = g_sm_fab = 0;
    g_kb = g_gp = g_edge = g_ms = 0;
    g_last_frame_us = 0;
    plat_set_filter(g_set.filter, g_set.soften);
    gfx_dirty = 1;
}

void plat_frame(void)
{
    u64 t;
    if (g_ff) g_edge |= PM2_BTN_CIRCLE | PM2_BTN_START;   /* fastfwd: Tab also answers every button wait (@P, WAIT1XX) */
    pointer_poll();
    if (gfx_dirty) present();
    t = now_us();
    if (!g_ff && g_last_frame_us && t - g_last_frame_us < FRAME_US) js_yield((int)((FRAME_US - (t - g_last_frame_us)) / 1000u));
    else js_yield(0);                           /* always give the browser the thread once a frame: input events, audio, canvas */
    g_last_frame_us = now_us();
    smooth_frame();
}

void plat_flush(void)
{
    if (gfx_dirty && now_us() - g_last_present_us >= 16000u) present();
}

void plat_set_filter(int mode, int soften)      /* nearest = pixelated canvas, anything else = smooth (the browser scales) */
{
    (void)soften;
    js_filter(mode != 0);
}

void plat_exit(void)
{
    music_shutdown();
    js_exit();
    exit(0);
}

/* ------------------------------------------------------------------ files */

const char *plat_data_dir(void) { return NULL; }     /* fs_init tries "data/" in the working folder, which is the file store's root */

int plat_list_dir(const char *path, int (*cb)(const char *name, int is_dir, void *ud), void *ud)
{
    static char buf[65536];
    int n = js_list_dir(path, buf, (int)sizeof(buf) - 1), i = 0;
    if (n < 0) return -1;
    buf[n] = 0;
    while (i < n) {
        char *e = strchr(buf + i, '\n');
        int isd = 0, l;
        if (!e) e = buf + n;
        *e = 0;
        l = (int)(e - (buf + i));
        if (l > 0) {
            if (buf[i + l - 1] == '/') { buf[i + l - 1] = 0; isd = 1; }
            if (cb(buf + i, isd, ud)) break;
        }
        i += l + 1;
    }
    return 0;
}

/* ------------------------------------------------------------------ audio */

/* pm2.js runs a ScriptProcessor and asks for blocks of stereo 16-bit frames at PMD_RATE while the game is suspended in js_yield() */
static s16 g_abuf[4096 * 2];
static int g_audio_on;

WASM_EXPORT("web_audio_rate") int web_audio_rate(void) { return PMD_RATE; }
WASM_EXPORT("web_audio_buf") s16 *web_audio_buf(void) { return g_abuf; }
WASM_EXPORT("web_audio_mix") void web_audio_mix(int frames)
{
    if (frames > 4096) frames = 4096;
    if (!g_audio_on) { memset(g_abuf, 0, (size_t)frames * 4); return; }
    if (gm_enabled()) gm_mix(g_abuf, frames);       /* General MIDI music (gm.c) */
    else pmd_mix(g_abuf, frames);
}

int plat_audio_open(void) { g_audio_on = 1; return 0; }
void plat_audio_close(void) { g_audio_on = 0; }

/* ------------------------------------------------------------------ Asyncify */

static char g_async_buf[1 << 19];                   /* the saved stack while the program is suspended */
WASM_EXPORT("web_async_buf") char *web_async_buf(void) { return g_async_buf; }
WASM_EXPORT("web_async_size") int web_async_size(void) { return (int)sizeof(g_async_buf); }
