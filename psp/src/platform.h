/* platform.h - PSP services: video output, controller, timing, exit handling. */
#ifndef PM2_PLATFORM_H
#define PM2_PLATFORM_H
#include "common.h"

void plat_init(void);
void plat_frame(void);          /* read pad, redraw if the screen changed, wait for vblank */
void plat_flush(void);          /* redraw now if the screen changed (no extra wait) */
u32  plat_ticks60(void);        /* 1/60 s ticks since start */
u32  plat_buttons(void);        /* PSP_CTRL_* bits currently held */
u32  plat_pressed(void);        /* PSP_CTRL_* bits newly pressed since the last call */
void plat_exit(void);

#endif
