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
 * NOT DONE YET (each answers with a note in the log and does the least harmful thing; docs/wip-status.md lists them):
 *  walking (WWMUSYA 3: MAP_MOVE and the direction pad window), effects (4), camp (14), the in-map select
 *  (15), the map edits (19: chest open / close, spring, stairs) and guardian star chips (20; the flags are kept), the
 *  day <-> night palette cross fade (18 / 3 with 3 and 4: the end palette is set at once), the west map palette
 *  interrupt (PLTINT_P10), the camp bank CIPC05.BNK, the 10 step "event 50" pick-up, grand level / marsh depth.
 * Walking (3) is ported (see below, Mr Indigo); RPGRUN is still not in WIRED (comma LOAD lists, effects 4, shift 13).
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
    for (y = 0; y < 16; y++) {
        for (x = 0; x < 16; x++) {
            int c = 0, bit = 7 - (x & 7), by = y * 2 + (x >> 3);
            for (p = 0; p < 4; p++) c |= ((buf[p * 32 + by] >> bit) & 1) << p;
            gfx_fb[py + y][px + x] = (u8)c;
        }
    }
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

static void palette(int night)
{
    if (!type_ok(M.type)) return;
    game_palet_set(night ? T_PAL_NIGHT[M.type - 1] : T_PAL_DAY[M.type - 1]);
}

/* ---------------------------------------------------------------- WWMUSYA */


/* ---------------------------------------------------------------- walking (WWMUSYA 3) */

/* MUSYAE.COM function 2 (MAP_MOVE) with its helpers, driven by the wrapper MUSYA_WALK of WIDMUSYA.ASM.
 * Deviations: the direction comes from the pad (d-pad = the 8 arrows of the mouse window WIDDIRSL, TRIANGLE = the camp
 * button) and the arrow window is not drawn; the page flip of the PC98 (VRAM98CHG) does not exist on the DOS/V build the
 * port follows, so VRAM98FLAG stays 0 and the time out / event 50 checks run on every pass, as there. Not ported yet:
 * GRAND_LEVEL_AJAST (the girl sinks in a marsh: grand level and the one chip shift stay 0), the camp walk mode, and the
 * palette interrupt of the west map (modes 6 and 7). */
