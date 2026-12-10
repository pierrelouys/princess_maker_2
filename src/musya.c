/* musya.c - the warrior pilgrimage (musha shugyo, "RPG") map window: WWMUSYA. See musya.h.
 *
 * In the original, WWMUSYA (KOSO4/WIDMUSYA.ASM) is a thin wrapper that keeps the parameters and calls the child program
 * MUSYAE.COM (KOSO7: MUSYAE.ASM function entry, VIEWMAP.ASM the map engine). Both are one module here.
 *
 * STAGE 1 (this file today): the wrapper state machine, loading of the map / attribute / chip bank files, the map
 * parameters per map type, the day and night palettes, and the view: 28 x 24 chips of 16 x 16 pixels at (64, 8), made of
 * the background chip, the mask chip overlay, the girl (2 x 3 chips of bank 5) and the water animation swap.
 * Source routines followed: WIDMUSYA.ASM MUSYA_START, MUSYA_TIME, MUSYA_RELOC, MUSYA_REDRAW, MUSYA_RELOAD, MUSYA_MAPSET,
 *  MAP_PARA_SET, MUSYA_GIRLDIR, MUSYA_STATUS, MUSYA_DAY_NIGHT, PALET_DAYLIGHT, PALET_NIGHT, MUSYA_TIMEREAD, MUSYA_TIMECLEAR,
 *  tables TBL_MAP_SIZE_X.., TBL_ANIME_XCHG_.., TBL_PALET_DAY / NIGHT; MUSYAE.ASM FUNCTION_ENTRY, ALL_LOAD;
 *  VIEWMAP.ASM MAP_SETING, MAP_RELOAD, MAP_MAP_RELOAD, MAP_STRAT, MAP_REDRAW, VIEW_DRAW, VIEW_DRAW_BG, PUT_VIEW_GET,
 *  PUT_ATTR_GET, PUT_VIEW_ANIME, PUT_GIRL_ANIME, VIEW_D_ALL, BUFF_SET_CHIP, BUFF_SET_MASK_CHIP, BUFF_SET_CHAR,
 *  BUFF_SET_CHR_EF, BUFF_MASK, PUT_CHIP, GIRL_TBL.
 *
 * Chip format (PUT_CHIP_VGA): 128 bytes = 16 x 16 pixels, 4 planes of 32 bytes (16 rows x 2 bytes, MSB is the left pixel);
 * plane 0 is colour bit 0. A bank file is 128 chips (16384 bytes). Chip word: bits 0..6 chip, 7..9 bank, 10..15 mask chip
 * (bank 4: pattern at n * 128, mask at n * 128 + 8192). Second (character) word: chip bits 0..6, bank 8..10 (the girl is
 * bank 5; pattern chips 0..47, their masks at +6144), bits 11..14 effect chip (bank 5 chip 96 + n, mask +2048), bit 15 =
 * the mask chip draws over the character.
 *
 * Everything of WWMUSYA 1..24 is ported now (camp 14, marsh depth, the west map palette pulse and the camp walk mode were the last).
 * Walking (3) is ported (see below); the effects (4: all 15 variants, see map_efc), the map shift (13) and the map edits (19, see map_editer) are ported.
 *
 * Not verified in the game: nothing here was run on the target. See tools/musya_harness.c for a host render.
 */
#include "musya.h"
#include "bb.h"
#include "fs.h"
#include "game.h"
#include "gfx.h"
#include "loadscr.h"
#include "platform.h"
#include "pointer.h"
#include "prims.h"
#include "log.h"
#include "symtab.h"

enum {
    VIEW_W = 28, VIEW_H = 24,                 /* VIEW_SIZE_X / _Y, in chips */
    VIEW_X = 8 * 8, VIEW_Y = 8,               /* VIEW_LOC_X (8 columns) / VIEW_LOC_Y, in pixels */
    CHIP_BYTES = 128, BANK_BYTES = 16384, NBANK = 8,
    BANK_MASK = 4, BANK_GIRL = 5,
    MASK_OFS = 32 * 16 * 4 * 4,               /* MASK_CHP1_OFST: mask of a bank 4 chip */
    CHAR_MASK_OFS = 32 * 16 * 4 * 3,          /* CHAR_MASK_CHP_OFST */
    CHAR_EF_OFS = 32 * 16 * 4,                /* CHAR_MASK2EF_OFST */
    NMAP = 6, NEDIT = 10
};

/* WIDMUSYA.ASM tables, index = map type - 1 (1 East, 2 West, 3 South, 4 North 1, 5 North 2, 6 North 3) */
static const int T_SIZE_X[NMAP] = { 200, 200, 160, 160, 160, 40 };
static const int T_SIZE_Y[NMAP] = { 100, 100, 160, 80, 96, 104 };
static const u16 T_ANM1[NMAP] = { 0x180, 0x180, 0x180, 0, 0, 0x180 };
static const u16 T_ANE1[NMAP] = { 0x181, 0x19F, 0x1BF, 0, 0, 0x181 };
static const u16 T_ANM2[NMAP] = { 0x1C0, 0x1C0, 0x1C0, 0, 0, 0x1C0 };
static const u16 T_ANE2[NMAP] = { 0x1C1, 0x1DF, 0x1FF, 0, 0, 0x1C1 };
static const u16 T_ANM3[NMAP] = { 0x190, 0, 0x300, 0, 0, 0 };
static const u16 T_ANE3[NMAP] = { 0x191, 0, 0x31F, 0, 0, 0 };
static const u16 T_ANM4[NMAP] = { 0x1D0, 0, 0x340, 0, 0, 0 };
static const u16 T_ANE4[NMAP] = { 0x1D1, 0, 0x35F, 0, 0, 0 };
static const int T_PAL_DAY[NMAP]   = { 1, 2, 3, 4, 4, 4 };
static const int T_PAL_NIGHT[NMAP] = { 5, 6, 7, 8, 8, 4 };
static const char T_DIR[NMAP][3] = { "E0", "W0", "S0", "N1", "N2", "N3" };      /* TBL_MAPDIR */

/* GIRL_TBL: start pattern of direction * 2 + anime number is 2 * that, bank 5 */
#define GIRL_WORD(dir, num) ((u16)((((dir) * 2 + (num)) * 2) | (BANK_GIRL << 8)))

typedef struct {
    int type;                       /* map type 1..6, 0 = nothing loaded */
    int size_x, size_y;
    int loc_x, loc_y;               /* map location of the view */
    int girl_x, girl_y;             /* girl location inside the view, in chips */
    int bank_sw;                    /* LD_BNK_SW_FLG */
    int girl_dir, girl_anm;         /* 0 front, 1 back, 2 left, 3 right */
    int walk_mode;                  /* 0 walk, 1 camp */
    int anime_cnt;                  /* ANIME_CNT */
    int time_day, time_night;       /* TIME_DAYLIGHT / TIME_NIGHT, ticks */
    int time_left;                  /* NOW_CHILD_PRO_TIME */
    int falls_len;
    int syugo;                      /* guardian star */
    u8  edit[NEDIT];                /* TBL_EDIT_FUNC */
    u16 *map;                       /* size_x * size_y chip words */
    u8  *attr;                      /* size_x * size_y attribute bytes */
    u8  *bank[NBANK];               /* 16384 bytes each, NULL = file not found */
} Musya;

static Musya M;
static u16 g_view[VIEW_W * VIEW_H][2];     /* PUT_VIEW_TBL: background chip, character chip */
static u8  g_vattr[VIEW_W * VIEW_H];       /* PUT_ATTR_TBL */
static int g_noted_mask;                   /* log each missing piece once */

static void note_once(int bit, const char *what)
{
    if (g_noted_mask & bit) return;
    g_noted_mask |= bit;
    plog("musya: %s is not ported yet", what);
}

/* ---------------------------------------------------------------- loading */

static int type_ok(int t) { return t >= 1 && t <= NMAP; }

static void free_banks(void)
{
    int i;
    for (i = 0; i < NBANK; i++) { free(M.bank[i]); M.bank[i] = NULL; }
}

static void free_all(void)
{
    free_banks();
    free(M.map);  M.map = NULL;
    free(M.attr); M.attr = NULL;
}

/* MAP_RELOAD: the bank files selected by the switch bits (bank 5 is the camp bank in camp mode) */
static void load_banks(void)
{
    int i;
    char nm[16];
    for (i = 0; i < 7; i++) {
        u32 n = 0;
        u8 *d;
        if (!(M.bank_sw & (1 << i))) continue;
        if (i == BANK_GIRL && M.walk_mode == 1) snprintf(nm, sizeof nm, "CIPC05.BNK");
        else snprintf(nm, sizeof nm, "CIP%s%d.BNK", T_DIR[M.type - 1], i);
        d = fs_read(nm, &n);
        free(M.bank[i]);
        M.bank[i] = NULL;
        if (!d) { plog("musya: %s not found", nm); continue; }
        if (n < BANK_BYTES) {                                   /* short file: pad with blank chips */
            u8 *p = (u8 *)calloc(1, BANK_BYTES);
            if (p) { memcpy(p, d, n); free(d); d = p; }
        }
        M.bank[i] = d;
    }
}

static void map_editer(void);

