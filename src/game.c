/* game.c - primitives that carry game rules rather than drawing: CLENDER, RANDAM, STRCOPY, GOLDADD,
 * P1X100, TXF (non-drawing functions), PALET_SET, FFDISK, and the silent sound calls.
 *
 * Behaviour follows KOSO/BBCTOOL.ASM, BBCTOOL2.ASM, BBCTOOL3.ASM and KOSO2/RANDAM.ASM.
 * Parts that need a window drawn, or the parameter engine of KOSO6, report themselves through
 * bb_note_unimplemented() so the end-of-run note can name what is still missing.
 */
#include <string.h>
#include "bb.h"
#include "calendar.h"
#include "game.h"
#include "gfx.h"
#include "items.h"
#include "savedata.h"
#include "itemwin.h"
#include "musya.h"
#include "wingrp.h"
#include "util.h"
#include "helpers.h"
#include "profwin.h"
#include "schedule.h"
#include "iconwin.h"
#include "girlwin.h"
#include "ivent.h"
#include "anime.h"
#include "mainscr.h"
#include "pcalc.h"
#include "pt1.h"
#include "fs.h"
#include "platform.h"
#include "music.h"
#include "txfeed.h"
#include "settings.h"
#include "tour.h"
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

/* for other modules (pcalc.c): RANDAM(max) without touching the script registers */
int game_randam(int max) { return randam(max); }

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
    case 1:  mainscr_calendar(1); break;              /* WIDCLEN_SET: frame + date (mainscr.c) */
    case 2:  mainscr_calendar(0); break;              /* WIDCLEN_SHOW: date only */
    case 3:  cal_update(); break;
    case 4:
        cal_next_month(o);
        R_AX = (s16)o[0]; R_BX = (s16)o[1]; R_CX = (s16)o[2]; R_DX = (s16)o[3];
        break;
    case 5:  R_DX = (s16)cal_age(R_BX, R_CX, R_DX); break;
    case 6:  mainscr_calendar_loc((s16)R_BX, (s16)R_CX); cal_setup(); break;   /* WIDCLEN_SETUP: PT_CLEND_LOC(x, y), week, season */
    case 7:  R_BX = (s16)pcalc_m_born(); break;
    case 8:  cal_setup(); pcalc_srtdat(); break;
    case 9:  pcalc_chkdat(); break;
    case 10: pcalc_chk_body(); break;
    case 11:
        cal_today(o);
        R_AX = (s16)o[0]; R_BX = (s16)o[1]; R_CX = (s16)o[2]; R_DX = (s16)o[3];
        break;
    case 12: pcalc_10days(); break;
    case 13: pcalc_v_uper(); break;
    case 14: pcalc_para_clear(); break;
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

void game_strbuf_reset(void) { g_nstrbuf = 0; }

void game_strbuf_forget(int addr, int words)
{
    int i, w = 0;
    for (i = 0; i < g_nstrbuf; i++)
        if (g_strbuf[i] < addr || g_strbuf[i] >= addr + words) g_strbuf[w++] = g_strbuf[i];
    g_nstrbuf = w;
}

const char *game_strvar(int addr)
{
    const char *nb = savedata_strvar(addr);       /* NAME_FIRST / NAME_FAMILY: own buffers (savedata.c) */
    if (nb) return nb;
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
    if (bb_strcopy_ptr(addr, src)) return;   /* target is a pointer into a string: EEWORK patches "EEWKxx" this way */
    if (wingrp_strcopy(addr, src)) return;   /* IGRP_TBL3[i]: the cell is a string pointer (wingrp.c) */
    if (items_strcopy(addr, src)) return;    /* ITEM_NAME[i], EQUIP_PROG ...: the cell holds a pointer (items.c) */
    if (savedata_strcopy(addr, src)) return; /* NAME_FIRST, NAME_FAMILY: text buffers of savedata.c */
    room = strbuf_room(addr);
    if (n > room - 1) n = room - 1;
    dst = (char *)&g_var[addr];
    memcpy(dst, src, (size_t)n);
    dst[n] = 0;
    if (!strbuf_known(addr) && g_nstrbuf < STRBUF_MAX) g_strbuf[g_nstrbuf++] = addr;
}

