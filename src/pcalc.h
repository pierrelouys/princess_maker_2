/* pcalc.h - parameter engine of KOSO6/PARACALC.ASM (PCALC_*), owned by Mr Green.
 *
 * Everything works on the script variables (B_*, V_*, T_*, H_*, P_*, URA_*, FLAG_*, GIRL_*), like the original.
 * The module's own cells that the script cannot see (V_KOGK_KIN, T_BK_*, H_BK_*, GOLD_UPPER) are kept here.
 */
#ifndef PM2_PCALC_H
#define PM2_PCALC_H
#include "common.h"

void pcalc_init(void);          /* resolve the script variables; needs symtab_load() first */
int  pcalc_ready(void);         /* 1 if every variable the rules need exists in the symbol table */

/* CLENDER entry points */
void pcalc_days(void);          /* CLENDER(3) tail: PCALC_DAYS    (evaluation sums, base ability cap) */
int  pcalc_m_born(void);        /* CLENDER(7): PCALC_M_BORN monthly growth; returns the value for BX (0..4) */
void pcalc_srtdat(void);        /* CLENDER(8): PCALC_SRTDAT       (breast, body, evaluation) */
void pcalc_chkdat(void);        /* CLENDER(9): PCALC_CHKDAT */
void pcalc_chk_body(void);      /* CLENDER(10): PCALC_CHK_BODY */
void pcalc_10days(void);        /* CLENDER(12): PCALC_10DAYS      (attack power) */
void pcalc_v_uper(void);        /* CLENDER(13): PCALC_V_UPER      (training skill values) */
void pcalc_para_clear(void);    /* CLENDER(14): PARA_CLEAR (PARAMETR.ASM) clears all game parameters
                                 * (power-on values: ROOM_PIC = 5, everything else 0) */
s16 *pcalc_hidden_cell(int tech_word);   /* save data: the module's own cells inside the technical block, NULL otherwise */
void pcalc_borthday(void);      /* PCALC_BORTHDAY: yearly gain of B_IROKE (not called by anything wired yet) */

/* helpers other modules (shopping, work results) will need */
void pcalc_gold_add(int v);     /* PCALC_GOLDADD:  GOLD_GIRL += v, capped at 100000000 */
void pcalc_gold_sub(int v);     /* PCALC_GOLDSUB:  GOLD_GIRL -= v, floor 0 */
void pcalc_gold_sub2(int v);    /* PCALC_GOLDSUB2: GOLD_GIRL -= v, may go negative */
int  pcalc_gold_cmp(int v);     /* PCALC_GOLDCMP:  1 = same, 2 = v is more than the money, 3 = v is less */
int  pcalc_month(int y1, int m1, int y2, int m2);   /* PCALC_MONTH: months from (y1,m1) to (y2,m2) */

#endif