/* MAP_MAP_RELOAD: the chip map; MAP_RELOAD: the attributes */
static void load_map(void)
{
    char nm[16];
    u32 n = 0, want = (u32)M.size_x * (u32)M.size_y;
    u8 *d;
    free(M.map);  M.map = NULL;
    free(M.attr); M.attr = NULL;
    M.map  = (u16 *)calloc(want, 2);
    M.attr = (u8 *)calloc(want, 1);
    snprintf(nm, sizeof nm, "MAP%s0.ATR", T_DIR[M.type - 1]);
    d = fs_read(nm, &n);
    if (d) { memcpy(M.attr, d, n < want ? n : want); free(d); } else plog("musya: %s not found", nm);
    snprintf(nm, sizeof nm, "MAP%s0.MAP", T_DIR[M.type - 1]);
    d = fs_read(nm, &n);
    if (d) {
        u32 i;
        for (i = 0; i < want && 2 * i + 1 < n; i++) M.map[i] = (u16)(d[2 * i] | (d[2 * i + 1] << 8));
        free(d);
    } else plog("musya: %s not found", nm);
    map_editer();                                                /* MAP_EDITER after the load */
}

/* MAP_SETING + ALL_LOAD + MAP_PARA_SET */
static int load_all(int type, int bank_sw)
{
    if (!type_ok(type)) { plog("musya: map type %d is not 1..6", type); return -1; }
    M.type = type;
    M.size_x = T_SIZE_X[type - 1];
    M.size_y = T_SIZE_Y[type - 1];
    M.bank_sw = bank_sw;
    free_banks();
    load_banks();
    load_map();
    return 0;
}

/* ---------------------------------------------------------------- chip drawing */

/* buf is one chip in planar form (4 x 32 bytes) */
static void buf_chip(u8 *buf, unsigned word)
{
    const u8 *b = M.bank[(word >> 7) & 7];
    if (b) memcpy(buf, b + (word & 127) * CHIP_BYTES, CHIP_BYTES);
    else memset(buf, 0, CHIP_BYTES);
}

/* BUFF_MASK: buf = (buf AND mask) OR pattern */
static void buf_mask(u8 *buf, const u8 *pat, const u8 *mask)
{
    int i;
    if (!pat || !mask) return;
    for (i = 0; i < CHIP_BYTES; i++) buf[i] = (u8)((buf[i] & mask[i]) | pat[i]);
}

static void buf_mask_chip(u8 *buf, unsigned dx)                  /* BUFF_SET_MASK_CHIP */
{
    const u8 *b = M.bank[BANK_MASK];
    unsigned n = (dx & 0xFC00u) >> 10;
    if (b) buf_mask(buf, b + n * CHIP_BYTES, b + n * CHIP_BYTES + MASK_OFS);
}

static void buf_char(u8 *buf, unsigned ax)                       /* BUFF_SET_CHAR + BUFF_SET_CHR_EF */
{
    const u8 *b = M.bank[(ax >> 8) & 7];
    if (b) {
        const u8 *p = b + (ax & 0x7F) * CHIP_BYTES;
        buf_mask(buf, p, p + CHAR_MASK_OFS);
    }
    if (ax & 0x7800u) {
        const u8 *g = M.bank[BANK_GIRL];
        if (g) {
            const u8 *p = g + (96 + ((ax >> 11) & 0xF)) * CHIP_BYTES;
            buf_mask(buf, p, p + CHAR_EF_OFS);
        }
    }
}

static void put_buf(const u8 *buf, int px, int py)               /* PUT_BUFFER: planar to the 8 bit screen */
{
    int y, x, p;
    u8 pix[16 * 16];
    Pat pt;
    for (y = 0; y < 16; y++) {
        for (x = 0; x < 16; x++) {
            int c = 0, bit = 7 - (x & 7), by = y * 2 + (x >> 3);
            for (p = 0; p < 4; p++) c |= ((buf[p * 32 + by] >> bit) & 1) << p;
            pix[y * 16 + x] = (u8)c;
        }
    }
    memset(&pt, 0, sizeof pt);
    pt.wb = 2; pt.h = 16; pt.pix = pix;
    gfx_put(&pt, px, py, 0);
}

/* VIEW_D_ALL. Like the original it only draws the chips that differ from the ones on the screen (NOW_VIEW_TBL);
 * g_shown_ok = 0 forces a full draw (the original clears the table in MAP_STRAT). */
static u16 g_shown[VIEW_W * VIEW_H][2];
static int g_shown_ok;

static void view_draw_all(void)
{
    int cx, cy;
    for (cy = 0; cy < VIEW_H; cy++) {
        for (cx = 0; cx < VIEW_W; cx++) {
            unsigned dx = g_view[cy * VIEW_W + cx][0], ax = g_view[cy * VIEW_W + cx][1];
            u8 buf[CHIP_BYTES];
            if (cy < 5 + 3 && cx >= 27) continue;                /* the corner the original leaves alone */
            if (g_shown_ok && g_shown[cy * VIEW_W + cx][0] == dx && g_shown[cy * VIEW_W + cx][1] == ax) continue;   /* NOW_VIEW_TBL */
            g_shown[cy * VIEW_W + cx][0] = (u16)dx; g_shown[cy * VIEW_W + cx][1] = (u16)ax;
            buf_chip(buf, dx);
            if (dx & 0xFC00u) {
                if (ax == 0) buf_mask_chip(buf, dx);
                else if (!(ax & 0x8000u)) { buf_mask_chip(buf, dx); buf_char(buf, ax); }
                else { buf_char(buf, ax); buf_mask_chip(buf, dx); }
            } else if (ax != 0) {
                buf_char(buf, ax);
            }
            put_buf(buf, VIEW_X + cx * 16, VIEW_Y + cy * 16);
        }
    }
    g_shown_ok = 1;
    gfx_dirty = 1;
}

/* ---------------------------------------------------------------- view tables */

static int map_at(int x, int y)
{
    if (x < 0 || y < 0 || x >= M.size_x || y >= M.size_y || !M.map) return 0;
    return M.map[y * M.size_x + x];
}

static void put_view_get(void)                                   /* PUT_VIEW_GET + PUT_ATTR_GET */
{
    int x, y;
    for (y = 0; y < VIEW_H; y++) {
        for (x = 0; x < VIEW_W; x++) {
            int mx = M.loc_x + x, my = M.loc_y + y;
            g_view[y * VIEW_W + x][0] = (u16)map_at(mx, my);
            g_view[y * VIEW_W + x][1] = 0;
            g_vattr[y * VIEW_W + x] = (mx >= 0 && my >= 0 && mx < M.size_x && my < M.size_y && M.attr) ? M.attr[my * M.size_x + mx] : 0;
        }
    }
}

static void put_view_anime(void)                                 /* the water / flame chip swap, every 3rd and 4th call */
{
    int i, t = M.type - 1;
    M.anime_cnt++;
    if (M.anime_cnt == 4) M.anime_cnt = 0;
    else if (M.anime_cnt <= 2) return;
    for (i = 0; i < VIEW_W * VIEW_H; i++) {
        unsigned w = g_view[i][0], hi = w & 0xFC00u, c = w & 0x3FFu;
        if (c >= T_ANM1[t] && c <= T_ANE1[t] && T_ANM1[t])       c = c - T_ANM1[t] + T_ANM2[t];
        else if (c >= T_ANM2[t] && c <= T_ANE2[t] && T_ANM2[t])  c = c - T_ANM2[t] + T_ANM1[t];
        else if (c >= T_ANM3[t] && c <= T_ANE3[t] && T_ANM3[t])  c = c - T_ANM3[t] + T_ANM4[t];
        else if (c >= T_ANM4[t] && c <= T_ANE4[t] && T_ANM4[t])  c = c - T_ANM4[t] + T_ANM3[t];
        else continue;
        g_view[i][0] = (u16)(c | hi);
    }
}

static int cell(int x, int y) { return y * VIEW_W + x; }

static void put_girl_anime(void)                                 /* PUT_GIRL_ANIME without EFFECT_CHIP_SET */
{
    int r, c, col;
    unsigned w = GIRL_WORD(M.girl_dir, M.girl_anm);
    if (M.girl_x < 0 || M.girl_y < 0 || M.girl_x + 1 >= VIEW_W || M.girl_y + 2 >= VIEW_H) return;
    for (r = 0; r < 3; r++) {
        g_view[cell(M.girl_x,     M.girl_y + r)][1] = (u16)(w + 16 * r);
        g_view[cell(M.girl_x + 1, M.girl_y + r)][1] = (u16)(w + 16 * r + 1);
    }
    /* priority: a mask chip below a foot cell puts the girl behind it */
    for (col = 0; col < 2; col++) {
        for (r = 2; r >= 0; r--) {
            int below = M.girl_y + r + 1;
            if (below >= VIEW_H || !(g_view[cell(M.girl_x + col, below)][0] & 0xFC00u)) break;
            g_view[cell(M.girl_x + col, M.girl_y + r)][1] |= 0x8000u;
        }
    }
    /* attribute check: 2 = chip only (no girl), 3 = mask first, 6 = girl first */
    for (r = 0; r < 3; r++) {
        for (c = 0; c < 2; c++) {
            int i = cell(M.girl_x + c, M.girl_y + r);
            if (g_vattr[i] == 2) g_view[i][1] = 0;
            else if (g_vattr[i] == 3) g_view[i][1] |= 0x8000u;
            if (g_vattr[i] == 6) g_view[i][1] &= 0x7FFFu;
        }
    }
}

/* MAP_REDRAW: 1 = everything, 2 = background only */
static void view_redraw(int mode)
{
    if (!M.map) return;
    loadscr_release();
    g_shown_ok = 0;                                              /* MAP_STRAT clears NOW_VIEW_TBL */
    put_view_get();
    if (mode != 2) put_girl_anime();
    put_view_anime();
    view_draw_all();
}

/* ---------------------------------------------------------------- palette */

static int g_night;
static void palette(int night)
{
    if (!type_ok(M.type)) return;
    g_night = night;
    game_palet_set(night ? T_PAL_NIGHT[M.type - 1] : T_PAL_DAY[M.type - 1]);
}

/* ---------------------------------------------------------------- west map palette pulse (PLTINT_P10) */

