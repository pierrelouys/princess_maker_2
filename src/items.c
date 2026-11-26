/* items.c - item engine, ported routine by routine from KOSO6/PARAEDIT.ASM (plus the thin wrappers in
 * KOSO/BBCTOOL3.ASM: ITEM_INST, ITEM_KILL, ITEM_SRCH, and KOSO/BBCTOOL.ASM: GOLDSUB, GOLDSUB2, GOLDCMP).
 *
 * Model
 *  - Numbers (ITEM_MAX, ITEM_DIM, ITEM_ICON[], ITEM_GOLD[], ITEM_ATTR[], the equipment cells, DRESS_NUM) are the script
 *    variables themselves, so scripts and this module see the same data (PARAINIT fills the first dress directly).
 *  - Strings are a byte image of the original buffers in the order PARAMETR.ASM lays them out (DNSTR DPSTR DHSTR INMSTR
 *    IKKSTR IHPSTR ENMSTR EKKSTR EHPSTR ANMSTR AKKSTR AHPSTR), so STRSETZ's habit of not writing the terminator into a
 *    full buffer behaves as in the original (the text runs on into the next buffer).
 *  - The original stores POINTERS in ITEM_NAME[i], ITEM_PROG[i], ITEM_HELP[i], EQUIP_NAME ... A pointer here is a string
 *    handle (bb_str_perm of the text at that position). Scripts that copy such a cell (ITEMID_TBL1[0]=ITEM_NAME[C1],
 *    IGRP_TBL1[0]=ARMS_NAME) therefore keep the text as it was at that moment; the original pointer would follow the
 *    buffer when ITEM_KILL shifts the records. Handles are refreshed after every change (publish()).
 *
 * Original quirks kept on purpose:
 *  - ITEM_SRCH(2) searches for the icon in BX at the time of the call, not the one of the last ITEM_SRCH(1); the
 *    search position survives a failed ITEM_SRCH(1) as "start of table".
 *  - ITEM_SRCH(3) on a record that does not exist answers AX = 0 and DX = the record number it was given.
 *  - ITEM_KILL of the last record does not run the cleaner, so its icon / gold / attribute / text stay in the arrays.
 *  - ITEM_KILL reverses an "up_param" (4) item's effect, and APPLIES the effect of an "up_once" (5) item.
 *  - An effect string runs left to right: "NAME+n" add, "NAME-n" subtract (floor 0), "NAME=n" set, "NAME!" set to 1;
 *    undoing swaps + and -, and ! becomes "set to 0". It stops at the first symbol it does not know.
 *  - ITEM_SRCH 4, 5, 6 leave AX / DX as the original leaves them: undefined, so this port does not write them.
 * Deviations (the original corrupts memory there): ITEM_KILL with a record number that does not exist is ignored.
 */
#include "items.h"
#include "bb.h"
#include "log.h"
#include "pcalc.h"
#include "symtab.h"
#include <ctype.h>

enum {
    NAME_LEN = 16, PROG_LEN = 64, HELP_LEN = 18, ITEM_N = 50,
    OFF_DN = 0,                         /* dress   name / effect / help   (DNSTR DPSTR DHSTR) */
    OFF_DP = OFF_DN + NAME_LEN,
    OFF_DH = OFF_DP + PROG_LEN,
    OFF_IN = OFF_DH + HELP_LEN,         /* owned items: 50 names, 50 effects, 50 help texts */
    OFF_IK = OFF_IN + NAME_LEN * ITEM_N,
    OFF_IH = OFF_IK + PROG_LEN * ITEM_N,
    OFF_EN = OFF_IH + HELP_LEN * ITEM_N,    /* equip (armour) */
    OFF_EK = OFF_EN + NAME_LEN,
    OFF_EH = OFF_EK + PROG_LEN,
    OFF_AN = OFF_EH + HELP_LEN,         /* arms (weapon) */
    OFF_AK = OFF_AN + NAME_LEN,
    OFF_AH = OFF_AK + PROG_LEN,
    MEM_SIZE = OFF_AH + HELP_LEN
};

