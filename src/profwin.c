/* profwin.c - the profile window (WWPROF). See profwin.h.
 *
 * What the original does
 *  - WWPROF(f) calls the f-th routine of JMP_PROF (BBCTOOL3.ASM); a number above 8 or 0 does nothing.
 *      1 WIDPROF_SET   load FXPROF, put the frame at the profile base (column 60, row 0) and the gold unit mark, then ALL_SHOW
 *      2 WIDPROF_SHOW  ALL_SHOW again (no frame)
 *      3 WIDPROF_GOLD  the money only            4 WIDPROF_AGE  the age only
 *      5..8            the RPG variant: money, HP, MP, equipment icons at fixed places of the RPG window
 *  - ALL_SHOW draws: first name and family name (centred in 16 columns, colour 1), the guardian star icon (ICON 88 + star)
 *    and the blood type (FXBLOOD, masked), the health text on a cleared 16 x 16 box, the money (7 digits of FXNUM), the age
 *    (two digits of FXMIDN), the two equipment icons (or the empty cover FXCOVER 0), the three status icons (sick 102, delinquent
 *    101, love 103, or the cover FXCOVER 1) and the body sizes (value / 100, three or two digits each).
 *  - PUT_NUMBER clears its box (digits x 16 rows, colour 0) and draws the last digits of the 32 bit value with leading zeros blank.
 *    A negative high word takes the signed text of the LOW word only (SIGSTR on AX), as in the source.
 *  - Positions are in byte columns (8 px) for x and pixels for y, offsets from the profile base as in WINDOWS.INC / PICTUER.ASM.
 * Deviations
 *  - The star icon is ICON 88..97 = ICON88, which is compiled into PM2.EXE (see icon88_load), not a library member.
 *  - A name longer than 16 columns starts at the left edge of its field (the source would wrap the 16 bit shift).
 *  - The PC-98 second-page copy in WIDPROF_R_* (VRM98 bank flip, only when MFLAG_MY is the PC9801) is not done: this is the DOS/V build.
 *  - The pictures are read on first use and kept.
 *  - HP and MP are cut to 999 as in PARA_UP_CUT (signed compare).
 * Not verified: nothing compiled into a running game; positions follow the source constants, not looked at on screen.
 */
#include "profwin.h"
#include "bb.h"
#include "fs.h"
#include "game.h"
#include "gfx.h"
#include "helpers.h"
#include "loadscr.h"
#include "log.h"
#include "pt1.h"
#include "symtab.h"
#include "wingrp.h"

enum {
    BASE_X0 = 60, BASE_Y0 = 0,
    FS_NAME_X = 2, FS_NAME_Y = 9, FM_NAME_X = 2, FM_NAME_Y = 26,
    STAR_X = 5, STAR_Y = 54, HEALTH_X = 2, HEALTH_Y = 132,
    AGE_X = 1, AGE_Y = 64, GOLD_X = 10, GOLD_Y = 70, UNIT_X = 10 + 7, UNIT_Y = 70,
    ICON_X = 0, ICON_Y = 93, BODY_X = 2, BODY_Y = 150,
    ICON_SICK = 102, ICON_DELINQ = 101, ICON_LOVE = 103
};

typedef struct { Bank b; int ok; } Pic;
static Pic g_prof, g_num, g_mid, g_unit, g_cover, g_blood, g_icon;
static int g_base_x = BASE_X0, g_base_y = BASE_Y0;

static s16 *V_BLOOD, *V_STAR, *V_AGE, *V_GOLD, *V_EQUIP, *V_ARMS, *V_SICK, *V_DELINQ, *V_LOVE;
static s16 *V_HEIGHT, *V_WEIGHT, *V_BUST, *V_WAIST, *V_HIP, *V_HP, *V_MP;
static const Sym *S_HEALTH;
static s16 g_zero[2];

static s16 *var(const char *name)
{
    const Sym *s = symtab_find(name);
    if (s && s->is_data && s->size >= 1) return &g_var[s->addr];
    plog("profwin: variable %s not found", name);
    return g_zero;
}

static int pic_load(Pic *p, const char *name)
{
    char fn[24];
    u32 n = 0;
    u8 *d;
    if (p->ok) return 1;
    snprintf(fn, sizeof(fn), "%s.PT1", name);
    d = fs_read(fn, &n);
    if (!d) { plog("profwin: %s not found", fn); return 0; }
    if (bank_append(&p->b, d, n) == 0) p->ok = 1;
    free(d);
    return p->ok;
}

