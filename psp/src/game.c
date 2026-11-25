/* game.c - primitives that carry game rules rather than drawing: CLENDER, RANDAM, STRCOPY, GOLDADD,
 * P1X100, TXF (non-drawing functions), PALET_SET, FFDISK, and the silent sound calls.
 *
 * Behaviour follows KOSO/BBCTOOL.ASM, BBCTOOL2.ASM, BBCTOOL3.ASM and KOSO2/RANDAM.ASM.
 * Parts that need a window drawn, or the parameter engine of KOSO6, report themselves through
 * bb_note_unimplemented() so the end-of-run note can name what is still missing.
 */
#include "bb.h"
#include "calendar.h"
#include "game.h"
#include "gfx.h"
#include "pt1.h"
#include "fs.h"
#include "platform.h"
#include "pmd.h"
#include "prims.h"
#include "log.h"

/* ------------------------------------------------------------------ random numbers (RANDAM.ASM) */

static u32 g_rng = 0x2545F491u;
static u8  g_bag[200];
static int g_bagp = 200;                 /* 200 = bag used up, refill on next draw */
static s16 *g_irnd;

static u32 rng_next(void)
{
    g_rng ^= g_rng << 13;
    g_rng ^= g_rng >> 17;
    g_rng ^= g_rng << 5;
    return g_rng;
}

/* RANDAM_STR: restart the generator */
static void rand_start(void)
{
    g_rng = plat_ticks60() * 2654435761u + 0x9E3779B9u;
    if (!g_rng) g_rng = 1;
    g_bagp = 200;
}

/* QRDGET: a number 1..200 that does not repeat until all 200 have been handed out */
static int qrd_get(void)
{
    if (g_bagp >= 200) {
        int i;
        for (i = 0; i < 200; i++) g_bag[i] = (u8)(i + 1);
        for (i = 199; i > 0; i--) {
            int j = (int)(rng_next() % (u32)(i + 1));
            u8 t = g_bag[i]; g_bag[i] = g_bag[j]; g_bag[j] = t;
        }
        g_bagp = 0;
    }
    return g_bag[g_bagp++];
}

/* RANDAM(max): 1..max (max up to 200). Same scaling as the original: ratio = 20000 / range. */
static int randam(int max)
{
    int range, ratio, r;
    if (max <= 1) return 1;
    range = max > 200 ? 200 : max;
    ratio = 20000 / range;
    r = ((qrd_get() - 1) * 100) / ratio + 1;
    if (r > range) r = range;
    return r;
}

static void p_RANDAM(void)
{
    int r = randam((u16)R_AX);
    R_AX = (s16)r;
    if (g_irnd) *g_irnd = (s16)r;
}

/* IRAND2(base, max): a number from base to max (BBCTOOL3.ASM: RANDAM over the range size, shifted) */
static void p_IRAND2(void)
{
    int base = (u16)R_AX, range = (int)(u16)R_BX - base + 1, r;
    if (range < 1) range = 1;
    r = randam(range);
    if (g_irnd) *g_irnd = (s16)r;
    R_AX = (s16)(base + r - 1);
}

/* ------------------------------------------------------------------ calendar */

static void p_CLENDER(void)
{
    int o[4];
    switch ((u16)R_AX) {
    case 1:  case 2:
        bb_note_unimplemented("CLENDER:draw");        /* calendar window drawing */
        break;
    case 3:  cal_update(); break;
    case 4:
        cal_next_month(o);
        R_AX = (s16)o[0]; R_BX = (s16)o[1]; R_CX = (s16)o[2]; R_DX = (s16)o[3];
        break;
    case 5:  R_DX = (s16)cal_age(R_BX, R_CX, R_DX); break;
    case 6:  cal_setup(); break;                      /* x,y of the window are not used yet */
    case 7:  bb_note_unimplemented("PCALC_M_BORN"); R_BX = 0; break;
    case 8:
        cal_setup();
        bb_note_unimplemented("PCALC_SRTDAT");
        break;
    case 9:  bb_note_unimplemented("PCALC_CHKDAT"); break;
    case 10: bb_note_unimplemented("PCALC_CHK_BODY"); break;
    case 11:
        cal_today(o);
        R_AX = (s16)o[0]; R_BX = (s16)o[1]; R_CX = (s16)o[2]; R_DX = (s16)o[3];
        break;
    case 12: bb_note_unimplemented("PCALC_10DAYS"); break;
    case 13: bb_note_unimplemented("PCALC_V_UPER"); break;
    case 14: bb_note_unimplemented("PARA_CLEAR"); break;
    default: break;
    }
}

