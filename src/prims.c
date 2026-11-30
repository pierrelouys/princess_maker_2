/* prims.c - native implementations of the Princess BASIC primitives used by OPENING.TXT,
 * plus the ENDING.COM child-program functions (PARC(2,n)) that script reaches.
 *
 * Argument convention (BBCTOOL*.ASM): numeric arguments fill AX,BX,CX,DX,SI,DI,BP,ES in
 * order; a quoted string argument goes to SI and takes no numeric slot.
 */
#include "bb.h"
#include "fs.h"
#include "gfx.h"
#include "ending.h"
#include "pt1.h"
#include "platform.h"
#include "girlwin.h"
#include "prims.h"
#include "vvram.h"
#include "wingrp.h"
#include "game.h"
#include "mainscr.h"
#include "symtab.h"
#include "loadscr.h"
#include "music.h"
#include "txfeed.h"
#include "namein.h"
#include "dsksel.h"
#include "log.h"
#include "settings.h"
#include "pointer.h"
#include "musya.h"

static void win_flush_all(void);     /* text windows: lay out a word that is still being collected */

/* ------------------------------------------------------------------ input and timing */

static int g_skip;          /* START pressed: skip request, read by PARC(4) */
static int g_ok;            /* CROSS/CIRCLE pressed: ends a text pause early */
static u32 g_t1;            /* TIMER1 deadline in 1/60 s ticks */
static unsigned g_start_n;  /* START presses seen by poll() (the text feed looks for a new one) */

/* EFC(24) / EFC(25) = PLTINT_P567_ON / _OFF (KOSO2/PLTEFC.ASM, OPENING only): colours 5, 6, 7 (hue 220, contrast 20) have their
 * brightness stepped by -3, -3, +3 on every V-sync, each reversing when its counter (10, 3, 7 at the start; 10 after a
 * reversal) runs out, and are rewritten at once. The V-sync interrupt is a time-driven step here: p567_tick() runs the missed
 * ticks, from poll() (every loop that waits). The state is kept between ON calls, as the original's data is. */
static int g_p567_on;
static int g_p567_bri[3] = { 100, 79, 79 }, g_p567_step[3] = { -3, -3, 3 }, g_p567_cnt[3] = { 10, 3, 7 };
static u32 g_p567_t;

static void p567_set(void)
{
    int i;
    for (i = 0; i < 3; i++) {
        int b = g_p567_bri[i];
        gfx_palette_entry(5 + i, 220, 20, b < 0 ? 0 : b > 100 ? 100 : b);
    }
    gfx_dirty = 1;
}

static void p567_tick(void)
{
    u32 now = plat_ticks60();
    int n = (int)(now - g_p567_t), i;
    g_p567_t = now;
    if (!g_p567_on) return;
    if (n > 60) n = 60;
    if (n <= 0) return;
    while (n-- > 0) {
        for (i = 0; i < 3; i++) {
            g_p567_bri[i] += g_p567_step[i];
            if (--g_p567_cnt[i] <= 0) { g_p567_step[i] = -g_p567_step[i]; g_p567_cnt[i] = 10; }
        }
    }
    p567_set();
}

static void p567_on(void) { p567_set(); g_p567_t = plat_ticks60(); g_p567_on = 1; }
static void p567_off(void) { g_p567_on = 0; }

static void prims_debug_poll(void);
static int g_adv_pending;   /* a press made during a smooth text scroll: the next @P pause is already answered */
static void poll(void)
{
    u32 e;
    p567_tick();
    plat_frame();
    prims_debug_poll();
    e = plat_pressed();
    if (e & PM2_BTN_START) { g_skip = 1; g_start_n++; }
    if (e & (PM2_BTN_CROSS | PM2_BTN_CIRCLE)) g_ok = 1;
}

static int timer_done(void) { return (int)(plat_ticks60() - g_t1) >= 0; }

/* Text feed timer (TALKER.ASM CHARPUT; the ticks come from txfeed.c). Each character put on a window waits the feed ticks
 * (TMVSET before the glyph, TMVEWT after it). Deviation: a new START press cuts the feed short for the rest of the current
 * text string and for its @T wait; the original has no such key. */
static int g_feed_cut;

/* ticks for one character in window `type`, counted for @T; returns 1 and the deadline in *end when it has to wait */
static int feed_start(int type, u32 *end)
{
    int tk = g_feed_cut ? 0 : txfeed_char_ticks(type, 0);
    txfeed_count_add(1);
    if (tk <= 0) return 0;
    *end = plat_ticks60() + (u32)tk;
    return 1;
}

static void feed_wait(u32 end)
{
    unsigned n0 = g_start_n;
    u32 t0 = plat_ticks60(), t1;
    g_ok = 0;
    while (!g_feed_cut && (int)(plat_ticks60() - end) < 0) {
        poll();
        if (g_start_n != n0 || g_ok) { g_feed_cut = 1; g_ok = 0; }   /* a button / key shows the rest of the text at once */
    }
    /* Deviation: TIMER1 is paused while characters are typed. The scripts start TIMER1(180..320) before a line and WAIT1XX after
     * it as the time the line stays up; English lines have 2 to 3 times the characters of the Japanese ones, so at 2 ticks per
     * character the typing alone used up the timer and the box closed as soon as the last letter appeared. */
    t1 = plat_ticks60();
    if ((int)(g_t1 - t0) > 0) g_t1 += t1 - t0;
}

/* ------------------------------------------------------------------ banks */

#define BANKS 32
static Bank g_bank[BANKS];
static int  g_bk;

static Bank *cur_bank(void) { return &g_bank[g_bk]; }
void prims_select_bank(int n) { g_bk = (n < 0 || n >= BANKS) ? 0 : n; }   /* what P_BANK / C1PATBNK do */

static int load_pt1(Bank *b, const char *name)
{
    char fn[48];
    u32 n = 0;
    u8 *d;
    int rc, i, k = 0;
    for (i = 0; name[i] && k < 40; i++) fn[k++] = (char)((name[i] >= 'a' && name[i] <= 'z') ? name[i] - 32 : name[i]);
    fn[k] = 0;
    strcat(fn, ".PT1");
    d = fs_read(fn, &n);
    if (!d) { plog("load_pt1 '%s': NOT FOUND", fn); return -1; }
    rc = bank_append(b, d, n);
    plog("load_pt1 '%s': size=%u rc=%d npat=%d npal=%d", fn, (unsigned)n, rc, b->npat, b->npal);
    free(d);
    return rc;
}

static void p_PTBK(void)  { g_bk = (R_AX < 0 || R_AX >= BANKS) ? 0 : R_AX; }
static void p_PTLD(void)  { bank_clear(cur_bank()); load_pt1(cur_bank(), bb_str((u16)R_SI)); }
static void p_PTLA(void)  { load_pt1(cur_bank(), bb_str((u16)R_SI)); }
static void p_PTCLR(void) { bank_clear(cur_bank()); }

/* PTGT(x,y,xl,yl) = PP_PTGT (BBCTOOL3.ASM) -> C1PATGTA: copy a screen rectangle (x, xl in byte columns) into the bank as a NEW
 * record. It does not clear the bank (that is PTCLR): FACEOPEN of SSBATL / SSEV022 / SSEV023 does PTCLR, then PTGT twice (left and
 * right face area) and FACECLOSE puts records 0 and 1 back. Clearing here lost record 0, so the left portrait was never erased. */
static void p_PTGT(void)
{
    Pat p;
    loadscr_release();
    if (gfx_get(&p, R_AX * 8, R_BX, R_CX * 8, R_DX) == 0)
        if (bank_add_pat(cur_bank(), &p)) pat_free(&p);
}

/* PTX(x,y,rec): plain put at absolute position, x in byte columns */
static void p_PTX(void)
{
    const Pat *p;
    loadscr_release();
    p = bank_rec_pat(cur_bank(), R_CX);
    if (p) gfx_put(p, R_AX * 8, R_BX, 0);
}

/* PTMF(x,y,rec): masked put, offset from the record's own origin */
/* PTM(x,y,rec): masked part put at x (8-pixel columns), y. rec is the mask record, its picture follows
 * (PT_MASK_PTX); bank_rec_pat gives the picture with its mask attached. */
static void p_PTM(void)
{
    const Pat *p;
    loadscr_release();
    p = bank_rec_pat(cur_bank(), R_CX);
    if (p) gfx_put(p, R_AX * 8, R_BX, 1);
}

/* PTMD(mode): put mode of PTM (0 normal, 1 overlap). Stored; the overlap mode is not drawn differently yet. */
static int g_putmode;
static void p_PTMD(void) { g_putmode = R_AX; }

static void p_PTMF(void)
{
    const Pat *p;
    loadscr_release();
    p = bank_rec_pat(cur_bank(), R_CX);
    if (p) gfx_put(p, (p->xb + R_AX) * 8, p->y + R_BX, 1);
}

/* PTMFX(x,y,rec,xx,yy,sizex,sizey) = PP_PTMFX (BBCTOOL3.ASM): PTMF with a put window (C1PLSVIW / PT_MASK_PTF / C1PLSVWS).
 * Placement as PTMF (offset from the record's origin); the window is the part xx (byte columns), yy, sizex (bytes), sizey of the
 * record. Reading of the source comment; the units of the window were not confirmed against a run. */
static void p_PTMFX(void)
{
    const Pat *p;
    int dx, dy, clip[4];
    loadscr_release();
    p = bank_rec_pat(cur_bank(), R_CX);
    if (!p) return;
    dx = (p->xb + (s16)R_AX) * 8; dy = p->y + (s16)R_BX;
    clip[0] = dx + (s16)R_DX * 8;           clip[1] = dy + (s16)R_SI;
    clip[2] = clip[0] + (s16)R_DI * 8 - 1;  clip[3] = clip[1] + (s16)R_BP - 1;
    gfx_put_clip(p, dx, dy, 1, clip);
}

/* PTPLT(rec,table): palette record -> active palette */
static void p_PTPLT(void)
{
    const PalRec *pr = bank_rec_pal(cur_bank(), R_AX);
    u8 rgb[16][3];
    loadscr_release();
    if (!pr) return;
    gfx_hsb_palette(pr->hsb, rgb);
    gfx_palette_set(rgb);
}

/* ------------------------------------------------------------------ screen effects */

static int g_level = 256, g_white;

static void set_fade(int level, int white)
{
    g_level = level; g_white = white;
    gfx_set_fade(level, white);
}

/* A real palette write (PALET_SET) replaces the all-black palette that EFC(7) leaves, so the picture shows. */
void prims_show_screen(void) { set_fade(256, 0); }

#define EFC_FADE_TICKS 42

static void ramp(int l0, int w0, int l1, int w1, int frames)
{
    int i;
    for (i = 1; i <= frames; i++) {
        set_fade(l0 + (l1 - l0) * i / frames, w0 + (w1 - w0) * i / frames);
        poll();
    }
}

/* the start-up window (loadscr.h) stays until the script draws something */
/* The title screen (PARAINIT, after its full-screen black box) is laid out for the 640x480 original; here the bars sit inside
 * the 400 lines and the title's text and menu move up by MAINSCR_TITLE_DY. Ends with the next GRPCLS. */
static int g_title;
static int in_title_script(void) { const char *n = bb_script_name(); return n && strcmp(n, "PARAINIT") == 0; }
static int title_dy(void) { return (g_title && in_title_script()) ? MAINSCR_TITLE_DY : 0; }

static void p_GRPCLS(void) { if (loadscr_held()) return; g_title = 0; win_flush_all(); gfx_clear(0); }

/* EFC(14,start,end) = PLTOL (KOSO2/PLTEFC.ASM): the screen takes palette table `start` at once and fades to table `end` in
 * 16 steps. Table 0 is the live palette (what PTPLT(rec,0) set before), table 1 the one PALET_SETONLY(rec,1) stored
 * (EETN03/04/07/08/09: ENDPALET rec 0 -> rec 2). Only 1 -> 0 is used by the scripts. */
static void efc_palfade(void)
{
    const u8 (*src)[3] = game_paltab1();
    u8 to[16][3], cur[16][3];
    int i, c, k;
    if (R_BX != 1 || R_CX != 0 || !src) { bb_note_unimplemented("EFC(14):tables"); return; }
    memcpy(to, gfx_palette_get(), sizeof to);
    for (i = 1; i <= 16; i++) {
        for (c = 0; c < 16; c++) for (k = 0; k < 3; k++) cur[c][k] = (u8)(src[c][k] + (to[c][k] - src[c][k]) * i / 16);
        gfx_palette_set(cur);
        poll();
    }
    set_fade(256, 0);
}