/* put raw record rec at byte column xb, pixel row y (PATTAN_PTX; MASK_PTX with masked) */
static void pic_put(Pic *p, int rec, int xb, int y, int masked)
{
    const Pat *pt;
    if (!p->ok) return;
    pt = bank_rec_pat(&p->b, rec);
    if (pt && pt->pix) gfx_put(pt, xb * 8, y, masked && pt->mask != NULL);
}

static void load_all(void)
{
    pic_load(&g_prof, "FXPROF");
    pic_load(&g_num, "FXNUM");
    pic_load(&g_mid, "FXMIDN");
    pic_load(&g_unit, "FXUNIT");
    pic_load(&g_cover, "FXCOVER");
    pic_load(&g_blood, "FXBLOOD");
}

/* ICON88.PT1 (the ten guardian star icons, 88..97) is not a library member: PATTAN.ASM compiles it into PM2.EXE (DATBIN segment,
 * ICON88.INC, bank 100): ten 32 x 32 image records (type 2, origin 0,0, 4 columns wide) back to back. Found by that header
 * and a chain of exactly ten such records. */
static Pic g_icon88;
static int g_icon88_tried;
static int icon88_load(void)
{
    u32 n = 0, i, off;
    int recs;
    u8 *d;
    if (g_icon88.ok) return 1;
    if (g_icon88_tried) return 0;
    g_icon88_tried = 1;
    d = fs_read_loose("PM2.EXE", &n);
    if (!d) { plog("profwin: PM2.EXE not found, no star icons"); return 0; }
    for (i = 0; i + 12 <= n && !g_icon88.ok; i++) {
        if (d[i] != 2 || d[i + 1] || d[i + 2] || d[i + 3] || d[i + 4] || d[i + 5] || d[i + 6] != 4 || d[i + 7] || d[i + 8] != 32 || d[i + 9]) continue;
        off = i; recs = 0;
        while (recs < 10 && off + 12 <= n) {
            u32 csz = (u32)(d[off + 10] | (d[off + 11] << 8));
            if (d[off] != 2 || d[off + 6] != 4 || d[off + 8] != 32 || csz == 0 || off + 12 + csz > n) break;
            off += 12 + csz; recs++;
        }
        if (recs == 10 && bank_append(&g_icon88.b, d + i, off - i) == 0 && g_icon88.b.npat == 10) g_icon88.ok = 1;
        else bank_clear(&g_icon88.b);
    }
    free(d);
    plog("profwin: ICON88 %s", g_icon88.ok ? "found in PM2.EXE" : "NOT FOUND in PM2.EXE");
    return g_icon88.ok;
}

/* ICON.ASM ICON_PUT: icon number -> record of ICON.PT1; 88..97 = record icon - 88 of ICON88; 0 draws nothing */
static void icon_put(int icon, int xb, int y)
{
    int rec;
    if (icon <= 0) return;
    if (icon >= 98) rec = icon - 98 + 87;
    else if (icon >= 88) {
        if (icon <= 97 && icon88_load()) pic_put(&g_icon88, icon - 88, xb, y, 0);
        return;
    }
    else rec = icon - 1;
    if (!pic_load(&g_icon, "ICON")) return;
    pic_put(&g_icon, rec, xb, y, 0);
}

/* PROFILE_ICON_PUT: the icon, or the empty cover (FXCOVER record 'cover') when the number is 0 */
static void profile_icon_put(int icon, int cover, int xb, int y)
{
    if (icon == 0) pic_put(&g_cover, cover, xb, y, 0);
    else icon_put(icon, xb, y);
}

/* PUT_NUMBER: value is the 32 bit DX:AX, len = characters (columns) */
static void put_number(int xb, int y, s32 value, int len)
{
    char s[16], t[16];
    const char *p;
    int i, n = len, x = xb, tl;
    gfx_box(xb * 8, y, (xb + len) * 8 - 1, y + 15, 0);
    if (value < 0) {
        int lo = (s16)(u16)((u32)value & 0xFFFFu);          /* SIGSTR of AX only */
        snprintf(s, sizeof(s), "%d", lo);
        tl = (int)strlen(s);
        if (n > tl) { x += n - tl; n = tl; }
        p = s + tl - n;
    } else {
        snprintf(t, sizeof(t), "%010u", (unsigned)value);
        for (i = 0; i < 9 && t[i] == '0'; i++) t[i] = ' ';  /* STRZTS keeps the last digit */
        p = t + 10 - n;
    }
    for (i = 0; i < n; i++, x++) {
        char c = p[i];
        if (c == '-') gfx_box(x * 8, y + 6, x * 8 + 6, y + 7, 3);     /* DLINEH: 2 rows, colour 3 */
        else if (c >= '0' && c <= '9') pic_put(&g_num, c - '0', x, y, 0);
    }
}