/* ------------------------------------------------------------------ text variables */

/* Script text buffers: STRCOPY("text", VAR) stores the bytes in the variable's words, like the
 * original writes them at the variable's address. Remember which cells are text so TXA(VAR) can
 * tell a buffer from a string handle. */
#define STRBUF_MAX 128
static int g_strbuf[STRBUF_MAX];
static int g_nstrbuf;

static int strbuf_known(int addr)
{
    int i;
    for (i = 0; i < g_nstrbuf; i++) if (g_strbuf[i] == addr) return 1;
    return 0;
}

const char *game_strvar(int addr)
{
    if (addr < 0 || addr >= VAR_WORDS - 1 || !strbuf_known(addr)) return NULL;
    return (const char *)&g_var[addr];
}

/* bytes available from addr to the end of the symbol that contains it (symbol sizes come from the
 * layout of PM2.EXE's table); cells that belong to no symbol (script-defined) get 40 bytes at most */
static int strbuf_room(int addr)
{
    int i, room = (VAR_WORDS - addr) * 2;
    for (i = 0; i < g_nsym; i++) {
        const Sym *s = &g_sym[i];
        if (s->is_data && addr >= s->addr && addr < s->addr + s->size) {
            room = (s->addr + s->size - addr) * 2;
            break;
        }
    }
    if (room > 40) room = 40;
    return room;
}

static void p_STRCOPY(void)
{
    int addr = bb_arg_addr(0);
    const char *src = bb_str((u16)R_SI);
    int n = (int)strlen(src), room;
    char *dst;
    if (addr < 0 || addr >= VAR_WORDS - 1) { bb_note_unimplemented("STRCOPY:target"); return; }
    room = strbuf_room(addr);
    if (n > room - 1) n = room - 1;
    dst = (char *)&g_var[addr];
    memcpy(dst, src, (size_t)n);
    dst[n] = 0;
    if (!strbuf_known(addr) && g_nstrbuf < STRBUF_MAX) g_strbuf[g_nstrbuf++] = addr;
}

/* ------------------------------------------------------------------ money and percentages */

static void p_P1X100(void)
{
    u32 v = (u32)(u16)R_AX * (u32)(u16)R_BX;
    R_AX = (s16)(u16)(v / 100u);
}

static s16 *var_cells(const char *name)
{
    const Sym *s = symtab_find(name);
    return (s && s->is_data) ? &g_var[s->addr] : NULL;
}

/* GOLDADD(value): GOLD_GIRL (32 bit) += value (16 bit, unsigned add with carry), capped at GOLD_UPPER.
 * GOLD_UPPER is a fixed 100000000 (PARAMETR.ASM). */
#define GOLD_UPPER_VALUE 100000000
static void p_GOLDADD(void)
{
    s16 *g = var_cells("GOLD_GIRL");
    s32 gold;
    if (!g) { bb_note_unimplemented("GOLDADD"); return; }
    gold = (s32)((u32)(u16)g[0] | ((u32)(u16)g[1] << 16)) + (s32)(u16)R_AX;
    if (gold > GOLD_UPPER_VALUE) gold = GOLD_UPPER_VALUE;
    g[0] = (s16)(u16)((u32)gold & 0xFFFF);
    g[1] = (s16)(u16)(((u32)gold >> 16) & 0xFFFF);
}

/* ------------------------------------------------------------------ TXF: the functions that do not draw */

static int g_txf_flag_back, g_txf_timer = 2;