enum {
    GIRL_MIN_X = 4, GIRL_MIN_Y = 4, GIRL_MAX_X = 20, GIRL_MAX_Y = 16,
    GIRL_MIN2_X = 0, GIRL_MIN2_Y = 0, GIRL_MAX2_X = 26, GIRL_MAX2_Y = 21,
    GIRL_HIGHT = 3, DIR_AJAST_LENG = 12,
    TIME_MAP_MOVE = 7, TIME_MAP_SHIFT = 7, TIME_EVENING = 60 * 2, TIME_MORNING = 60 * 2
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
    if (M.loc_x + M.girl_x != W.old_loc_x + W.old_girl_x || M.loc_y + M.girl_y != W.old_loc_y + W.old_girl_y) {
        M.girl_anm++;                                            /* ANIME_COUNT_REPEAT */
        if (M.girl_anm >= 2) M.girl_anm = 0;
    }
    put_view_get();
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

/* WIDDIRSL read on the pad: steps and the camp button (BX 5) */
static int read_dir(int *dx, int *dy)
{
    u32 b = plat_buttons();
    *dx = ((b & PM2_BTN_RIGHT) ? 1 : 0) - ((b & PM2_BTN_LEFT) ? 1 : 0);
    *dy = ((b & PM2_BTN_DOWN) ? 1 : 0) - ((b & PM2_BTN_UP) ? 1 : 0);
    return (b & PM2_BTN_TRIANGLE) ? 5 : 0;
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
            btn = read_dir(&dx, &dy);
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
        if (W.chk1 == 7) { status = 1; break; }                  /* place event */
        plat_frame();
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

/* MUSYA_WALK: BX 1 day, 2 night, 3 day -> night, 4 night -> day, 5 continue, 6 / 7 west map palette interrupt off / on */
static void walk_call(int mode)
{
    int st;
    switch (mode) {
    case 1: palette(0); t5_set(M.time_day); break;
    case 2: palette(1); t5_set(M.time_night); break;
    case 3: fade_begin(0, TIME_EVENING); t5_set(TIME_EVENING); break;
    case 4: fade_begin(1, TIME_MORNING); t5_set(TIME_MORNING); break;
    case 5: t5_set(M.time_left); break;
    default: note_once(1, "the west map palette interrupt (WWMUSYA 3 with 6 / 7)"); return;
    }
    if (!M.map) { R_AX = 2; R_BX = R_CX = R_DX = R_SI = R_DI = R_BP = 0; return; }
    t8_set(0);
    st = map_move();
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
        if (load_all((s16)R_BX, (u16)R_BP) == 0) view_redraw(1);
        R_AX = 0;
        break;
    case 2: M.time_day = (s16)R_BX; M.time_night = (s16)R_CX; R_AX = 0; break;       /* MUSYA_TIME */
    case 3: walk_call((s16)R_BX); break;                         /* MUSYA_WALK */
    case 4: note_once(2, "WWMUSYA(4) effects"); R_AX = 0; break;
    case 5:                                                      /* MUSYA_RELOC */
        M.loc_x = (s16)R_BX; M.loc_y = (s16)R_CX; M.girl_x = (s16)R_DX; M.girl_y = (s16)R_SI;
        view_redraw((s16)R_DI == 2 ? 2 : 1);
        R_AX = 0;
        break;
    case 6: note_once(4, "the arrow window of WWMUSYA(6) (the pad needs none)"); break;       /* MUSYA_MODE_RPG */
    case 7: break;                                               /* MUSYA_MODE_NORMAL */
    case 8: view_redraw((s16)R_BX == 2 ? 2 : 1); break;          /* MUSYA_REDRAW */
    case 9: load_banks(); break;                                 /* MUSYA_RELOAD: after a battle the banks are read again */
    case 10:                                                     /* MUSYA_MAPSET */
        if (load_all((s16)R_BX, (u16)R_CX) == 0) { M.anime_cnt = 0; }
        break;
    case 11: M.falls_len = (s16)R_BX; break;                     /* MUSYA_FALLS */
    case 12: M.girl_dir = (s16)R_BX & 3; break;                  /* MUSYA_GIRLDIR */
    case 13: map_shift((s16)R_BX, (s16)R_CX, (s16)R_DX, (s16)R_SI, (s16)R_DI); break;     /* MUSYA_MAPSHIFT */
    case 14: note_once(16, "WWMUSYA(14) camp"); break;
    case 15: R_BX = (s16)prims_select(); break;                  /* MUSYA_SLCT: the RPG select window is the SLCT window here */
    case 16: break;                                              /* MUSYA_AFTERCAMPLD: reloads the pad window patterns */
    case 17:                                                     /* MUSYA_STATUS */
        R_AX = M.type;
        R_BX = M.loc_x + M.girl_x;
        R_CX = M.loc_y + M.girl_y;
        break;
    case 18: {                                                   /* MUSYA_DAY_NIGHT: the cross fade is not ported */
        int m = (s16)R_BX;
        if (m == 3 || m == 4) note_once(64, "the day <-> night palette cross fade");
        if (m == 1 || m == 4) palette(0); else if (m == 2 || m == 3) palette(1);
        break; }
    case 19: {                                                   /* MUSYA_EDIT: the flag is kept, the map is not changed yet */
        int k = (s16)R_BX;
        note_once(128, "WWMUSYA(19) map edits");
        if (k >= 1 && k < NEDIT) M.edit[k] = 1;
        else if (k >= 10 && k <= 14) { /* chest close 1..5 clears the open flag of 5..9 */ M.edit[k - 5] = 0; }
        break; }
    case 20: M.syugo = (s16)R_BX; note_once(256, "WWMUSYA(20) guardian star chips"); break;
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