static void p_EFC(void)
{
    loadscr_release();
    win_flush_all();
    switch (R_AX) {
    /* PLTEFC.ASM: FEDIN / FEDOUT / WHTIN / WHTOUT run IPLMLP = 20 steps plus a last redraw, each step DSPWAIT = IPLMSW
     * (WAIT_TIMER) = 2 V-syncs: 21 * 2 = 42 ticks (0.7 s). They were 16 here, which made every scene change 0.4 s short
     * and moved the opening's scripted MUSIC(2) (PARAINIT title) about 3 s early against the real game. */
    case 0:  ramp(0, 0, 256, 0, EFC_FADE_TICKS); break;                    /* fade in */
    case 1:  ramp(g_level, g_white, 0, 0, EFC_FADE_TICKS); break;          /* fade out */
    case 2:  ramp(256, 0, 256, 256, 9); ramp(256, 256, 256, 0, 9); break;  /* white flash: WHTFLS, 3 x (3 waits x 2) = 18 ticks */
    case 3:  ramp(256, 256, 256, 0, EFC_FADE_TICKS); break;                /* white in */
    case 4:  ramp(256, 0, 256, 256, EFC_FADE_TICKS); break;                /* white out */
    case 7:  set_fade(0, 0); break;                            /* blackout */
    case 8:  set_fade(256, 256); break;                        /* white */
    case 9:  ramp(128, 0, 256, 0, 22); break;                  /* 50% to normal (BRIIN: 10 steps + 1, 2 ticks each) */
    case 10: ramp(256, 0, 128, 0, 22); break;                  /* 50% down (BRIOUT) */
    case 16: set_fade(256, 0); break;                          /* normal colour */
    case 17: set_fade(128, 0); break;                          /* 50% down, instant */
    case 14: efc_palfade(); break;                             /* palette overlap: table 1 -> table 0 */
    /* 20..23 are timer-interrupt fades in the original (the script goes on while they run); here they run at once */
    case 20: ramp(g_level, g_white, 0, 0, 16); break;          /* fade out */
    case 21: ramp(0, 0, 256, 0, 16); break;                    /* fade in */
    case 22: ramp(256, 256, 256, 0, 16); break;                /* white in */
    case 23: ramp(256, 0, 256, 256, 16); break;                /* white out */
    case 24: p567_on(); break;                                 /* colours 5, 6, 7 pulse (OPENING) */
    case 25: p567_off(); break;
    default: break;     /* 5,6,11-13,15,18,19: palette animation effects; no script of the English data set calls them */
    }
}

/* PIC(function,...) */
static int g_pic_color = 15;      /* PIC(16): colour of the standard text */

static void p_PIC(void)
{
    loadscr_release();
    switch (R_AX) {
    case 1: case 2: case 3: case 4: case 5:   /* room picture n; girl picture damaged / normal (girlwin.c) */
        girlwin_pic(R_AX, R_BX);
        break;
    case 15:    /* standard text: x in 8-pixel columns, y in pixels (size and type of PIC(16) are not used yet) */
        gfx_text(R_BX * 8, R_CX + title_dy(), bb_str((u16)R_SI), g_pic_color, 0);
        break;
    case 16:    /* standard text setup: colour, size, type */
        g_pic_color = R_BX & 15;
        break;
    case 18:    /* BOX x1,y1,x2,y2,color; x in byte columns, bounds inclusive */
        gfx_box(R_BX * 8, R_CX, R_DX * 8 + 7, R_SI, R_DI);
        if (R_BX == 0 && R_CX == 0 && R_DX >= 79 && R_SI >= 393 && in_title_script()) {
            g_title = 1;                    /* the title's clear box: now the bars */
            mainscr_title_bars();
        }
        break;
    case 19:    /* palette set: code,hue,contrast,brightness. A real palette write: it ends a fade-out or
                 * white-out left by EFC, like PALET_SET (OPENING sets the text colours after EFC(1)) */
        gfx_palette_entry(R_BX, R_CX, R_DX, R_SI);
        set_fade(256, 0);
        break;
    case 6: case 7: {   /* PICTUR_06N / 07N = DLINEHBT / DLINEH (KOSO2/VGAHVLIN.ASM): horizontal line from x BX to x CX (dots, either order,
                         * both ends included) at y DX, SI rows thick going down, colour DI. 6 is dotted: BP is the 8 dot pattern (MSB = the
                         * leftmost dot of every aligned byte); only dots with the bit set are drawn, the others stay as they were */
        int xa = (u16)R_BX, xb = (u16)R_CX, y = (s16)R_DX, w = (s16)R_SI, col = R_DI & 15, x, r;
        if (xa > xb) { int t = xa; xa = xb; xb = t; }
        for (r = 0; r < w; r++) {
            if (R_AX == 7) gfx_hline(xa, xb, y + r, col);
            else for (x = xa; x <= xb; x++) if (((u8)R_BP << (x & 7)) & 0x80) gfx_box(x, y + r, x, y + r, col);
        }
        break;
    }
    case 8: case 9: case 10: case 11: case 12: case 13:
        vvram_pic(R_AX);
        break;
    case 17:    /* WID_FLAME_USER: frame type 1 = BASE_FLAME at x (columns), y (pixels), size in columns / pixels; other types draw nothing */
        if (R_BX == 1) wingrp_frame_normal(R_CX, R_DX, R_SI, R_DI);
        break;
    case 20:    /* PICTUR_20N -> C1PL1PUT (KOSO2/PLTSET.ASM): set one colour of a palette table: BX table, CX colour number,
                 * DX hue, SI contrast, DI brightness. Only table 0 (the live palette) exists here; the table is changed without
                 * showing it (no set_fade), the EESTAF loop blacks out footprint colours 1..6 while the screen is faded */
        if (R_BX == 0) gfx_palette_entry(R_CX & 15, R_DX, R_SI, R_DI);
        else bb_note_unimplemented("PIC(20):table");
        break;
    case 14: {  /* PICTUR_14N: BX age, CX face -> PT_FACE_GIRL_FLNM: SI = file name FACE10x (age up to 13) / FACE14x, x = 'A' + face.
                 * Nothing is drawn; the script's next PTLA loads SI (SSBATL / SSEV022 FACEOPEN), so without SI it loaded the
                 * opponent's face a second time. */
        char fn[16];
        int fc = (s16)R_CX;
        if (fc < 0 || fc > 25) fc = 0;
        snprintf(fn, sizeof(fn), "%s%c", (s16)R_BX > 13 ? "FACE14" : "FACE10", 'A' + fc);
        R_SI = bb_str_perm(fn);
        break;
    }
    default:
        break;
    }
}

/* ------------------------------------------------------------------ text edit buffer */

#define EDBUF 8192
static char g_ed[EDBUF];
static int  g_edn;

void host_edit_append(const char *s, int n)
{
    if (n < 0) n = 0;
    if (g_edn + n >= EDBUF) n = EDBUF - 1 - g_edn;
    if (n <= 0) return;
    memcpy(g_ed + g_edn, s, (size_t)n);
    g_edn += n;
    g_ed[g_edn] = 0;
}

/* Name codes of the text printer (BBTEXT.ASM NAME_PUTS): @R puts NAME_FIRST, @F puts NAME_FAMILY. Both are script
 * text variables (PARAINIT does STRCOPY("Olive",NAME_FIRST) / STRCOPY("Oyl",NAME_FAMILY); the name entry child
 * NAMEIN.COM overwrites them). Before a script has set them (or if the symbol is missing) the English defaults are used. */
static const char *name_var(const char *sym, const char *dflt)
{
    const Sym *s = symtab_find(sym);
    const char *t = (s && s->is_data) ? game_strvar(s->addr) : NULL;
    return (t && t[0]) ? t : dflt;
}
const char *host_name_first(void)  { return name_var("NAME_FIRST", "Olive"); }
const char *host_name_family(void) { return name_var("NAME_FAMILY", "Oyl"); }

/* the edit buffer for ending.c (ENDING.COM works on it in place) */
const char *host_edit_get(int *n) { if (n) *n = g_edn; return g_ed; }
void host_edit_set(const char *s, int n)
{
    if (n < 0) n = 0;
    if (n >= EDBUF) n = EDBUF - 1;
    memcpy(g_ed, s, (size_t)n);
    g_edn = n;
    g_ed[n] = 0;
}

static void p_EDTX(void)
{
    char t[16];
    switch (R_AX) {
    case 1:  g_edn = 0; g_ed[0] = 0; break;
    case 3:  { const char *s = bb_str((u16)R_BX); host_edit_append(s, (int)strlen(s)); } break;
    case 4: case 7: case 8:
        snprintf(t, sizeof(t), "%d", R_BX);
        host_edit_append(t, (int)strlen(t));
        break;
    case 5: {
        int i, n = 0;
        for (i = 0; i < g_edn; i++) if (g_ed[i] == '\n') n++;
        if (g_edn && g_ed[g_edn - 1] != '\n') n++;
        R_DX = (s16)n;
    } break;
    default: break;
    }
}

/* Inline escapes while copying: @R NAME_FIRST (the girl), @F NAME_FAMILY, @L line feed. */
static int expand(const char *src, int n, char *dst, int cap)
{
    int i, o = 0;
    for (i = 0; i < n && o < cap - 1; i++) {
        if (src[i] == '@' && i + 1 < n && (src[i + 1] == 'F' || src[i + 1] == 'R')) {
            const char *nm = src[i + 1] == 'R' ? host_name_first() : host_name_family();   /* @R NAME_FIRST, @F NAME_FAMILY */
            while (*nm && o < cap - 1) dst[o++] = *nm++;
            i++;
        } else if (src[i] == '@' && i + 1 < n && src[i + 1] == 'L') {
            dst[o++] = '\n';
            i++;
        } else {
            dst[o++] = src[i];
        }
    }
    dst[o] = 0;
    return o;
}

/* name codes (@R @F) and @L of the buffer turned into text, as the original text printer had already done when it filled it */
void host_edit_expand(void)
{
    static char tmp[EDBUF];
    int n = expand(g_ed, g_edn, tmp, sizeof(tmp));
    memcpy(g_ed, tmp, (size_t)n + 1);
    g_edn = n;
}

/* ------------------------------------------------------------------ opening telop (ENDING.COM) */

#define VV_W (47 * 8)
#define VV_H 1380
static u8  g_vv[VV_H][VV_W];       /* single plane virtual screen */
static int g_tx = 5, g_ty = 300, g_lh = 22;
static int g_roll_wait = 4, g_roll_count = 100, g_roll_step = 2;
static int g_vx = 10, g_vy = 140, g_vsx = 47, g_vsy = 200;

static void telop_print(void)
{
    char line[256];
    int i = 0, row = 0, end = g_edn;
    while (end > 0 && (g_ed[end - 1] == '\n' || g_ed[end - 1] == ' ')) end--;
    while (i < end) {
        int j = i, n, x;
        while (j < end && g_ed[j] != '\n') j++;
        expand(g_ed + i, j - i, line, sizeof(line));
        x = g_tx * 8;                       /* function 6 (ending.c) has already centred the lines in the buffer */
        gfx_text(x, g_ty + row * g_lh, line, 15, 1);
        row++;
        i = j + 1;
    }
}

static void telop_put(int xb, int y, int rec)
{
    const Pat *p = bank_rec_pat(cur_bank(), rec);
    int r, c, w;
    if (!p || !p->pix) return;
    w = p->wb * 8;
    for (r = 0; r < p->h; r++) {
        int vy = y + r;
        if (vy < 0 || vy >= VV_H) continue;
        for (c = 0; c < w; c++) {
            int vx = xb * 8 + c;
            if (vx >= 0 && vx < VV_W) g_vv[vy][vx] = (u8)(p->pix[(size_t)r * (size_t)w + (size_t)c] & 1);
        }
    }
}

/* VRMSCROLL: the virtual plane moves up through the window; it lands in bit 3 of the screen. */
static void telop_draw(int src)
{
    int vx = g_vx * 8, w = g_vsx * 8, i0 = 0, i1 = g_vsy;
    if (w > VV_W) w = VV_W;
    if (vx + w > GFX_W) w = GFX_W - vx;
    if (w <= 0) return;
    /* rows whose source (virtual plane) and destination (screen) both exist */
    if (src + i0 < 0) i0 = -src;
    if (g_vy + i0 < 0) i0 = -g_vy;
    if (src + i1 > VV_H) i1 = VV_H - src;
    if (g_vy + i1 > GFX_H) i1 = GFX_H - g_vy;
    if (i1 <= i0) return;
    gfx_bits_put(&g_vv[src + i0][0], VV_W, w, i1 - i0, vx, g_vy + i0, 8, 8, 0);   /* d = (d & 7) | (s ? 8 : 0) */
}

/* The original waits g_roll_wait ticks, then draws the next step, count times. The schedule here is
 * absolute (step n is due at start + n * wait), so the roll lasts count * wait ticks however long a frame
 * takes; when a frame is late, the steps it missed are skipped instead of delaying everything after them. */
static void telop_scroll(void)
{
    u32 t0 = plat_ticks60();
    int done = 0, wait = g_roll_wait > 0 ? g_roll_wait : 1;
    while (done < g_roll_count && !g_skip) {
        int due = (int)((plat_ticks60() - t0) / (u32)wait);
        if (due > g_roll_count) due = g_roll_count;
        if (due > done) {
            done = due;
            telop_draw((done - 1) * g_roll_step);
        }
        poll();
    }
}

