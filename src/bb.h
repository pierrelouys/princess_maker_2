/* bb.h - Princess BASIC: script loader, line compiler and virtual machine.
 *
 * Semantics follow the PC-98 sources (BBCOMPIL/BBASYS/BBDEFINE/BBLOOP/BBJUMP):
 *  - scripts are text; a statement stream per line, compiled when loaded;
 *  - indentation (TABs) is structure: IF skips deeper lines, LOOP repeats the block above;
 *  - 16-bit signed variables, left-to-right arithmetic, call arguments go to AX,BX,CX,DX,SI,DI,BP,ES.
 */
#ifndef PM2_BB_H
#define PM2_BB_H
#include "common.h"
#include "symtab.h"

#define R_AX g_var[0]
#define R_BX g_var[1]
#define R_CX g_var[2]
#define R_DX g_var[3]
#define R_SI g_var[4]
#define R_DI g_var[5]
#define R_BP g_var[6]
#define R_ES g_var[7]

/* strings are 16-bit handles: 0 = empty, 1..0x7FFF permanent literals, 0x8000.. temporary, 0xC000.. pointer into a string (bb.c) */
const char *bb_str(u16 handle);
u16         bb_str_temp(const char *s);
u16         bb_str_perm(const char *s);      /* permanent handle (interned like a script literal); "" = 0 */
void        bb_str_clear(void);
int         bb_strcopy_ptr(int addr, const char *src);   /* STRCOPY target held as a string pointer (C2 = C1 + 4): writes into that string, 1 if done */

int  bb_init(void);                         /* needs symtab_load() first */
int  bb_load(const char *names);            /* "A" or "A,B"; 0 = ok */
void bb_run(void);                          /* runs until the script ends or bb_stop() */
void bb_request_load(const char *names);    /* used by LOAD() */
void bb_stop(const char *why);
const char *bb_stop_reason(void);
int  bb_running(void);
const char *bb_script_name(void);
const char *bb_last_unimplemented(void);
int  bb_unimplemented_count(void);
void bb_note_unimplemented(const char *what);   /* a primitive (or part of one) that is not ported yet */
int  bb_arg_addr(int slot);                      /* variable word address behind argument slot 0..7, or -1 */

/* hooks implemented by the primitive layer */
void host_print_line(const u8 *s, int n);   /* "..." statement: print, then line feed */
void host_direct(int ch);                   /* @P @C @L @T @1..@9 */
void host_edit_append(const char *s, int n);/* text captured by @G ... @@ */
const char *host_name_first(void);          /* NAME_FIRST: what @R prints (the girl) */
const char *host_name_family(void);         /* NAME_FAMILY: what @F prints */

#endif