/* PLTINT_P10_ON / _OFF and the colour 11 part of INTPLT (KOSO2/PLTEFC.ASM): on the West map colour 11 (hue 23, contrast 100)
 * has its brightness stepped by 1 every V-sync, reversing after 40 steps, and the colour is rewritten every second step:
 * a triangle wave 100 -> 60 -> 100 with a period of 80 ticks. OFF restores 23/100/100 by day, 240/100/7 by night.
 * The interrupt is a time-driven step here: pulse_tick() runs the missed ticks, and is called from the loops that wait. */
static int g_pulse_on, g_pulse_bri = 100, g_pulse_step = -1, g_pulse_cnt;
static u32 g_pulse_t;

static void pulse_tick(void)
{
    u32 now = plat_ticks60();
    int n = (int)(now - g_pulse_t);
    if (!g_pulse_on) { g_pulse_t = now; return; }
    if (n > 80) n = 80;
    g_pulse_t = now;
    while (n-- > 0) {
        g_pulse_bri += g_pulse_step;
        if (++g_pulse_cnt >= 40) { g_pulse_cnt = 0; g_pulse_step = -g_pulse_step; }
        if (!(g_pulse_cnt & 1)) { gfx_palette_entry(11, 23, 100, g_pulse_bri); gfx_dirty = 1; }
    }
}

static void pulse_on(void)                                       /* MAP_PALET_EFC: West only */
{
    if (M.type != 2) return;
    if (!g_pulse_on) g_pulse_t = plat_ticks60();
    g_pulse_on = 1;
}

static void pulse_off(void)                                      /* MAP_PALET_EFC_OFF */
{
    if (M.type != 2) return;
    g_pulse_on = 0;
    if (g_night) gfx_palette_entry(11, 240, 100, 7);
    else gfx_palette_entry(11, 23, 100, 100);
    gfx_dirty = 1;
}

/* ---------------------------------------------------------------- WWMUSYA */


/* ---------------------------------------------------------------- walking (WWMUSYA 3) */

/* MUSYAE.COM function 2 (MAP_MOVE) with its helpers, driven by the wrapper MUSYA_WALK of WIDMUSYA.ASM.
 * Deviations: the direction comes from the pad (d-pad = the 8 arrows of the mouse window WIDDIRSL, TRIANGLE = the camp
 * button) and the arrow window is not drawn; the page flip of the PC98 (VRAM98CHG) does not exist on the DOS/V build the
 * port follows, so VRAM98FLAG stays 0 and the time out / event 50 checks run on every pass, as there.
 * Marsh depth, camp walk mode and the west map palette pulse are below. */
enum {
    GIRL_MIN_X = 4, GIRL_MIN_Y = 4, GIRL_MAX_X = 20, GIRL_MAX_Y = 16,
    GIRL_MIN2_X = 0, GIRL_MIN2_Y = 0, GIRL_MAX2_X = 26, GIRL_MAX2_Y = 21,
    GIRL_HIGHT = 3, DIR_AJAST_LENG = 12,
    TIME_MAP_MOVE = 7, TIME_MAP_SHIFT = 7, TIME_EVENING = 60 * 2, TIME_MORNING = 60 * 2,
    TIME_PALET_OL = 20 * 5                                       /* STPDEV 20 steps * INT_V_INTERVAL 5 (PLTEFC.ASM) */
};

typedef struct {
    int old_loc_x, old_loc_y, old_girl_x, old_girl_y;
    int dir_x, dir_y;                  /* MOUSE_DIR_X / _Y */
    int last_dx, last_dy;              /* MOUSE_LASTDIR_X / _Y */
    int orig_dx, orig_dy;              /* ORGINAL_D_X / _Y */
    int chk1, chk2;                    /* CHKATTRCODE1 / 2 */
    int grand_level;
    u32 t5_end;                        /* timer 5: the day / night time budget */
    u32 t8_end;                        /* timer 8: the step timer */
} Walk;
static Walk W;

/* ---------------------------------------------------------------- marsh depth (GRAND_LEVEL_AJAST) */

/* CHECK_EFECT (VIEWMAP.ASM): does this chip word belong to the water / marsh / snow chips that the girl sinks into?
 * 1 East, 3 South, 5 North 2 have a table; West, North 1 and North 3 have none. Source quirk kept: CHECK_SOUTH_EF compares the
 * masked high bits (a multiple of 0x400) with 6, 0x11, 0x16, 0x21, 0x26, so every chip with a mask lands in the second stage
 * anyway; the port goes straight there. Camp mode on North 2 turns the girl to face back (CHECK_NORTH_EF_EF). */
static int check_effect(unsigned w)
{
    unsigned bank = w & 0x380u, c = w & 0x7Fu, hi = w & 0xFC00u;
    switch (M.type) {
    case 1:
        if (bank != 0x180u) return 0;
        return c == 0x00 || c == 0x01 || c == 0x10 || c == 0x11 || c == 0x40 || c == 0x41 || c == 0x50 || c == 0x51;
    case 3:
        if (bank == 0x100u) return c == 0x78 || c == 0x7D;
        if (bank != 0x300u) return 0;
        return c < 0x04 || (c >= 0x10 && c < 0x14) || (c >= 0x1E && c < 0x20) || (c >= 0x40 && c < 0x44) ||
               (c >= 0x50 && c < 0x54) || (c >= 0x5E && c < 0x60);
    case 5: {                                                    /* CHECK_NORTH_EF */
        int ef;
        if (hi >= 0x2000u && hi < 0x4000u) ef = 1;
        else if (hi >= 0x6000u && hi < 0x8000u) ef = 1;
        else if (bank == 0x180u) ef = c >= 0x70 && c < 0x75;
        else if (bank == 0x080u) ef = c == 0x6D || (c >= 0x12 && c < 0x1E);
        else ef = 0;
        if (ef && M.walk_mode == 1) { M.girl_dir = 1; return 0; }   /* camp on North 2: face back, no effect */
        return ef;
    }
    default: return 0;
    }
}

/* GRAND_LEVEL_AJAST: the girl standing in a marsh / snow field is drawn one chip lower (grand level -1); walking sideways into
 * or out of it moves her girl_y by one with it. Called from VIEW_DRAW except on North 2.
 * GIRL_LOC_OFST (DOS MUSYAE.COM 0x1F7F) takes row girl_y + 1 + grand_level and then adds 0xE0 bytes = two more view rows, so the
 * chips tested are the ones under her feet (grand level 0: the row below the girl). */
static void grand_level_adjust(void)
{
    int idx = (M.girl_y + GIRL_HIGHT + W.grand_level) * VIEW_W + M.girl_x;
    int both;
    if (M.type == 5 || idx < 0 || idx + 1 >= VIEW_W * VIEW_H) return;
    both = check_effect(g_view[idx][0]) && check_effect(g_view[idx + 1][0]);
    if (W.dir_x != 0 && (M.girl_dir == 2 || M.girl_dir == 3)) {
        if (!both) { if (W.grand_level != 0)  { W.grand_level = 0;  M.girl_y--; } }
        else       { if (W.grand_level != -1) { W.grand_level = -1; M.girl_y++; } }
    } else {
        W.grand_level = both ? -1 : 0;
    }
}


/* the process timer counts 60 Hz ticks down to 0 (VPCTMVST5 / VPCTMVCK5) */
static int  t_left(u32 end)  { s32 d = (s32)(end - plat_ticks60()); return d > 0 ? d : 0; }
static void t5_set(int n)    { W.t5_end = plat_ticks60() + (u32)(n < 0 ? 0 : n); }
static void t8_set(int n)    { W.t8_end = plat_ticks60() + (u32)n; }

static int get_attr(int x, int y)                                /* GET_ATTR: the attribute under the feet (y + 2) */
{
    int ay = y + GIRL_HIGHT - 1;
    if (!M.attr || x < 0 || ay < 0 || x >= M.size_x || ay >= M.size_y) return 0;
    return M.attr[ay * M.size_x + x];
}

static void loc_save(void)                                       /* MAP_LOC_SAVE */
{
    W.old_loc_x = M.loc_x; W.old_loc_y = M.loc_y; W.old_girl_x = M.girl_x; W.old_girl_y = M.girl_y;
}
static int loc_same(void)                                        /* CHK_LOC */
{
    return W.old_loc_x == M.loc_x && W.old_loc_y == M.loc_y && W.old_girl_x == M.girl_x && W.old_girl_y == M.girl_y;
}

/* The state part of MAP_STRAT (the view table part is view_redraw): the old location is the present one, the step timer is
 * over. MUSYAE functions 1 (load), 4 (redraw; WWMUSYA 5 and 8) and 8 (map set) call it. Without the save, a blocked first step
 * after the script moved the girl would put her back where she was before. */
static void map_strat(void)
{
    loc_save();
    t8_set(0);
}

