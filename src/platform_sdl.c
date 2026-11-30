/* platform_sdl.c - generic backend of platform.h on SDL2: window and renderer, keyboard and game controller,
 * timing, audio callback. Written to stay free of OS-specific calls so the same file serves Windows 10 first and
 * Android or other SDL platforms later.
 *
 * Keys (the original's, KOSO2/VPCKEYBO.ASM and VPCKYLC.ASM): arrows or numpad 8 4 6 2 = D-pad; Z / Space / Enter / Del = CIRCLE
 *       (left button, choose); X / Page Down = CROSS (right button, cancel); numpad + / ; / Esc = START (PLUS / ESC, skip).
 *       Tab held = fast forward (TEMPORARY debug aid, src/fastfwd.h, remove later). F1 = SELECT (debug menu, this port only). F11 or Alt+Enter = full screen.
 * Mouse: left button = CIRCLE, right button = CROSS (as the original); the pointer picks keys on the name entry screen.
 * Name entry: typing letters, Enter = Done, Esc = cancel (plat_text_mode).
 * Game controller: D-pad, B = CIRCLE, A = CROSS, Y = TRIANGLE, X = SQUARE, shoulders, Start, Back = SELECT.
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

#include <SDL.h>
#include <dirent.h>
#include <sys/stat.h>

#define FRAME_US 16667u

static SDL_Window         *g_win;
static SDL_Renderer       *g_ren;
static SDL_Texture        *g_tex;
static SDL_GameController *g_ctl;
static SDL_AudioDeviceID   g_audio;

static u32 g_kb, g_gp, g_edge, g_ms;
static int g_dbg_latch;
static void (*g_frame_hook)(void);
int plat_debug_pressed(void) { int r = g_dbg_latch; g_dbg_latch = 0; return r; }
void plat_set_frame_hook(void (*fn)(void)) { g_frame_hook = fn; }
static Uint64 g_freq, g_base, g_start_us, g_last_frame_us, g_last_present_us;
static int g_full;
static u32 g_pix[GFX_W * GFX_H];
static char g_dd[512];

/* ------------------------------------------------------------------ time */

static Uint64 now_us(void)
{
    Uint64 c;
    if (!g_freq) { g_freq = SDL_GetPerformanceFrequency(); g_base = SDL_GetPerformanceCounter(); }
    c = SDL_GetPerformanceCounter() - g_base;
    return (c / g_freq) * 1000000u + ((c % g_freq) * 1000000u) / g_freq;
}

u32 plat_time_us(void) { return (u32)now_us(); }

void plat_sleep_us(u32 us) { SDL_Delay((Uint32)((us + 999u) / 1000u)); }

u32 plat_ticks60(void) { return (u32)((fastfwd_us(now_us() - g_start_us) * 60u) / 1000000u); }   /* fastfwd */

/* ------------------------------------------------------------------ input */

static int g_text_mode;
#define TEXTQ 32
static char g_textq[TEXTQ];
static int g_textq_r, g_textq_w;
static int g_mx = 320, g_my = 200, g_mmoved;

void plat_text_mode(int on) { g_text_mode = on; g_textq_r = g_textq_w = 0; }
int plat_text_char(void)
{
    int c;
    if (g_textq_r == g_textq_w) return 0;
    c = (unsigned char)g_textq[g_textq_r];
    g_textq_r = (g_textq_r + 1) % TEXTQ;
    return c;
}
void plat_mouse_set(int x, int y) { g_mx = x; g_my = y; g_mmoved = 0; }   /* the cursor was put on an item by the pad */
int plat_mouse(int *x, int *y)
{
    int m = g_mmoved;
    g_mmoved = 0;
    if (x) *x = g_mx;
    if (y) *y = g_my;
    return m;
}

