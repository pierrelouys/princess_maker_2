/* game.h - game-rule primitives: calendar, random numbers, text variables, money, disk and sound stubs. */
#ifndef PM2_GAME_H
#define PM2_GAME_H
#include "common.h"

void game_init(void);                       /* binds the primitives of game.c; needs symtab_load() */
const char *game_strvar(int word_addr);     /* text kept in a script text buffer by STRCOPY, or NULL */

#endif