/* TXF(function, ...): the function number is AX, its own arguments follow in BX, CX, DX */
static void p_TXF(void)
{
    char buf[16];
    switch ((u16)R_AX) {
    case 1:  g_txf_flag_back = R_BX; break;           /* stop saving the area under text windows */
    case 2:  break;                                   /* wait for mouse button release: no mouse */
    case 3:  rand_start(); break;
    case 7:  g_txf_timer = R_BX; break;               /* character feed timer */
    case 9:                                           /* TXF(9, point): point as text, returned in SI */
        snprintf(buf, sizeof(buf), "%u", (unsigned)(u16)R_BX);
        R_SI = (s16)bb_str_temp(buf);
        break;
    case 10: g_txf_timer = 2; break;                  /* normal text mode */
    case 11: case 12: g_txf_timer = 0; break;         /* battle text mode / no-timer text mode */
    case 4:  bb_note_unimplemented("TXF(4)"); break;  /* kanji name packing */
    case 5:  case 6: case 8:
             bb_note_unimplemented("TXF(face)"); break;
    default: break;
    }
}

/* ------------------------------------------------------------------ palette */

static Bank g_palbank;
static int  g_palbank_tried;

/* PALET_SET(rec): palette record rec of PALET.PT1 becomes the base palette (PT_PALET_SET + NORMIN).
 * If the English data has no PALET.PT1 the 16 colour default palette is used. */
static void p_PALET_SET(void)
{
    if (!g_palbank_tried) {
        u32 n = 0;
        u8 *d;
        int found;
        g_palbank_tried = 1;
        d = fs_read("PALET.PT1", &n);
        found = (d != NULL);
        if (d) { bank_append(&g_palbank, d, n); free(d); }
        plog("PALET.PT1: %s npal=%d", found ? "loaded" : "not found", g_palbank.npal);
    }
    {
        const PalRec *pr = bank_rec_pal(&g_palbank, R_AX);
        if (pr) {
            u8 rgb[16][3];
            gfx_hsb_palette(pr->hsb, rgb);
            gfx_palette_set(rgb);
        } else {
            gfx_default_palette();
            if (g_palbank.npal == 0) bb_note_unimplemented("PALET_SET:no PALET.PT1");
        }
    }
    prims_show_screen();
}

/* ------------------------------------------------------------------ disk (BBCTOOL2.ASM) */

/* There is no floppy disk to change and no save slot format yet.
 * FFDISK(4): AX 1 = no floppy; (5): drive number; (1,2,3): save / load / check -> error. */
static void p_FFDISK(void)
{
    switch ((u16)R_AX) {
    case 1:  R_AX = 1; break;
    case 2:  R_AX = 101; break;
    case 3:  R_AX = 101; break;
    case 4:  R_AX = 1; break;
    case 5:  R_AX = 0; break;
    default: break;
    }
}

/* ------------------------------------------------------------------ sound */

/* PLAY(n): 1..31 song, 1001..1007 jingle; nothing happens if that track is already playing (pmd.c).
 * MUSIC(a,b): 1 stop, 2 fade out then stop, 8 = TIMER1 set to b but only while music is on (the scripts use it
 * to wait out a jingle). 6 (sound effect b, PM2EFC.EFC) is not done yet. 0,3,4,5,7,11 are driver set-up and
 * selection in the original and need nothing here. */
static void p_PLAY(void) { pmd_play((int)(u16)R_AX); }

static void p_MUSIC(void)
{
    switch ((u16)R_AX) {
    case 1: pmd_stop(); break;
    case 2: pmd_fade(); break;
    case 8: if (pmd_enabled()) prims_set_timer1((int)(u16)R_BX); break;
    default: break;
    }
}

/* ------------------------------------------------------------------ table */

static const PrimEntry TABLE[] = {
    { "RANDAM",    p_RANDAM },
    { "IRAND2",    p_IRAND2 },
    { "CLENDER",   p_CLENDER },
    { "STRCOPY",   p_STRCOPY },
    { "P1X100",    p_P1X100 },
    { "GOLDADD",   p_GOLDADD },
    { "TXF",       p_TXF },
    { "PALET_SET", p_PALET_SET },
    { "FFDISK",    p_FFDISK },
    { "PLAY",      p_PLAY },
    { "MUSIC",     p_MUSIC },
    { NULL, NULL }
};

void game_init(void)
{
    g_nstrbuf = 0;
    g_irnd = var_cells("IRND");
    cal_init();
    rand_start();
    pmd_init();
    symtab_bind(TABLE);
    plog("game_init: calendar variables %s", cal_ready() ? "all found" : "INCOMPLETE");
}