static char g_mem[MEM_SIZE + 1];        /* one spare byte so that a string always ends */

/* the three slots, indexed by attribute - 1: 0 equip (1000s), 1 arms (2000s), 2 dress (3000s) */
typedef struct {
    s16 *icon, *gold;
    int  on, op, oh;                    /* offsets of name / effect / help in g_mem */
    s16 *pn, *pp, *ph;                  /* the pointer cells scripts read */
} Slot;
static Slot g_slot[3];

static s16  g_dummy[ITEM_N];
static int  g_ok;
static s16 *C_MAX, *C_DIM, *C_ICON, *C_GOLD, *C_ATTR, *C_PN, *C_PP, *C_PH, *C_DRESS_NUM;

/* ICON search state (ICON_SCH_CURRENT as element index, ICON_SCH_COUNT) */
static int g_sch_cur, g_sch_cnt;

static s16 *var(const char *name, int words)
{
    const Sym *s = symtab_find(name);
    if (s && s->is_data && s->size >= words) return &g_var[s->addr];
    g_ok = 0;
    return g_dummy;
}

static int in_gvar(const s16 *p) { return p >= g_var && p < g_var + VAR_WORDS; }

/* ------------------------------------------------------------------ small helpers */

static u16 max_u(void) { return (u16)*C_MAX; }
static int lim(u16 n) { return n > ITEM_N ? ITEM_N : (int)n; }     /* safe loop bound */

/* STRSETZ: copy up to max bytes, stop after the terminator; a full buffer gets no terminator */
static void strsetz_c(int dst, const char *s, int max)
{
    int i;
    for (i = 0; i < max && dst + i < MEM_SIZE; i++) {
        char c = s[i];
        g_mem[dst + i] = c;
        if (!c) break;
    }
}

static void strsetz_mem(int dst, int src, int max)
{
    int i;
    for (i = 0; i < max && dst + i < MEM_SIZE && src + i < MEM_SIZE; i++) {
        char c = g_mem[src + i];
        g_mem[dst + i] = c;
        if (!c) break;
    }
}

static void strfill(int dst, int n)
{
    if (dst < 0 || dst >= MEM_SIZE) return;
    if (dst + n > MEM_SIZE) n = MEM_SIZE - dst;
    memset(g_mem + dst, 0, (size_t)n);
}

static u16 handle(int off) { return g_mem[off] ? bb_str_perm(g_mem + off) : 0; }

/* point every script-visible text cell at the current text */
static void publish(void)
{
    int i;
    if (!g_ok) return;
    for (i = 0; i < ITEM_N; i++) {
        C_PN[i] = (s16)handle(OFF_IN + NAME_LEN * i);
        C_PP[i] = (s16)handle(OFF_IK + PROG_LEN * i);
        C_PH[i] = (s16)handle(OFF_IH + HELP_LEN * i);
    }
    for (i = 0; i < 3; i++) {
        *g_slot[i].pn = (s16)handle(g_slot[i].on);
        *g_slot[i].pp = (s16)handle(g_slot[i].op);
        *g_slot[i].ph = (s16)handle(g_slot[i].oh);
    }
}

/* ------------------------------------------------------------------ item effect programs (PROG_CHECK) */

static int sym_char(int c) { return isalnum(c) || c == '_' || c == '$'; }

/* BBSTRSYMBGET: a leading + or - belongs to the symbol, then letters, digits, _ and $ */
static int get_symbol(const char **pp, char *out, int cap)
{
    const char *p = *pp;
    int n = 0;
    if ((*p == '+' || *p == '-') && n < cap - 1) out[n++] = *p++;
    while (sym_char((unsigned char)*p) && n < cap - 1) out[n++] = *p++;
    out[n] = 0;
    *pp = p;
    return n;
}

