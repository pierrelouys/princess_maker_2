/* tour.c - WWTOUR, the tournament bracket. See tour.h. Source: KOSO4/WIDTOUR.ASM (every function of its jump table),
 * KOSO/BBCTOOL3.ASM (WWTOUR wrapper), KOSO2/VHVLINE.ASM + VGAHVLIN.ASM (DLINEH / DLINEV), KOSO2/EFECT2.ASM (BOXNOT),
 * KOSO4/WIDFREAM.ASM (WID_FLAME_TOUR_NAME = BASE_FLAME).
 *
 * WWTOUR(function, ...), 16 entrants numbered 1..16 (1..8 on the left, 9..16 on the right of the screen), rounds 1..4
 * (8, 4, 2, 1 matches). "koh" is the first team of a match, "otsu" the second. Entry number n holds a character number
 * (the daughter is character 1).
 *   1            start: clear the element attributes and the win / loss table
 *   2 lv,link,st show one match element: st 1 = koh won, 2 = otsu won, 3 = match start; then redraw everything
 *   3 n,name     draw the name box of entry n and its name (red-grey 9 for an entry that lost, 15 otherwise)
 *   4 n,char     register character number `char` as entry n
 *   5 lv         kick off round lv: build the pairing, mark every match as started, redraw; AX = number of matches
 *   6 link       the match: AX 0 = other people's match, 1 = koh is the daughter, 2 = otsu is; CX,DX = the two team numbers
 *                (1..16), SI,DI = their character numbers
 *   7            the "shock": the two name boxes flash (inverted 4 times, 2 ticks apart)
 *   8 st,lv,link the result of a match: st 1 = koh won, 2 = otsu won; fills the pairing / win tables, redraws
 *   9            AX = 1 (always: the round test of the original is commented out), SI = winner's, DI = runner-up's character
 *   10 n         CX = character number of entry n (0 if out of range)
 *   11           redraw the bracket
 *   12 chr       find the match of a character: AX 1 = found, BX = match number, CX = the opponent's character number
 *   13           redraw the bracket decoration (every line in thick white)
 * Original quirks kept: the element state (level, number, attribute) is shared between calls and left as the last
 * routine set it; ELE_CLR_SET's number arithmetic; elements are drawn grey first and red over them; lines are
 * 3 pixels wide (7 for the white decoration), any segment whose x differs is drawn as a horizontal line.
 * Deviations: reads outside the 16 entry / 8 match tables (a link or team number of 0, or above the table) are ignored
 * instead of reading the memory next to them; a round with 0 matches does not loop 65536 times. The shock flash waits
 * with prims_wait_ticks(), so START cuts it short.
 */
#include "tour.h"
#include "bb.h"
#include "game.h"
#include "gfx.h"
#include "symtab.h"
#include "wingrp.h"
#include "prims.h"

#define NENT        16
#define CHAR_MUSUME 1                   /* character number of the player's daughter */
#define BOX_XL      (10 * 2 + 2)        /* box width in 8 pixel columns */
#define BOX_YL      24                  /* box height in pixels */
#define SHOCK_WAIT  2                   /* ticks */
#define COL_WHITE   15
#define COL_RED     10
#define COL_GREY    6
#define NAME_COL    15                  /* name colour */
#define NAME_COL_LOST 9                 /* name colour of an entry that lost */

/* name boxes: x in 8 pixel columns, y in 8 pixel units (index 0 is the table's size byte) */
static const u8 TR_BOX_X[17] = { 16,  2, 2, 2, 2, 2, 2, 2, 2,   56, 56, 56, 56, 56, 56, 56, 56 };
static const u8 TR_BOX_Y[17] = { 16,  2, 6, 10, 14, 18, 22, 26, 30,   2, 6, 10, 14, 18, 22, 26, 30 };

