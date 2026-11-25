/* prims.h - native primitive layer. */
#ifndef PM2_PRIMS_H
#define PM2_PRIMS_H
#include "common.h"

void prims_init(void);                    /* binds the implementations to the symbol table */
void prims_show_screen(void);            /* normal brightness: what writing the real palette does after EFC(7) */
void prims_set_timer1(int ticks);         /* TIMER1 = ticks (1/60 s) from now; used by MUSIC(8,n) */
int  prims_wait_button(int max_ticks);    /* 1 if a button ended the wait, 0 on timeout */

#endif