static u16 parse_dec(const char *s)
{
    int neg = 0;
    u32 v = 0;
    if (*s == '+') s++;
    else if (*s == '-') { neg = 1; s++; }
    while (*s >= '0' && *s <= '9') { v = (v * 10u + (u32)(*s - '0')) & 0xFFFFu; s++; }
    return (u16)(neg ? (0u - v) & 0xFFFFu : v);
}

int items_prog_check(const char *p, int reverse)
{
    for (;;) {
        char sym[28], val[64];
        const Sym *s;
        s16 *cell;
        u16 dx;
        int op;

        while (*p == ' ' || *p == '\t') p++;
        if (!*p) return 0;

        get_symbol(&p, sym, sizeof(sym));
        { char *q; for (q = sym; *q; q++) *q = (char)toupper((unsigned char)*q); }
        s = symtab_find(sym);
        if (!s || !s->is_data) { plog("ITEM_PROG error at \"%s\"", sym); return 1; }
        cell = &g_var[s->addr];

        while (*p == ' ' || *p == '\t') p++;
        op = (unsigned char)*p;
        if (!op) return 1;                      /* the original would read on past the end */
        p++;
        while (*p == ' ' || *p == '\t') p++;
        get_symbol(&p, val, sizeof(val));
        dx = parse_dec(val);

        switch (op) {
        case '!': *cell = reverse ? 0 : 1; break;
        case '=': *cell = (s16)dx; break;
        case '+': case '-': {
            int add = (op == '+') != (reverse != 0);        /* undoing swaps the direction */
            if (add) *cell = (s16)(u16)((u16)*cell + dx);
            else     *cell = ((u16)*cell < dx) ? 0 : (s16)(u16)((u16)*cell - dx);   /* borrow -> 0 */
            break;
        }
        default: plog("ITEM_PROG error: operator '%c'", op); return 1;
        }
    }
}

/* ------------------------------------------------------------------ attribute, equip set / clear / change */

/* GET_ATTR: 0 normal, 1 equip, 2 arms, 3 dress, 4 up_param, 5 up_once; *bx_out = 1 if equipped.
 * A record that does not exist gives 0 and leaves BX (the record number) alone. */
int items_get_attr(int rec, int *bx_out)
{
    u16 r = (u16)rec, dx;
    int ax;
    if (r >= max_u() || r >= ITEM_N) { if (bx_out) *bx_out = r; return 0; }
    dx = (u16)C_ATTR[r];
    if (dx < 1000) ax = 0;
    else if (dx < 2000) { ax = 1; dx = (u16)(dx - 1000); }
    else if (dx < 3000) { ax = 2; dx = (u16)(dx - 2000); }
    else if (dx < 4000) { ax = 3; dx = (u16)(dx - 3000); }
    else if (dx < 5000) { ax = 4; dx = (u16)(dx - 4000); }
    else if (dx < 6000) { ax = 5; dx = (u16)(dx - 5000); }
    else ax = 0;                                /* 6000 and up: normal, value left as it is */
    if (bx_out) *bx_out = (dx & 1) ? 1 : 0;
    return ax;
}

static void equip_set(int rec)
{
    if ((u16)rec >= max_u() || (u16)rec >= ITEM_N) return;
    C_ATTR[rec] = (s16)((u16)C_ATTR[rec] | 1u);
}

/* EQUIP_CLEAR: drop the "now equipped" bit of every item whose attribute lies in attr * 1000 .. +999 */
static void equip_clear(int attr)
{
    static const u16 BASE[4] = { 0, 1000, 2000, 3000 };
    u16 lo, hi;
    int i, n = lim(max_u());
    if ((u16)attr > 3) return;
    lo = BASE[attr];
    hi = (u16)(lo + 1000);
    for (i = 0; i < n; i++) {
        u16 v = (u16)C_ATTR[i];
        if (v >= lo && v < hi) C_ATTR[i] = (s16)(v & 0xFFFEu);
    }
}