/* line segments of the bracket per round: count, then count+1 points (x, y) in 8 pixel units, joined in a chain */
static const u8 ELE_1[16][7] = {
    {  2, 24,  3, 28,  3, 28,  5 },
    {  2, 24,  7, 28,  7, 28,  5 },
    {  2, 24, 11, 28, 11, 28, 13 },
    {  2, 24, 15, 28, 15, 28, 13 },
    {  2, 24, 19, 28, 19, 28, 21 },
    {  2, 24, 23, 28, 23, 28, 21 },
    {  2, 24, 27, 28, 27, 28, 29 },
    {  2, 24, 31, 28, 31, 28, 29 },
    {  2, 56,  3, 52,  3, 52,  5 },
    {  2, 56,  7, 52,  7, 52,  5 },
    {  2, 56, 11, 52, 11, 52, 13 },
    {  2, 56, 15, 52, 15, 52, 13 },
    {  2, 56, 19, 52, 19, 52, 21 },
    {  2, 56, 23, 52, 23, 52, 21 },
    {  2, 56, 27, 52, 27, 52, 29 },
    {  2, 56, 31, 52, 31, 52, 29 },
};
static const u8 ELE_2[8][7] = {
    {  2, 28,  5, 32,  5, 32,  9 },
    {  2, 28, 13, 32, 13, 32,  9 },
    {  2, 28, 21, 32, 21, 32, 25 },
    {  2, 28, 29, 32, 29, 32, 25 },
    {  2, 52,  5, 48,  5, 48,  9 },
    {  2, 52, 13, 48, 13, 48,  9 },
    {  2, 52, 21, 48, 21, 48, 25 },
    {  2, 52, 29, 48, 29, 48, 25 },
};
static const u8 ELE_3[4][7] = {
    {  2, 32,  9, 36,  9, 36, 17 },
    {  2, 32, 25, 36, 25, 36, 17 },
    {  2, 48,  9, 44,  9, 44, 17 },
    {  2, 48, 25, 44, 25, 44, 17 },
};
static const u8 ELE_4[1][7] = {
    {  1, 36, 17, 44, 17,  0,  0 },
};

static const u8 (*const ELE_TAB[4])[7] = { ELE_1, ELE_2, ELE_3, ELE_4 };
static const int ELE_MAX[4] = { 16, 8, 4, 1 };

/* ------------------------------------------------------------------ state (the DATA segment of WIDTOUR.ASM) */

static int g_level, g_link, g_kumi_cnt;                 /* TOUR_LEVEL, TOUR_LINK, TOUR_KUMI_CNT */
static u8  g_koh[9], g_otsu[9], g_kachi[9];             /* TOUR_KUMI_KOH_TBL / _OTSU_TBL / _KACHI_TBL ([0] = match count) */
static int g_team_koh, g_team_otsu, g_char_koh, g_char_otsu;
static int g_jyoutai;                                   /* 1 = koh won, 2 = otsu won, 3 = match start */
static u8  g_win[NENT + 1];                             /* TEAM_KACHIMAKE_TBL: 0 = not yet, 1 = won, 2 = lost */
static u8  g_entry[NENT];                               /* the entry table: character number of each entry */

static int g_ele_level = 1, g_ele_number = 1, g_ele_attr, g_ele_lineattr, g_ele_color1;
static u8  g_attr1[17], g_attr2[9], g_attr3[5], g_attr4[2];   /* ELE_A_1..4: [0] = element count, then one attribute each */
static u8 *const ATTR_TAB[4] = { g_attr1, g_attr2, g_attr3, g_attr4 };

/* ------------------------------------------------------------------ drawing */

/* PLOT_LINE: x1..y2 in 8 pixel units. Only vertical or horizontal lines can be drawn: x1 == x2 is vertical, anything
 * else is a horizontal line at y1. DLINEH / DLINEV: both ends inclusive, the width goes down (H) or to the right (V). */
static void plot_line(int x1, int y1, int x2, int y2)
{
    int X1 = x1 * 8, X2 = x2 * 8, Y1 = y1 * 8, Y2 = y2 * 8, w, col, t;
    if (X1 == X2) {
        if (Y1 >= Y2) { t = Y1; Y1 = Y2; Y2 = t; }
        Y1 -= 1; Y2 += 1;
        if (g_ele_lineattr == 1) { Y1 -= 2; Y2 += 2; X1 -= 3; w = 7; col = COL_WHITE; }
        else                     { X1 -= 1; w = 3; col = g_ele_color1; }
        gfx_box(X1, Y1, X1 + w - 1, Y2, col);
    } else {
        if (!(X1 < X2)) { t = X1; X1 = X2; X2 = t; }
        X1 -= 1;
        if (g_ele_lineattr == 1) { Y1 -= 3; w = 7; col = COL_WHITE; }
        else                     { Y1 -= 1; w = 3; col = g_ele_color1; }
        gfx_box(X1, Y1, X2, Y1 + w - 1, col);
    }
}

/* ELE_ATR_PUT / ELE_ATR_GET: 1 = out of range */
static int ele_atr_put(void)
{
    unsigned n = (u16)g_ele_number;
    if (g_ele_level < 1 || g_ele_level > 4) return 1;
    if (n > (unsigned)ELE_MAX[g_ele_level - 1]) return 1;
    ATTR_TAB[g_ele_level - 1][n] = (u8)g_ele_attr;       /* n = 0 overwrites the size byte, as the original does */
    return 0;
}

