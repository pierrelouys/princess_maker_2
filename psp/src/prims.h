/* prims.h - native primitive layer. */
#ifndef PM2_PRIMS_H
#define PM2_PRIMS_H
#include "common.h"

void prims_init(void);                    /* binds the implementations to the symbol table */
int  prims_wait_button(int max_ticks);    /* 1 if a button ended the wait, 0 on timeout */

#endif
