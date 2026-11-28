/* platform.h - what the game core needs from the machine: video output, input, timing, audio output, folder
 * listing. Implemented once per target:
 *   psp/src/platform_psp.c   native PSP (GU, sceCtrl, sceAudio)
 *   sdl/platform_sdl.c       generic target (SDL2: Windows 10 first, Android and others later)
 */
#ifndef PM2_PLATFORM_H
#define PM2_PLATFORM_H
#include "common.h"

/* Button bits. The values are the PSP ones, so the PSP backend passes the pad state straight through. */
#define PM2_BTN_SELECT    0x00000001u
#define PM2_BTN_START     0x00000008u
#define PM2_BTN_UP        0x00000010u
#define PM2_BTN_RIGHT     0x00000020u
#define PM2_BTN_DOWN      0x00000040u
#define PM2_BTN_LEFT      0x00000080u
#define PM2_BTN_LTRIGGER  0x00000100u
#define PM2_BTN_RTRIGGER  0x00000200u
#define PM2_BTN_TRIANGLE  0x00001000u
#define PM2_BTN_CIRCLE    0x00002000u
#define PM2_BTN_CROSS     0x00004000u
#define PM2_BTN_SQUARE    0x00008000u

void plat_init(void);
void plat_frame(void);          /* read input, redraw if the screen changed, wait for the next frame */
int  plat_debug_pressed(void);  /* 1 once per SELECT (PSP) / F1 (SDL) press, latched where the input is read; independent of plat_pressed() */
void plat_set_frame_hook(void (*fn)(void));   /* fn is called at the end of every plat_frame() (the debug menu opens from it) */
void plat_flush(void);          /* redraw now if the screen changed (no extra wait) */
u32  plat_ticks60(void);        /* 1/60 s ticks since start */
u32  plat_buttons(void);        /* PM2_BTN_* bits currently held */
u32  plat_pressed(void);        /* PM2_BTN_* bits newly pressed since the last call */
void plat_exit(void);
void plat_set_filter(int mode, int soften);   /* Settings: FLT_* of settings.h. SDL: nearest / not nearest; PSP: all five (gfx_ge.c) */

/* Keyboard text and mouse (SDL target; the PSP backend returns 0 / no mouse). The core only uses them where a screen can take
 * them (name entry); everything else is still driven by the PM2_BTN_* bits (the SDL backend maps mouse buttons to them). */
void plat_text_mode(int on);    /* 1 = typed letters go to plat_text_char() and no longer act as buttons (Enter = START, Esc = TRIANGLE) */
int  plat_text_char(void);      /* next typed printable ASCII character, 0 = none */
void plat_mouse_set(int x, int y);/* the core moved the cursor (pad selection): the backend continues from there, no motion is reported */
int  plat_mouse(int *x, int *y);/* 1 if the pointer moved since the last call; x, y in screen pixels (640x400) */

u32  plat_time_us(void);        /* free-running microsecond counter (wraps at 2^32) */
void plat_sleep_us(u32 us);

/* Folder that holds the original game files, with a trailing '/'; NULL = no idea (fs_init then tries the
 * working folder and its parents). */
const char *plat_data_dir(void);

/* Calls cb(name, is_dir, ud) for each entry of a folder; cb returns non-zero to stop. 0 = ok, -1 = cannot open. */
int  plat_list_dir(const char *path, int (*cb)(const char *name, int is_dir, void *ud), void *ud);

/* Audio output: starts a thread or callback that repeatedly calls pmd_mix() (see pmd.h) for PMD_BLOCK frames
 * of 16-bit stereo at PMD_RATE. 0 = running, -1 = no audio. plat_audio_close stops it. */
int  plat_audio_open(void);
void plat_audio_close(void);

#endif