/* PUT_NUMBER_100DIV */
static void put_number_100(int xb, int y, int value, int len)
{
    put_number(xb, y, (s32)((u16)value / 100u), len);
}

/* PUT_MIDNUM: the last len digits in the mid size font, blank places cleared (2 columns each) */
static void put_midnum(int xb, int y, int value, int len)
{
    char t[8];
    int i;
    snprintf(t, sizeof(t), "%05u", (unsigned)(u16)value);
    for (i = 0; i < 4 && t[i] == '0'; i++) t[i] = ' ';
    for (i = 0; i < len; i++, xb += 2) {
        char c = t[5 - len + i];
        if (c > ' ') pic_put(&g_mid, c - '0', xb, y, 0);
        else gfx_box(xb * 8, y, (xb + 2) * 8 - 1, y + 15, 0);
    }
}

/* name centred in 16 columns; length up to the first space (STRLENSPZ) */
static void put_name(const char *s, int dx, int dy)
{
    int n = 0, col;
    while (n < 256 && (unsigned char)s[n] > 0x20) n++;
    col = (n >= 16) ? 0 : (16 - n) >> 1;
    wingrp_text_or_col((g_base_x + dx + col) * 8, g_base_y + dy, s, 1);
}

/* ------------------------------------------------------------------ pieces of the window */

static void p_gold(void)
{
    s32 g = (s32)((u32)(u16)V_GOLD[0] | ((u32)(u16)V_GOLD[1] << 16));
    put_number(g_base_x + GOLD_X, g_base_y + GOLD_Y, g, 7);
}

static void p_age(void)
{
    unsigned a = (unsigned)(u16)*V_AGE;
    int x = g_base_x + AGE_X, y = g_base_y + AGE_Y;
    unsigned tens = a / 10u, ones = a % 10u;
    if (tens < 10) pic_put(&g_mid, (int)tens, x, y, 0);
    if (ones < 10) pic_put(&g_mid, (int)ones, x + 2, y, 0);
}

static void all_show(void)
{
    const char *h = S_HEALTH ? game_strvar(S_HEALTH->addr) : NULL;
    int x, y;

    put_name(host_name_first(), FS_NAME_X, FS_NAME_Y);
    put_name(host_name_family(), FM_NAME_X, FM_NAME_Y);

    /* star icon (ICON 88 + star: not in the data) and blood type */
    x = g_base_x + STAR_X; y = g_base_y + STAR_Y;
    icon_put((int)(u16)*V_STAR + 88, x, y);
    pic_put(&g_blood, ((u16)*V_BLOOD & 3u) * 2, x, y, 1);

    /* health care text on a cleared box */
    x = g_base_x + HEALTH_X; y = g_base_y + HEALTH_Y;
    gfx_box(x * 8, y, (x + 16) * 8 - 1, y + 15, 0);
    wingrp_text_or_col(x * 8, y, h ? h : "", 1);

    p_gold();
    p_age();

    x = g_base_x + ICON_X; y = g_base_y + ICON_Y;
    profile_icon_put(*V_EQUIP, 0, x, y);
    profile_icon_put(*V_ARMS, 0, x + 4, y);

    x = g_base_x + ICON_X + 8;
    profile_icon_put(*V_SICK ? ICON_SICK : 0, 1, x, y);
    profile_icon_put(*V_DELINQ ? ICON_DELINQ : 0, 1, x + 4, y);
    profile_icon_put(*V_LOVE ? ICON_LOVE : 0, 1, x + 8, y);

    x = g_base_x + BODY_X; y = g_base_y + BODY_Y;
    if (helpers_imperial()) {
        /* DOS build, imperial: height as feet and inches (4' 6"), then the weight in pounds. The values come through the
         * same CVT_LENGTH / CVT_WEIGHT arithmetic as the scripts use (cm * 39 / 100, kg * 221 / 100). Column layout
         * approximated from a screenshot: height 5 columns, weight 3 columns right after it. */
        unsigned in = (unsigned)((((u32)(u16)*V_HEIGHT * 39u) / 100u) / 100u);
        char hb[12];
        int k;
        gfx_box(x * 8, y, (x + 5) * 8 - 1, y + 15, 0);
        snprintf(hb, sizeof(hb), "%u' %2u\"", in / 12, in % 12);
        for (k = 0; hb[k] && k < 5; k++) {
            char c = hb[k];
            if (c >= '0' && c <= '9') pic_put(&g_num, c - '0', x + k, y, 0);
            else if (c != ' ') { char t[2]; t[0] = c; t[1] = 0; gfx_text((x + k) * 8, y, t, 15, 0); }
        }
        x += 5;  put_number_100(x, y, (int)(((u32)(u16)*V_WEIGHT * 221u) / 100u), 3);
        x += 4;
        put_number_100(x, y, (int)(((u32)(u16)*V_BUST * 39u) / 100u), 2);
        x += 3;  put_number_100(x, y, (int)(((u32)(u16)*V_WAIST * 39u) / 100u), 2);
        x += 3;  put_number_100(x, y, (int)(((u32)(u16)*V_HIP * 39u) / 100u), 2);
        return;
    }
    put_number_100(x, y, *V_HEIGHT, 3);
    x += 4;  put_number_100(x, y, *V_WEIGHT, 3);
    x += 5;                                    /* then the narrower fields: 2 characters each */
    put_number_100(x, y, *V_BUST, 2);
    x += 3;  put_number_100(x, y, *V_WAIST, 2);
    x += 3;  put_number_100(x, y, *V_HIP, 2);
}