static u32 key_btn(SDL_Keycode k, int text)
{
    if (text) {                 /* typing: letters are text; only the editing keys stay buttons */
        switch (k) {
        case SDLK_UP:        return PM2_BTN_UP;
        case SDLK_DOWN:      return PM2_BTN_DOWN;
        case SDLK_LEFT:      return PM2_BTN_LEFT;
        case SDLK_RIGHT:     return PM2_BTN_RIGHT;
        case SDLK_RETURN:
        case SDLK_KP_ENTER:  return PM2_BTN_START;
        case SDLK_ESCAPE:    return PM2_BTN_TRIANGLE;
        case SDLK_BACKSPACE: return PM2_BTN_CROSS;
        case SDLK_F1:        return PM2_BTN_SELECT;
        default:             return 0;
        }
    }
    /* Original keyboard (KOSO2/VPCKEYBO.ASM KEY_LOCATE, VPCKYLC.ASM KEYTEN): the arrows (and the numpad 8 4 6 2, same scan
     * codes) move the pointer; the LEFT button is Z, Space, Enter (either) or Del; the RIGHT button is X or Page Down.
     * KEYTEN / PARC(4) skip keys: "+" (numpad) or ";" = PLUS, Esc = ESC (both end a WAIT1XX wait, mapped to START). */
    switch (k) {
    case SDLK_UP:
    case SDLK_KP_8:      return PM2_BTN_UP;
    case SDLK_DOWN:
    case SDLK_KP_2:      return PM2_BTN_DOWN;
    case SDLK_LEFT:
    case SDLK_KP_4:      return PM2_BTN_LEFT;
    case SDLK_RIGHT:
    case SDLK_KP_6:      return PM2_BTN_RIGHT;
    case SDLK_RETURN:
    case SDLK_KP_ENTER:
    case SDLK_z:
    case SDLK_SPACE:
    case SDLK_DELETE:    return PM2_BTN_CIRCLE;
    case SDLK_x:
    case SDLK_PAGEDOWN:  return PM2_BTN_CROSS;
    case SDLK_KP_PLUS:
    case SDLK_SEMICOLON:
    case SDLK_ESCAPE:    return PM2_BTN_START;
    case SDLK_F1:        return PM2_BTN_SELECT;     /* debug menu (this port only) */
    default:             return 0;
    }
}

static u32 pad_btn(Uint8 b)
{
    switch (b) {
    case SDL_CONTROLLER_BUTTON_DPAD_UP:       return PM2_BTN_UP;
    case SDL_CONTROLLER_BUTTON_DPAD_DOWN:     return PM2_BTN_DOWN;
    case SDL_CONTROLLER_BUTTON_DPAD_LEFT:     return PM2_BTN_LEFT;
    case SDL_CONTROLLER_BUTTON_DPAD_RIGHT:    return PM2_BTN_RIGHT;
    case SDL_CONTROLLER_BUTTON_B:             return PM2_BTN_CIRCLE;
    case SDL_CONTROLLER_BUTTON_A:             return PM2_BTN_CROSS;
    case SDL_CONTROLLER_BUTTON_Y:             return PM2_BTN_TRIANGLE;
    case SDL_CONTROLLER_BUTTON_X:             return PM2_BTN_SQUARE;
    case SDL_CONTROLLER_BUTTON_LEFTSHOULDER:  return PM2_BTN_LTRIGGER;
    case SDL_CONTROLLER_BUTTON_RIGHTSHOULDER: return PM2_BTN_RTRIGGER;
    case SDL_CONTROLLER_BUTTON_START:         return PM2_BTN_START;
    case SDL_CONTROLLER_BUTTON_BACK:          return PM2_BTN_SELECT;
    default:                                  return 0;
    }
}

static void open_first_controller(void)
{
    int i, n;
    if (g_ctl) return;
    n = SDL_NumJoysticks();
    for (i = 0; i < n; i++) {
        if (SDL_IsGameController(i)) { g_ctl = SDL_GameControllerOpen(i); if (g_ctl) break; }
    }
}

/* ------------------------------------------------------------------ video */

static void toggle_full(void)
{
    g_full = !g_full;
    SDL_SetWindowFullscreen(g_win, g_full ? SDL_WINDOW_FULLSCREEN_DESKTOP : 0);
    gfx_dirty = 1;
}

