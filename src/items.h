/* items.h - item engine of KOSO6/PARAEDIT.ASM (owned by Mr Brown).
 *
 * The owned items (ITEM_MAX, ITEM_ICON[], ITEM_GOLD[], ITEM_ATTR[]) and the three equipment slots (dress, armour, weapon)
 * live in the script variables, like the original. The strings (name, effect program, help) live in a byte image
 * of the original buffers (DNSTR .. AHPSTR of PARAMETR.ASM); the script-visible pointer cells ITEM_NAME[], ITEM_PROG[],
 * ITEM_HELP[], EQUIP_NAME, ... hold string handles (bb_str) of the current text.
 * Primitives bound here: ITEM_INST, ITEM_KILL, ITEM_SRCH, GOLDSUB, GOLDSUB2, GOLDCMP.
 */
#ifndef PM2_ITEMS_H
#define PM2_ITEMS_H
#include "common.h"

void items_init(void);              /* resolve the cells, set ITEM_DIM = 50, bind the primitives; needs symtab_load() */
int  items_ready(void);             /* 1 if every variable the engine needs exists in the symbol table */
void items_para_clear(void);        /* string part of PARA_CLEAR (PARAMETR.ASM), called from pcalc_para_clear() */
int  items_strcopy(int cell_addr, const char *src);
                                    /* STRCOPY into a pointer cell (ITEM_NAME[i], EQUIP_PROG, ...): 1 = handled */

/* PARAEDIT.ASM entry points */
int  items_inst(int icon, int gold, int attr, const char *name, const char *prog, const char *help);
                                    /* PARA_ITEM_INST: 0 = stored, 1 = table full */
void items_kill(int rec);           /* PARA_ITEM_KILL */
int  items_srch(int function, int bx, int *ax, int *dx);
                                    /* PARA_ITEM_SRCH 1..6; returns 1 if *ax / *dx hold results (1, 2, 3), 0 if the
                                     * original leaves AX / DX undefined (4, 5, 6) */
int  items_get_attr(int rec, int *bx_out);   /* GET_ATTR: 0..5, *bx_out = equipped flag (or rec if out of range) */
int  items_prog_check(const char *prog, int reverse);   /* PROG_CHECK: 0 = ok, 1 = error */

/* read access for the item windows (ITEMPRN / ITEMSLCT, not ported yet) */
/* save data access (savedata.c): see items.c */
char *items_text_ptr(int kind, int idx, int field, int *len);
void  items_publish_all(void);

int         items_count(void);
const char *items_name(int rec);
const char *items_prog(int rec);
const char *items_help(int rec);

#endif