/* ------------------------------------------------------------------ WWPROF */

static void prof_set(void)
{
    loadscr_release();
    load_all();
    pic_put(&g_prof, 0, g_base_x, g_base_y, 0);                      /* PT_PROFILE_FRM */
    pic_put(&g_unit, 0, g_base_x + UNIT_X, g_base_y + UNIT_Y, 0);    /* PT_P_UNIT 0 = gold */
    all_show();
}

static void p_WWPROF(void)
{
    int v = (u16)R_AX;
    int hp, mp;
    load_all();
    switch (v) {
    case 1: prof_set(); break;
    case 2: all_show(); break;
    case 3: p_gold(); break;
    case 4: p_age(); break;
    case 5: {                                                        /* PT_RPGPROF_GOLD */
        s32 g = (s32)((u32)(u16)V_GOLD[0] | ((u32)(u16)V_GOLD[1] << 16));
        put_number(70, 107, g, 7);
    } break;
    case 6: hp = *V_HP; if (hp > 999) hp = 999; put_midnum(65, 87, hp, 3); break;
    case 7: mp = *V_MP; if (mp > 999) mp = 999; put_midnum(73, 87, mp, 3); break;
    case 8:                                                          /* PT_RPGPROF_ARMS_ICON */
        profile_icon_put(*V_EQUIP, 0, 68, 136);
        profile_icon_put(*V_ARMS, 0, 72, 136);
        break;
    default: break;                                                  /* 0 and above 8: the jump table is skipped */
    }
}

static const PrimEntry TABLE[] = {
    { "WWPROF", p_WWPROF },
    { NULL, NULL }
};

void profwin_init(void)
{
    V_BLOOD = var("P_BLOOD");   V_STAR = var("P_SYUGOSEI"); V_AGE = var("P_NENREI");
    V_GOLD = var("GOLD_GIRL");  V_EQUIP = var("EQUIP_ICON"); V_ARMS = var("ARMS_ICON");
    V_SICK = var("FLAG_BYOUKI"); V_DELINQ = var("FLAG_HIKOUKA"); V_LOVE = var("FLAG_RENAI");
    V_HEIGHT = var("P_SHINCHO"); V_WEIGHT = var("P_TAIJYU"); V_BUST = var("P_BUST");
    V_WAIST = var("P_WAIST");   V_HIP = var("P_HIP");
    V_HP = var("W_HP");         V_MP = var("W_MP");
    S_HEALTH = symtab_find("S_HEALTH_CARE");
    if (S_HEALTH && !S_HEALTH->is_data) S_HEALTH = NULL;
    symtab_bind(TABLE);
}