static void prog_up(int off)   { if (items_prog_check(g_mem + off, 0)) plog("ITEM_PROG error (up)"); }
static void prog_down(int off) { if (items_prog_check(g_mem + off, 1)) plog("ITEM_PROG error (down)"); }

/* SOUBI_CLEAR: unequip slot attr (1 equip, 2 arms, 3 dress) */
static void soubi_clear(int attr)
{
    Slot *sl;
    equip_clear(attr);
    if (attr < 1 || attr > 3) return;
    sl = &g_slot[attr - 1];
    prog_down(sl->op);
    *sl->icon = 0;
    *sl->gold = 0;
    strfill(sl->on, NAME_LEN);
    strfill(sl->op, PROG_LEN);
    strfill(sl->oh, HELP_LEN);
    if (attr == 3) *C_DRESS_NUM = 0;
}

/* SOUBI_CHANGE: wear item rec (ITEM_SRCH 4 and 6 are the same routine) */
static void soubi_change(int rec)
{
    Slot *sl;
    int attr = items_get_attr(rec, NULL);
    equip_clear(attr);
    equip_set(rec);
    if (attr < 1 || attr > 3) return;           /* normal, up_param, up_once: nothing to wear */
    sl = &g_slot[attr - 1];
    prog_down(sl->op);
    *sl->icon = C_ICON[rec];
    *sl->gold = C_GOLD[rec];
    strsetz_mem(sl->on, OFF_IN + NAME_LEN * rec, NAME_LEN);
    strsetz_mem(sl->op, OFF_IK + PROG_LEN * rec, PROG_LEN);
    strsetz_mem(sl->oh, OFF_IH + HELP_LEN * rec, HELP_LEN);
    prog_up(sl->op);
    if (attr == 3) *C_DRESS_NUM = (s16)(u16)((u16)*sl->icon - 42u);   /* icon 43.. -> dress picture 1.. */
}

/* ------------------------------------------------------------------ search */

static int icon_srch(int fn, int icon, int *dx)
{
    int cx, pos;
    *dx = 0;
    if (max_u() == 0) return 0;
    if (fn == 1) {
        g_sch_cur = 0;                          /* set before the scan; kept when nothing is found */
        g_sch_cnt = (int)max_u();
    } else if (fn == 2) {
        if (g_sch_cnt == 0) return 0;
    } else return 0;

    pos = g_sch_cur;
    cx = g_sch_cnt;
    while (cx > 0) {
        u16 v;
        if (pos < 0 || pos >= ITEM_N) break;    /* cannot happen with ITEM_MAX <= 50 */
        v = (u16)C_ICON[pos];
        pos++;
        cx--;
        if (v == (u16)icon) {
            g_sch_cur = pos;
            g_sch_cnt = cx;
            *dx = (int)(u16)(max_u() - (u16)(cx + 1));
            return 1;
        }
    }
    return 0;
}

/* PARA_ITEM_SRCH. Returns 1 if *ax and *dx hold results (functions 1, 2, 3), else 0 (registers undefined). */
int items_srch(int function, int bx, int *ax, int *dx)
{
    int bxo;
    switch (function & 0xFF) {
    case 1: case 2:
        *ax = icon_srch(function & 0xFFFF, bx, dx);
        return 1;
    case 3:
        *ax = items_get_attr(bx, &bxo);
        *dx = bxo;
        return 1;
    case 4: case 6:
        soubi_change(bx);
        publish();
        return 0;
    case 5:
        soubi_clear(bx);
        publish();
        return 0;
    default:
        return 0;
    }
}

/* ------------------------------------------------------------------ install / kill */

