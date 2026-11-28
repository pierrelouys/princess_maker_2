/* helpers.c - small script helper primitives.
 *
 * Sources:
 *  - CK_LVL, CK_GUARA, STRLEN, TXTSZ, FREE: KOSO/BBCTOOL.ASM (BBC_CK_LVL, BBC_CK_GUARA with CK_GUARA_PARSENT,
 *    BBC_STRLEN over STRLENSPZ of KOSO2/STRINGS.ASM, BBC_TXTSZ, BBC_FREE).
 *  - XDBG: KOSO/BBCTOOL3.ASM.
 *  - CVT_LENGTH, CVT_WEIGHT: not in the PC-98 source. They belong to the English build and were read from the
 *    machine code of the English PM2.EXE (code offsets 0x12CA and 0x12DB, helpers 0x12AC / 0x12BB):
 *        CVT_LENGTH:  if UNITS flag <> 0:  AX = AX * 39 / 100     (centimetres to inches)
 *        CVT_WEIGHT:  if UNITS flag <> 0:  AX = AX * 221 / 100    (kilograms to pounds)
 *    The helpers save BX and DX; MUL and DIV are the 16-bit unsigned forms (quotient only, no rounding).
 *    The flag is read once at start-up from the key UNITS of PM2.CNF (the start-up parser of the EXE looks for
 *    the keys MOPI, LANG and UNITS; the flag is only stored when the key is found, otherwise it stays 0).
 *    The shipped PM2.CNF has no UNITS line, so by default both primitives leave AX unchanged.
 *
 * Original quirks kept:
 *  - CK_LVL compares the count unsigned: 0..5 = level 0, 6..10 = 1, 11..15 = 2, above = 3 (master).
 *    AX = level, DX = the selection value of that level (BX, CX, DX or SI as given).
 *  - CK_GUARA: counts -1..-4 select the raise step directly (the tests are exact), otherwise unsigned
 *    < 10 none, < 30 step 1, < 60 step 2, < 90 step 3, else step 4. Steps raise the base pay by 20, 44, 73
 *    and 108 percent, rounded up; steps 2, 3 and 4 never pay less than 3, 4 and 5. AX = step (0..4), DX = pay.
 *  - STRLEN counts the characters up to the first byte <= 0x20 (space or end), at most 256.
 * Deviations:
 *  - TXTSZ only checks the mode: the port's text buffer is not limited by a segment, so there is nothing to resize.
 *  - FREE prints the interpreter's memory use to the text window in the original; here it does nothing
 *    (debug aid, reached only from a debug key of MAINLOOP).
 *  - XDBG(1) / XDBG(2) set the demo flags (demo mode 55, a recorded-input mode of the selection windows); the port
 *    has no demo mode, so both do nothing and XDBG(5) answers AX = 0 (normal). XDBG(3), (4), (6), (7) are debug
 *    aids (stack dump, buffer file write, palette test, key test) and do nothing.
 *  - STRLEN reads a script text buffer through game_strvar(); an argument that is a plain string handle
 *    (a quoted or temporary string) is read through bb_str().
 */
#include "helpers.h"
#include "platform.h"
#include "bb.h"
#include "fs.h"
#include "game.h"
#include "gfx.h"
#include "symtab.h"
#include "prims.h"
#include "log.h"

static int g_imperial;

int helpers_imperial(void) { return g_imperial; }

static int key_is_units(const char *p)
{
    static const char K[] = "UNITS";
    int i;
    for (i = 0; i < 5; i++) {
        char c = p[i];
        if (c >= 'a' && c <= 'z') c = (char)(c - 32);
        if (c != K[i]) return 0;
    }
    return 1;
}

