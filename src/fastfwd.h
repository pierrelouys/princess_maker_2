/* fastfwd.h - debug aid, compiled in only when PM2_FASTFWD is defined (CMake -DPM2_FASTFWD=ON; `./build.sh all` does it, `./build.sh release` does not).
 * Hold Tab (SDL and web backends) to run the game clock FF_MULT times faster and to skip the frame wait, to get through waits,
 * dialogue timers and fades quickly while debugging. It also presses CIRCLE + START every frame, so @P pauses and WAIT1XX waits are
 * answered too (menus pick the highlighted row while Tab is held: let go before a menu). Header only: platform_sdl.c and platform_web.c include it, nothing else does.
 * Without PM2_FASTFWD nothing sets g_ff (the Tab key handling in platform_sdl.c / platform_web.c is not compiled and web/pm2.js does not
 * map Tab), so the game clock and the frame wait are untouched. */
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