/* ITEM_CLEANER: zero the unused tail of the tables */
static void item_cleaner(void)
{
    int n = lim(max_u()), i;
    u16 dim = (u16)*C_DIM;
    if (dim == max_u()) return;
    for (i = n; i < ITEM_N; i++) { C_ICON[i] = 0; C_GOLD[i] = 0; C_ATTR[i] = 0; }
    strfill(OFF_IN + NAME_LEN * n, NAME_LEN * (ITEM_N - n));
    strfill(OFF_IK + PROG_LEN * n, PROG_LEN * (ITEM_N - n));
    strfill(OFF_IH + HELP_LEN * n, HELP_LEN * (ITEM_N - n));
}

int items_inst(int icon, int gold, int attr, const char *name, const char *prog, const char *help)
{
    int rec, bx = 0;
    if (max_u() >= (u16)*C_DIM || max_u() >= ITEM_N) return 1;         /* table full */
    rec = (int)max_u();
    C_ICON[rec] = (s16)icon;
    C_GOLD[rec] = (s16)gold;
    C_ATTR[rec] = (s16)attr;
    strsetz_c(OFF_IN + NAME_LEN * rec, name, NAME_LEN);
    strsetz_c(OFF_IK + PROG_LEN * rec, prog, PROG_LEN);
    strsetz_c(OFF_IH + HELP_LEN * rec, help, HELP_LEN);
    *C_MAX = (s16)(max_u() + 1);
    if (items_get_attr(rec, &bx) == 4) prog_up(OFF_IK + PROG_LEN * rec);    /* 4 = effect while owned */
    publish();
    return 0;
}

void items_kill(int rec)
{
    int attr, i, cnt, n;
    u16 old = max_u();
    if (old == 0) return;
    if ((u16)rec >= old || (u16)rec >= ITEM_N) { plog("ITEM_KILL(%d) ignored: no such record", rec); return; }

    attr = items_get_attr(rec, NULL);
    if (attr == 4) prog_down(OFF_IK + PROG_LEN * rec);      /* effect ends */
    else if (attr == 5) prog_up(OFF_IK + PROG_LEN * rec);   /* used up: the effect happens now */

    *C_MAX = (s16)(old - 1);
    n = (int)(u16)*C_MAX;
    cnt = n - rec;                              /* records after the killed one */
    if (cnt == 0) { publish(); return; }        /* last record: the original leaves it as it is (no cleaner) */

    for (i = 0; i < cnt; i++) {
        C_ICON[rec + i] = C_ICON[rec + 1 + i];
        C_GOLD[rec + i] = C_GOLD[rec + 1 + i];
        C_ATTR[rec + i] = C_ATTR[rec + 1 + i];
    }
    memmove(g_mem + OFF_IN + NAME_LEN * rec, g_mem + OFF_IN + NAME_LEN * (rec + 1), (size_t)(NAME_LEN * cnt));
    memmove(g_mem + OFF_IK + PROG_LEN * rec, g_mem + OFF_IK + PROG_LEN * (rec + 1), (size_t)(PROG_LEN * cnt));
    memmove(g_mem + OFF_IH + HELP_LEN * rec, g_mem + OFF_IH + HELP_LEN * (rec + 1), (size_t)(HELP_LEN * cnt));
    item_cleaner();
    publish();
}

/* ------------------------------------------------------------------ script access */

int items_count(void) { return lim(max_u()); }
const char *items_name(int rec) { return (rec >= 0 && rec < ITEM_N) ? g_mem + OFF_IN + NAME_LEN * rec : ""; }
const char *items_prog(int rec) { return (rec >= 0 && rec < ITEM_N) ? g_mem + OFF_IK + PROG_LEN * rec : ""; }
const char *items_help(int rec) { return (rec >= 0 && rec < ITEM_N) ? g_mem + OFF_IH + HELP_LEN * rec : ""; }

/* STRCOPY("text", ITEM_NAME[i]) and friends: the original passes the VALUE of the cell, which is the address of the
 * record's buffer, so the text goes into that buffer (STRCOPY: all bytes plus a terminator, no length limit). */
