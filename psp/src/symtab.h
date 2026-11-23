/* symtab.h - Princess BASIC builtin symbols, read directly from the English PM2.EXE.
 *
 * The EXE carries the compiler's symbol table (BBSYMBL.ASM): a run of length-prefixed names,
 * followed by a parallel table of (offset, segment) pairs. Names whose segment equals the
 * segment of AX are data (variables/arrays); all others are native routines.
 */
#ifndef PM2_SYMTAB_H
#define PM2_SYMTAB_H
#include "common.h"

typedef void (*PrimFn)(void);

typedef struct {
    char   name[28];
    u8     is_data;
    u16    addr;      /* data: first word in g_var */
    u16    size;      /* data: words reserved */
    PrimFn fn;        /* code: native implementation or NULL */
} Sym;

typedef struct { const char *name; PrimFn fn; } PrimEntry;

extern Sym g_sym[];
extern int g_nsym;
extern s16 g_var[VAR_WORDS];

int        symtab_load(const char *exe_name);          /* 0 = ok */
const Sym *symtab_find(const char *upper_name);
void       symtab_bind(const PrimEntry *table);
int        symtab_unbound(void);                        /* count of code symbols with no fn */

#endif