/* DIR_AJAST: go round obstacles */
static void dir_ajast(void)
{
    int bx = M.loc_x + M.girl_x, by = M.loc_y + M.girl_y;
    int cx = bx + W.dir_x, ay = by + W.dir_y, xx = cx, yy = ay, direc;
    if (get_attr(cx, ay) != 0 && get_attr(cx + 1, ay) != 0) return;          /* both foot cells are free */
    if (W.dir_x > 0) xx++;
    direc = 1;
    if (W.dir_x != 0 && W.dir_y == 0) {                                      /* DIR_AJAST_X */
        for (;;) {
            int au = get_attr(xx, by - direc), ad = get_attr(xx, by + direc);
            if (au == 0) {
                if (ad != 0) { W.dir_y = +1; break; }
            } else if (ad == 0) { W.dir_y = -1; break; }
            else { W.dir_y = W.last_dy; break; }
            if (direc == DIR_AJAST_LENG) return;
            W.dir_x = 0; direc++;
        }
    } else if (W.dir_x == 0 && W.dir_y != 0) {                               /* DIR_AJAST_Y */
        for (;;) {
            int al = get_attr(bx - direc + 1, yy), ar = get_attr(bx + direc, yy);
            if (ar == 0) {
                if (al != 0) { W.dir_x = -1; break; }
            } else if (al == 0) { W.dir_x = +1; break; }
            else { W.dir_x = W.last_dx; break; }
            if (direc == DIR_AJAST_LENG) return;
            W.dir_y = 0; direc++;
        }
    } else if (W.dir_x != 0 && W.dir_y != 0) {                               /* DIR_AJAST_XY */
        if (get_attr(xx, by) != 0) { W.dir_y = 0; return; }
        if (get_attr(bx, yy) != 0) { W.dir_x = 0; return; }
        W.dir_x = 0; W.dir_y = 0;
        return;
    } else return;
    /* DIR_AJAST_EXIT_CHK */
    cx = bx + W.dir_x; if (W.dir_x > 0) cx++;
    if (get_attr(cx, by + W.dir_y) != 0) return;
    W.dir_x = 0; W.dir_y = 0;
}

/* MAP_LOC_AJAST: move the girl in the view, scroll the map when she reaches the inner frame */
static void loc_ajast(void)
{
    int si = W.dir_x, di = W.dir_y, ax;
    int lmx = M.size_x - VIEW_W, lmy = M.size_y - VIEW_H;
    if (si > 0) {
        ax = M.girl_x; M.girl_x += si;
        if (M.girl_x > GIRL_MAX_X) {
            M.girl_x = ax; M.loc_x += si;
            if (M.loc_x > lmx) { M.loc_x = lmx; M.girl_x += si; if (M.girl_x > GIRL_MAX2_X) M.girl_x = GIRL_MAX2_X; }
        }
    } else if (si < 0) {
        ax = M.girl_x; M.girl_x += si;
        if (M.girl_x < GIRL_MIN_X) {
            M.girl_x = ax; M.loc_x += si;
            if (M.loc_x < 0) { M.loc_x = 0; M.girl_x += si; if (M.girl_x < GIRL_MIN2_X) M.girl_x = GIRL_MIN2_X; }
        }
    }
    if (di > 0) {
        ax = M.girl_y; M.girl_y += di;
        if (M.girl_y > GIRL_MAX_Y) {
            M.girl_y = ax; M.loc_y += di;
            if (M.loc_y > lmy) { M.loc_y = lmy; M.girl_y += di; if (M.girl_y > GIRL_MAX2_Y) M.girl_y = GIRL_MAX2_Y; }
        }
    } else if (di < 0) {
        ax = M.girl_y; M.girl_y += di;
        if (M.girl_y < GIRL_MIN_Y) {
            M.girl_y = ax; M.loc_y += di;
            if (M.loc_y < 0) { M.loc_y = 0; M.girl_y += di; if (M.girl_y < GIRL_MIN2_Y) M.girl_y = GIRL_MIN2_Y; }
        }
    }
}

/* MAP_LOC_CHECK: a step onto a cell without attribute is taken back */
static void loc_check(void)
{
    W.chk1 = get_attr(M.loc_x + M.girl_x, M.loc_y + M.girl_y);
    W.chk2 = get_attr(M.loc_x + M.girl_x + 1, M.loc_y + M.girl_y);
    if (W.chk1 == 0 || W.chk2 == 0) {
        M.loc_x = W.old_loc_x; M.loc_y = W.old_loc_y; M.girl_x = W.old_girl_x; M.girl_y = W.old_girl_y;
    }
}

/* VIEW_DRAW (CHAR_DIRECTION, PUT_VIEW_GET, PUT_ATTR_GET, PUT_GIRL_ANIME, PUT_VIEW_ANIME, VIEW_D_ALL) */
static void walk_draw(void)
{
    if (!M.walk_mode) {                                          /* CHAR_DIRECTION */
        if (W.dir_y < 0) M.girl_dir = 1;
        else if (W.dir_y > 0) M.girl_dir = 0;
        else if (W.dir_x < 0) M.girl_dir = 2;
        else if (W.dir_x > 0) M.girl_dir = 3;
    }
    put_view_get();                                              /* VIEW_DRAW: PUT_VIEW_GET first, GRAND_LEVEL_AJAST needs the table */
    grand_level_adjust();
    if (M.loc_x + M.girl_x != W.old_loc_x + W.old_girl_x || M.loc_y + M.girl_y != W.old_loc_y + W.old_girl_y) {
        M.girl_anm++;                                            /* ANIME_COUNT_REPEAT */
        if (M.girl_anm >= 2) M.girl_anm = 0;
    }
    put_girl_anime();
    put_view_anime();
    view_draw_all();
}

/* day <-> night palette overlap over the walk time (PALET_EVENING / PALET_MORNING, PALET_OV_LAP) */
static u8  g_pal_a[16][3], g_pal_b[16][3];
static int g_fade_on, g_fade_len;
static u32 g_fade_t0;

static void fade_begin(int from_night, int len)
{
    palette(from_night); memcpy(g_pal_a, gfx_palette_get(), sizeof g_pal_a);
    palette(!from_night); memcpy(g_pal_b, gfx_palette_get(), sizeof g_pal_b);
    gfx_palette_set(g_pal_a);
    g_fade_on = 1; g_fade_len = len; g_fade_t0 = plat_ticks60();
    gfx_dirty = 1;
}
static void fade_step(void)
{
    u8 mix[16][3];
    int i, k, el;
    pulse_tick();
    if (!g_fade_on) return;
    el = (int)(plat_ticks60() - g_fade_t0);
    if (el >= g_fade_len) { gfx_palette_set(g_pal_b); g_fade_on = 0; gfx_dirty = 1; return; }
    for (i = 0; i < 16; i++)
        for (k = 0; k < 3; k++) mix[i][k] = (u8)((g_pal_a[i][k] * (g_fade_len - el) + g_pal_b[i][k] * el) / g_fade_len);
    gfx_palette_set(mix);
    gfx_dirty = 1;
}
static void fade_finish(void)
{
    if (g_fade_on) { gfx_palette_set(g_pal_b); g_fade_on = 0; gfx_dirty = 1; }
}

/* ---------------------------------------------------------------- WIDDIRSL (the direction buttons, KOSO4/WIDDIRSL.ASM)
 *
 * The five hexagon buttons of the right panel: 1 up, 2 down, 3 left, 4 right, 5 camp; 6..9 are the diagonals and light two
 * buttons (BTN_DUAL). FXYAJI.PT1 holds ten records, 0..4 = off, 5..9 = on (PT_YAJI_PT: NUM = button - 1, + 5 when on, put at
 * the origin of the record, BNK_YAJI = 13 is a bank of its own that nothing else touches). Followed: WIDDIRSL_PTLOAD / _OPEN /
 * _CLOSE / _NOW_CLOSE / _RD, WIDMAIN, CHK_KEY_DIR, DIR_STEP, SLCTCHK, BTN_ON / _OFF / _DUAL, WIDOPEN; PICTUER.ASM PT_YAJI_LD,
 * PT_YAJI_PT; the callers are MUSYAE function 5 / 6 (MAP_RPG_MODE / MAP_NORMAL_MODE) and MAP_MOVE_MOUSE (WIDDIRSL_RD).
 * Deviations: (1) the hit test of the mouse uses the rectangle of the drawn button (the table WIDDIMX / WIDDIMY of the source is in
 * the units of MSCMV2, which are not known here; it agrees with the drawn camp button and is 8 / 27 px off for the others);
 * (2) camp is only the camp hexagon pressed with the cursor: WIDDIRSL_OPEN calls KEYHLT(0), which forces the key buttons KYONL /
 * KYONR off (VPCKEYHLT), so CHK_KEY_DIR_CAMP never fires in the walking part. The mouse buttons are CIRCLE / CROSS here, so a held
 * button with the cursor shown is a mouse press; with the cursor hidden it does nothing;
 * (3) the cursor area (MUSAREA 512..639) is not enforced. */
enum { YAJI_N = 5, YAJI_CAMP = 5 };
static Bank g_yaji;
static int g_yaji_ok, g_ds_open, g_ds_now;

static void yaji_load(void)                                      /* PT_YAJI_LD */
{
    u32 n = 0;
    u8 *d;
    if (g_yaji_ok) return;
    memset(&g_yaji, 0, sizeof g_yaji);
    d = fs_read("FXYAJI.PT1", &n);
    if (!d) { plog("musya: FXYAJI.PT1 not found"); return; }
    if (bank_append(&g_yaji, d, n) == 0) g_yaji_ok = 1;
    free(d);
}

static const Pat *yaji_pat(int cx, int on)
{
    int i = cx - 1 + (on ? 5 : 0);
    if (!g_yaji_ok || cx < 1 || cx > YAJI_N || i >= g_yaji.npat) return NULL;
    return g_yaji.pat[i].pix ? &g_yaji.pat[i] : NULL;
}

static void yaji_pt(int cx, int on)                              /* PT_YAJI_PT / XPT_YAJI_PT */
{
    const Pat *p = yaji_pat(cx, on);
    if (p) { gfx_put(p, p->xb * 8, p->y, 0); gfx_dirty = 1; }
}

static void btn_set(int n, int on)                               /* BTN_ON / BTN_OFF / BTN_DUAL */
{
    if (n <= 0) return;
    if (n < 6) { yaji_pt(n, on); return; }
    yaji_pt((n == 7 || n == 9) ? 4 : 3, on);                     /* 6, 8 left; 7, 9 right */
    yaji_pt((n == 8 || n == 9) ? 2 : 1, on);                     /* 6, 7 up; 8, 9 down */
}