static int ele_atr_get(void)
{
    unsigned n = (u16)g_ele_number;
    if (g_ele_level < 1 || g_ele_level > 4) return 1;
    if (n > (unsigned)ELE_MAX[g_ele_level - 1]) return 1;
    g_ele_attr = ATTR_TAB[g_ele_level - 1][n];
    return 0;
}

/* ELE_PLOT: draw the segments of the current element */
static int ele_plot(void)
{
    const u8 *r;
    int i;
    if (g_ele_level < 1 || g_ele_level > 4) return 1;
    if (g_ele_number < 1 || g_ele_number > ELE_MAX[g_ele_level - 1]) return 1;
    r = ELE_TAB[g_ele_level - 1][g_ele_number - 1];
    for (i = 0; i < r[0]; i++)
        plot_line(r[1 + 2 * i], r[2 + 2 * i], r[3 + 2 * i], r[4 + 2 * i]);
    return 0;
}

/* ELE_ALL_PLOT_DSP: grey for an element that is off, red otherwise */
static void ele_all_plot_dsp(void)
{
    g_ele_color1 = (g_ele_attr == 0) ? COL_GREY : COL_RED;
    ele_plot();
}

/* ELE_ALL_PLOT: every element that is off in grey first, then every element that is on in red over it */
static void ele_all_plot(void)
{
    int lv, n;
    g_ele_lineattr = 0;
    for (lv = 1; lv <= 4; lv++)
        for (n = 1; n <= ELE_MAX[lv - 1]; n++) {
            g_ele_level = lv; g_ele_number = n;
            ele_atr_get();
            if (g_ele_attr == 0) ele_all_plot_dsp();
        }
    for (lv = 1; lv <= 4; lv++)
        for (n = 1; n <= ELE_MAX[lv - 1]; n++) {
            g_ele_level = lv; g_ele_number = n;
            ele_atr_get();
            if (g_ele_attr != 0) ele_all_plot_dsp();
        }
}

/* ELE_WHT_LINE_PLOT: every element, thick and white (the colour is not used with this line type) */
static void ele_wht_line_plot(void)
{
    int lv, n;
    g_ele_lineattr = 1;
    for (lv = 1; lv <= 4; lv++)
        for (n = 1; n <= ELE_MAX[lv - 1]; n++) {
            g_ele_level = lv; g_ele_number = n;
            ele_atr_get();
            ele_all_plot_dsp();
        }
}

/* ENTRY_NAME_BOX + NAME_PRINT: the frame (BASE_FLAME) at the entry's box, then the name printed with OR */
static void entry_name_disp(int num, const char *name)
{
    int col;
    if (num < 0 || num > NENT) return;
    wingrp_frame_normal(TR_BOX_X[num], TR_BOX_Y[num] * 8, BOX_XL, BOX_YL);
    col = (g_win[num] == 2) ? NAME_COL_LOST : NAME_COL;
    wingrp_text_or_col((TR_BOX_X[num] + 1) * 8, TR_BOX_Y[num] * 8 + 4, name, col);
}

/* BOXNOT with colour 1111b over the name box of a team, 2 pixels lower than the box (as ENTRY_TAG_BOX_SHOCK does) */
static void box_not(int team)
{
    int x, y, x0, x1, y0, y1;
    if (team < 0 || team > NENT) return;
    x0 = TR_BOX_X[team] * 8;
    x1 = (TR_BOX_X[team] + BOX_XL - 1) * 8 + 7;
    y0 = TR_BOX_Y[team] * 8 + 2;
    y1 = y0 + BOX_YL - 1;
    if (x0 < 0) x0 = 0;
    if (y0 < 0) y0 = 0;
    if (x1 >= GFX_W) x1 = GFX_W - 1;
    if (y1 >= GFX_H) y1 = GFX_H - 1;
    for (y = y0; y <= y1; y++)
        for (x = x0; x <= x1; x++) gfx_fb[y][x] ^= 15;
    gfx_dirty = 1;
}

/* ------------------------------------------------------------------ element attributes */

/* ELE_CLEAR */
static void ele_clear(void)
{
    int lv, i;
    for (lv = 0; lv < 4; lv++)
        for (i = 1; i <= ELE_MAX[lv]; i++) ATTR_TAB[lv][i] = 0;
}