/* game_set_strvar: write a text into the text variable at word address addr, as STRCOPY does (used by namein.c). */
void game_set_strvar(int addr, const char *text)
{
    int n = (int)strlen(text), room;
    char *dst;
    if (addr < 0 || addr >= VAR_WORDS - 1) return;
    if (savedata_strcopy(addr, text)) return;
    room = strbuf_room(addr);
    if (n > room - 1) n = room - 1;
    dst = (char *)&g_var[addr];
    memcpy(dst, text, (size_t)n);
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

static int g_txf_flag_back;

/* TXF(function, ...): the function number is AX, its own arguments follow in BX, CX, DX */
static void p_TXF(void)
{
    char buf[16];
    switch ((u16)R_AX) {
    case 1:  g_txf_flag_back = R_BX; break;           /* stop saving the area under text windows */
    case 2:  break;                                   /* wait for mouse button release: no mouse */
    case 3:  rand_start(); break;
    case 7:  txfeed_pac((u16)R_BX); break;            /* character feed timer (WID_TEXT_PAC), see txfeed.c */
    case 9:                                           /* TXF(9, point): point as text, returned in SI */
        snprintf(buf, sizeof(buf), "%u", (unsigned)(u16)R_BX);
        R_SI = (s16)bb_str_temp(buf);
        break;
    case 10: case 11: case 12:                        /* DOS PM2.EXE: all three call WID_TEXT_PAC with AX = 0 (406e, 4075, 407c): the feed is off and
                                                       * the text appears at once. The PC-98 source has `mov ax,2` for TXF(10); the English build does not. */
        txfeed_pac(g_set.scroll ? 2 : 0);              /* Settings "Text scroll: Smooth" = the PC-98 feed (2 ticks per character, TXF(10) of the source) */
        break;
    case 4:  break;   /* KANJITUME (USERTOOL.ASM): squeezes full-width katakana of a Shift-JIS name to half-width when it is longer
                       * than the limit; every other byte is copied unchanged, so for the ASCII text of the English build it
                       * changes nothing. Real no-op here, not a gap */
    case 5:  wingrp_txf_face(5, 0, (s16)R_BX, (s16)R_CX); break;          /* TXF(5,"name",x,y): WID_TEXT_ONLY_FACE */
    case 6:  wingrp_txf_face(6, (s16)R_BX, (s16)R_CX, (s16)R_DX); break;  /* TXF(6,face,x,y): ..._FACEGIRL */
    case 8:  wingrp_txf_face(8, (s16)R_BX, (s16)R_CX, (s16)R_DX); break;  /* TXF(8,star,x,y): ..._FACESYUGO */
    default: break;
    }
}

/* ------------------------------------------------------------------ palette */

static Bank g_palbank;
static int  g_palbank_tried;

/* PALET.PT1 is not a library member: PATTAN.ASM compiles it into PM2.EXE (DATBIN segment, PALET.INC), 16 type 4
 * palette records back to back. The first record starts with the header 04 00 00 00 00 00 00 00 00 00 62 00. */
static int palet_from_exe(Bank *b)
{
    static const u8 SIG[12] = { 0x04, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x62, 0 };
    u32 n = 0, i, off, end;
    int recs = 0, rc = -1;
    u8 *d = fs_read_loose("PM2.EXE", &n);

    if (!d) return -1;
    for (i = 0; i + sizeof(SIG) <= n; i++) {
        if (d[i] != 0x04 || memcmp(d + i, SIG, sizeof(SIG)) != 0) continue;
        off = i;
        while (recs < 16 && off + 12 <= n) {
            u32 csz = (u32)(d[off + 10] | (d[off + 11] << 8));
            if ((d[off] | (d[off + 1] << 8)) != 4 || d[off + 6] || d[off + 7] || d[off + 8] || d[off + 9]) break;
            if (csz < 4 || csz > 128 || off + 12 + csz > n) break;
            off += 12 + csz;
            recs++;
        }
        end = off;
        if (recs == 16 && bank_append(b, d + i, end - i) == 0 && b->npal == 16) rc = 0;
        else { bank_clear(b); recs = 0; continue; }
        break;
    }
    free(d);
    return rc;
}

/* PALET.PT1 is read on first use (member of the libraries, else the copy inside PM2.EXE). */
static void palbank_load(void)
{
    u32 n = 0;
    u8 *d;
    const char *how = "not found";
    if (g_palbank_tried) return;
    g_palbank_tried = 1;
    d = fs_read("PALET.PT1", &n);
    if (d) { bank_append(&g_palbank, d, n); free(d); how = "member"; }
    else if (palet_from_exe(&g_palbank) == 0) how = "PM2.EXE";
    plog("PALET.PT1: %s npal=%d", how, g_palbank.npal);
}

/* PALET_SET(rec): palette record rec of PALET.PT1 becomes the base palette (PT_PALET_SET + NORMIN). */
static void p_PALET_SET(void)
{
    const PalRec *pr;
    palbank_load();
    pr = bank_rec_pal(&g_palbank, R_AX);
    if (pr) {
        u8 rgb[16][3];
        gfx_hsb_palette(pr->hsb, rgb);
        gfx_palette_set(rgb);
    } else {
        gfx_default_palette();
        if (g_palbank.npal == 0) bb_note_unimplemented("PALET_SET:no PALET.PT1");
    }
    prims_show_screen();
}

/* PT_PALET_SET + NORMIN for other modules (musya.c: the day and night palettes of the map window) */
void game_palet_set(int rec)
{
    s16 keep = R_AX;
    R_AX = (s16)rec;
    p_PALET_SET();
    R_AX = keep;
}

/* PALET_SETONLY(rec, table): English build only (not in the PC-98 source; read from the machine code of PM2.EXE,
 * code offsets 0xC0F -> 0x305A / 0x3060). Same as PT_PALET_SET (KOSO4/PICTUER.ASM) with two differences: the palette
 * table number is the second argument (PT_PALET_SET always uses 0), and NORMIN is not called, so the screen colours
 * are not made "normal" and a fade that is in force stays in force. Scripts load the palette while the screen is
 * dark and then fade in (PTX..., PALET_SETONLY(0,0), EFC(3)).
 * Table 0 is the base palette. Table 1 is kept for EFC(14,1,0) (EETN03, 04, 07, 08, 09), which is not ported yet.
 * Deviation: the original only fills the table; the port also shows table 0 at once if the screen is not faded. */
static u8  g_paltab1[16][3];
static int g_paltab1_set;

/* palette table 1 (stored by PALET_SETONLY(rec,1)) for EFC(14,1,0); NULL while none was stored */
const u8 (*game_paltab1(void))[3] { return g_paltab1_set ? g_paltab1 : NULL; }

static void p_PALET_SETONLY(void)
{
    const PalRec *pr;
    u8 rgb[16][3];
    palbank_load();
    pr = bank_rec_pal(&g_palbank, R_AX);
    if (!pr) { bb_note_unimplemented("PALET_SETONLY:no record"); return; }
    gfx_hsb_palette(pr->hsb, rgb);
    if (R_BX == 0) gfx_palette_set(rgb);
    else if (R_BX == 1) { memcpy(g_paltab1, rgb, sizeof g_paltab1); g_paltab1_set = 1; }
    else bb_note_unimplemented("PALET_SETONLY:table");   /* tables 2.. are not used by any script */
}

/* palette record `rec` of the palette bank as 16 RGB entries (name entry: records 14 father, 15 daughter); 0 = ok */
int game_palette_rec(int rec, u8 out[16][3])
{
    const PalRec *pr;
    palbank_load();
    pr = bank_rec_pal(&g_palbank, rec);
    if (!pr) return -1;
    gfx_hsb_palette(pr->hsb, out);
    return 0;
}

/* ------------------------------------------------------------------ disk (BBCTOOL2.ASM) */

/* There is no floppy disk to change. FFDISK(4): AX 1 = no floppy; (5): drive number; (1,2,3): save / load / check of the
 * slots, the DOS file format, savedata.c. */
static void p_FFDISK(void)
{
    switch ((u16)R_AX) {
    case 1: case 2: case 3: savedata_ffdisk(); break;
    case 4:  R_AX = 1; break;
    case 5:  R_AX = 0; break;
    default: break;
    }
}

/* ------------------------------------------------------------------ sound */

/* PLAY(n): 1..31 song, 1001..1007 jingle; nothing happens if that track is already playing. music.c sends it to
 * the audio option picked under Settings (P.M.D. FM, or General MIDI through sceSasCore on the PSP).
 * MUSIC(a,b): 1 stop, 2 fade out then stop, 8 = TIMER1 set to b but only while music is on (the scripts use it
 * to wait out a jingle). 6 = sound effect b (PM2EFC.EFC, pmd.c; FM backend only). 0,3,4,5,7,11 are driver set-up and
 * selection in the original and need nothing here. */
static void p_PLAY(void) { music_play((int)(u16)R_AX); }

static void p_MUSIC(void)
{
    switch ((u16)R_AX) {
    case 1: music_stop(); break;
    case 2: music_fade(); break;
    case 6: music_effect((int)(u16)R_BX); break;
    case 8: if (music_enabled()) prims_set_timer1((int)(u16)R_BX); break;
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
    { "PALET_SETONLY", p_PALET_SETONLY },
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
    pcalc_init();
    rand_start();
    music_init();
    symtab_bind(TABLE);
    mainscr_init();
    items_init();
    wingrp_init();
    util_init();
    tour_init();
    helpers_init();
    schedule_init();
    iconwin_init();
    itemwin_init();
    musya_init();
    profwin_init();
    ivent_init();
    anime_init();
    girlwin_init();
    plog("game_init: calendar variables %s", cal_ready() ? "all found" : "INCOMPLETE");
}
