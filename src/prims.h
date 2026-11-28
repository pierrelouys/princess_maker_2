/* prims.h - native primitive layer. */
#ifndef PM2_PRIMS_H
#define PM2_PRIMS_H
#include "common.h"

void prims_debug_hook(void);              /* called by bb_run between script lines: SELECT opens the debug menu */
void prims_init(void);                    /* binds the implementations to the symbol table */
void prims_show_screen(void);            /* normal brightness: what writing the real palette does after EFC(7) */
void prims_set_timer1(int ticks);         /* TIMER1 = ticks (1/60 s) from now; used by MUSIC(8,n) */
int  prims_wait_button(int max_ticks);    /* 1 if a button ended the wait, 0 on timeout */
struct Bank;
struct Bank *prims_bank(int n);          /* pattern bank n (PTBK numbering), NULL if out of range; used by ivent.c */
int  prims_load_pt1(struct Bank *b, const char *name);   /* append name.PT1 to the bank, 0 = ok */
void prims_select_bank(int n);           /* make bank n the current PTBK bank */
void prims_flush_text(void);             /* lay out a text word that is still being collected */

const char *host_edit_get(int *n);       /* EDTX buffer text (ending.c) */
void host_edit_set(const char *s, int n);
void host_edit_expand(void);             /* turn @R @F @L into text in place */
int  prims_select(void);                 /* WWMUSYA(15): SLCT window on the list in SI, index from 0, no cancel (musya.c) */
int  prims_wait_ticks(int ticks);        /* wait, unless START was pressed; 1 = skip requested */
#endif