/* ------------------------------------------------------------------ main screen child (DSKTOOL.COM, MAINLP.ASM) */

/* The command window of WIDCMND.ASM: a 160x96 picture at (480,175) with eight icon buttons in two rows and the
 * schedule button below. Pictures are raw records of FXCMND (0 frame), FXCMN2 (1 circle cursor, 3 schedule
 * cursor) and FXCMN3 (5 "girl off", 6 "castle off"). The original is mouse driven; here the D-pad moves the
 * cursor and CIRCLE chooses. Commands: 0 schedule, 1 status, 2 talk, 3 health, 4 profile, 5 town, 6 castle,
 * 7 belongings, 8 pray. */
#define CMD_X   480
#define CMD_Y0  175
static const int CMD_COL[9]   = { 0, 0, 5, 10, 15, 0, 5, 10, 15 };
static const int CMD_ROWY[9]  = { 67, 0, 0, 0, 0, 32, 32, 32, 32 };
static const int CMD_GRID[3][4] = { { 1, 2, 3, 4 }, { 5, 6, 7, 8 }, { 0, 0, 0, 0 } };

static int  g_child_dsk;                /* PARC(1,"DSKTOOL.COM") loaded: PARC(2,n) goes to the main screen child */
static int  g_cmd_off[9];               /* button switched off by PARC(2,102,cmd,1) */
static Bank g_cmdbank;
static int  g_cmd_loaded, g_cmd_row, g_cmd_col;

static void cmd_xy(int c, int *x, int *y) { *x = CMD_X + CMD_COL[c] * 8; *y = CMD_Y0 + CMD_ROWY[c]; }

static void cmd_paint(int sel)
{
    int c, x, y;
    const Pat *p = bank_rec_pat(&g_cmdbank, 0);
    if (p) gfx_put(p, CMD_X, CMD_Y0, 0);
    for (c = 0; c < 9; c++) {
        if (!g_cmd_off[c]) continue;
        p = bank_rec_pat(&g_cmdbank, c == 2 ? 5 : 6);
        cmd_xy(c, &x, &y);
        if (p) gfx_put(p, x, y, 0);
    }
    p = bank_rec_pat(&g_cmdbank, sel == 0 ? 3 : 1);
    cmd_xy(sel, &x, &y);
    if (p) gfx_put(p, x, y, 1);
}

/* Command under the pointer (hit test of the button pictures), -1 = none */
static int cmd_hit(int px, int py)
{
    int c, x, y;
    for (c = 0; c < 9; c++) {
        const Pat *p = bank_rec_pat(&g_cmdbank, c == 0 ? 3 : 1);
        cmd_xy(c, &x, &y);
        if (p && px >= x && px < x + p->wb * 8 && py >= y && py < y + p->h) return c;
    }
    return -1;
}

static int cmd_window(void)
{
    Pat back;
    int done = -2, sel, snapped = -1;
    if (!g_cmd_loaded) {
        load_pt1(&g_cmdbank, "FXCMND");
        load_pt1(&g_cmdbank, "FXCMN2");
        load_pt1(&g_cmdbank, "FXCMN3");
        g_cmd_loaded = 1;
    }
    sel = CMD_GRID[g_cmd_row][g_cmd_col];
    memset(&back, 0, sizeof(back));
    gfx_get(&back, CMD_X, CMD_Y0, 160, 160);
    cmd_paint(sel);
    pointer_show(1);                                     /* MSCSRT: the main screen runs with the mouse cursor */
    (void)pointer_moved(NULL, NULL);
    while (done == -2) {
        u32 e;
        int nr = g_cmd_row, nc = g_cmd_col, ns, hx, hy, hov = 0;
        if (sel != snapped) {                            /* the cursor follows the pad's choice: onto the middle of the button */
            const Pat *bp = bank_rec_pat(&g_cmdbank, sel == 0 ? 3 : 1);
            int bx, by;
            snapped = sel; cmd_xy(sel, &bx, &by);
            if (bp) pointer_set(bx + bp->wb * 4, by + bp->h / 2);
        }
        plat_frame();
        e = plat_pressed();
        if (pointer_moved(&hx, &hy)) {                   /* the button under the pointer takes the highlight */
            int hc = cmd_hit(hx, hy);
            if (hc == 0) { nr = 2; nc = 0; }
            else if (hc >= 1 && hc <= 4) { nr = 0; nc = hc - 1; }
            else if (hc >= 5) { nr = 1; nc = hc - 5; }
            hov = 1;
        }
        if (e & PM2_BTN_UP)    { if (nr > 0) nr--; }
        if (e & PM2_BTN_DOWN)  { if (nr < 2) nr++; }
        if (nr < 2) {
            if (e & PM2_BTN_LEFT)  nc = (nc + 3) % 4;
            if (e & PM2_BTN_RIGHT) nc = (nc + 1) % 4;
        }
        if (nr != g_cmd_row || nc != g_cmd_col) {
            ns = CMD_GRID[nr][nc];                       /* greyed buttons can hold the cursor too */
            g_cmd_row = nr; g_cmd_col = nc; sel = ns;
            cmd_paint(sel);
            if (hov) snapped = sel;                      /* the mouse chose it: the cursor stays where it is */
        }
        if ((e & PM2_BTN_CIRCLE) && !g_cmd_off[sel]) done = sel;   /* a greyed button cannot be chosen */
    }
    pointer_show(0);                                     /* MSCSTP */
    gfx_put(&back, CMD_X, CMD_Y0, 0);
    pat_free(&back);
    return done;
}

/* A text argument of PARC(2,...): a STRCOPY text buffer, else a string handle (same rule as TXA). slot = argument slot of the call */
static const char *dsk_str(int slot, int val)
{
    const char *s = game_strvar(bb_arg_addr(slot));
    return s ? s : bb_str((u16)val);
}

/* MAINLP(AX=function, BX=sub ...): reached by PARC(2, function, ...). The answer goes back in BX. */
static void dsk_run(void)
{
    int fn = R_BX, cmd = R_CX, flag = R_DX;
    char what[24];
    R_BX = 0;
    switch (fn) {
    case 1:   break;                                          /* initial processing */
    case 101: R_BX = (s16)cmd_window(); break;                /* command window: command number */
    case 102: if (cmd >= 0 && cmd < 9) g_cmd_off[cmd] = flag; break;   /* button off / on */
    case 201: R_BX = 1; break;                                /* user disk present */
    case 202: case 203: break;                                /* set / make user disk: nothing to do */
    case 2: dsksel_open(); break;                             /* data select window: open, close, item set / show, header, */
    case 3: dsksel_close(); break;                            /* select, text, side menu lines (dsksel.c). The      */
    case 4: dsksel_set((s16)R_CX, (u16)R_DX, (u16)R_SI, (u16)R_DI, (u16)R_BP, dsk_str(7, R_ES)); break;   /* argument slots: BX = */
    case 5: dsksel_show((s16)R_CX); break;                    /* PARC's 2nd argument is the function, the rest are MAINLP's    */
    case 6: dsksel_header(dsk_str(2, R_CX), dsk_str(3, R_DX), dsk_str(4, R_SI)); break;   /* BX CX DX SI DI BP */
    case 7: R_BX = (s16)dsksel_select(); break;               /* answer in BX: slot 1..10, side item 11.., -1 cancel */
    case 8: dsksel_print((s16)R_CX, dsk_str(3, R_DX)); break;
    case 9: dsksel_side_lines((s16)R_CX); break;
    default:
        snprintf(what, sizeof(what), "DSKTOOL(%d)", fn);      /* anything else: not in MAINLP.ASM */
        bb_note_unimplemented(what);
        break;
    }
}

/* TMVSET / TMVEWT for ending.c: wait the ticks, or not at all once START was pressed; 1 = skip requested */
int prims_wait_ticks(int ticks)
{
    u32 end = plat_ticks60() + (u32)(ticks > 0 ? ticks : 0);
    while (!g_skip && (int)(plat_ticks60() - end) < 0) poll();
    return g_skip;
}

/* PARC(2,function,sub,p1,p2,p3,p4,p5) = ENDING.COM MAINLP(AX=function,BX=sub,CX=p1,DX=p2,SI=p3,...) */
static void child_run(void)
{
    int fn = R_BX, sub = R_CX, p1 = R_DX, p2 = R_SI, p3 = R_DI;
    if (g_child_dsk) { dsk_run(); return; }
    ending_note(fn, sub, p1, p2, p3);                             /* keeps the text position and line height ending.c needs */
    if (ending_run(fn, sub)) { R_BX = 0; return; }        /* 3, 4, 6, 8, 18, 19: the edit buffer functions (ending.c) */
    switch (fn) {
    case 5:  g_tx = sub; g_ty = p1; break;                /* text position */
    case 9:  g_roll_wait = sub; g_roll_count = p1; g_roll_step = p2; break;
    case 10: g_vx = sub; g_vy = p1; g_vsx = p2; g_vsy = p3; break;
    case 11: g_lh = sub; break;                           /* line height */
    case 14: telop_print(); break;                        /* opening text, outlined, colour 15 */
    case 15: memset(g_vv, 0, sizeof(g_vv)); break;        /* telop area clear */
    case 16: telop_put(sub, p1, p2); break;               /* pattern put into the virtual plane */
    case 17: telop_scroll(); break;
    default: break;
    }
    R_BX = 0;
}

static void p_PARC(void)
{
    win_flush_all();
    switch (R_AX) {
    case 1:                                               /* child load/run: the child is native */
        g_child_dsk = strncmp(bb_str((u16)R_SI), "DSKTOOL", 7) == 0;
        if (strncmp(bb_str((u16)R_SI), "NAMEIN", 6) == 0) namein_run();   /* new-game input (namein.c) */
        R_AX = 0; R_BX = 0;
        break;
    case 2:  child_run(); break;
    case 3:  R_ES = 0; R_DI = 0; break;                   /* buffer address: unused natively */
    case 4:                                               /* timer 1 wait and key check */
        g_skip = 0;                                       /* a START from before this wait is not a key press of it */
        while (!timer_done() && !g_skip) poll();
        R_AX = g_skip ? 1 : 0;
        g_skip = 0;
        break;
    case 5: case 11: R_AX = 1; R_BX = 1; break;          /* sound board check (M_SOUNDBORD_CHECK): FM and MIDI both offered; 11 is only in START */
    case 6: R_AX = 0; break;                              /* EMS check: no expanded memory */
    case 7: case 8: break;                                /* MIDI flag (void) / load everything into EMS: nothing to do */
    case 9:                                               /* ten key check: AX key code, BX 1 HELP 2 HOME 3 PLUS 4 ESC, -1 = none */
        poll();
        R_AX = g_skip ? 0 : -1; R_BX = g_skip ? 3 : -1;   /* START = PLUS */
        g_skip = 0;                                       /* one press is reported once */
        break;
    case 10: break;                                       /* wait for the mouse buttons to be released: no mouse */
    default: R_AX = 0; R_BX = 0; break;
    }
}

static void p_TIMER1(void) { g_t1 = plat_ticks60() + (u32)(u16)R_AX; }

void prims_set_timer1(int ticks) { g_t1 = plat_ticks60() + (u32)(ticks > 0 ? ticks : 0); }
static void p_STRSCLEAR(void) { bb_str_clear(); }
/* Scripts the port can run so far. A LOAD of anything else ends the run and names the script,
 * so the end-of-run note shows exactly where the next slice has to continue. */