int items_strcopy(int a, const char *src)
{
    int off = -1, i, n;
    if (!g_ok) return 0;
    if (in_gvar(C_PN) && a >= (int)(C_PN - g_var) && a < (int)(C_PN - g_var) + ITEM_N)
        off = OFF_IN + NAME_LEN * (a - (int)(C_PN - g_var));
    else if (in_gvar(C_PP) && a >= (int)(C_PP - g_var) && a < (int)(C_PP - g_var) + ITEM_N)
        off = OFF_IK + PROG_LEN * (a - (int)(C_PP - g_var));
    else if (in_gvar(C_PH) && a >= (int)(C_PH - g_var) && a < (int)(C_PH - g_var) + ITEM_N)
        off = OFF_IH + HELP_LEN * (a - (int)(C_PH - g_var));
    else {
        for (i = 0; i < 3 && off < 0; i++) {
            if (in_gvar(g_slot[i].pn) && a == (int)(g_slot[i].pn - g_var)) off = g_slot[i].on;
            else if (in_gvar(g_slot[i].pp) && a == (int)(g_slot[i].pp - g_var)) off = g_slot[i].op;
            else if (in_gvar(g_slot[i].ph) && a == (int)(g_slot[i].ph - g_var)) off = g_slot[i].oh;
        }
    }
    if (off < 0) return 0;
    n = (int)strlen(src);
    if (off + n > MEM_SIZE - 1) n = MEM_SIZE - 1 - off;
    memcpy(g_mem + off, src, (size_t)n);
    g_mem[off + n] = 0;
    publish();
    return 1;
}

/* the string part of PARA_CLEAR: the source clears only the first buffer of each table (STRS_CLEAR name,length) */
void items_para_clear(void)
{
    strfill(OFF_DN, NAME_LEN); strfill(OFF_DP, PROG_LEN); strfill(OFF_DH, HELP_LEN);
    strfill(OFF_IN, NAME_LEN); strfill(OFF_IK, PROG_LEN); strfill(OFF_IH, HELP_LEN);
    strfill(OFF_EN, NAME_LEN); strfill(OFF_EK, PROG_LEN); strfill(OFF_EH, HELP_LEN);
    strfill(OFF_AN, NAME_LEN); strfill(OFF_AK, PROG_LEN); strfill(OFF_AH, HELP_LEN);
    publish();
}

/* ------------------------------------------------------------------ primitives */

/* ITEM_INST(f, icon, gold, attr, name, prog, help): AX = 0 stored, 1 table full (f is not looked at) */
static void p_ITEM_INST(void)
{
    R_AX = (s16)items_inst(R_BX, R_CX, R_DX, bb_str((u16)R_SI), bb_str((u16)R_DI), bb_str((u16)R_BP));
}

static void p_ITEM_KILL(void) { items_kill(R_AX); }

/* ITEM_SRCH(function, ...): see PARA_ITEM_SRCH. 1 icon search -> AX found, DX record; 2 next; 3 attribute -> AX, DX;
 * 4 / 6 wear item BX; 5 take off slot BX. */
static void p_ITEM_SRCH(void)
{
    int ax = 0, dx = 0;
    if (items_srch(R_AX, R_BX, &ax, &dx)) { R_AX = (s16)ax; R_DX = (s16)dx; }
}

static void p_GOLDSUB(void)  { pcalc_gold_sub(R_AX); }
static void p_GOLDSUB2(void) { pcalc_gold_sub2(R_AX); }
static void p_GOLDCMP(void)  { R_AX = (s16)pcalc_gold_cmp(R_AX); }

static const PrimEntry TABLE[] = {
    { "ITEM_INST", p_ITEM_INST },
    { "ITEM_KILL", p_ITEM_KILL },
    { "ITEM_SRCH", p_ITEM_SRCH },
    { "GOLDSUB",   p_GOLDSUB },
    { "GOLDSUB2",  p_GOLDSUB2 },
    { "GOLDCMP",   p_GOLDCMP },
    { NULL, NULL }
};