static void present(void)
{
    int i;
    const u8 *src = &gfx_fb[0][0];
    pointer_pre_present();                      /* mouse cursor sprite on the screen for this frame only (pointer.c) */
    for (i = 0; i < GFX_W * GFX_H; i++) g_pix[i] = gfx_clut[src[i]];
    pointer_post_present();
    SDL_UpdateTexture(g_tex, NULL, g_pix, GFX_W * (int)sizeof(u32));
    SDL_SetRenderDrawColor(g_ren, 0, 0, 0, 255);
    SDL_RenderClear(g_ren);
    SDL_RenderCopy(g_ren, g_tex, NULL, NULL);
    SDL_RenderPresent(g_ren);
    gfx_dirty = 0;
    g_last_present_us = now_us();
}

static void pump(void)
{
    SDL_Event e;
    while (SDL_PollEvent(&e)) {
        switch (e.type) {
        case SDL_QUIT:
            plat_exit();
            break;
        case SDL_KEYDOWN: {
            SDL_Keycode k = e.key.keysym.sym;
            u32 b;
            if (e.key.repeat) break;
            if (k == SDLK_TAB) { g_ff = 1; break; }                 /* fastfwd: hold Tab, temporary */
            if (k == SDLK_F11 || (k == SDLK_RETURN && (e.key.keysym.mod & KMOD_ALT))) { toggle_full(); break; }
            b = key_btn(k, g_text_mode);
            g_kb |= b;
            g_edge |= b;
            if (b & PM2_BTN_SELECT) g_dbg_latch = 1;
            break;
        }
        case SDL_KEYUP:
            if (e.key.keysym.sym == SDLK_TAB) g_ff = 0;             /* fastfwd */
            g_kb &= ~(key_btn(e.key.keysym.sym, 0) | key_btn(e.key.keysym.sym, 1));
            break;
        case SDL_TEXTINPUT: {
            const char *t = e.text.text;
            for (; *t; t++)
                if ((unsigned char)*t >= 0x21 && (unsigned char)*t < 0x7F && (g_textq_w + 1) % TEXTQ != g_textq_r) {
                    g_textq[g_textq_w] = *t;
                    g_textq_w = (g_textq_w + 1) % TEXTQ;
                }
            break;
        }
        case SDL_MOUSEMOTION:                   /* with SDL_RenderSetLogicalSize the event is already in 640x400 */
            g_mx = e.motion.x; g_my = e.motion.y; g_mmoved = 1;
            break;
        case SDL_MOUSEBUTTONDOWN: case SDL_MOUSEBUTTONUP: {
            /* original mouse: left button = choose (CIRCLE), right button = cancel (CROSS); nothing else */
            u32 b = e.button.button == SDL_BUTTON_LEFT ? PM2_BTN_CIRCLE : e.button.button == SDL_BUTTON_RIGHT ? PM2_BTN_CROSS : 0;
            g_mx = e.button.x; g_my = e.button.y;
            if (e.type == SDL_MOUSEBUTTONDOWN) { g_ms |= b; g_edge |= b; } else g_ms &= ~b;
            break;
        }
        case SDL_CONTROLLERDEVICEADDED:
            open_first_controller();
            break;
        case SDL_CONTROLLERDEVICEREMOVED:
            if (g_ctl && e.cdevice.which == SDL_JoystickInstanceID(SDL_GameControllerGetJoystick(g_ctl))) {
                SDL_GameControllerClose(g_ctl);
                g_ctl = NULL;
                g_gp = 0;
                open_first_controller();
            }
            break;
        case SDL_CONTROLLERBUTTONDOWN: {
            u32 b = pad_btn(e.cbutton.button);
            g_gp |= b;
            g_edge |= b;
            if (b & PM2_BTN_SELECT) g_dbg_latch = 1;
            break;
        }
        case SDL_CONTROLLERBUTTONUP:
            g_gp &= ~pad_btn(e.cbutton.button);
            break;
        case SDL_WINDOWEVENT:
            if (e.window.event == SDL_WINDOWEVENT_EXPOSED || e.window.event == SDL_WINDOWEVENT_SIZE_CHANGED ||
                e.window.event == SDL_WINDOWEVENT_RESTORED)
                gfx_dirty = 1;
            break;
        default:
            break;
        }
    }
}

