/* fastfwd.h - TEMPORARY DEBUG AID, REMOVE BEFORE RELEASE (listed in docs/TODO.md).
 * Hold Tab (SDL and web backends) to run the game clock FF_MULT times faster and to skip the frame wait, to get through waits,
 * dialogue timers and fades quickly while debugging. It also presses CIRCLE + START every frame, so @P pauses and WAIT1XX waits are
 * answered too (menus pick the highlighted row while Tab is held: let go before a menu). Header only: platform_sdl.c and platform_web.c include it, nothing else does.
 * To remove: delete this file, the three marked "fastfwd" places in each of platform_sdl.c / platform_web.c, the Tab entry in
 * web/pm2.js KEYS, and the TODO.md task. */
#ifndef PM2_FASTFWD_H
#define PM2_FASTFWD_H

#include "common.h"

#define FF_MULT 8u

static int g_ff;                         /* 1 while Tab is held */
static u64 g_ff_acc, g_ff_last;          /* virtual microseconds since start, and the real time of the last update */

/* real_us = real microseconds since start; returns the virtual ones (runs FF_MULT times faster while g_ff) */
static inline u64 fastfwd_us(u64 real_us)
{
    u64 d = real_us - g_ff_last;
    g_ff_last = real_us;
    g_ff_acc += g_ff ? d * FF_MULT : d;
    return g_ff_acc;
}

#endif