/* ELE_CLR_SET: switch off the elements on the way of an entry that lost (the number arithmetic is the original's) */
static void ele_clr_set(void)
{
    int save = g_ele_number;
    g_ele_attr = 0;
    g_ele_level = 2;
    g_ele_number <<= 1;  ele_atr_put();
    g_ele_number--;      ele_atr_put();
    g_ele_level = 1;
    g_ele_number <<= 1;  g_ele_number--;  ele_atr_put();
    g_ele_number++;      ele_atr_put();
    g_ele_number++;      ele_atr_put();
    g_ele_number++;      ele_atr_put();
    g_ele_number = save;
}

/* ELE_SET: from TOUR_LEVEL, TOUR_LINK and TOUR_JYOUTAI (1 = koh won, 2 = otsu won, 3 = match start; anything else = 1) */
static void ele_set(void)
{
    g_ele_level = g_level;
    g_ele_number = g_link * 2 - 1;
    if (g_jyoutai == 3) {
        g_ele_attr = 1; ele_atr_put();
        g_ele_number++; ele_atr_put();
    } else if (g_jyoutai == 2) {
        g_ele_attr = 0; ele_atr_put();
        g_ele_number++;
        g_ele_attr = 1; ele_atr_put();
        if (g_ele_level == 2) {
            g_ele_number--;
            g_ele_level = 1;
            g_ele_attr = 0;
            g_ele_number <<= 1; ele_atr_put();
            g_ele_number--;     ele_atr_put();
        } else if (g_ele_level == 3) {
            g_ele_number--;
            ele_clr_set();
        }
    } else {
        g_ele_attr = 1; ele_atr_put();
        g_ele_number++;
        g_ele_attr = 0; ele_atr_put();
        if (g_ele_level == 2) {
            g_ele_level = 1;
            g_ele_attr = 0;
            g_ele_number <<= 1; ele_atr_put();
            g_ele_number--;     ele_atr_put();
        } else if (g_ele_level == 3) {
            ele_clr_set();
        }
    }
}

/* ------------------------------------------------------------------ pairings */

/* DAI_1_KUMI .. DAI_4_KUMI */
static void dai_kumi(int lv)
{
    int i;
    if (lv == 1) {
        g_kumi_cnt = 8; g_koh[0] = g_otsu[0] = 8;
        for (i = 1; i <= 8; i++) { g_koh[i] = (u8)(2 * i - 1); g_otsu[i] = (u8)(2 * i); }
        g_kachi[0] = 8;
    } else if (lv == 2) {
        g_kumi_cnt = 4; g_koh[0] = g_otsu[0] = 4;
        for (i = 1; i <= 4; i++) { g_koh[i] = g_kachi[2 * i - 1]; g_otsu[i] = g_kachi[2 * i]; }
        g_kachi[0] = 4;
    } else if (lv == 3) {
        g_kumi_cnt = 2; g_koh[0] = g_otsu[0] = 2;
        g_koh[1] = g_kachi[1]; g_otsu[1] = g_kachi[2];
        g_koh[2] = g_kachi[3]; g_otsu[2] = g_kachi[4];
        g_kachi[0] = 2;
    } else {
        g_kumi_cnt = 1; g_koh[0] = g_otsu[0] = 1;
        g_koh[1] = g_kachi[1]; g_otsu[1] = g_kachi[2];
        g_kachi[0] = 1;
    }
}

/* KUMIAWASE: 0 = ok, 1 = the round is out of range (tables untouched) */
static int kumiawase(void)
{
    if (g_level < 1 || g_level > 4) return 1;
    dai_kumi(g_level);
    return 0;
}

/* TOURNAMENT_SETUP */
static void tournament_setup(void)
{
    int i;
    g_link = 1;
    for (i = 0; i < g_kumi_cnt; i++) {
        g_jyoutai = 3;
        ele_set();
        g_link++;
    }
    ele_all_plot();
}

static int entry_char(int team)
{
    return (team >= 1 && team <= NENT) ? g_entry[team - 1] : 0;
}

/* KUMI_TAG: 0 = ok, 1 = TOUR_LINK is out of range */
static int kumi_tag(void)
{
    unsigned l = (u16)g_link;
    if (l > (unsigned)g_kumi_cnt || l > 8) return 1;
    g_team_koh = g_koh[l];
    g_team_otsu = g_otsu[l];
    g_char_koh = entry_char(g_team_koh);
    g_char_otsu = entry_char(g_team_otsu);
    return 0;
}