static void dirsl_open(void)                                     /* WIDDIRSL_OPEN / WIDOPEN */
{
    int i;
    yaji_load();
    for (;;) {                                                   /* wait until the key buttons and arrows are released */
        if (!(plat_buttons() & (PM2_BTN_CIRCLE | PM2_BTN_CROSS | PM2_BTN_UP | PM2_BTN_DOWN | PM2_BTN_LEFT | PM2_BTN_RIGHT))) break;
        plat_frame();
    }
    pointer_show(0);                                             /* MUSDSP; the cursor starts with the first motion */
    (void)pointer_moved(NULL, NULL);
    g_ds_now = 0;
    for (i = 1; i <= YAJI_N; i++) yaji_pt(i, 0);
    g_ds_open = 1;
}

static void dirsl_close(void)                                    /* WIDDIRSL_CLOSE */
{
    if (pointer_visible()) pointer_show(0);                      /* MSCSTP */
    if (g_ds_now != YAJI_CAMP) btn_set(g_ds_now, 0);
    g_ds_open = 0;
}

void musya_dirsl_now_close(void)                                 /* WIDDIRSL_NOW_CLOSE (text pause, select windows) */
{
    if (g_ds_open) dirsl_close();
}

/* WIDDIRSL_RD: returns the button number (BX), steps in *dx, *dy (CX, DX). */
static int dirsl_read(int *dx, int *dy)
{
    u32 b = plat_buttons();
    int kx = ((b & PM2_BTN_RIGHT) ? 1 : 0) - ((b & PM2_BTN_LEFT) ? 1 : 0);
    int ky = ((b & PM2_BTN_DOWN) ? 1 : 0) - ((b & PM2_BTN_UP) ? 1 : 0);
    int sel = 0, i, mx, my, moved;
    *dx = *dy = 0;

    moved = pointer_moved(&mx, &my);
    if (!kx && !ky && pointer_visible() && (b & (PM2_BTN_CIRCLE | PM2_BTN_CROSS))) {
        /* mouse path, button held: SLCTCHK on the cursor, DIR_STEP */
        for (i = 1; i <= YAJI_N; i++) {
            const Pat *p = yaji_pat(i, 0);
            if (p && mx >= p->xb * 8 && mx < p->xb * 8 + p->wb * 8 && my >= p->y && my < p->y + p->h) { sel = i; break; }
        }
        if (sel == 1) *dy = -1; else if (sel == 2) *dy = 1; else if (sel == 3) *dx = -1; else if (sel == 4) *dx = 1;
        if (sel != g_ds_now) {
            btn_set(g_ds_now, 0); btn_set(sel, 1); g_ds_now = sel;
            if (sel == YAJI_CAMP) pointer_show(0);               /* WIDMAIN_CAMP */
        }
        return sel;
    }
    /* keyboard path: CHK_KEY_DIR */
    if (kx && ky) sel = ky < 0 ? (kx < 0 ? 6 : 7) : (kx < 0 ? 8 : 9);
    else if (ky) sel = ky < 0 ? 1 : 2;
    else if (kx) sel = kx < 0 ? 3 : 4;
    *dx = kx; *dy = ky;
    if (sel) {
        if (pointer_visible()) pointer_show(0);                  /* WIDMAIN_KEYBORD: MSCSTP */
        if (sel != g_ds_now) { btn_set(g_ds_now, 0); btn_set(sel, 1); g_ds_now = sel; }
        return sel;
    }
    if (moved && !pointer_visible()) pointer_show(1);            /* WIDMAIN_5: MSCSRT on mouse motion */
    if (g_ds_now) { btn_set(g_ds_now, 0); g_ds_now = 0; }        /* nothing held: BTN_OFF */
    return 0;
}

/* CHK_EVENT50N: the pick-up on the way, every 80 steps; 6 % at feeling 150, 10 % at 400 */
static int chk_event50(void)
{
    const Sym *s = symtab_find("B_KANJUSEI");
    int k = (s && s->is_data) ? (u16)g_var[s->addr] : 0, pct;
    if (k < 150) return 0;
    pct = k < 400 ? 6 : 10;
    return (game_randam(100) - 1) < pct;
}

/* MAP_MOVE. Returns 0 normal, 1 place event, 2 time out, 3 camp, 4 event 50. */
static int map_move(void)
{
    int walking_cnt = 0, status;
    g_shown_ok = 0;                                              /* VRAM98START: VIEW_DRAW once, table cleared */
    W.dir_x = W.dir_y = 0;
    walk_draw();
    for (;;) {
        int dx, dy, btn;
        W.dir_x = W.dir_y = 0;
        if (t_left(W.t5_end) == 0) { status = 2; break; }        /* TIME_OUT_CHECK */
        if (walking_cnt >= 80) {
            walking_cnt = 0;
            if (chk_event50()) { status = 4; break; }
        }
        for (;;) {                                               /* MAP_MOVE_MOUSE: read until the step timer ends */
            btn = dirsl_read(&dx, &dy);
            if (btn == 5) { status = 3; goto out; }
            W.orig_dx = dx; W.orig_dy = dy;
            W.dir_x += dx; W.dir_y += dy;
            fade_step();
            if ((s32)(plat_ticks60() - W.t8_end) >= 0) break;
            plat_frame();
        }
        W.dir_x = W.dir_x > 0 ? 1 : W.dir_x < 0 ? -1 : 0;
        W.dir_y = W.dir_y > 0 ? 1 : W.dir_y < 0 ? -1 : 0;
        t8_set(TIME_MAP_MOVE);
        dir_ajast();
        if (W.dir_x) W.last_dx = W.dir_x;
        if (W.dir_y) W.last_dy = W.dir_y;
        loc_ajast();
        loc_check();
        walk_draw();
        if (W.chk1 == 4 || W.chk1 == 5) {                        /* VIEW_SLIP: slide on ice */
            for (;;) {
                if (loc_same()) break;
                loc_save();
                while ((s32)(plat_ticks60() - W.t8_end) < 0) { fade_step(); plat_frame(); }
                if (W.chk1 == 4) { W.dir_x = W.last_dx; W.dir_y = 0; if (!W.dir_x) break; }
                else if (W.chk1 == 5) { W.dir_x = 0; W.dir_y = W.last_dy; if (!W.dir_y) break; }
                else break;
                loc_ajast(); loc_check(); walk_draw();
                t8_set(TIME_MAP_MOVE);
            }
        }
        if (!loc_same()) walking_cnt++;
        loc_save();
        plat_frame();                                            /* show the step and read the pad, also on an event cell */
        if (W.chk1 == 7) { status = 1; break; }                  /* place event */
    }
out:
    fade_finish();
    return status;
}

/* MUSYA_MAPSHIFT -> MAP_SHIFT (VIEWMAP.ASM): BX / CX shift of the map location, DX / SI shift of the girl, DI the number of
 * steps. Each step waits TIME_MAP_SHIFT (7) ticks, adds the shifts without any range or attribute check, and draws the view
 * (VIEW_DRAW) with the mouse direction cleared, so the girl keeps her direction and her walking pattern flips whenever the
 * position differs from the last saved one (MAP_LOC_SAVE is not called here, as in the original). Count 0 does nothing.
 * Not ported: the 98 page flip (VRAM98START / VRAM98CHG / VRAM98REDRAW). Used by the RPG scripts to walk the girl by hand
 * (events, entering and leaving buildings), e.g. WWMUSYA(13, 0, 0, 0, 1, 1). */
static void map_shift(int mx, int my, int gx, int gy, int cnt)
{
    int i;
    if (cnt <= 0 || !M.map) return;
    g_shown_ok = 0;
    for (i = 0; i < cnt; i++) {
        u32 end = plat_ticks60() + (u32)TIME_MAP_SHIFT;
        W.dir_x = W.dir_y = 0;
        M.loc_x += mx; M.loc_y += my;
        M.girl_x += gx; M.girl_y += gy;
        walk_draw();
        while ((s32)(plat_ticks60() - end) < 0) plat_frame();
    }
}

/* ---------------------------------------------------------------- map edits (WWMUSYA 19) */

/* MAP_EDITION / MAP_EDITER (VIEWMAP.ASM). The edit flags (M.edit = TBL_EDIT_FUNC) survive map reloads, and MAP_EDITER runs
 * after every map load (MAP_MAP_RELOAD), so a reload (WWMUSYA 10 / 21) keeps the opened chests, the dried up west spring,
 * the guardian star and the removed stairs. Map words are written at (x, y) of the loaded map; the edits only act on the
 * map type they belong to. Function numbers (BX): 1 west spring dried up, 2 north guardian star appears, 3 stairs to the
 * guardian star vanish, 4 stairs to the war god vanish, 5..9 chest 1..5 open, 10..14 chest "close" 1..5. As in the source,
 * 10..14 set the flag of chest (n - 5) like 5..9 do (the original has this "close" = flag 1; the scripts follow it with
 * WWMUSYA(21)): it is not "fixed" here. */
static const int TREA_E_X[3] = { 110, 73, 70 },       TREA_E_Y[3] = { 53, 19, 19 };
static const int TREA_W_X[4] = { 97, 77, 75, 146 },    TREA_W_Y[4] = { 19, 27, 77, 54 };
static const int TREA_S_X[3] = { 9, 107, 134 },        TREA_S_Y[3] = { 45, 92, 134 };
static const int TREA_N_X[3] = { 32, 86, 111 },        TREA_N_Y[3] = { 70, 27, 31 };
static const u8  CHIP_SRT[10] = { 0x44, 0x07, 0x40, 0x0B, 0x42, 0x05, 0x09, 0x03, 0x0D, 0x46 };      /* CHIP_SRT_TBL */