void items_init(void)
{
    static const char *const EQ[3][2] = { { "EQUIP_ICON", "EQUIP_GOLD" }, { "ARMS_ICON", "ARMS_GOLD" },
                                          { "DRESS_ICON", "DRESS_GOLD" } };
    static const char *const PN[3] = { "EQUIP_NAME", "ARMS_NAME", "DRESS_NAME" };
    static const char *const PP[3] = { "EQUIP_PROG", "ARMS_PROG", "DRESS_PROG" };
    static const char *const PHN[3] = { "EQUIP_HELP", "ARMS_HELP", NULL };      /* DRESS_HELP is the word after DRESS_PROG */
    static const int ON[3] = { OFF_EN, OFF_AN, OFF_DN };
    static const int OP[3] = { OFF_EK, OFF_AK, OFF_DP };
    static const int OH[3] = { OFF_EH, OFF_AH, OFF_DH };
    int i;

    g_ok = 1;
    memset(g_mem, 0, sizeof(g_mem));
    g_sch_cur = g_sch_cnt = 0;

    C_MAX = var("ITEM_MAX", 1);   C_DIM = var("ITEM_DIM", 1);
    C_ICON = var("ITEM_ICON", ITEM_N); C_GOLD = var("ITEM_GOLD", ITEM_N); C_ATTR = var("ITEM_ATTR", ITEM_N);
    C_PN = var("ITEM_NAME", ITEM_N);   C_PP = var("ITEM_PROG", ITEM_N);   C_PH = var("ITEM_HELP", ITEM_N);
    C_DRESS_NUM = var("DRESS_NUM", 1);

    for (i = 0; i < 3; i++) {
        g_slot[i].icon = var(EQ[i][0], 1);
        g_slot[i].gold = var(EQ[i][1], 1);
        g_slot[i].pn = var(PN[i], 1);
        if (PHN[i]) {
            g_slot[i].pp = var(PP[i], 1);
            g_slot[i].ph = var(PHN[i], 1);
        } else {                                /* dress: DRESS_PROG covers two words, the second is DRESS_HELP */
            g_slot[i].pp = var(PP[i], 2);
            g_slot[i].ph = (g_slot[i].pp == g_dummy) ? g_dummy + 1 : g_slot[i].pp + 1;
        }
        g_slot[i].on = ON[i]; g_slot[i].op = OP[i]; g_slot[i].oh = OH[i];
    }

    if (g_ok) *C_DIM = ITEM_N;                  /* ITEM_DIM DW 50 */
    symtab_bind(TABLE);
    publish();
}

int items_ready(void) { return g_ok; }

/* Save data access (savedata.c, Mr Teal): the byte image of the text buffers. kind 0 = owned item idx (0..49), 1 = dress,
 * 2 = equip (armour), 3 = arms (weapon); field 0 name (16), 1 effect (64), 2 help (18). Returns NULL when out of range.
 * items_publish() points the script-visible text cells at the text after a load. */
char *items_text_ptr(int kind, int idx, int field, int *len)
{
    static const int L[3] = { NAME_LEN, PROG_LEN, HELP_LEN };
    int off;
    if (field < 0 || field > 2) return NULL;
    if (kind == 0) {
        if (idx < 0 || idx >= ITEM_N) return NULL;
        off = (field == 0 ? OFF_IN : field == 1 ? OFF_IK : OFF_IH) + L[field] * idx;
    } else if (kind >= 1 && kind <= 3) {
        const Slot *sl = &g_slot[kind == 1 ? 2 : kind == 2 ? 0 : 1];
        off = field == 0 ? sl->on : field == 1 ? sl->op : sl->oh;
    } else return NULL;
    if (len) *len = L[field];
    return g_mem + off;
}

void items_publish_all(void) { publish(); }