/* ------------------------------------------------------------------ platform.h */

void plat_init(void)
{
    Uint32 rflags = SDL_RENDERER_ACCELERATED | SDL_RENDERER_PRESENTVSYNC;

    if (SDL_Init(SDL_INIT_VIDEO | SDL_INIT_TIMER) != 0) {
        plog("plat_init: SDL_Init failed: %s", SDL_GetError());
        fprintf(stderr, "SDL_Init failed: %s\n", SDL_GetError());
        exit(1);
    }
    if (SDL_InitSubSystem(SDL_INIT_AUDIO) != 0) plog("plat_init: no audio: %s", SDL_GetError());
    if (SDL_InitSubSystem(SDL_INIT_GAMECONTROLLER) != 0) plog("plat_init: no game controller support: %s", SDL_GetError());

    /* nearest + whole-number scale: the game is dithered 640x400 art; any filtering smears the dither (a 1.25x window with the
     * linear filter turned every dither pair into a blend of three or four colours) */
    SDL_SetHint(SDL_HINT_RENDER_SCALE_QUALITY, "nearest");
    g_win = SDL_CreateWindow("Princess Maker 2", SDL_WINDOWPOS_CENTERED, SDL_WINDOWPOS_CENTERED, GFX_W, GFX_H,   /* 1x at start-up */
                             SDL_WINDOW_SHOWN | SDL_WINDOW_RESIZABLE);
    if (!g_win) {
        plog("plat_init: SDL_CreateWindow failed: %s", SDL_GetError());
        fprintf(stderr, "SDL_CreateWindow failed: %s\n", SDL_GetError());
        exit(1);
    }
    g_ren = SDL_CreateRenderer(g_win, -1, rflags);
    if (!g_ren) g_ren = SDL_CreateRenderer(g_win, -1, 0);      /* software fallback */
    if (!g_ren) {
        plog("plat_init: SDL_CreateRenderer failed: %s", SDL_GetError());
        fprintf(stderr, "SDL_CreateRenderer failed: %s\n", SDL_GetError());
        exit(1);
    }
    g_tex = SDL_CreateTexture(g_ren, SDL_PIXELFORMAT_ABGR8888, SDL_TEXTUREACCESS_STREAMING, GFX_W, GFX_H);
    if (!g_tex) {
        plog("plat_init: SDL_CreateTexture failed: %s", SDL_GetError());
        fprintf(stderr, "SDL_CreateTexture failed: %s\n", SDL_GetError());
        exit(1);
    }
    SDL_ShowCursor(SDL_DISABLE);                /* the game draws its own cursor (pointer.c) */
    SDL_RenderSetLogicalSize(g_ren, GFX_W, GFX_H);
    SDL_RenderSetIntegerScale(g_ren, SDL_TRUE);
    plat_set_filter(g_set.filter, g_set.soften);
    open_first_controller();

    g_start_us = now_us();
    g_kb = g_gp = g_edge = g_ms = 0;
    g_last_frame_us = 0;
    gfx_dirty = 1;
}

void plat_frame(void)
{
    Uint64 t;
    pump();
    if (g_ff) g_edge |= PM2_BTN_CIRCLE | PM2_BTN_START;   /* fastfwd: Tab also answers every button wait (@P, WAIT1XX) */
    pointer_poll();
    if (gfx_dirty) present();
    t = now_us();
    if (!g_ff && g_last_frame_us && t - g_last_frame_us < FRAME_US) {   /* fastfwd: no frame wait while Tab is held */
        Uint64 rem = FRAME_US - (t - g_last_frame_us);
        if (rem >= 1000) SDL_Delay((Uint32)(rem / 1000));
    }
    g_last_frame_us = now_us();
    if (g_frame_hook) g_frame_hook();
}

void plat_flush(void)
{
    if (gfx_dirty && now_us() - g_last_present_us >= 16000u) {
        pump();
        present();
    }
}

u32 plat_buttons(void) { return g_kb | g_gp | g_ms; }
u32 plat_pressed(void) { u32 e = g_edge; g_edge = 0; return e; }