static const char *const WIRED[] = { "PARAINIT", "OPENING", "MAINEVNT", "MAINBORN", "MAINLOOP", "SCNGIRL", "SCNKENKO", "EVNT005", "EVNT007",
                                      "EVNT011", "EVNT013", "EVNT016", "EVNT017", "EVNT020", "EVNT052",
                                      "EVNT003", "EVNT004", "EVNT045", "EVNT046", "SCNDEATH",
                                      "RUNNING", "SSKYUSO",
                                      "EVNT021", "EVNT022", "EVNT026", "EVE4243S", "EVNT042S", "EVNT043S",
                                      "EVNT010", "EVNT036", "EVNT025",
                                      "SCNCASTL", "SCNVACAN", "EVNT044",
                                      "EVNT015", "EVNT042", "EVNT006", "EVNT008", "KAIMONO", "EVNT041", "KRYORIYA",
                                      "SCNSYUGO", "EECALC", "SSRUNS", "SSCOOK", "SSDANC", "SSALEND", "SSEV022", "SSARTS",
                                      "SSBT02", "SSBT03", "SSBT04", "SSBT05", "SSBT06", "SSBT07", "SSBT08", "SSBT09", "SSBT10", "SSBT11", "SSBT12", "SSBT13", "SSBT14", "SSBT15", "SSBT16", "SSBT17", "SSBT18", "SSTOUR", "SSBFIN",
                                      /* ending: EECALC -> EEGIRL/B/C or EEWK74 -> EEWORK -> EEWKxx / EETNxx / EEALLE -> EESTAF */
                                      "EEALLE", "EEGIRB", "EEGIRC", "EEGIRL", "EESTAF", "EETN03", "EETN04",
                                      "EETN07", "EETN08", "EETN09", "EETNMT", "EEWE01", "EEWE02", "EEWE03",
                                      "EEWE04", "EEWE05", "EEWEDD", "EEWK01", "EEWK02", "EEWK03", "EEWK04",
                                      "EEWK05", "EEWK06", "EEWK07", "EEWK08", "EEWK09", "EEWK10", "EEWK11",
                                      "EEWK12", "EEWK13", "EEWK14", "EEWK15", "EEWK16", "EEWK17", "EEWK18",
                                      "EEWK19", "EEWK20", "EEWK21", "EEWK22", "EEWK23", "EEWK24", "EEWK25",
                                      "EEWK26", "EEWK27", "EEWK28", "EEWK29", "EEWK30", "EEWK31", "EEWK32",
                                      "EEWK33", "EEWK34", "EEWK35", "EEWK36", "EEWK37", "EEWK38", "EEWK39",
                                      "EEWK40", "EEWK41", "EEWK42", "EEWK43", "EEWK44", "EEWK45", "EEWK46",
                                      "EEWK47", "EEWK48", "EEWK49", "EEWK50", "EEWK51", "EEWK52", "EEWK53",
                                      "EEWK54", "EEWK55", "EEWK56", "EEWK57", "EEWK58", "EEWK59", "EEWK60",
                                      "EEWK61", "EEWK62", "EEWK63", "EEWK64", "EEWK65", "EEWK66", "EEWK67",
                                      "EEWK68", "EEWK69", "EEWK70", "EEWK71", "EEWK72", "EEWK73", "EEWK74",
                                      "EEWORK",
                                      /* after the ending the game goes on through TEST (-> MAINLOOP); TEST02 is the debug menu */
                                      "TEST", "TEST02",
                                      /* reached from TEST / TEST02, no unbound primitive in them */
                                      "TEST04", "TEST05", "EVNT023", "EVNT039", "SSEV023", "SSBATL",
                                      /* the pilgrimage (RPG): RUNNING -> RPGRUN -> RPGLOP + RPG000..003, the maps, the camp menu, the events */
                                      "RPGRUN", "RPGLOP", "RPG000", "RPG001", "RPG002", "RPG003", "RPGCMP", "RPGMNS", "RPGMEN", "RPGDWN", "EVNTBSIN",
                                      "EVNTBSN2", "EVNTBSN3", "RPZ01N", "RPZ02N", "RPZ03N", "RPZ04N", "RPZ05N", "RPZ06N", "RPZ07N", "RPZ08N",
                                      "RPZ09N", "RPZ10N", "RPZ11N", "RPZ12N", "RPZ13N", "RPZ14N", "RPZ15N", "RPZ16N", "RPZ17N", "RPZ18N", "RPZ19N",
                                      "RPZ20N", "RPZ21N", "RPZ22N", "RPZ23N", "RPZ24N", "RPZ25N", "RPY01N", "RPY02N", "RPY03N", "RPY04N", "RPY05N",
                                      "RPY06N", "RPY07N", "RPY08N", "RPY09N", "EVNT028", "EVNT029", "EVNT030", "EVNT031", "EVNT032", "EVNT033",
                                      "EVNT034", "EVNT035", "EVNT047", "EVNT048", "EVNT049",
                                      /* the work and training results RUNNING loads through a variable (TXCLR is bound) */
                                      "JOB000", "JOB001", "JOB002", "JOB003", "JOB004", "JOB005", "JOB006", "JOB007", "JOB008", "JOB009", "JOB010", "JOB011", "JOB012", "JOB013", "JOB014",
                                      "TRG000", "TRG001", "TRG002", "TRG003", "TRG004", "TRG005", "TRG006", "TRG007", "TRG008", "TRG009",
                                      "SCNKYUSO", "EVNT051",
                                      NULL };

static int is_wired(const char *name, size_t len)
{
    int i;
    for (i = 0; WIRED[i]; i++)
        if (strlen(WIRED[i]) == len && strncmp(name, WIRED[i], len) == 0) return 1;
    return 0;
}

/* LOAD("A,B,..."): bb_load() joins the scripts of a comma list into one text (first name = the script's name), so the
 * list may run only when every name in it is wired. */
static int load_ok(const char *list)
{
    const char *p = list;
    if (!*p) return 0;
    for (;;) {
        const char *e = strchr(p, ',');
        size_t len = e ? (size_t)(e - p) : strlen(p);
        if (!is_wired(p, len)) return 0;
        if (!e) return 1;
        p = e + 1;
    }
}

/* the first name of the list that is not wired, for the "Next script to port" message (the whole text if none) */
static const char *load_first_unwired(const char *list)
{
    static char buf[64];
    const char *p = list;
    for (;;) {
        const char *e = strchr(p, ',');
        size_t len = e ? (size_t)(e - p) : strlen(p);
        if (!is_wired(p, len)) {
            if (len >= sizeof(buf)) len = sizeof(buf) - 1;
            memcpy(buf, p, len); buf[len] = 0;
            return buf;
        }
        if (!e) return list;
        p = e + 1;
    }
}

static void p_LOAD(void)
{
    const char *n = bb_str((u16)R_SI);
    win_flush_all();
    if (load_ok(n)) { bb_request_load(n); return; }
    bb_stop(load_first_unwired(n));
}

static void p_WAIT1(void)       /* wait for TIMER1 to run out */
{
    win_flush_all();
    /* WAIT1 (BBCTOOL3.ASM) loops on the timer alone: no key ends it. A stale START flag used to cut every wait short. */
    while (!timer_done()) poll();
}

static void p_END(void) { bb_stop("END"); }

/* ------------------------------------------------------------------ text windows
 *
 * Geometry comes from the PC-98 sources (KOSO4/WIDTEXT.ASM): the window style table (frame
 * position and size, face frame size), the text style table (columns, lines, line step,
 * text area) and WID_TEXT_LOCATE (where TXLC puts the face frame).
 *
 * x values are byte columns (8 px), y values and heights are pixels.
 * The face portrait sits OUTSIDE the text frame, in its own frame next to or above it,
 * so text never runs under a portrait.
 */

typedef struct {
    short xp, yp, xl, yl;       /* default frame corner and size (bytes x px) */
    short fpos;                 /* default face position (table F_BAK flag) */
    short xf, yf, xfl, yfl;     /* default face corner, face frame size (bytes x px) */
    short tox, toy;             /* default text origin from the frame corner */
    short tw, th;               /* text area size (bytes x px) */
    short cols, rows, step;     /* max column (8 px each), max line, line step (px) */
} WinDef;

#define NWIN 20

/* index = text window type; type 0 and 4 (VGA debug window) are unused */
static const WinDef WDEF[NWIN] = {
    { 0 },
    {  4, 275, 39, 100, 0, 39, 275, 14, 120, 1,  8, 37,  84, 36, 4, 22 },   /* 1  explanation */
    { 18, 160, 31, 120, 1,  4, 168, 14, 120, 1,  8, 29, 104, 28, 5, 22 },   /* 2  other party */
    { 31, 262, 31, 120, 1, 64, 270, 14, 120, 1,  8, 29, 104, 28, 5, 22 },   /* 3  daughter */
    { 0 },                                                                  /* 4  debug */
    { 44, 100, 31,  60, 0,  1,   1,  1,   1, 1,  8, 29,  44, 28, 2, 22 },  /* 5  small */
    { 46, 192, 31, 144, 0,  1,   1,  1,   1, 1,  8, 29, 128, 28, 6, 22 },  /* 6  train / work */
    {  4, 275, 28, 100, 0, 39, 275, 14, 120, 1,  8, 26,  84, 24, 4, 22 },  /* 7  battle main */
    { 44, 290, 34, 100, 0,  1,   1, 14, 120, 1,  8, 32,  84, 32, 4, 22 },  /* 8  battle daughter */
    { 31, 282, 17, 120, 1, 50, 290, 14, 120, 1,  8, 15, 104, 14, 4, 22 },  /* 9  small daughter */
    {  4, 275, 39, 100, 0, 39, 275, 14, 120, 1,  8, 37,  84, 36, 4, 22 },  /* 10 explanation 2 */
    { 31, 282, 31, 120, 1, 64, 270, 14, 156, 1,  8, 29, 104, 28, 5, 22 },  /* 11 guardian star */
    /* 12 tournament. PM2.EXE TEXT_STYLE_12 (file offset 0x1adbe, table checked through the style pointer table at 0x1ac4c) says locate
     * 28, 318; the PC-98 source 28, 286. Neither reproduces the DOS screen: measured on the DOS screenshot against the same SSTEXT frame
     * (put by SSBATL FRAME_OPEN at 25 x 290, which matches the port pixel for pixel), the first glyph column is 232 (column 29) and the
     * first line is 8 px above 318 (origin 310, so the 4 lines sit centred in the cream: 310..392 of the 302..400 interior). Used here:
     * column 28 + 1, y 308 + 2. NOT resolved: which code of the DOS build moves it (WID_TEXT_OPEN / TK1CHR / CHARPUT / VTXPOR read, none adds
     * it); measured value, not a table value. Fill box 23 columns so it stays inside the saved area (28 .. 52). */
    { 28, 308, 24,  98, 0,  0,   0,  0,   0, 0,  1, 23,  82, 22, 4, 22 },  /* 12 tournament */
    { 18,  30, 31, 120, 1,  4,  38, 14, 120, 1,  8, 29, 104, 28, 5, 22 },  /* 13 ending 1 */
    { 18, 160, 31, 120, 1,  4, 168, 14, 120, 1,  8, 29, 104, 28, 5, 22 },  /* 14 ending 2 */
    { 31, 262, 31, 120, 1, 64, 270, 14, 120, 1,  8, 29, 104, 28, 5, 22 },  /* 15 ending 3 */
    { 28, 240, 34, 128, 1, 14, 252, 16, 140, 3, 12, 28, 106, 26, 5, 22 },  /* 16 tournament f1 */
    { 28, 240, 34, 128, 2, 63, 252, 16, 140, 3, 12, 28, 106, 26, 5, 22 },  /* 17 tournament f2 */
    { 28, 240, 34, 128, 0,  1,   1, 10,  10, 3, 12, 28, 106, 26, 5, 22 },  /* 18 tournament na */
    { 28, 240, 45, 148, 0,  1,   1, 10,  10, 2,  8, 43, 132, 42, 6, 22 },  /* 19 ending guardian */
};

#define WIN_BG     0        /* frame interior colour */
#define WIN_EDGE  15        /* frame edge colour */
#define WIN_TEXT  15        /* text colour */
#define WORD_MAX  96

typedef struct {
    int open;
    int xb, y;              /* frame corner */
    int fpos;               /* 0 none, 1 left, 2 right, 3 top left, 4 top right */
    int fx, fy;             /* face image corner */
    int fbx, fby;           /* face frame corner */
    int tox, toy;           /* text origin from the frame corner */
    int cx, cy;             /* text cursor: column and row */
    int soft;               /* cursor is at the start of an automatically wrapped line */
    char word[WORD_MAX];    /* word being collected (words may span TXT/TXA calls) */
    int  wn;
    Pat  back, fback;       /* saved background: frame, face frame */
    Bank fbank;
} Win;

static Win g_win[NWIN];
static int g_cur = 1;

static int win_valid(int t) { return t >= 1 && t < NWIN && WDEF[t].xl > 0; }

static Win *wcur(void) { return win_valid(g_cur) ? &g_win[g_cur] : &g_win[1]; }
static const WinDef *wdef(const Win *w) { return &WDEF[(int)(w - g_win)]; }

static int is_big(int t) { return t >= 16 && t <= 18; }

/* WID_TEXT_LOCATE: frame corner x,y and face position -> face corner, face frame corner, text origin */
static void win_locate(int t, int x, int y, int fpos)
{
    const WinDef *d = &WDEF[t];
    Win *w = &g_win[t];
    int big = is_big(t);
    int xx = big ? 2 : 1, yy = big ? 18 : 8;
    int fx, dy = y;

    switch (fpos) {
    case 3: fx = x + 1; dy = y - d->yfl - 2; break;
    case 4: fx = x + d->xl + 2 - d->xfl - 1; dy = y - d->yfl - 2; break;
    case 1: fx = x + (big ? 2 : 0) - d->xfl; break;
    default:
        fx = x + d->xl + 2;
        if (t == 9) fx--;
        if (big) fx--;
        break;
    }
    if (big) dy -= 6;

    w->xb = x; w->y = y; w->fpos = fpos;
    w->fx = fx; w->fy = dy + yy;
    w->fbx = fx - xx; w->fby = dy;
    w->tox = big ? 3 : 1;
    w->toy = big ? 12 : 8;
}

static void win_init(void)
{
    int t;
    memset(g_win, 0, sizeof(g_win));
    for (t = 1; t < NWIN; t++) {
        const WinDef *d = &WDEF[t];
        Win *w = &g_win[t];
        int big = is_big(t);
        if (d->xl <= 0) continue;
        w->xb = d->xp; w->y = d->yp; w->fpos = d->fpos;
        w->fx = d->xf; w->fy = d->yf;
        w->fbx = d->xf - (big ? 2 : 1);
        w->fby = d->yf - (big ? 18 : 8);
        w->tox = d->tox; w->toy = d->toy;
    }
    g_cur = 1;
}