/* PM2.CNF: lines "KEY = value"; '#' starts a comment. Only UNITS matters here. */
static void read_cnf(void)
{
    u32 n = 0;
    u8 *d = fs_read_loose("PM2.CNF", &n);
    u32 i = 0;
    g_imperial = 0;
    if (!d) return;
    while (i < n) {
        u32 e = i;
        char line[128];
        u32 len, k = 0;
        while (e < n && d[e] != '\n' && d[e] != '\r') e++;
        len = e - i;
        if (len >= sizeof(line)) len = sizeof(line) - 1;
        memcpy(line, d + i, len);
        line[len] = 0;
        while (k < len && (line[k] == ' ' || line[k] == '\t')) k++;
        if (line[k] != '#' && key_is_units(line + k)) {
            k += 5;
            while (line[k] == ' ' || line[k] == '\t' || line[k] == '=') k++;
            if (line[k] >= '0' && line[k] <= '9') g_imperial = atoi(line + k);   /* the EXE stores the number as given */
        }
        while (e < n && (d[e] == '\n' || d[e] == '\r')) e++;
        i = e;
    }
    free(d);
}

/* ------------------------------------------------------------------ CVT_* (English build) */

static void p_CVT_LENGTH(void)
{
    if (g_imperial) R_AX = (s16)(u16)(((u32)(u16)R_AX * 39u) / 100u);
}

static void p_CVT_WEIGHT(void)
{
    if (g_imperial) R_AX = (s16)(u16)(((u32)(u16)R_AX * 221u) / 100u);
}

/* ------------------------------------------------------------------ CK_LVL, CK_GUARA */

static void p_CK_LVL(void)
{
    u16 count = (u16)R_AX;
    s16 level, sel;
    if (count <= 5)       { level = 0; sel = R_BX; }
    else if (count <= 10) { level = 1; sel = R_CX; }
    else if (count <= 15) { level = 2; sel = R_DX; }
    else                  { level = 3; sel = R_SI; }
    R_AX = level;
    R_DX = sel;
}

/* CK_GUARA_PARSENT: base * pct / 100 rounded up, plus the base (16-bit like MUL / DIV / ADD) */
static u16 guara_percent(u16 pct, u16 base)
{
    u32 v = (u32)pct * (u32)base;
    u32 q = v / 100u;
    if (q > 0xFFFFu) q = 0xFFFFu;              /* the original would stop on a divide overflow here */
    if (v % 100u) q++;
    return (u16)(q + base);
}

static void p_CK_GUARA(void)
{
    s16 count = R_AX;
    u16 base = (u16)R_BX, pay;
    int step;
    if (count == -1) step = 1;
    else if (count == -2) step = 2;
    else if (count == -3) step = 3;
    else if (count == -4) step = 4;
    else if ((u16)count < 10) step = 0;
    else if ((u16)count < 30) step = 1;
    else if ((u16)count < 60) step = 2;
    else if ((u16)count < 90) step = 3;
    else step = 4;

    switch (step) {
    case 0:  pay = base; break;
    case 1:  pay = guara_percent(20, base); break;
    case 2:  pay = guara_percent(44, base);  if ((s16)pay < 3) pay = 3; break;
    case 3:  pay = guara_percent(73, base);  if ((s16)pay < 4) pay = 4; break;
    default: pay = guara_percent(108, base); if ((s16)pay < 5) pay = 5; break;
    }
    R_AX = (s16)step;
    R_DX = (s16)pay;
}

/* ------------------------------------------------------------------ STRLEN, TXTSZ, FREE, XDBG */

static void p_STRLEN(void)
{
    int addr = bb_arg_addr(0);
    const char *s = (addr >= 0) ? game_strvar(addr) : NULL;
    int n = 0;
    if (!s) s = bb_str((u16)R_AX);
    while (n < 256 && (unsigned char)s[n] > 0x20) n++;
    R_AX = (s16)n;
}

static void p_TXTSZ(void)
{
    if ((u16)R_AX > 4) bb_note_unimplemented("TXTSZ:mode");
}

static void p_FREE(void) { }

static void p_XDBG(void)
{
    switch ((u8)R_AX) {
    case 5: R_AX = 0; break;                   /* demo mode is not ported: always "normal" */
    case 1: case 2: case 9: break;             /* debug-only functions of the developer build (memory / debug screen), nothing to do here */
    default: break;
    }
}