/* KUMI_TAG_VICTORY */
static void kumi_tag_victory(void)
{
    unsigned l = (u16)g_link;
    int koh, otsu;
    if (l > 8) return;
    koh = g_koh[l]; otsu = g_otsu[l];
    if (g_jyoutai == 2) { g_kachi[l] = (u8)otsu; if (koh <= NENT) g_win[koh] = 2; if (otsu <= NENT) g_win[otsu] = 1; }
    else                { g_kachi[l] = (u8)koh;  if (koh <= NENT) g_win[koh] = 1; if (otsu <= NENT) g_win[otsu] = 2; }
}

/* TOUR_SCH_FIGHT: the match of a character. Returns the match number (0 = none); *opp = the opponent's character */
static int sch_fight(int fighter, int *opp)
{
    int si, cnt;
    u8 dl = (u8)fighter;
    cnt = g_koh[0];
    for (si = 1; si <= cnt && si <= 8; si++)
        if (dl == entry_char(g_koh[si])) { *opp = entry_char(g_otsu[si]); return si; }
    cnt = g_otsu[0];
    for (si = 1; si <= cnt && si <= 8; si++)
        if (dl == entry_char(g_otsu[si])) { *opp = entry_char(g_koh[si]); return si; }
    return 0;
}

/* ------------------------------------------------------------------ WWTOUR */

static void p_WWTOUR(void)
{
    int fn = (u16)R_AX, bx = (s16)R_BX, cx = (s16)R_CX, dx = (s16)R_DX;
    int k, n;
    switch (fn) {
    case 1:     /* TOUR_START: ELE_CLEAR, TOUR_CLEAR */
        ele_clear();
        for (k = 1; k <= NENT; k++) g_win[k] = 0;
        break;
    case 2:     /* TOUR_SHOW */
        g_level = bx; g_link = cx; g_jyoutai = dx;
        ele_set();
        ele_all_plot();
        break;
    case 3:     /* TOUR_NAME */
        entry_name_disp(bx, bb_str((u16)cx));
        break;
    case 4:     /* TOUR_CHAR_SET */
        if ((unsigned)(u16)(bx - 1) < (unsigned)NENT) g_entry[bx - 1] = (u8)cx;
        break;
    case 5:     /* TOUR_KICKOFF */
        g_level = bx;
        kumiawase();
        tournament_setup();
        R_AX = (s16)g_kumi_cnt;
        break;
    case 6:     /* TOUR_1GET */
        g_link = bx;
        kumi_tag();
        R_CX = (s16)g_team_koh;
        R_DX = (s16)g_team_otsu;
        R_SI = (s16)g_char_koh;
        R_DI = (s16)g_char_otsu;
        if (g_char_koh == CHAR_MUSUME)       R_AX = 1;
        else if (g_char_otsu == CHAR_MUSUME) R_AX = 2;
        else                                 R_AX = 0;
        break;
    case 7:     /* TOUR_1SHOCK */
        for (k = 0; k < 4; k++) {
            box_not(g_team_koh);
            box_not(g_team_otsu);
            prims_wait_ticks(SHOCK_WAIT);
        }
        break;
    case 8:     /* TOUR_1END */
        g_jyoutai = bx; g_level = cx; g_link = dx;
        kumi_tag_victory();
        ele_set();
        ele_all_plot();
        break;
    case 9:     /* TOUR_OFFSIDE */
        if (g_jyoutai == 2) { R_SI = (s16)g_char_otsu; R_DI = (s16)g_char_koh; }
        else                { R_SI = (s16)g_char_koh;  R_DI = (s16)g_char_otsu; }
        R_AX = 1;
        break;
    case 10:    /* TOUR_CHAR_GET */
        R_CX = ((unsigned)(u16)(bx - 1) < (unsigned)NENT) ? (s16)g_entry[bx - 1] : 0;
        break;
    case 11:    /* TOUR_REDRAW */
        ele_all_plot();
        break;
    case 12:    /* TOUR_SCH_FIGHT */
        n = 0;
        k = sch_fight(bx & 0xFF, &n);
        R_AX = (s16)(k ? 1 : 0);
        R_BX = (s16)k;
        R_CX = (s16)(k ? n : 0);
        break;
    case 13:    /* TOUR_KZ_REDRAW */
        ele_wht_line_plot();
        break;
    default:
        break;
    }
}

static const PrimEntry TABLE[] = {
    { "WWTOUR", p_WWTOUR },
    { NULL, NULL }
};

void tour_init(void)
{
    g_attr1[0] = 16; g_attr2[0] = 8; g_attr3[0] = 4; g_attr4[0] = 1;
    g_win[0] = NENT;
    symtab_bind(TABLE);
}