static void mput(int idx, unsigned v)                            /* STOSW into the map buffer (word index) */
{
    if (M.map && idx >= 0 && idx < M.size_x * M.size_y) M.map[idx] = (u16)v;
}
static void aput(int idx, int n)                                 /* STOSW 0 into the attribute buffer: n bytes cleared */
{
    int i;
    for (i = 0; i < n; i++) if (M.attr && idx + i >= 0 && idx + i < M.size_x * M.size_y) M.attr[idx + i] = 0;
}

static void edit_west_spring(void)                               /* MAP_EDIT_WEST_SPRING */
{
    int i = 2 * 200 + 10, k;
    for (k = 0; k < 2; k++) mput(i++, 0x180 + 0x75 + k);
    for (k = 0; k < 2; k++) mput(i++, 0x180 + 0x79 + k);
    i += 193;                                                    /* 200 * 2 - (10 * 2 + 8) + 7 * 2 bytes */
    for (k = 0; k < 3; k++) mput(i++, 0x180 + 0x20 + k);
    mput(i++, 0x180 + 0x27); mput(i++, 0x180 + 0x29); mput(i++, 0x180 + 0x27); mput(i++, 0x180 + 0x29);
    for (k = 0; k < 4; k++) mput(i++, 0x180 + 0x60 + k);
    i += 189;                                                    /* 200 * 2 - (7 * 2 + 22) + 7 * 2 bytes */
    for (k = 0; k < 3; k++) mput(i++, 0x180 + 0x30 + k);
    mput(i++, 0x180 + 0x37);
    for (k = 0; k < 3; k++) mput(i++, 0x180 + 0x2A);
    for (k = 0; k < 4; k++) mput(i++, 0x180 + 0x70 + k);
}

static void edit_star(void)                                      /* MAP_EDIT_STAR: the guardian star, 2 x 4 chips */
{
    int i = 18 * 40 + 17, r, s = (M.syugo >= 0 && M.syugo < 10) ? M.syugo : 0;
    unsigned w = 0x100u | CHIP_SRT[s];
    for (r = 0; r < 4; r++) {
        mput(i, w + 16 * r); mput(i + 1, w + 16 * r + 1);
        i += 40;
    }
}

static void edit_s_step(void)                                    /* MAP_EDIT_S_STEP */
{
    int r;
    for (r = 0; r < 10; r++) { mput((54 + r) * 40 + 17, 1); mput((54 + r) * 40 + 18, 1); aput((54 + r) * 40 + 17, 2); }
}

static void edit_b_step(void)                                    /* MAP_EDIT_B_STEP */
{
    static const u8 top[7] = { 0x56, 0x66, 0x76, 0x06 + 0x80, 0x16 + 0x80, 0x26 + 0x80, 0x36 + 0x80 };
    int r;
    aput((69 + 6) * 40 + 16, 2);
    for (r = 0; r < 7; r++) { mput((69 + r) * 40 + 16, top[r]); mput((69 + r) * 40 + 17, top[r] + 1u); }
    for (r = 0; r < 10; r++) { mput((75 + r) * 40 + 16, 1); mput((75 + r) * 40 + 17, 1); aput((75 + r) * 40 + 16, 2); }
}

static void edit_chest(int n, int open)                          /* MAP_EDIT_TREA_ALL: 宝箱OPEN / CLOSE of chest n (0..4) */
{
    int x, y, w, si;
    switch (M.type) {
    case 1:
        if (n >= 3) return;
        x = TREA_E_X[n]; y = TREA_E_Y[n]; w = 200; si = open ? 0x300 + 0x79 : 0x300 + 0x77;
        break;
    case 2:
        if (n >= 4) return;
        x = TREA_W_X[n]; y = TREA_W_Y[n]; w = 200; si = open ? 0x5C : 0x4C;
        break;
    case 3: {                                                    /* the south map keeps the chip and sets the mask chip */
        int i;
        if (n >= 3) return;
        i = TREA_S_Y[n] * 160 + TREA_S_X[n];
        if (M.map && i >= 0 && i + 1 < M.size_x * M.size_y) {
            M.map[i]     = (u16)((M.map[i]     & 0x03FFu) | (open ? 0xE400u : 0xDC00u));
            M.map[i + 1] = (u16)((M.map[i + 1] & 0x03FFu) | (open ? 0xE800u : 0xE000u));
        }
        return; }
    case 5:
        if (n >= 3) return;
        x = TREA_N_X[n]; y = TREA_N_Y[n]; w = 160; si = open ? 0x100 + 0x1E : 0x100 + 0x0E;
        break;
    default: return;
    }
    mput(y * w + x, (unsigned)si);
    mput(y * w + x + 1, (unsigned)si + 1u);
}

static void map_editer(void)                                     /* MAP_EDITER */
{
    int k;
    if (!M.map) return;
    if (M.edit[1] && M.type == 2) edit_west_spring();
    if (M.edit[2] && M.type == 6) edit_star();
    if (M.edit[3] && M.type == 6) edit_s_step();
    if (M.edit[4] && M.type == 6) edit_b_step();
    for (k = 5; k < 10; k++) edit_chest(k - 5, M.edit[k] == 1);
}

static void map_edition(int f)                                   /* MAP_EDITION */
{
    if (f >= 10 && f <= 14) M.edit[f - 5] = 1;
    else if ((unsigned)f < (unsigned)NEDIT) M.edit[f] = 1;
    else return;
    map_editer();
}

/* ---------------------------------------------------------------- effects (WWMUSYA 4) */

/* MUSYA_EFC -> MAP_EFC_SET (VIEWMAP.ASM). BX: 1 to hole, 2 from hole, 3 to marsh, 4 from marsh, 5 / 6 camp (empty RETs in the
 * original), 7 falls, 8 up, 9 down, 10 from up, 11 from down, 12 fall (snow), 13 left, 14 right, 15 flee from the war god.
 * The girl is drawn from GIRL_AN_TBL (6 words = 2 x 3 chips, the second word of each cell of the view, no priority or
 * attribute pass: VIEW_EFC_DRAW), or as background chips (VIEW_EFC_BG_DRAW). GIRL_AN01_TBL / GIRL_AN02_TBL are the two
 * frames of the up / down / left / right / fall effects. Not ported: the 98 page flip (VRAM98*, nothing on the DOS/V build)
 * and GRAND_LEVEL (the original sets it to 0 in 2 and to -1 in 4, then GRAND_LEVEL_AJAST in VIEW_DRAW keeps it up to date;
 * that routine is not ported, so the value is left alone, see walk_call). */
enum { TIME_ANIME1 = 7, TIME_ANIME2 = 7, TIME_ANIME3 = 4, TIME_FALLS_ANM = 7 };

static u16 g_an[6], g_an1[6], g_an2[6];      /* GIRL_AN_TBL, GIRL_AN01_TBL, GIRL_AN02_TBL */
static int g_an_sw;                          /* GIRL_AN_SW */
static u32 g_tm_end;                         /* TIMER_SET / TIMER_WAIT */

static void tm_set(int n) { g_tm_end = plat_ticks60() + (u32)n; }
static void tm_wait(void) { while ((s32)(plat_ticks60() - g_tm_end) < 0) plat_frame(); }

static u16 gw(int idx) { return (u16)(idx * 2 | (BANK_GIRL << 8)); }                /* GIRL_TBL[idx] */
static void an_girl(u16 *t, u16 w) { t[0] = w; t[1] = (u16)(w + 1); t[2] = (u16)(w + 16); t[3] = (u16)(w + 17); t[4] = (u16)(w + 32); t[5] = (u16)(w + 33); }
static void an_zero(u16 *t) { memset(t, 0, 6 * sizeof t[0]); }
static void an_down(void)                    /* every row one row down, the top row empty */
{
    g_an[5] = g_an[3]; g_an[4] = g_an[2]; g_an[3] = g_an[1]; g_an[2] = g_an[0]; g_an[1] = g_an[0] = 0;
}
static void an_load(const u16 *t) { memcpy(g_an, t, 6 * sizeof g_an[0]); }

/* PUT_GIRL_EFC_AN (bg = 0: second word of the cells) / PUT_GIRL_EFC_BG (bg = 1: background word, only where the table is not 0) */
static void put_girl_efc(int bg)
{
    int r, c, i = 0;
    for (r = 0; r < 3; r++) {
        for (c = 0; c < 2; c++, i++) {
            int x = M.girl_x + c, y = M.girl_y + r;
            if (x < 0 || y < 0 || x >= VIEW_W || y >= VIEW_H) continue;
            if (bg) { if (g_an[i]) g_view[cell(x, y)][0] = g_an[i]; }
            else g_view[cell(x, y)][1] = g_an[i];
        }
    }
}

static void efc_draw(int bg)                 /* VIEW_EFC_DRAW / VIEW_EFC_BG_DRAW */
{
    put_view_get();
    put_girl_efc(bg);
    put_view_anime();
    view_draw_all();
}

static void view_bg_draw(void)               /* VIEW_DRAW_BG */
{
    put_view_get();
    put_view_anime();
    view_draw_all();
}

static void girl_draw(void)                  /* GIRL_DRAW */
{
    if ((unsigned)M.girl_dir >= 4u) M.girl_dir = 0;
    an_girl(g_an, gw(M.girl_dir * 2 + M.girl_anm));
    efc_draw(0);
}

static void girl_spin(void)                  /* GIRL_SPIN */
{
    int keep = M.girl_dir, cx;
    M.girl_anm = 1;
    for (cx = 4 * 5; cx > 0; cx--) {
        tm_set(cx >= 8 ? 2 : cx >= 4 ? 4 : 6);
        M.girl_dir++;
        girl_draw();
        tm_wait();
    }
    M.girl_dir = keep;
}