static int win_can_face(const Win *w) { return wdef(w)->xfl >= 12; }

static int win_tx(const Win *w) { return (w->xb + w->tox) * 8; }
static int win_ty(const Win *w) { return w->y + w->toy; }

/* BOXMCH (JI_TEXT): checker fill W_COL6 = 4 / W_COL7 = 0; x in 8-pixel columns, wc columns wide, h pixels high */
static void win_checker(int xc, int y, int wc, int h)
{
    gfx_checker(xc * 8, y, (xc + wc) * 8 - 1, y + h - 1, 0, 4);
}

/* TEXT_STYLE_nn of WIDTEXT.ASM: "character color" and "back color" (0 = brown checker, 1 = black, 2 = cream). Types 12, 16, 17 and 18
 * (the tournament windows) are the ones with colour 0 on cream; TEXT_CLEAR / TEXT_SCROLL then call WID_FLAME_TEXT_COL_BOX with
 * CX = 1 (JI_TEXT_COLOR = BOXPAL: a plain box of palette colour 1) instead of WID_FLAME_TEXT_BOX (the checker). */
static int win_back_cream(int t) { return t == 12 || (t >= 16 && t <= 18); }

static void win_text_box(const Win *w, int y, int h)
{
    const WinDef *d = wdef(w);
    int xc = w->xb + w->tox;
    if (win_back_cream((int)(w - g_win))) gfx_box(xc * 8, y, (xc + d->tw) * 8 - 1, y + h - 1, 1);
    else win_checker(xc, y, d->tw, h);
}

/* PT_MINI_FRAME: FRMnn (mask 0) or SSFACE / SSTEXT2 (mask 1, MASK_PTX) put at column xc, pixel y */
static Bank g_frmbank;
static void win_mini_frame(const char *name, int mask, int xc, int y)
{
    const Pat *p;
    bank_clear(&g_frmbank);
    if (load_pt1(&g_frmbank, name) != 0) return;
    p = bank_rec_pat(&g_frmbank, 0);
    if (p && p->pix) gfx_put(p, xc * 8, y, mask);
}

/* WID_TEXT_OPEN: type 12 has no frame; types 16..18 WID_FLAME_SYU_TEXT (PT_MINI_FRAME 6 = SSTEXT2);
 * the others WID_FLAME_S_TEXT = BASE_FLAME (checker fill + WID_GAWA bevel, wingrp.c) */
static void win_paint_frame(const Win *w)
{
    const WinDef *d = wdef(w);
    int t = (int)(w - g_win);
    if (t == 12) return;
    if (is_big(t)) win_mini_frame("SSTEXT2", 1, w->xb, w->y);
    else wingrp_frame_normal(w->xb, w->y, d->xl, d->yl);
}

/* WID_FLAME_FACE / FACEL / FACES = PT_MINI_FRAME 1 (FRM01) / 2 (FRM02, type 11) / 5 (SSFACE, types 16..18); the portrait follows */
static void win_paint_face(const Win *w)
{
    int t = (int)(w - g_win);
    if (!win_can_face(w) || !w->fpos) return;
    if (is_big(t)) win_mini_frame("SSFACE", 1, w->fbx, w->fby);
    else win_mini_frame(t == 11 ? "FRM02" : "FRM01", 0, w->fbx, w->fby);
    if (w->fbank.npat > 0) gfx_put(&w->fbank.pat[0], w->fx * 8, w->fy, 0);
}

static void win_clear_text(Win *w)
{
    const WinDef *d = wdef(w);
    int x = win_tx(w), y = win_ty(w);
    win_text_box(w, y, d->th);                              /* TEXT_CLEAR: WID_FLAME_TEXT_BOX / _COL_BOX */
    w->cx = 0; w->cy = 0; w->soft = 0; w->wn = 0;
    g_feed_cut = 0;
    txfeed_count_reset();                   /* TKTCLR */
}

/* move the text area up by one line step and clear the bottom line.
 * Settings "Text scroll": Instant = the DOS build (TALKER TEXT_SCROLL type 1, "quick": one move). Smooth = the same move in 2 pixel
 * steps, one frame each; a press of CIRCLE / CROSS / a click, or START, ends it at once (the rest is done in one move) and a
 * CIRCLE / CROSS / click also answers the next @P pause, so the player is never held up by the animation. */
static void win_scroll_move(Win *w, int px)
{
    const WinDef *d = wdef(w);
    int x = win_tx(w), y = win_ty(w), wpx = d->tw * 8;
    if (d->th > px) gfx_copy(GFX_CUR, x, y + px, GFX_CUR, x, y, wpx, d->th - px);
    win_text_box(w, y + d->th - px, px);                      /* TEXT_SCROLL: WID_FLAME_TEXT_BOX / _COL_BOX */
}

static void win_scroll(Win *w)
{
    const WinDef *d = wdef(w);
    int x = win_tx(w), wpx = d->tw * 8, left = d->step;
    if (x < 0 || x + wpx > GFX_W) return;
    static int n_log;
    u32 t0 = plat_ticks60();
    int steps = 0, cut = 0;
    if (g_set.scroll) {
        unsigned n0 = g_start_n;
        g_ok = 0;
        while (left > 0) {
            int px = left < 2 ? left : 2;
            win_scroll_move(w, px);
            left -= px;
            steps++;
            if (left <= 0) break;
            poll();
            if (g_ok) { g_adv_pending = 1; g_ok = 0; cut = 1; break; }
            if (g_start_n != n0) { cut = 2; break; }
        }
    }
    if (left > 0) win_scroll_move(w, left);
    if (n_log < 40) { n_log++; plog("text scroll: smooth=%d step=%d moves=%d cut=%d (1 = CIRCLE/CROSS, 2 = START) ticks=%u", g_set.scroll, d->step, steps, cut, (unsigned)(plat_ticks60() - t0)); }
}

static void win_newline(Win *w, int soft)
{
    const WinDef *d = wdef(w);
    w->cx = 0;
    w->soft = soft;
    /* TKTLF (TALKER.ASM): on the last row the line counter goes one PAST it (NOW_LIN = MAX_LIN) and nothing scrolls yet; only a
     * line feed made when it is already past the end scrolls. The pending scroll is done by the next character put
     * (win_lazy_scroll), so the last line stays fully visible until more text comes. */
    if (w->cy >= d->rows) { win_scroll(w); w->cy = d->rows - 1; }
    else w->cy++;
}

/* TK1CHR / TK2WDCHR: a character put with NOW_LIN >= MAX_LIN scrolls first, then goes to the last row, column 0 */
static void win_lazy_scroll(Win *w)
{
    const WinDef *d = wdef(w);
    if (w->cy >= d->rows) { win_scroll(w); w->cy = d->rows - 1; w->cx = 0; }
}

static void win_draw_chars(Win *w, const char *s, int n)
{
    const WinDef *d = wdef(w);
    int i;
    for (i = 0; i < n; i++) {
        char t[2];
        u32 end = 0;
        int fw;
        win_lazy_scroll(w);
        fw = feed_start((int)(w - g_win), &end);
        t[0] = s[i]; t[1] = 0;
        gfx_text(win_tx(w) + w->cx * 8, win_ty(w) + w->cy * d->step, t, win_back_cream((int)(w - g_win)) ? 0 : WIN_TEXT, 0);   /* CHR_COLOR of TEXT_STYLE_nn */
        w->cx++;
        if (fw) feed_wait(end);
    }
    if (n > 0) w->soft = 0;
}

/* put one complete word on the window: it moves to the next line if it does not fit the rest of
 * this one; only a word longer than a whole line is cut, at the line end */
static void win_emit_word(Win *w, const char *s, int n)
{
    const WinDef *d = wdef(w);
    if (w->cx > 0 && w->cx + n > d->cols) win_newline(w, 1);
    while (n > 0) {
        int room = d->cols - w->cx, take;
        if (room <= 0) { win_newline(w, 1); room = d->cols; }
        take = n < room ? n : room;
        win_draw_chars(w, s, take);
        s += take;
        n -= take;
    }
}

static void win_flush(Win *w)
{
    if (!w->open || w->wn <= 0) { w->wn = 0; return; }
    win_emit_word(w, w->word, w->wn);
    w->wn = 0;
}

static void win_flush_all(void)
{
    int t;
    for (t = 1; t < NWIN; t++) win_flush(&g_win[t]);
}

static void win_space(Win *w)
{
    const WinDef *d = wdef(w);
    if (w->cx >= d->cols) return;           /* trailing space at the line end: dropped */
    if (w->cx == 0 && w->soft) return;      /* no indent after an automatic wrap */
    win_lazy_scroll(w);
    w->cx++;
}

