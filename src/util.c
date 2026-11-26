/* util.c - small script utility primitives, ported from KOSO/BBCTOOL.ASM (MOD, SLCTBAK, STRSTACK) and
 * KOSO/BBCTOOL3.ASM (IRAND999X, IRNDPAR, WAITU, VALSTR, BORTHDAYSTR), with the helpers they call
 * (KOSO2/RANDAM.ASM RAND999X, KOSO2/MACLIB.ASM DECSTR/STRZTS/STRSPL, KOSO6/UNITSTR.ASM UNIT_DATE_VAL_TO_STR).
 *
 * Original quirks kept:
 *  - MOD is a signed remainder (CWD, IDIV); a divisor of 0 gives 0.
 *  - RAND999X: for max <= 1 (unsigned compare, so 0 and 1) the answer is max itself; for max above 999 it is 999.
 *    One draw = two numbers from the 200 bag: (b mod 5) * 200 + (a - 1), scaled to the range by 99900 / max.
 *  - IRNDPAR(value, percent): value + (random 0..value*2*percent/100) - value*percent/100, never below 0.
 *    Arithmetic is 16-bit unsigned like MUL/DIV in the original (value is not sign aware).
 *  - VALSTR(n) is DECSTR + STRZTS + STRSPL: the unsigned decimal of the 16-bit value, no padding. Result in SI.
 *  - BORTHDAYSTR(y, m, d) gives "YYYY/MM/DD" built from the low digits of each value: y mod 10000 in four digits,
 *    m mod 100 and d mod 100 in two. Result in SI.
 * Deviations:
 *  - STRSTACK: the original has a 2048 byte string stack that STRSCLEAR empties and that answers AX = 1 when full.
 *    Here a string is a handle in the interpreter's ring of temporary strings (which STRSCLEAR also empties), so
 *    the "full" answer never happens: AX is always 0. The handle comes back in BX, as the address does in the original.
 *  - WAITU waits for CIRCLE, CROSS or START (the original waits for a mouse button; its demo mode 55 is not ported).
 *  - SLCTBAK only remembers the bank number: the native selection window keeps no background bank. The value is
 *    available through util_slct_bank() for a window that will need it.
 */
#include "util.h"
#include "bb.h"
#include "game.h"
#include "prims.h"
#include "log.h"

static s16 *g_irnd;
static int  g_slct_bank;

/* ------------------------------------------------------------------ RAND999X */

/* QRDGET of the original is RANDAM(200): at range 200 the ratio is 100 and the scaling is the identity. */
int util_rand999x(int max)
{
    u16 m = (u16)max;
    u32 a, b, v, ratio;
    if (m <= 1) return (int)m;
    if (m > 999) m = 999;
    a = (u32)game_randam(200);                 /* 1..200 */
    b = (u32)game_randam(200);
    v = (b % 5u) * 200u + (a - 1u);            /* 0..999 */
    ratio = 99900u / m;
    v = v * 100u / ratio;
    if (v > m) v = m;
    return (int)v;
}

static void p_IRAND999X(void)
{
    int r = util_rand999x((u16)R_AX);
    if (g_irnd) *g_irnd = (s16)r;
    R_AX = (s16)r;
}

static void p_IRNDPAR(void)
{
    u32 v = (u32)(u16)R_AX * (u32)((u16)R_BX << 1 & 0xFFFFu) / 100u;   /* value * (percent * 2) / 100 */
    int r, k, out;
    if (v > 0xFFFFu) v = 0xFFFFu;              /* the original would stop on a divide overflow here */
    k = (int)v;
    r = util_rand999x(k);
    if (g_irnd) *g_irnd = (s16)r;
    out = (int)(s16)R_AX + (int)(s16)(r - (k >> 1));
    R_AX = (s16)(out < 0 ? 0 : out);
}

/* ------------------------------------------------------------------ MOD */

static void p_MOD(void)
{
    int a = (s16)R_AX, b = (s16)R_BX;
    if (b == 0 || (a == -32768 && b == -1)) { R_AX = 0; return; }   /* 0 for /0; the CPU would trap on -32768 / -1 */
    R_AX = (s16)(a % b);
}

/* ------------------------------------------------------------------ strings */

static void p_VALSTR(void)
{
    char buf[8];
    snprintf(buf, sizeof(buf), "%u", (unsigned)(u16)R_AX);
    R_SI = (s16)bb_str_temp(buf);
}

static void p_BORTHDAYSTR(void)
{
    char buf[24];
    snprintf(buf, sizeof(buf), "%04u/%02u/%02u",
             (unsigned)((u16)R_AX % 10000u), (unsigned)((u16)R_BX % 100u), (unsigned)((u16)R_CX % 100u));
    R_SI = (s16)bb_str_temp(buf);
}

static void p_STRSTACK(void)
{
    R_BX = (s16)bb_str_temp(bb_str((u16)R_SI));
    R_AX = 0;
}

/* ------------------------------------------------------------------ waiting, select bank */

static void p_WAITU(void)
{
    prims_wait_button(60 * 3600);              /* returns at the first press; an hour is "forever" for a title screen */
}

static void p_SLCTBAK(void) { g_slct_bank = (u16)R_AX; }

int  util_slct_bank(void)      { return g_slct_bank; }
void util_slct_bank_done(void) { g_slct_bank = 0; }

/* ------------------------------------------------------------------ table */

static const PrimEntry TABLE[] = {
    { "MOD",         p_MOD },
    { "IRAND999X",   p_IRAND999X },
    { "IRNDPAR",     p_IRNDPAR },
    { "VALSTR",      p_VALSTR },
    { "BORTHDAYSTR", p_BORTHDAYSTR },
    { "WAITU",       p_WAITU },
    { "SLCTBAK",     p_SLCTBAK },
    { "STRSTACK",    p_STRSTACK },
    { NULL, NULL }
};

void util_init(void)
{
    const Sym *s = symtab_find("IRND");
    g_irnd = (s && s->is_data) ? &g_var[s->addr] : NULL;
    g_slct_bank = 0;
    symtab_bind(TABLE);
}