/* GG_LINE(x1,y1,x2,y2,col) = GG_LINE (BBCTOOL3.ASM) -> XLINE: a line in colour col (SI) on the current drawing surface. */
static void p_GG_LINE(void)
{
    int x1 = (s16)R_AX, y1 = (s16)R_BX, x2 = (s16)R_CX, y2 = (s16)R_DX, c = (s16)R_SI & 15;
    int dx = x2 > x1 ? x2 - x1 : x1 - x2, dy = y2 > y1 ? y1 - y2 : y2 - y1;
    int sx = x1 < x2 ? 1 : -1, sy = y1 < y2 ? 1 : -1, err = dx + dy, e2;
    if (y1 == y2) { gfx_hline(x1 < x2 ? x1 : x2, x1 < x2 ? x2 : x1, y1, c); return; }
    for (;;) {
        gfx_box(x1, y1, x1, y1, c);
        if (x1 == x2 && y1 == y2) break;
        e2 = 2 * err;
        if (e2 >= dy) { err += dy; x1 += sx; }
        if (e2 <= dx) { err += dx; y1 += sy; }
    }
}

/* P98F(function): PC-9801 only (the source returns at once unless MFLAG_MY is MFLAG_PC98): vram copy, bank change, analog
 * switch. Nothing to do on the English DOS/V build. */
static void p_P98F(void) { }

/* ------------------------------------------------------------------ percentages and the second timer */

/* P100PAR(value, base): value as a percentage of base, 16 bit like BBC_P100PAR (BBCTOOL.ASM):
 * AX = ((10000 / base) * value) / 100; base 0 gives 100. */
static void p_P100PAR(void)
{
    u32 base = (u16)R_BX, q, prod;
    if (base == 0) { R_AX = 100; return; }
    q = 10000u / base;
    prod = q * (u32)(u16)R_AX;
    R_AX = (s16)(u16)((prod / 100u) & 0xFFFFu);
}

/* TIMER2(timer60) / TMCHK2: the script-visible second timer (V-SYNC timer 3 of the original, a down counter
 * in 1/60 s). TMCHK2 returns the ticks still to run in DX, 0 once it has ended. */
static u32 g_t2_end;

static void p_TIMER2(void) { g_t2_end = plat_ticks60() + (u32)(u16)R_AX; }

/* WAIT2: loop on TMVCK3 until the second timer (TIMER2) has run out. */
static void p_WAIT2(void)
{
    int rem = (int)(g_t2_end - plat_ticks60());
    if (rem > 0) prims_wait_ticks(rem);
}

static void p_TMCHK2(void)
{
    int rem = (int)(g_t2_end - plat_ticks60());
    R_DX = (s16)(rem > 0 ? rem : 0);
}

/* ------------------------------------------------------------------ debug print */

/* PRV(text, value) and LLF: the interpreter's own debug print (text, then the value as a number) and its line feed.
 * Only the developer menus of TEST and SSBATL call them. They write to the log here instead of a text screen.
 * Read from the machine code of PM2.EXE (PRV 0x73, LLF 0x109): the text is the string argument (SI), the value is AX. */
static void p_PRV(void) { plog("PRV %s%d", bb_str((u16)R_SI), (int)(s16)R_AX); }

static void p_LLF(void) { }

/* ------------------------------------------------------------------ table */

static const PrimEntry TABLE[] = {
    { "CVT_LENGTH", p_CVT_LENGTH },
    { "CVT_WEIGHT", p_CVT_WEIGHT },
    { "CK_LVL",     p_CK_LVL },
    { "CK_GUARA",   p_CK_GUARA },
    { "STRLEN",     p_STRLEN },
    { "TXTSZ",      p_TXTSZ },
    { "FREE",       p_FREE },
    { "XDBG",       p_XDBG },
    { "GG_LINE",    p_GG_LINE },
    { "P98F",       p_P98F },
    { "WAIT2",      p_WAIT2 },
    { "PRV",        p_PRV },
    { "LLF",        p_LLF },
    { "P100PAR",    p_P100PAR },
    { "TIMER2",     p_TIMER2 },
    { "TMCHK2",     p_TMCHK2 },
    { NULL, NULL }
};

void helpers_init(void)
{
    read_cnf();
    symtab_bind(TABLE);
}