static int is_alnum(int c)
{
    return (c >= '0' && c <= '9') || (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z');
}

/* next = the character after ch in the same chunk, or 0 */
static void win_feed(Win *w, unsigned char ch, unsigned char next)
{
    if (ch == '\n') { win_flush(w); win_newline(w, 0); return; }
    if (ch == ' ')  {
        u32 end = 0;
        win_flush(w);
        win_space(w);
        if (feed_start((int)(w - g_win), &end)) feed_wait(end);     /* the original puts the blank too */
        return;
    }
    if (ch < 0x20) return;
    if (w->wn >= WORD_MAX - 1) win_flush(w);
    w->word[w->wn++] = (char)ch;
    /* a hyphen between two alphanumerics is a legal break point */
    if (ch == '-' && w->wn > 1 && is_alnum((unsigned char)w->word[w->wn - 2]) && is_alnum(next))
        win_flush(w);
}

static void win_puts(const char *s, int n)
{
    Win *w = wcur();
    char buf[1024];
    int i, m;
    if (!w->open) return;
    m = expand(s, n, buf, sizeof(buf));
    for (i = 0; i < m; i++) {            /* g_feed_cut stays until the next @P pause, window open or text clear */
        unsigned char ch = (unsigned char)buf[i];
        unsigned char nx = (i + 1 < m) ? (unsigned char)buf[i + 1] : 0;
        if (ch >= 0x80) {                   /* double-byte text: no CJK font in this build */
            win_flush(w);
            i++;
            continue;
        }
        win_feed(w, ch, nx);
    }
}

/* TXLF: line feed in the current text window */
static void p_TXLF(void)
{
    Win *w = wcur();
    if (!w->open) return;
    win_flush(w);
    win_newline(w, 0);
}

/* TXGOLD(value) / TXPOINT(value): number as text in the current window. The original pads the digits to a
 * fixed width and converts to full-width characters (UNITSTR.ASM); here: plain digits, "G" after gold. */
static void p_TXGOLD(void)
{
    char buf[16];
    snprintf(buf, sizeof(buf), "%uG", (unsigned)(u16)R_AX);
    win_puts(buf, (int)strlen(buf));
}

static void p_TXPOINT(void)
{
    char buf[16];
    snprintf(buf, sizeof(buf), "%u", (unsigned)(u16)R_AX);
    win_puts(buf, (int)strlen(buf));
}

/* TXS2KETA(value): UNIT_S_S2KETA of UNITSTR.ASM. The value as 5 decimal digits, the last two behind a '.', leading zeros of
 * the integer part blank but its last digit kept: 123 -> "  1.23", 5 -> "  0.05" (always 6 characters, no left-justify:
 * the STRSPL call is commented out in the source). */
static void p_TXS2KETA(void)
{
    char d[8], buf[8];
    snprintf(d, sizeof(d), "%05u", (unsigned)(u16)R_AX);
    buf[0] = d[0]; buf[1] = d[1]; buf[2] = d[2]; buf[3] = '.'; buf[4] = d[3]; buf[5] = d[4]; buf[6] = 0;
    if (buf[0] == '0') { buf[0] = ' '; if (buf[1] == '0') buf[1] = ' '; }
    win_puts(buf, 6);
}

/* TXLC(type, x, y, facepos) */
static void p_TXLC(void)
{
    int t = R_AX;
    if (!win_valid(t)) return;
    win_locate(t, R_BX, R_CX, R_DX);
}

static void p_TXOPEN(void)
{
    int t = R_AX;
    Win *w;
    const WinDef *d;
    loadscr_release();
    g_adv_pending = 0;
    g_feed_cut = 0;
    if (!win_valid(t)) return;
    if (t != g_cur) win_flush(wcur());
    g_cur = t;
    txfeed_count_reset();                   /* WID_TEXT_OPEN: TKTSTL, TKTCLR */
    w = &g_win[t];
    d = &WDEF[t];
    /* WID_TEXT_OPEN (KOSO4/WIDTEXT.ASM) has no "already open" test: every call saves the area (WIDAREA_BACK), paints the frame
     * and face and clears the text. Scripts reopen a window they never closed (EVNT029 / RPGMEN GIRL_DOWN_CHK: TXOPEN(2) for
     * "Oh no!", the map is redrawn by WWMUSYA(8,2) / WWIVENT, then TXOPEN(2) again); returning here left the box unpainted. */
    pat_free(&w->back);
    pat_free(&w->fback);
    gfx_get(&w->back, w->xb * 8, w->y, d->xl * 8, (w->y + d->yl > GFX_H) ? GFX_H - w->y : d->yl);   /* window 12 now reaches below the screen */
    if (win_can_face(w) && w->fpos) gfx_get(&w->fback, w->fbx * 8, w->fby, d->xfl * 8, d->yfl);
    w->open = 1;
    win_paint_frame(w);
    win_paint_face(w);
    w->cx = 0; w->cy = 0; w->soft = 0; w->wn = 0;
}

static void p_TXCLOSE(void)
{
    int t = R_AX;
    Win *w;
    if (!win_valid(t)) return;
    w = &g_win[t];
    win_flush(w);
    if (w->open) {
        if (w->fback.pix) gfx_put(&w->fback, w->fbx * 8, w->fby, 0);
        if (w->back.pix) gfx_put(&w->back, w->xb * 8, w->y, 0);
    }
    pat_free(&w->back);
    pat_free(&w->fback);
    bank_clear(&w->fbank);
    w->open = 0;
    w->wn = 0;
}

/* TXSLCT(type) = WID_TEXT_STRIME: make window `type` the current text window again. No frame, no clear: it only reloads the
 * window location and style tables and TKTSTL (which swaps in that window's saved cursor and zeroes the typing counter).
 * Scripts call it after a SLCT / disk window has left another window (often a closed one) as the current one. */
static void p_TXSLCT(void)
{
    int t = R_AX;
    if (!win_valid(t)) return;
    if (t != g_cur) win_flush(wcur());
    g_cur = t;
    txfeed_count_reset();
}

static void txface_name(const char *name)
{
    Win *w = wcur();
    win_flush(w);
    bank_clear(&w->fbank);
    load_pt1(&w->fbank, name);
    if (w->open) win_paint_face(w);
}

static void p_TXFACE(void) { txface_name(bb_str((u16)R_SI)); }

/* TXGIRL(face): the daughter's portrait. File FACE10x up to age 13, FACE14x from 14; x = 'A' + expression
 * (0 normal, 1 happy, 2 angry, 3 sad ... 18 troubled), as in PICTUER.ASM PT_FACE_GIRL_FLNM. */
static void p_TXGIRL(void)
{
    const Sym *a = symtab_find("P_NENREI");
    int age = (a && a->is_data) ? g_var[a->addr] : 10;
    int face = R_AX;
    char name[16];
    if (face < 0 || face > 18) face = 0;
    snprintf(name, sizeof(name), "%s%c", age > 13 ? "FACE14" : "FACE10", 'A' + face);
    txface_name(name);
}

/* TXSYU(syugo): the guardian star's face in the text window. PICTUER.ASM PT_FACE_SYUGO builds the file name
 * "F1xx" with xx = 87 + syugo (0 sun, 1 moon, 2 Mars, 3 Mercury, 4 Jupiter, 5 Venus, 6 Saturn, 7 Uranus,
 * 8 Neptune, 9 Pluto), so F187..F196 (FG.LBX). WID_TEXT_FACESYUGO puts it in the face frame like TXGIRL.
 * The source does not range check; here a value outside 0..9 is ignored. */
static void p_TXSYU(void)
{
    int star = R_AX;
    char name[16];
    if (star < 0 || star > 9) { plog("TXSYU: star %d out of range", star); return; }
    snprintf(name, sizeof(name), "F1%02d", 87 + star);
    txface_name(name);
}

static void p_TXT(void) { const char *s = bb_str((u16)R_SI); win_puts(s, (int)strlen(s)); win_flush(wcur()); }
/* TXCLR = WID_TEXT_CLR -> TKTCLR (BBCTOOL3.ASM): clear the text area, cursor home, typing counter zero. Same as the @C code. */
static void p_TXCLR(void) { host_direct('C'); }

static void p_TXA(void)
{
    const char *s = game_strvar(bb_arg_addr(0));      /* a STRCOPY text buffer, else a string handle */
    if (!s) s = bb_str((u16)R_AX);
    win_puts(s, (int)strlen(s));
    win_flush(wcur());                      /* the original puts every character at once: no word is held back */
}

void host_print_line(const u8 *s, int n)
{
    Win *w = wcur();
    win_puts((const char *)s, n);
    if (w->open) {
        win_flush(w);
        win_newline(w, 0);
    }
}

/* WID_TEXT_PAUSE -> MSWWAT (KOSO2/VMUSCR2.ASM): wait for a button and nothing else. No TIMER1, no START skip: the original
 * loops until a mouse button is down (here CIRCLE or CROSS, newly pressed). While it waits it shows the original cursor
 * images CUSDAT_ON / CUSDAT_OFF (32 x 12, four colour planes + one mask, copied from VMUSCR2.ASM) at x = frame x + width / 2 - 2
 * columns, y = frame y + height - 8 (WID_TEXT_PAUSE), alternating every WAIT_SET = 20 ticks. VRAM_PUT: screen = (screen AND
 * mask) OR plane. As in the original, the blink state (CURSW and the image last put) is kept between calls, the screen under
 * the cursor is saved on entry and put back on exit. */
#define CUS_W 32
#define CUS_H 12
/* per image: 4 planes of 12 lines x 4 bytes (bit 7 = leftmost pixel; plane n = colour bit n), then the mask (1 = keep screen) */
static const u8 CUS_OFF[240] = {
    0x00, 0x8F, 0xFC, 0x00, 0x00, 0x08, 0x00, 0x8C, 0x00, 0x04, 0x00, 0x58,
    0x00, 0x00, 0x40, 0x30, 0x00, 0x00, 0x08, 0x60, 0x00, 0x00, 0x38, 0xC0,
    0x00, 0x00, 0x31, 0x80, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x06, 0x00,
    0x00, 0x00, 0x08, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0xF3, 0xF3, 0xFC, 0x00, 0x3B, 0xFF, 0xB0, 0x00, 0x17, 0x87, 0x60,
    0x00, 0x0F, 0x43, 0xC0, 0x00, 0x07, 0x0B, 0x80, 0x00, 0x03, 0x3B, 0x00,
    0x00, 0x01, 0x32, 0x00, 0x00, 0x00, 0x84, 0x00, 0x00, 0x00, 0x78, 0x00,
    0x00, 0x00, 0x34, 0x00, 0x00, 0x00, 0x08, 0x00, 0x00, 0x00, 0x10, 0x00,
    0x00, 0x83, 0xF0, 0x00, 0x00, 0xFB, 0xFF, 0xBC, 0x00, 0x77, 0x87, 0x78,
    0x00, 0x3F, 0x43, 0xF0, 0x00, 0x1F, 0x0B, 0xE0, 0x00, 0x0F, 0x3B, 0xC0,
    0x00, 0x07, 0x33, 0x80, 0x00, 0x03, 0x87, 0x00, 0x00, 0x01, 0xFE, 0x00,
    0x00, 0x00, 0xFC, 0x00, 0x00, 0x00, 0x78, 0x00, 0x00, 0x00, 0x30, 0x00,
    0x00, 0x83, 0xF0, 0x00, 0x00, 0x08, 0x00, 0x80, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x60, 0x00, 0x00, 0x00, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xFF, 0x00, 0x00, 0x03, 0xFF, 0x00, 0x00, 0x03, 0xFF, 0x80, 0x00, 0x07,
    0xFF, 0xC0, 0x00, 0x0F, 0xFF, 0xE0, 0x00, 0x1F, 0xFF, 0xF0, 0x00, 0x3F,
    0xFF, 0xF8, 0x00, 0x7F, 0xFF, 0xFC, 0x00, 0xFF, 0xFF, 0xFE, 0x01, 0xFF,
    0xFF, 0xFF, 0x03, 0xFF, 0xFF, 0xFF, 0x87, 0xFF, 0xFF, 0xFF, 0xCF, 0xFF
};
static const u8 CUS_ON[240] = {
    0x00, 0x8F, 0xFC, 0x00, 0x00, 0x08, 0x00, 0x8C, 0x00, 0x04, 0x30, 0x58,
    0x00, 0x00, 0x30, 0x30, 0x00, 0x00, 0xFC, 0x60, 0x00, 0x00, 0xFC, 0xC0,
    0x00, 0x00, 0x31, 0x80, 0x00, 0x00, 0x33, 0x00, 0x00, 0x00, 0x06, 0x00,
    0x00, 0x00, 0x08, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0xF3, 0xF3, 0xFC, 0x00, 0x3B, 0xFF, 0xB0, 0x00, 0x17, 0xFF, 0x60,
    0x00, 0x0F, 0xFF, 0xC0, 0x00, 0x07, 0xFF, 0x80, 0x00, 0x03, 0xFF, 0x00,
    0x00, 0x01, 0xFE, 0x00, 0x00, 0x00, 0xFC, 0x00, 0x00, 0x00, 0x78, 0x00,
    0x00, 0x00, 0x34, 0x00, 0x00, 0x00, 0x08, 0x00, 0x00, 0x00, 0x10, 0x00,
    0x00, 0x83, 0xF0, 0x00, 0x00, 0xFB, 0xFF, 0xBC, 0x00, 0x77, 0x87, 0x78,
    0x00, 0x3F, 0x33, 0xF0, 0x00, 0x1F, 0x7B, 0xE0, 0x00, 0x0F, 0x7B, 0xC0,
    0x00, 0x07, 0x33, 0x80, 0x00, 0x03, 0x87, 0x00, 0x00, 0x01, 0xFE, 0x00,
    0x00, 0x00, 0xFC, 0x00, 0x00, 0x00, 0x78, 0x00, 0x00, 0x00, 0x30, 0x00,
    0x00, 0x83, 0xF0, 0x00, 0x00, 0x08, 0x00, 0x80, 0x00, 0x00, 0x48, 0x00,
    0x00, 0x00, 0xB4, 0x00, 0x00, 0x00, 0x78, 0x00, 0x00, 0x00, 0x78, 0x00,
    0x00, 0x00, 0xB4, 0x00, 0x00, 0x00, 0x48, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xFF, 0x00, 0x00, 0x03, 0xFF, 0x00, 0x00, 0x03, 0xFF, 0x80, 0x00, 0x07,
    0xFF, 0xC0, 0x00, 0x0F, 0xFF, 0xE0, 0x00, 0x1F, 0xFF, 0xF0, 0x00, 0x3F,
    0xFF, 0xF8, 0x00, 0x7F, 0xFF, 0xFC, 0x00, 0xFF, 0xFF, 0xFE, 0x01, 0xFF,
    0xFF, 0xFF, 0x03, 0xFF, 0xFF, 0xFF, 0x87, 0xFF, 0xFF, 0xFF, 0xCF, 0xFF
};
static int g_cus_on;        /* CUSDAT_OFSET: 0 = CUSDAT_OFF (start value), 1 = CUSDAT_ON */
static int g_cus_sw;        /* CURSW */

static void pause_cursor_put(int x0, int y0, int on)
{
    const u8 *d = on ? CUS_ON : CUS_OFF;
    const u8 *mask = d + 4 * 48;
    int r, b, k, p;
    for (r = 0; r < CUS_H; r++)
        for (b = 0; b < 4; b++)
            for (k = 0; k < 8; k++) {
                int c = 0;
                if ((mask[r * 4 + b] >> (7 - k)) & 1) continue;
                for (p = 0; p < 4; p++) c |= ((d[p * 48 + r * 4 + b] >> (7 - k)) & 1) << p;
                gfx_box(x0 + b * 8 + k, y0 + r, x0 + b * 8 + k, y0 + r, c);
            }
}

static void pause_wait(void)
{
    Win *w = wcur();
    Pat back;
    int have = 0, x = 0, y = 0;
    u32 next = 0;
    g_feed_cut = 0;
    musya_dirsl_now_close();                                /* WID_TEXT_PAUSE: WIDDIRSL_NOW_CLOSE */
    if (g_adv_pending) { g_adv_pending = 0; return; }       /* a press made during the smooth scroll already answered this pause */
    if (w->open) {
        const WinDef *d = wdef(w);
        x = (w->xb + d->xl / 2 - 2) * 8;
        y = w->y + d->yl - 8;
        have = gfx_get(&back, x, y, CUS_W, CUS_H) == 0;       /* VRAM_SAVE */
        if (have) {
            pause_cursor_put(x, y, g_cus_on);
            next = plat_ticks60() + 20;
        }
    }
    plat_frame();
    (void)plat_pressed();                   /* MSWWAT waits for a press made now, not one left over from the text typing */
    g_ok = 0;
    while (!g_ok) {
        if (have && (int)(plat_ticks60() - next) >= 0) {
            if (g_cus_sw == 0) { g_cus_on = 1; pause_cursor_put(x, y, 1); g_cus_sw = 1; }
            else               { g_cus_on = 0; pause_cursor_put(x, y, 0); g_cus_sw = 0; }
            next = plat_ticks60() + 20;
        }
        poll();
    }
    if (have) {
        gfx_put(&back, x, y, 0);                              /* VRAM_LOAD */
        pat_free(&back);
    }
}

void host_direct(int ch)
{
    Win *w = wcur();
    switch (ch) {
    case 'P':
        win_flush(w);
        pause_wait();
        break;
    case 'C':                /* WID_TEXT_CLR -> TKTCLR: clears only, it does not wait (BBCOMPIL.ASM DIRECT_CMND_CLS) */
        win_flush(w);
        if (w->open) win_clear_text(w);     /* text only: frame and portrait stay */
        break;
    case 'L':
        win_flush(w);
        if (w->open) win_newline(w, 0);
        break;
    case 'T':                /* WID_TEXT_TIMER: reading wait, from the characters shown since the last clear */
        win_flush(w);
        feed_wait(plat_ticks60() + (u32)txfeed_reading_ticks());
        break;
    default:
        /* @1..@9 = DIRECT_CMND_TXSLCT (BBCOMPIL.ASM) -> WID_TEXT_STRIME (WIDTEXT.ASM): make text window n the current one (location
         * and style tables, TKTSTL). No frame, no clear. Scripts open window 2 and 3 together and switch between them with @2 / @3
         * (SCNCASTL guard talk); without the switch every line went to the window opened last. '@0' and values above 9 are ignored. */
        if (ch >= '1' && ch <= '9') {
            int t = ch - '0';
            if (win_valid(t)) {
                if (t != g_cur) win_flush(w);
                g_cur = t;
            }
            txfeed_count_reset();
        }
        break;
    }
}

/* ------------------------------------------------------------------ table */

/* ------------------------------------------------------------------ selection menu (SLCT / SLCTX) */

#define SLC_MAX    12
#define SLC_ITEM   40
static int g_slc_x = 240, g_slc_y = 180;      /* window origin in pixels; SLCPOS sets it */

/* SLCPOS(function): where the next selection window appears. x is in 8-pixel columns, y in pixels
 * (BBCTOOL.ASM). 1,2,3 RPG positions, 4 main menu, 5 main menu picture area, 6 = SLCPOS(6, x, y). */
static void p_SLCPOS(void)
{
    switch ((u16)R_AX) {
    case 1: case 2: g_slc_x = 66 * 8; g_slc_y = 160; break;
    case 3:         break;                     /* RPG mouse position only: no mouse here */
    case 4:         g_slc_x = 60 * 8; g_slc_y = 180; break;
    case 5:         g_slc_x = 50 * 8; g_slc_y = 100; break;
    case 6:         g_slc_x = R_BX * 8; g_slc_y = R_CX; break;
    default: break;
    }
}

/* The cursor: the original's select window has no highlight bar; the mouse pointer marks the choice. The pointer is
 * MUSCURSOLE of KOSO2/VMUSCOR.ASM (32 x 32, hot spot 0,0 = OFST_X / OFST_Y): four colour planes of 32 lines x 4 bytes (bit 7 =
 * leftmost pixel, plane n = colour bit n), then the mask (1 = keep the screen), as MSCMOV / VRAM_PUT draw it. With no mouse the
 * pointer is put on the chosen row, its tip over the right end of the row. */
#define SLC_ROW0   14       /* first text row below the top of the window */
#define SLC_PITCH  20
#define SLC_CUR_W  12       /* how far the pointer reaches beyond the right edge of the window */


/* The selection window: the gold frame over the dark checker (WID_FLAME_GOLD), text in colour 15; the chosen word is inverted (BOXNOT, see below).
 * `back` is the saved screen under the window and the cursor strip right of it; it is put back first on every redraw. */
static void slc_draw(char items[][SLC_ITEM], int n, int sel, int x, int y, int w, int h, const Pat *back)
{
    int i;
    gfx_put(back, x, y, 0);
    wingrp_frame_gold(x / 8, y, w / 8, h);
    for (i = 0; i < n; i++)
        wingrp_text_or_col(x + 10, y + SLC_ROW0 + i * SLC_PITCH, items[i], 15);
    /* WINDOW_SELECT_ON: XBOXON = BOXPPA = w_BOXNOT with colour mask 1111B over the word's box: every pixel ^ 15, text included.
     * The box is at column x+1 (WIDMOFSX), row y+16 (WIDMOFSY) + 20 per word (WORD_HIGHT), one column short of the right frame
     * edge (WORD_LENGTH = window columns - 2), and WORD_HIGHT-1 rows high (SELECT_ON: DX - 2 inclusive). */
    if (sel >= 0 && sel < n)
        gfx_box_xor(x + 8, y + 16 + sel * SLC_PITCH, x + w - 9, y + 16 + sel * SLC_PITCH + SLC_PITCH - 2, 15);
    /* the pointer sprite is pointer.c's: one cursor, moved by the mouse, the stick and the arrows (the old fixed copy on the row is gone) */
}

/* Settings window, reached from the title menu (the script knows nothing about it). Rows: the music the game plays
 * (on the PSP it toggles between the P.M.D. FM synth and General MIDI through sceSasCore; on other targets only the
 * FM synth exists, so the row just says so), logging on/off (pm2_log.txt and the perf lines), Back. Every change is
 * saved to PM2PORT.CFG (settings.h). */
enum { SR_MUSIC, SR_UNITS, SR_FILTER, SR_SOFTEN, SR_LOG, SR_BACK, SR_SCROLL, SR_BANK };
#ifdef PSP
#define FILTER_MODES FLT_COUNT              /* nearest, bilinear, box 2x2, blend, Catmull-Rom */
#else
#define FILTER_MODES 2                      /* nearest (whole-number scale) or bilinear */
#endif
/* The rows of the window. The Softness row exists on the PSP only while the filter that uses it (blend) is selected. */
static int set_has_soften(void) {
#ifdef PSP
    return g_set.filter == FLT_BLEND;
#else
    return 0;
#endif
}
/* The Sound bank row exists only while the music is General MIDI. */
static int g_set_gm;                       /* the Music row's choice while the window is open (applied when it is left) */
static int set_has_bank(void) { return g_set_gm; }
static int set_kind(int i)
{
    /* Music, [Sound bank], Units, Filtering, [Softness], Text scroll, Logging, Back */
    int k[9], n = 0;
    k[n++] = SR_MUSIC;
    if (set_has_bank()) k[n++] = SR_BANK;
    k[n++] = SR_UNITS;
    k[n++] = SR_FILTER;
    if (set_has_soften()) k[n++] = SR_SOFTEN;
    k[n++] = SR_SCROLL;
    k[n++] = SR_LOG;
    k[n++] = SR_BACK;
    return k[i];
}
static int set_rows(void) { return 6 + set_has_soften() + set_has_bank(); }
#ifdef PSP
#define SET_MAXROWS 8
#else
#define SET_MAXROWS 7
#endif
static const char *set_music_text(void)
{
#ifdef PSP
    return g_set_gm ? "Music: General MIDI (PSP SAS)" : "Music: P.M.D. FM synth";
#else
    return g_set_gm ? "Music: General MIDI" : "Music: P.M.D. FM synth";
#endif
}

static const char *set_row_text(int kind)
{
    switch (kind) {
    case SR_MUSIC:  return set_music_text();
    case SR_BANK:   return g_set.bank ? "Sound bank: Merlin Gold" : "Sound bank: TimGM6mb";
    case SR_UNITS:  return g_set.imperial ? "Units: Imperial (ft, lb)" : "Units: Metric (cm, kg)";
    case SR_FILTER:
        switch (g_set.filter) {
        case FLT_NEAREST: return "Filtering: Nearest";
        case FLT_BOX:     return "Filtering: Box 2x2 average";
        case FLT_BLEND:   return "Filtering: Blend sharp+box";
        case FLT_CATMULL: return "Filtering: Catmull-Rom";
        default:          return "Filtering: Bilinear";
        }
    case SR_SOFTEN: { static char b[32]; snprintf(b, sizeof(b), "Softness: %d%%", g_set.soften); return b; }
    case SR_SCROLL: return g_set.scroll ? "Text scroll: Smooth" : "Text scroll: Instant";
    case SR_LOG:    return log_enabled() ? "Logging: On" : "Logging: Off";
    default:        return "Back";
    }
}

static const Pat *g_setback;               /* screen under the window, put back first on every redraw (as slc_draw) */
static void settings_draw(int sel, int x, int y, int w, int h)
{
    int i;
    h = (set_rows() + 1) * SLC_PITCH + 30;     /* the window is as tall as its rows; the saved screen area covers the largest */
    if (g_setback) gfx_put(g_setback, x, y, 0);
    wingrp_frame_gold(x / 8, y, w / 8, h);     /* the same gold frame, checker ground and text as the SLCT windows */
    wingrp_text_or_col(x + 10, y + SLC_ROW0, "Settings", 15);
    for (i = 0; i < set_rows(); i++)
        wingrp_text_or_col(x + 10, y + SLC_ROW0 + (i + 1) * SLC_PITCH, set_row_text(set_kind(i)), 15);
    if (sel >= 0 && sel < set_rows())           /* WINDOW_SELECT_ON, as slc_draw */
        gfx_box_xor(x + 8, y + 16 + (sel + 1) * SLC_PITCH, x + w - 9, y + 16 + (sel + 1) * SLC_PITCH + SLC_PITCH - 2, 15);
}

/* The sound bank is read from storage and the backend restarted: the game stands still for a moment (seconds on the PSP). Say so first. */
static void settings_busy(int x, int y, int w, const char *what)
{
    int h = 3 * SLC_PITCH + 30;
    if (g_setback) gfx_put(g_setback, x, y, 0);
    wingrp_frame_gold(x / 8, y, w / 8, h);
    wingrp_text_or_col(x + 10, y + SLC_ROW0, what, 15);
    wingrp_text_or_col(x + 10, y + SLC_ROW0 + SLC_PITCH, "The game stops for a few", 15);
    wingrp_text_or_col(x + 10, y + SLC_ROW0 + 2 * SLC_PITCH, "seconds. Please wait.", 15);
    plat_frame(); plat_frame();                 /* make sure the message is on the screen before the freeze */
}

static void settings_menu(void)
{
    const char *longest = "Music: General MIDI (PSP SAS)";
    int w = ((gfx_text_w(longest) + 10 + 12 + 7) / 8) * 8, h = (SET_MAXROWS + 1) * SLC_PITCH + 30;
    int x = ((GFX_W - w) / 2) & ~7, y = 110, sel = 0, done = 0, g_ssnap = -1;
    int loaded = g_set.bank;                    /* the bank the GM backend has loaded (the Music and Sound bank rows only pick; applied on leaving) */
    g_set_gm = music_mode() == MUSIC_GM;
    Pat back;
    memset(&back, 0, sizeof(back));
    gfx_get(&back, x, y, w, h);
    g_setback = &back;
    settings_draw(sel, x, y, w, h);
    pointer_show(1);
    (void)pointer_moved(NULL, NULL);
    while (!done) {
        u32 e;
        int kind, flip, hx, hy, i;
        if (sel != g_ssnap) { g_ssnap = sel; pointer_set(x + w - 20, y + 16 + (sel + 1) * SLC_PITCH + 4); }
        plat_frame();
        e = plat_pressed();
        if (pointer_moved(&hx, &hy)) {
            for (i = 0; i < set_rows(); i++)
                if (hx >= x + 8 && hx <= x + w - 9 && hy >= y + 16 + (i + 1) * SLC_PITCH && hy < y + 16 + (i + 2) * SLC_PITCH - 1 && i != sel) {
                    sel = i; g_ssnap = i; settings_draw(sel, x, y, w, h);
                }
        }
        if (e & PM2_BTN_UP)   { sel = (sel + set_rows() - 1) % set_rows(); settings_draw(sel, x, y, w, h); }
        if (e & PM2_BTN_DOWN) { sel = (sel + 1) % set_rows();            settings_draw(sel, x, y, w, h); }
        kind = set_kind(sel);
        flip = (e & (PM2_BTN_LEFT | PM2_BTN_RIGHT | PM2_BTN_CIRCLE)) != 0;
        if (kind == SR_MUSIC && flip && music_gm_available()) {
            g_set_gm = !g_set_gm;               /* only the choice; nothing is loaded until the window is left */
            settings_draw(sel, x, y, w, h);   /* the Sound bank row below appears or goes; the highlight stays on Music (row 0) */
        } else if (kind == SR_BANK && flip) {              /* only the choice; the bank is loaded when the window is left */
            g_set.bank = !g_set.bank;
            settings_save();
            settings_draw(sel, x, y, w, h);
        } else if (kind == SR_UNITS && flip) {
            g_set.imperial = !g_set.imperial;
            settings_save();
            settings_draw(sel, x, y, w, h);
        } else if (kind == SR_FILTER && flip) {            /* LEFT = previous mode, RIGHT / CIRCLE = next */
            g_set.filter = (g_set.filter + ((e & PM2_BTN_LEFT) ? FILTER_MODES - 1 : 1)) % FILTER_MODES;
            plat_set_filter(g_set.filter, g_set.soften);
            settings_save();
            settings_draw(sel, x, y, w, h);
        } else if (kind == SR_SOFTEN && flip) {            /* LEFT = -5, RIGHT / CIRCLE = +5, wraps (only the blend filter uses it) */
            g_set.soften += (e & PM2_BTN_LEFT) ? -5 : 5;
            if (g_set.soften < 0) g_set.soften = 100;
            if (g_set.soften > 100) g_set.soften = 0;
            plat_set_filter(g_set.filter, g_set.soften);
            settings_save();
            settings_draw(sel, x, y, w, h);
        } else if (kind == SR_SCROLL && flip) {
            g_set.scroll = !g_set.scroll;
            txfeed_pac(g_set.scroll ? 2 : 0);       /* takes effect at once, not only at the next TXF(10) */
            settings_save();
            settings_draw(sel, x, y, w, h);
        } else if (kind == SR_LOG && flip) {
            log_set_enabled(!log_enabled());
            g_set.log = log_enabled();
            settings_save();
            settings_draw(sel, x, y, w, h);
        } else if (kind == SR_BACK && (e & PM2_BTN_CIRCLE)) {
            done = 1;
        }
        if (e & PM2_BTN_CROSS) done = 1;
        if (e & PM2_BTN_START) g_skip = 1;
    }
    if (g_set_gm && music_mode() != MUSIC_GM) {                  /* leaving with General MIDI chosen: loads the bank */
        settings_busy(x, y, w, "Loading sound bank.");
        music_set_mode(MUSIC_GM);                                /* falls back to FM itself when the bank is missing */
    } else if (!g_set_gm && music_mode() == MUSIC_GM) {
        music_set_mode(MUSIC_FM);
    } else if (g_set_gm && loaded != g_set.bank) {               /* leaving with another bank chosen */
        settings_busy(x, y, w, "Loading sound bank.");
        if (music_reload_bank() != 0) {                          /* files missing: back to the old bank, else FM */
            g_set.bank = loaded;
            settings_save();
            if (music_reload_bank() != 0) music_set_mode(MUSIC_FM);
        }
    }
    g_setback = NULL;
    gfx_put(&back, x, y, 0);
    pat_free(&back);
}

/* SLCT("a,b,c") / SLCTX: choose with up/down and CIRCLE; CROSS cancels (-1) unless cancelling is disabled.
 * Result: ISLCT and DX = chosen index from 0. */
static void slc_run(int allow_cancel);

/* Debug menu, opened in game by SELECT (PSP) / F1 (SDL), see prims_debug_hook() below. Was a row of the title menu. The original's debug screens are the developer menu scripts TEST (the "Test,
 * Fortune Teller, Show faces, ..." menu; TEST04 / TEST05 / TEST02 hang off it) and TEST02 (the "Mad Eddy" debug shop:
 * give gold, internal parameters, event flags, skip month / year, choose tournament ...), both in TXTX.LBX; other scripts of
 * the original (KAIMONO, EEWORK) LOAD them the same way. Here the chosen script is simply loaded; the original menu text
 * is the script's own. Returns the script name, or NULL when cancelled. */
static const char *debug_menu(void)
{
    static const char *const SCR[2] = { "TEST", "TEST02" };
    int r;
    for (;;) {
#ifdef PSP
        /* third row (PSP only, a port addition): the Settings window, which holds the filtering method and the audio backend (FM / SAS) */
        R_SI = (s16)bb_str_temp("TEST: developer menu,TEST02: debug shop,Settings: filtering / audio");
#else
        R_SI = (s16)bb_str_temp("TEST: developer menu,TEST02: debug shop");
#endif
        slc_run(1);
        r = (s16)R_DX;
#ifdef PSP
        if (r == 2) { settings_menu(); continue; }
#endif
        break;
    }
    return (r >= 0 && r < 2) ? SCR[r] : NULL;
}

static void slc_run(int allow_cancel)
{
    char items[SLC_MAX][SLC_ITEM];
    int map[SLC_MAX];                       /* shown row -> index the script knows, -1 = Settings */
    const char *s = bb_str((u16)R_SI);
    int n = 0, i, k, w, h, x, y, sel = 0, maxw = 0, result = -2;
    Pat back;
    int g_snap = -1;
    const Sym *is = symtab_find("ISLCT");
    loadscr_release();

    win_flush_all();
    while (*s && n < SLC_MAX) {
        k = 0;
        while (*s && *s != ',') { if (k < SLC_ITEM - 1) items[n][k++] = *s; s++; }
        items[n][k] = 0;
        if (*s == ',') s++;
        n++;
    }
    if (n == 0) return;
    for (i = 0; i < n; i++) map[i] = i;
    if (n >= 2 && n < SLC_MAX && strncmp(items[0], "Begin a new game", 16) == 0) {
        /* the title menu: Settings goes in below "Begin a new game" and "Restore saved game" */
        for (i = n; i > 2; i--) { memcpy(items[i], items[i - 1], SLC_ITEM); map[i] = map[i - 1]; }
        snprintf(items[2], SLC_ITEM, "Settings");
        map[2] = -1;
        n++;
    }
    for (i = 0; i < n; i++) { int tw = gfx_text_w(items[i]); if (tw > maxw) maxw = tw; }
    w = ((maxw + 10 + 12 + 7) / 8) * 8;       /* whole 8-pixel columns; 20 columns (the original's width) at least */
    if (w < 160) w = 160;
    h = n * SLC_PITCH + 30;                   /* two rows = 70 px, as in the original */
    x = g_slc_x; y = g_slc_y + title_dy();
    if (x + w + SLC_CUR_W + 4 > GFX_W) x = GFX_W - w - SLC_CUR_W - 4;
    if (y + h > GFX_H) y = GFX_H - h;
    if (x < 0) x = 0;
    x &= ~7;                                  /* the frame is drawn in 8-pixel columns */
    if (y < 0) y = 0;

    memset(&back, 0, sizeof(back));
    gfx_get(&back, x, y, w + SLC_CUR_W + 4, h);
    slc_draw(items, n, sel, x, y, w, h, &back);
    pointer_show(1);                          /* MSCSRT: every selection window runs with the mouse cursor */
    (void)pointer_moved(NULL, NULL);

    while (result == -2) {
        u32 e;
        int hx, hy;
        if (sel != g_snap) { g_snap = sel; pointer_set(x + w - 20, y + SLC_ROW0 + 4 + sel * SLC_PITCH); }   /* the cursor follows the pad's choice */
        plat_frame();
        e = plat_pressed();
        if (pointer_moved(&hx, &hy) && hx >= x + 8 && hx <= x + w - 9) {     /* the row under the pointer is selected */
            int r = (hy - (y + 16)) / SLC_PITCH;
            if (hy >= y + 16 && r >= 0 && r < n && r != sel) { sel = r; g_snap = r; slc_draw(items, n, sel, x, y, w, h, &back); }
        }
        if (e & PM2_BTN_UP)   { sel = (sel + n - 1) % n; slc_draw(items, n, sel, x, y, w, h, &back); }
        if (e & PM2_BTN_DOWN) { sel = (sel + 1) % n;     slc_draw(items, n, sel, x, y, w, h, &back); }
        if (e & PM2_BTN_CIRCLE) {
            if (map[sel] < 0) { settings_menu(); slc_draw(items, n, sel, x, y, w, h, &back); }
            else result = map[sel];
        }
        if ((e & PM2_BTN_CROSS) && allow_cancel) result = -1;
        if (e & PM2_BTN_START) g_skip = 1;
    }
    pointer_show(0);                          /* MSCSTP */
    gfx_put(&back, x, y, 0);
    pat_free(&back);
    if (is && is->is_data) g_var[is->addr] = (s16)result;
    R_DX = (s16)result;
}

static void p_SLCT(void)  { slc_run(1); }

/* Debug menu from anywhere in the game. SELECT is sampled as a held button (plat_buttons) in every frame wait (poll) and between
 * script lines (bb_run), so the press is not lost to the code that consumes plat_pressed(). The menu itself opens only between
 * two script lines, never inside a primitive. Choosing TEST or TEST02 LOADs that script (the running one is abandoned, as
 * the scripts' own LOAD does; TEST returns to MAINLOOP); cancelling goes back to where the script was, with ISLCT / DX kept. */
static int g_dbg_req, g_dbg_busy;
static void prims_debug_poll(void)
{
    if (plat_debug_pressed()) g_dbg_req = 1;        /* latched by the platform where the pad / keyboard is read */
}

void prims_debug_hook(void)
{
    const Sym *is;
    s16 keep_isl = 0, keep_dx, keep_si;
    const char *dbg;
    prims_debug_poll();
    if (!g_dbg_req || g_dbg_busy) return;
    g_dbg_req = 0;
    g_dbg_busy = 1;
    is = symtab_find("ISLCT");
    if (is && is->is_data) keep_isl = g_var[is->addr];
    keep_dx = R_DX; keep_si = R_SI;
    dbg = debug_menu();
    if (is && is->is_data) g_var[is->addr] = keep_isl;
    R_DX = keep_dx; R_SI = keep_si;
    if (dbg && load_ok(dbg)) bb_request_load(dbg);
    g_dbg_busy = 0;
}

/* For musya.c, WWMUSYA(15, "a,b,c", flag): the same window as SLCT with the list taken from SI. Returns the chosen index from 0.
 * No cancel (the RPG select window of the original has none we know of; CROSS would otherwise end a pilgrimage by accident).
 * ISLCT and DX are left as they were: the original returns the answer in BX only. */
int prims_select(void)
{
    const Sym *is = symtab_find("ISLCT");
    s16 keep_isl = (is && is->is_data) ? g_var[is->addr] : 0, keep_dx = R_DX;
    int r;
    slc_run(0);
    r = (s16)R_DX;
    R_DX = keep_dx;
    if (is && is->is_data) g_var[is->addr] = keep_isl;
    return r;
}
static void p_SLCTX(void) { slc_run(0); }

static const PrimEntry TABLE[] = {
    { "STRSCLEAR", p_STRSCLEAR },
    { "GRPCLS",    p_GRPCLS },
    { "TIMER1",    p_TIMER1 },
    { "PARC",      p_PARC },
    { "LOAD",      p_LOAD },
    { "EFC",       p_EFC },
    { "PIC",       p_PIC },
    { "PTBK",      p_PTBK },
    { "PTLD",      p_PTLD },
    { "PTLA",      p_PTLA },
    { "PTCLR",     p_PTCLR },
    { "PTGT",      p_PTGT },
    { "PTX",       p_PTX },
    { "PTM",       p_PTM },
    { "PTMD",      p_PTMD },
    { "PTMF",      p_PTMF },
    { "PTMFX",     p_PTMFX },
    { "PTPLT",     p_PTPLT },
    { "EDTX",      p_EDTX },
    { "TXLC",      p_TXLC },
    { "TXOPEN",    p_TXOPEN },
    { "TXCLOSE",   p_TXCLOSE },
    { "TXSLCT",    p_TXSLCT },
    { "TXFACE",    p_TXFACE },
    { "TXGIRL",    p_TXGIRL },
    { "TXSYU",     p_TXSYU },
    { "TXT",       p_TXT },
    { "TXCLR",     p_TXCLR },
    { "TXA",       p_TXA },
    { "TXLF",      p_TXLF },
    { "TXGOLD",    p_TXGOLD },
    { "TXPOINT",   p_TXPOINT },
    { "TXS2KETA",  p_TXS2KETA },
    { "SLCT",      p_SLCT },
    { "SLCTX",     p_SLCTX },
    { "SLCPOS",    p_SLCPOS },
    { "WAIT1",     p_WAIT1 },
    { "END",       p_END },
    { NULL, NULL }
};

void prims_init(void)
{
    memset(g_vv, 0, sizeof(g_vv));
    plat_set_frame_hook(prims_debug_hook);      /* the debug menu opens from every frame wait, not only between script lines */
    win_init();
    g_skip = g_ok = 0;
    g_t1 = 0;
    symtab_bind(TABLE);
    game_init();
}

/* a pad press during the splash or the closing screen */
int prims_wait_button(int max_ticks)
{
    u32 end = plat_ticks60() + (u32)max_ticks;
    win_flush_all();
    g_ok = 0; g_skip = 0;
    while ((int)(plat_ticks60() - end) < 0 && !g_ok && !g_skip) poll();
    return g_ok || g_skip;
}

/* ------------------------------------------------------------------ exports for ivent.c (WWIVENT)
 * The pattern banks (PTBK) and the PT1 loader are private to this file; the event picture window works on the same
 * banks as the scripts do (WWIVENT(6, ...) names the banks, and scripts fill and read them with PTBK / PTGT / PTX). */
struct Bank *prims_bank(int n) { return (n < 0 || n >= BANKS) ? NULL : &g_bank[n]; }
int prims_load_pt1(struct Bank *b, const char *name) { return load_pt1(b, name); }
void prims_flush_text(void) { win_flush_all(); }