static void anm_tblchg(void)                 /* ANM_TBLCHG */
{
    if (g_an_sw == 1) { g_an_sw = 0; an_load(g_an2); }
    else { g_an_sw = 1; an_load(g_an1); }
}

/* SHIFT_MAPMOV: put 0 = VIEW_DRAW, 2 = the two frames through VIEW_EFC_DRAW; locchk_off 1 = no DIR_AJAST / MAP_LOC_CHECK */
static void shift_mapmov(int dx, int dy, int cnt, int put, int locchk_off)
{
    g_an_sw = 0;
    if (dx) W.last_dx = dx;
    if (dy) W.last_dy = dy;
    while (cnt-- > 0) {
        tm_set(TIME_FALLS_ANM);                                  /* SFT_TIME_MAPS */
        W.dir_x = dx; W.dir_y = dy;
        if (!locchk_off) dir_ajast();
        loc_ajast();
        if (!locchk_off) loc_check();
        if (put == 2) { anm_tblchg(); efc_draw(0); }
        else walk_draw();
        loc_save();
        tm_wait();
    }
}

/* 1 to hole */
static void efc_to_hole(void)
{
    int i;
    an_girl(g_an, gw(M.girl_dir * 2 + M.girl_anm));
    for (i = 0; i < 4; i++) {
        tm_set(TIME_ANIME1);
        efc_draw(0);
        an_down();
        tm_wait();
    }
}

/* 2 from hole */
static void efc_from_hole(void)
{
    int i, bx, bxs = M.girl_dir == 2 ? -1 : 1;
    bx = gw(M.girl_dir * 2 + M.girl_anm);
    an_zero(g_an);
    for (i = 0; i < 4; i++) {
        tm_set(TIME_ANIME3);
        efc_draw(0);
        tm_wait();
        if (g_an[0] == 0) {
            g_an[0] = g_an[2]; g_an[1] = g_an[3]; g_an[2] = g_an[4]; g_an[3] = g_an[5];
            g_an[4] = (u16)bx; bx++; g_an[5] = (u16)bx;
        }
        bx += 15;
    }
    for (i = 0; i < 4; i++) {
        tm_set(TIME_ANIME3);
        M.girl_y--;
        efc_draw(0);
        tm_wait();
    }
    for (i = 4; i > 0; i--) {
        if (i > 2) M.girl_x += bxs;
        M.girl_y++;
        tm_set(TIME_ANIME3);
        M.girl_dir++;
        girl_draw();
        tm_wait();
    }
    girl_spin();
}

/* 3 to marsh */
static void efc_to_marsh(void)
{
    int i;
    an_girl(g_an, gw(M.girl_dir * 2 + M.girl_anm));
    for (i = 0; i < 5; i++) {
        tm_set(TIME_ANIME2);
        if (g_an[5] != 0) { g_an[4] |= 0x7000; g_an[5] |= 0x7800; }          /* effect chips 14, 15 */
        efc_draw(0);
        g_an[5] &= 0x07FF; g_an[4] &= 0x07FF;
        an_down();
        tm_wait();
    }
    an_zero(g_an);
    g_an[2] = 0x0180; g_an[3] = 0x01C0;                                      /* water chips over the girl */
    for (i = 0; i < 24; i++) {
        tm_set(TIME_MAP_MOVE);
        efc_draw(1);
        tm_wait();
    }
    g_an[2] = 0; g_an[3] = 0;
    efc_draw(1);
}

/* 4 from marsh */
static void efc_from_marsh(void)
{
    int i, bx = gw(M.girl_dir * 2 + M.girl_anm);
    an_zero(g_an);
    for (i = 0; i < 4; i++) {
        tm_set(TIME_ANIME1);
        efc_draw(0);
        tm_wait();
        if (g_an[0] == 0) {
            g_an[5] &= 0x07FF; g_an[4] &= 0x07FF;
            g_an[0] = g_an[2]; g_an[1] = g_an[3]; g_an[2] = g_an[4]; g_an[3] = g_an[5];
            g_an[4] = (u16)bx; bx++; g_an[5] = (u16)bx;
            if (g_an[5] != 0) { g_an[4] |= 0x7000; g_an[5] |= 0x7800; }
        }
        bx += 15;
    }
}

/* EFC_FALLS_SNOW */
static void efc_falls_snow(void)
{
    u16 *t[2];
    int k, i;
    t[0] = g_an1; t[1] = g_an2;
    for (k = 0; k < 2; k++) {
        t[k][5] = t[k][1]; t[k][4] = t[k][0];
        t[k][3] = t[k][2] = t[k][1] = t[k][0] = 0;
        t[k][4] |= 0x4000; t[k][5] |= 0x4800;                                /* effect chips 8, 9 */
    }
    g_an2[4] |= 0x5000; g_an2[5] |= 0x5800;                                  /* effect chips 10, 11 */
    for (i = 0; i < 6; i++) {
        an_load(g_an1); tm_set(TIME_FALLS_ANM); efc_draw(0); tm_wait();
        an_load(g_an2); tm_set(TIME_FALLS_ANM); efc_draw(0); tm_wait();
    }
}

/* EFC_FALLS: the girl falls efc_falls_len chips, dives depth chips and (snow) throws up snow or (water) stays under */
static void efc_falls(int depth, int snow, int locchk_off)
{
    int cx = M.falls_len - 2, d, i;
    if (cx > 0) shift_mapmov(0, 1, cx, 2, locchk_off);
    shift_mapmov(0, 1, 2, 2, 1);
    for (d = 0; d < depth; d++) {
        an_down();
        if (d != 2) { g_an[4] |= 0x4000; g_an[5] |= 0x4800; }
        tm_set(TIME_FALLS_ANM);
        efc_draw(0);
        tm_wait();
    }
    if (snow) {
        efc_falls_snow();
        tm_set(TIME_FALLS_ANM * 4); tm_wait();
    } else {
        for (i = 0; i < 12; i++) {
            tm_set(TIME_FALLS_ANM);
            an_load(g_an2);
            view_bg_draw();
            tm_wait();
        }
    }
    shift_mapmov(0, 1, 2, 0, 1);
}

/* 7 falls (a waterfall) */
static void efc_falls_water(void)
{
    static const u16 a1[6] = { 0x040E, 0x040F, 0x041E, 0x041F, 0x042E, 0x042F };
    static const u16 a2[6] = { 0x040C, 0x040D, 0x041C, 0x041D, 0x042C, 0x042D };
    shift_mapmov(0, 1, 2, 0, 0);
    memcpy(g_an1, a1, sizeof g_an1); memcpy(g_an2, a2, sizeof g_an2);
    efc_falls(3, 0, 0);
}

/* 12 fall (into snow) */
static void efc_falls_snowfield(void)
{
    static const u16 a1[6] = { 0x0008, 0x0009, 0x0018, 0x0019, 0x0028, 0x0029 };
    static const u16 a2[6] = { 0x000A, 0x000B, 0x001A, 0x001B, 0x002A, 0x002B };
    shift_mapmov(0, 1, 1, 0, 0);
    memcpy(g_an1, a1, sizeof g_an1); memcpy(g_an2, a2, sizeof g_an2);
    efc_falls(2, 1, 1);
}

static void efc_updown_out(void)             /* EFC_UPDOWN_OUT */
{
    tm_set(TIME_ANIME2); an_load(g_an1); efc_draw(0); tm_wait();
    tm_set(TIME_ANIME2); an_load(g_an2); efc_draw(0); tm_wait();
    tm_set(TIME_ANIME2); an_zero(g_an); efc_draw(0); tm_wait();
}

static void efc_updown_in(int dirv)          /* EFC_UPDOWN_IN: 1 up, -1 down */
{
    int i;
    tm_set(TIME_ANIME2); an_zero(g_an); efc_draw(0); tm_wait();
    tm_set(TIME_ANIME2); an_load(g_an2); efc_draw(0); tm_wait();
    tm_set(TIME_ANIME2); an_load(g_an1); efc_draw(0); tm_wait();
    M.girl_anm++;                                                /* ANIME_COUNT_REPEAT */
    if (M.girl_anm >= 2) M.girl_anm = 0;
    tm_set(TIME_ANIME2); walk_draw(); tm_wait();
    for (i = 0; i < 3; i++) {
        M.girl_y += dirv;
        tm_set(TIME_ANIME2); walk_draw(); tm_wait();
    }
}

/* the upper half pattern pair (UP, FROM_UP) and lower half pair (DOWN, FROM_DOWN) of the two frames */
static void an_up_frames(int di, int si)
{
    u16 w;
    an_zero(g_an1); an_zero(g_an2);
    w = (u16)(gw(di) + 16);
    g_an1[0] = w; g_an1[1] = (u16)(w + 1); g_an1[2] = (u16)(w + 16); g_an1[3] = (u16)(w + 17);
    w = (u16)(gw(si) + 32);
    g_an2[0] = w; g_an2[1] = (u16)(w + 1);
}
static void an_down_frames(int di, int si)
{
    u16 w;
    an_zero(g_an1); an_zero(g_an2);
    w = gw(di);
    g_an1[2] = w; g_an1[3] = (u16)(w + 1); g_an1[4] = (u16)(w + 16); g_an1[5] = (u16)(w + 17);
    w = gw(si);
    g_an2[4] = w; g_an2[5] = (u16)(w + 1);
}

/* 15 flee from the war god */
static void efc_busin(void)
{
    int i;
    W.dir_x = W.dir_y = 0;
    for (i = 0; i < 6; i++) {
        tm_set(TIME_MAP_SHIFT);
        M.girl_y++;
        walk_draw();
        tm_wait();
    }
}