/* Settings: nearest = whole-number scale, no filter (the default, as before the setting existed); anything else = smooth scale to any
 * size (SDL has the two). The scale quality is read when the texture is created, so the texture is made again. */
void plat_set_filter(int mode, int soften)
{
    int linear = mode != 0;
    (void)soften;
    if (!g_ren) return;
    SDL_SetHint(SDL_HINT_RENDER_SCALE_QUALITY, linear ? "linear" : "nearest");
    if (g_tex) SDL_DestroyTexture(g_tex);
    g_tex = SDL_CreateTexture(g_ren, SDL_PIXELFORMAT_ABGR8888, SDL_TEXTUREACCESS_STREAMING, GFX_W, GFX_H);
    if (!g_tex) plog("plat_set_filter: SDL_CreateTexture failed: %s", SDL_GetError());
    SDL_RenderSetIntegerScale(g_ren, linear ? SDL_FALSE : SDL_TRUE);
    gfx_dirty = 1;
}

void plat_exit(void)
{
    music_shutdown();
    if (g_ctl) SDL_GameControllerClose(g_ctl);
    if (g_tex) SDL_DestroyTexture(g_tex);
    if (g_ren) SDL_DestroyRenderer(g_ren);
    if (g_win) SDL_DestroyWindow(g_win);
    SDL_Quit();
    exit(0);
}

const char *plat_data_dir(void)
{
    const char *env = getenv("PM2_DATA");       /* explicit override: folder that holds LIBINDEX.DIR */
    char *q;
    size_t l;

    g_dd[0] = 0;
    if (env && *env) {
        snprintf(g_dd, sizeof(g_dd), "%s", env);
    } else {
#ifdef __ANDROID__
        const char *p = SDL_AndroidGetExternalStoragePath();
        if (p) snprintf(g_dd, sizeof(g_dd), "%s/data", p);
#else
        char *b = SDL_GetBasePath();
        if (b) { snprintf(g_dd, sizeof(g_dd), "%sdata", b); SDL_free(b); }
#endif
    }
    if (!g_dd[0]) return NULL;
    for (q = g_dd; *q; q++) if (*q == '\\') *q = '/';
    l = strlen(g_dd);
    if (l + 1 < sizeof(g_dd) && g_dd[l - 1] != '/') { g_dd[l] = '/'; g_dd[l + 1] = 0; }
    return g_dd;
}

int plat_list_dir(const char *path, int (*cb)(const char *name, int is_dir, void *ud), void *ud)
{
    DIR *d = opendir(path);
    struct dirent *de;
    if (!d) return -1;
    while ((de = readdir(d)) != NULL) {
        char full[600];
        struct stat st;
        int is_dir = 0;
        snprintf(full, sizeof(full), "%s/%s", path, de->d_name);
        if (stat(full, &st) == 0) is_dir = S_ISDIR(st.st_mode) ? 1 : 0;
        if (cb(de->d_name, is_dir, ud)) break;
    }
    closedir(d);
    return 0;
}

/* ------------------------------------------------------------------ audio */

static void SDLCALL audio_cb(void *ud, Uint8 *stream, int len)
{
    (void)ud;
    if (gm_enabled()) gm_mix((s16 *)stream, len / 4);        /* General MIDI music (gm.c) */
    else pmd_mix((s16 *)stream, len / 4);
}

int plat_audio_open(void)
{
    SDL_AudioSpec want, have;
    if (g_audio) return 0;
    if (!SDL_WasInit(SDL_INIT_AUDIO)) return -1;
    SDL_zero(want);
    want.freq = PMD_RATE;
    want.format = AUDIO_S16SYS;
    want.channels = 2;
    want.samples = PMD_BLOCK;
    want.callback = audio_cb;
    g_audio = SDL_OpenAudioDevice(NULL, 0, &want, &have, 0);
    if (!g_audio) { plog("plat_audio_open: %s", SDL_GetError()); return -1; }
    SDL_PauseAudioDevice(g_audio, 0);
    return 0;
}

void plat_audio_close(void)
{
    if (!g_audio) return;
    SDL_CloseAudioDevice(g_audio);
    g_audio = 0;
}
