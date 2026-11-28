/* game.h - game-rule primitives: calendar, random numbers, text variables, money, disk and sound stubs. */
#ifndef PM2_GAME_H
#define PM2_GAME_H
#include "common.h"

void game_init(void);                       /* binds the primitives of game.c; needs symtab_load() */
int  game_randam(int max);                  /* RANDAM(max): 1..max, for other modules */
void game_palet_set(int rec);                /* palette record rec of PALET.PT1 = base palette, normal brightness (PALET_SET) */
void game_set_strvar(int word_addr, const char *text);   /* write a text variable like STRCOPY */
const char *game_strvar(int word_addr);     /* text kept in a script text buffer by STRCOPY, or NULL */

int game_palette_rec(int rec, u8 out[16][3]);   /* palette record as 16 RGB entries, 0 = ok */
const u8 (*game_paltab1(void))[3];   /* palette table 1 of PALET_SETONLY(rec,1), NULL if none; for EFC(14,1,0) */

#endif