static void map_efc(int n)
{
    u16 w;
    if (n < 1 || n > 15) return;                                 /* MAP_EFC_SET: out of range = RET */
    tm_wait();
    if (!M.map) return;
    g_shown_ok = 0;
    switch (n) {
    case 1:  efc_to_hole(); break;
    case 2:  W.grand_level = 0; efc_from_hole(); break;
    case 3:  efc_to_marsh(); break;
    case 4:  W.grand_level = -1; efc_from_marsh(); break;
    case 5:  case 6: break;                                      /* camp: empty in the original */
    case 7:  efc_falls_water(); break;
    case 8:  an_up_frames(M.girl_anm == 0 ? 3 : 2, M.girl_anm == 0 ? 2 : 3); efc_updown_out(); break;
    case 9:  an_down_frames(M.girl_anm == 0 ? 1 : 0, M.girl_anm == 0 ? 0 : 1); efc_updown_out(); break;
    case 10: an_up_frames(M.girl_anm == 0 ? 0 : 1, M.girl_anm == 0 ? 1 : 0); efc_updown_in(1); break;
    case 11: an_down_frames(M.girl_anm == 0 ? 2 : 3, M.girl_anm == 0 ? 3 : 2); efc_updown_in(-1); break;
    case 12: efc_falls_snowfield(); break;
    case 13:                                                     /* left */
        an_zero(g_an1); an_zero(g_an2);
        w = gw(M.girl_anm == 0 ? 5 : 4);
        g_an1[0] = (u16)(w + 1); g_an1[2] = (u16)(w + 17); g_an1[4] = (u16)(w + 33);
        efc_updown_out();
        break;
    case 14:                                                     /* right */
        an_zero(g_an1); an_zero(g_an2);
        w = gw(M.girl_anm == 0 ? 7 : 6);
        g_an1[1] = w; g_an1[3] = (u16)(w + 16); g_an1[5] = (u16)(w + 32);
        efc_updown_out();
        break;
    case 15: efc_busin(); break;
    }
}

/* MUSYA_CAMP -> MAP_CAMP (VIEWMAP.ASM). BX 1: load the camp bank (bank 5 = CIPC05.BNK), girl faces front, camp mode; 2: the normal
 * bank 5 again, the girl's direction as it was, walk mode. Then the view is drawn again (MAP_CAMP_DRAW; the 2 x TIME_MAP_MOVE
 * pause of the original is not reproduced: the screen is drawn once). */
static int g_camp_bak_dir;

static void map_camp(int m)
{
    int keep_sw = M.bank_sw;
    if (!M.map) return;
    if (m == 2) { M.girl_dir = g_camp_bak_dir; M.walk_mode = 0; }
    else { g_camp_bak_dir = M.girl_dir; M.girl_dir = 0; M.walk_mode = 1; }
    M.bank_sw = 1 << BANK_GIRL;                                  /* MAP_CAMP loads bank 5 only, whatever the switch bits say */
    load_banks();
    M.bank_sw = keep_sw;
    view_redraw(1);
}

/* MUSYA_WALK: BX 1 day, 2 night, 3 day -> night, 4 night -> day, 5 continue, 6 / 7 west map palette interrupt off / on */
static void walk_call(int mode)
{
    int st;
    switch (mode) {
    case 1: palette(0); t5_set(M.time_day); pulse_on(); break;
    case 2: palette(1); t5_set(M.time_night); pulse_on(); break;
    case 3: fade_begin(0, TIME_EVENING); t5_set(TIME_EVENING); break;
    case 4: fade_begin(1, TIME_MORNING); t5_set(TIME_MORNING); break;
    case 5: t5_set(M.time_left); break;
    case 6: pulse_off(); return;                                 /* MAP_PALET_EFC_OFF */
    case 7: pulse_on(); return;                                  /* MAP_PALET_EFC */
    default: return;
    }
    if (!M.map) { R_AX = 2; R_BX = R_CX = R_DX = R_SI = R_DI = R_BP = 0; return; }
    st = map_move();                                             /* the step timer runs on from the last step (MAP_MOVE) */
    M.time_left = t_left(W.t5_end);
    if (st == 2) M.time_left = 0;
    R_AX = (s16)st;
    R_BX = (s16)(M.loc_x + M.girl_x);                            /* CH_MAP_LOC + CH_GIRL_LOC */
    R_CX = (s16)(M.loc_y + M.girl_y);
    R_DX = (s16)M.girl_dir;
    R_SI = (s16)W.grand_level;
    R_DI = (s16)W.orig_dx;
    R_BP = (s16)W.orig_dy;
}

static int g_note_fn;

static void p_WWMUSYA(void)
{
    int f = (u16)R_AX & 0xFF;
    switch (f) {
    case 1:                                                      /* MUSYA_START */
        M.loc_x = (s16)R_CX; M.loc_y = (s16)R_DX;
        M.girl_x = (s16)R_SI; M.girl_y = (s16)R_DI;
        M.girl_dir = 0; M.girl_anm = 0; M.walk_mode = 0; M.anime_cnt = 0;
        if (load_all((s16)R_BX, (u16)R_BP) == 0) { map_strat(); view_redraw(1); }
        R_AX = 0;
        break;
    case 2: M.time_day = (s16)R_BX; M.time_night = (s16)R_CX; R_AX = 0; break;       /* MUSYA_TIME */
    case 3: walk_call((s16)R_BX); break;                         /* MUSYA_WALK */
    case 4: map_efc((s16)R_BX); R_AX = 0; break;                /* MUSYA_EFC */
    case 5:                                                      /* MUSYA_RELOC */
        M.loc_x = (s16)R_BX; M.loc_y = (s16)R_CX; M.girl_x = (s16)R_DX; M.girl_y = (s16)R_SI;
        map_strat();
        view_redraw((s16)R_DI == 2 ? 2 : 1);
        R_AX = 0;
        break;
    case 6: dirsl_open(); break;                                 /* MUSYA_MODE_RPG: MAP_RPG_MODE = WIDDIRSL_OPEN */
    case 7: dirsl_close(); break;                                /* MUSYA_MODE_NORMAL: MAP_NORMAL_MODE = WIDDIRSL_CLOSE */
    case 8: map_strat(); view_redraw((s16)R_BX == 2 ? 2 : 1); break;   /* MUSYA_REDRAW */
    case 9: load_banks(); break;                                 /* MUSYA_RELOAD: after a battle the banks are read again */
    case 10:                                                     /* MUSYA_MAPSET */
        if (load_all((s16)R_BX, (u16)R_CX) == 0) { M.anime_cnt = 0; map_strat(); }
        break;
    case 11: M.falls_len = (s16)R_BX; break;                     /* MUSYA_FALLS */
    case 12: M.girl_dir = (s16)R_BX & 3; break;                  /* MUSYA_GIRLDIR */
    case 13: map_shift((s16)R_BX, (s16)R_CX, (s16)R_DX, (s16)R_SI, (s16)R_DI); break;     /* MUSYA_MAPSHIFT */
    case 14: map_camp((s16)R_BX); break;                         /* MUSYA_CAMP */
    case 15: musya_dirsl_now_close(); R_BX = (s16)prims_select(); break;                  /* MUSYA_SLCT: the RPG select window is the SLCT window here */
    case 16: yaji_load(); break;                                 /* MUSYA_AFTERCAMPLD: WIDDIRSL_PTLOAD = PT_YAJI_LD */
    case 17:                                                     /* MUSYA_STATUS */
        R_AX = M.type;
        R_BX = M.loc_x + M.girl_x;
        R_CX = M.loc_y + M.girl_y;
        break;
    case 18: {                                                   /* MUSYA_DAY_NIGHT */
        int m = (s16)R_BX;
        if (m == 1) palette(0);
        else if (m == 2) palette(1);
        else if ((m == 3 || m == 4) && type_ok(M.type)) {         /* PALET_EVENING / PALET_MORNING: PALET_OV_LAP, 20 steps every 5 V-syncs */
            fade_begin(m == 4, TIME_PALET_OL);
            while (g_fade_on) { fade_step(); plat_frame(); }
        }
        break; }
    case 19: map_edition((s16)R_BX); break;                      /* MUSYA_EDIT */
    case 20: M.syugo = (s16)R_BX; break;                         /* MAP_SYUGO_SET: only stores the star, edit 2 draws it */
    case 21: load_map(); break;                                  /* MUSYA_MAP_ONLY_LD */
    case 22: break;                                              /* MUSYA_MODE_CLEAR */
    case 23: R_BX = M.time_left; break;                          /* MUSYA_TIMEREAD */
    case 24: M.time_left = 0; break;                             /* MUSYA_TIMECLEAR */
    default:
        if (g_note_fn != f) { g_note_fn = f; plog("WWMUSYA(%d): no such function", f); }
        break;
    }
}

static const PrimEntry TABLE[] = {
    { "WWMUSYA", p_WWMUSYA },
    { NULL, NULL }
};

void musya_init(void)
{
    free_all();
    if (g_yaji_ok) { bank_clear(&g_yaji); g_yaji_ok = 0; }
    g_ds_open = g_ds_now = 0;
    memset(&M, 0, sizeof M);
    M.time_day = M.time_night = 60 * 4;
    M.falls_len = 1;
    g_noted_mask = 0;
    g_note_fn = -1;
    symtab_bind(TABLE);
}

/* test and harness access */
void musya_view(int type, int bank_sw, int loc_x, int loc_y, int girl_x, int girl_y, int dir)
{
    M.loc_x = loc_x; M.loc_y = loc_y; M.girl_x = girl_x; M.girl_y = girl_y;
    M.girl_dir = dir; M.girl_anm = 0; M.walk_mode = 0; M.anime_cnt = 0;
    if (load_all(type, bank_sw) == 0) view_redraw(1);
}
