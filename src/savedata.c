/* savedata.c - save slots: FFDISK(1,2,3) of KOSO/BBCTOOL2.ASM -> PDISK_SAVE / PDISK_LOAD / PDISK_CHECK of KOSO6/PARADISK.ASM.
 *
 * File format (version "PM2/ver1.02", checked against real English DOS saves, 6930 bytes):
 *   12 bytes  "PM2/ver1.02",0
 *    2        header size = 44
 *   18 + 18   first name, family name (HEADER_FIRST_NAME .. ), 4 words year, month, weekday, day
 *    2        10 = number of parameter blocks, then for each: word length, then that many words:
 *             base 10, technical 45, money 2, profile 19, battle 5, status 22, counter 161, ura 7, event 147, calendar 14
 *    4 x (2 + 32)  NAME_FIRST, NAME_FIRST[2], NAME_FAMILY, NAME_FAMILY[2] (length word, then the bytes)
 *    2 + 2     ROOM_PIC, DRESS_NUM
 *    3 x       dress, equip, arms: icon, gold, name (16), effect (64), help (18), each text with a length word
 *    2 + 2     ITEM_MAX, ITEM_DIM (50), then 50 x (icon, gold, attribute, name, effect, help)
 *    2 + 16    the health care text
 * Older files (header "PM2/ver1.00" and "1.01") have a 12 byte header with no size field: the loader handles both, as
 * PARA_AREA_LOAD does. A save of this port is a valid DOS save.
 *
 * Where the game keeps the data (the original saves its own memory areas; here each block is a run of script variables):
 *  - parameter blocks: the cells named by pcalc_para_clear() (same names, same lengths). Words of the technical block that
 *    no script variable names (V_KOGK_KIN, T_BK_*, H_BK_*) are kept by pcalc.c: pcalc_hidden_cell().
 *  - item and equipment texts: items.c (items_text_ptr), republished after a load.
 *  - NAME_FIRST / NAME_FAMILY: the EXE reserves two words each (pointers in the original), too little to hold text in place,
 *    so the text lives in four 32 byte buffers here (savedata_strvar / savedata_strcopy, hooked into STRCOPY and the text
 *    variable reader in game.c). This also lets a name be longer than 3 letters.
 *  - S_HEALTH_CARE: text variable in the script area, 16 bytes.
 * Deviations: the original raises BBERROR 101 on a disk error; here the call answers 1. FFDISK(3) hands over the name as
 * "first family" (the original gives two strings of a buffer; the data select window joins them with a middle dot).
 * Not verified: nothing compiled into a running game; the pure part (decode / encode) is checked against real saves by
 * tools/savedata_harness.c and tools/savedatacheck.py.
 */
#include "savedata.h"
#include "bb.h"
#include "fs.h"
#include "items.h"
#include "log.h"
#include "pcalc.h"
#include "symtab.h"

const int SD_TBL_LEN[SD_TABLES] = { 10, 45, 2, 19, 5, 22, 161, 7, 147, 14 };

/* first script variable of each block (the same list as pcalc_para_clear: PARAMETR.ASM PARA_*_TOP) */
static const char *const BLOCK_FIRST[SD_TABLES] = {
    "B_TAIRYOKU", "H_SENSHI", "GOLD_GIRL", "P_BLOOD", "W_HP_MAX", "S_BYOUKI", "RUN_OSHIRO", "URA_BREAST_TYPE", "E_RIVAL", "VAL_YEAR"
};

static const char HEADER_DATA[12] = { 'P', 'M', '2', '/', 'v', 'e', 'r', '1', '.', '0', '2', 0 };
enum { HEADER_LEN = 12, HEADER_PROFILE_LEN = 18 + 18 + 2 + 2 + 2 + 2, LOAD_DATA_LENGTH = 7000 };

/* ------------------------------------------------------------------ pure: the file */

typedef struct { const u8 *p; const u8 *end; int bad; } Rd;

static u16 rd_w(Rd *r)
{
    u16 v;
    if (r->p + 2 > r->end) { r->bad = 1; return 0; }
    v = (u16)(r->p[0] | (r->p[1] << 8));
    r->p += 2;
    return v;
}

/* LOD_STRING: a length word, then that many bytes; at most cap are kept (the rest of dst stays zero) */
static void rd_str(Rd *r, char *dst, int cap)
{
    int n = rd_w(r), keep = n < cap ? n : cap;
    memset(dst, 0, (size_t)cap);
    if (r->p + n > r->end) { r->bad = 1; return; }
    memcpy(dst, r->p, (size_t)keep);
    r->p += n;
}

static void rd_item(Rd *r, SdItem *it, int with_attr)
{
    it->icon = (s16)rd_w(r);
    it->gold = (s16)rd_w(r);
    it->attr = with_attr ? (s16)rd_w(r) : 0;
    rd_str(r, it->name, SD_INAME_LEN);
    rd_str(r, it->prog, SD_IPROG_LEN);
    rd_str(r, it->help, SD_IHELP_LEN);
}

int savedata_decode(const u8 *d, u32 n, SaveImage *im)
{
    Rd r;
    int i, k, count, dim;
    r.p = d; r.end = d + n; r.bad = 0;
    memset(im, 0, sizeof(*im));
    if (n < HEADER_LEN + 2 || memcmp(d, "PM2/ver", 7) != 0) return 1;

    /* the header: the name and date copy (HEADER_GET) */
    if (d[7] == '1' && d[8] == '.' && d[9] == '0' && (d[10] == '0' || d[10] == '1')) {
        r.p += 12;                                       /* ver1.00 / 1.01: no header size field, no profile */
    } else {
        int sz;
        r.p += HEADER_LEN;
        sz = rd_w(&r);
        if (sz >= HEADER_PROFILE_LEN && r.p + HEADER_PROFILE_LEN <= r.end) {
            memcpy(im->first, r.p, SD_PROFILE_NAME);
            memcpy(im->family, r.p + SD_PROFILE_NAME, SD_PROFILE_NAME);
            im->year  = (s16)(r.p[36] | (r.p[37] << 8));
            im->month = (s16)(r.p[38] | (r.p[39] << 8));
            im->week  = (s16)(r.p[40] | (r.p[41] << 8));
            im->day   = (s16)(r.p[42] | (r.p[43] << 8));
        }
        r.p += sz;
    }

    count = rd_w(&r);                                    /* LOD_TABLE: the file's own lengths, clamped to the block */
    for (i = 0; i < count && !r.bad; i++) {
        int len = rd_w(&r);
        if (r.p + 2 * len > r.end) { r.bad = 1; break; }
        if (i < SD_TABLES)
            for (k = 0; k < len && k < SD_TBL_LEN[i]; k++) im->tbl[i][k] = (s16)(r.p[2 * k] | (r.p[2 * k + 1] << 8));
        r.p += 2 * len;
    }
    for (i = 0; i < 4; i++) rd_str(&r, im->name[i], SD_NAME_LEN);
    im->room_pic = (s16)rd_w(&r);
    im->dress_num = (s16)rd_w(&r);
    for (i = 0; i < 3; i++) rd_item(&r, &im->eq[i], 0);
    im->item_max = (s16)rd_w(&r);
    dim = rd_w(&r);
    for (i = 0; i < dim && !r.bad; i++) {
        SdItem tmp;
        rd_item(&r, i < SD_ITEMS ? &im->item[i] : &tmp, 1);
    }
    /* LOD_STRING_CK: the health care text is absent in the oldest files, and a length of 1000 or more is not a text */
    if (!r.bad && r.p + 2 <= r.end) {
        const u8 *save = r.p;
        int len = rd_w(&r);
        if (len >= 1000) r.p = save;
        else { r.p = save; rd_str(&r, im->health, SD_HEALTH_LEN); }
    }
    return r.bad ? 1 : 0;
}

typedef struct { u8 *p; u32 left; int bad; } Wr;

static void wr_w(Wr *w, int v)
{
    if (w->left < 2) { w->bad = 1; return; }
    w->p[0] = (u8)(v & 0xFF); w->p[1] = (u8)((v >> 8) & 0xFF);
    w->p += 2; w->left -= 2;
}

static void wr_bytes(Wr *w, const void *s, int n)
{
    if (w->left < (u32)n) { w->bad = 1; return; }
    memcpy(w->p, s, (size_t)n);
    w->p += n; w->left -= (u32)n;
}

static void wr_str(Wr *w, const char *s, int len) { wr_w(w, len); wr_bytes(w, s, len); }

static void wr_item(Wr *w, const SdItem *it, int with_attr)
{
    wr_w(w, it->icon);
    wr_w(w, it->gold);
    if (with_attr) wr_w(w, it->attr);
    wr_str(w, it->name, SD_INAME_LEN);
    wr_str(w, it->prog, SD_IPROG_LEN);
    wr_str(w, it->help, SD_IHELP_LEN);
}

u32 savedata_encode(const SaveImage *im, u8 *out, u32 cap)
{
    Wr w;
    int i, k;
    w.p = out; w.left = cap; w.bad = 0;
    wr_bytes(&w, HEADER_DATA, HEADER_LEN);
    wr_w(&w, HEADER_PROFILE_LEN);
    wr_bytes(&w, im->first, SD_PROFILE_NAME);
    wr_bytes(&w, im->family, SD_PROFILE_NAME);
    wr_w(&w, im->year); wr_w(&w, im->month); wr_w(&w, im->week); wr_w(&w, im->day);
    wr_w(&w, SD_TABLES);
    for (i = 0; i < SD_TABLES; i++) {
        wr_w(&w, SD_TBL_LEN[i]);
        for (k = 0; k < SD_TBL_LEN[i]; k++) wr_w(&w, im->tbl[i][k]);
    }
    for (i = 0; i < 4; i++) wr_str(&w, im->name[i], SD_NAME_LEN);
    wr_w(&w, im->room_pic);
    wr_w(&w, im->dress_num);
    for (i = 0; i < 3; i++) wr_item(&w, &im->eq[i], 0);
    wr_w(&w, im->item_max);
    wr_w(&w, SD_ITEMS);
    for (i = 0; i < SD_ITEMS; i++) wr_item(&w, &im->item[i], 1);
    wr_str(&w, im->health, SD_HEALTH_LEN);
    return w.bad ? 0 : cap - w.left;
}

/* MAKE_FLNAME: "F1xx.GNX", xx = digits 3 and 4 of the five digit number */
void savedata_file_name(int n, char *out)
{
    if (n < 0) n = 0;
    snprintf(out, 16, "F1%02d.GNX", n % 100);
}

/* ------------------------------------------------------------------ name text buffers */

static char g_nm[4][SD_NAME_LEN];
static int  g_nm_addr[2] = { -1, -1 };         /* word addresses of NAME_FIRST, NAME_FAMILY */
/* S_HEALTH_CARE is a one word pointer to the 16 byte buffer HLSTR in the original (PARAMETR.ASM: S_HEALTH_CARE DW HLSTR),
 * so STRCOPY(S_HEALTH_CARE) fills the buffer, not the word. Here the text lives in its own buffer, like the names. */
static char g_health[SD_NAME_LEN];
static int  g_health_addr = -1;

static void resolve_names(void)
{
    const Sym *a, *b;
    if (g_nm_addr[0] >= 0) return;
    a = symtab_find("NAME_FIRST"); b = symtab_find("NAME_FAMILY");
    g_nm_addr[0] = (a && a->is_data) ? a->addr : -2;
    g_nm_addr[1] = (b && b->is_data) ? b->addr : -2;
    a = symtab_find("S_HEALTH_CARE");
    g_health_addr = (a && a->is_data) ? a->addr : -2;
}

static char *name_buf(int addr)
{
    resolve_names();
    if (addr >= 0 && addr == g_nm_addr[0]) return g_nm[0];
    if (addr >= 0 && addr == g_nm_addr[1]) return g_nm[2];
    if (addr >= 0 && addr == g_health_addr) return g_health;
    return NULL;
}

const char *savedata_strvar(int addr) { return name_buf(addr); }

int savedata_strcopy(int addr, const char *src)
{
    char *b = name_buf(addr);
    size_t n;
    if (!b) return 0;
    n = strlen(src);
    if (n > SD_NAME_LEN - 1) n = SD_NAME_LEN - 1;
    memset(b, 0, SD_NAME_LEN);
    memcpy(b, src, n);
    return 1;
}

/* ------------------------------------------------------------------ the game <-> the image */

static s16 *cells(const char *name, int words)
{
    const Sym *s = symtab_find(name);
    if (!s || !s->is_data || s->addr + words > VAR_WORDS) return NULL;
    return &g_var[s->addr];
}

static void get_item_texts(SdItem *it, int kind, int idx)
{
    int len;
    char *p;
    if ((p = items_text_ptr(kind, idx, 0, &len)) != NULL) memcpy(it->name, p, (size_t)len);
    if ((p = items_text_ptr(kind, idx, 1, &len)) != NULL) memcpy(it->prog, p, (size_t)len);
    if ((p = items_text_ptr(kind, idx, 2, &len)) != NULL) memcpy(it->help, p, (size_t)len);
}

static void put_item_texts(const SdItem *it, int kind, int idx)
{
    int len;
    char *p;
    if ((p = items_text_ptr(kind, idx, 0, &len)) != NULL) memcpy(p, it->name, (size_t)len);
    if ((p = items_text_ptr(kind, idx, 1, &len)) != NULL) memcpy(p, it->prog, (size_t)len);
    if ((p = items_text_ptr(kind, idx, 2, &len)) != NULL) memcpy(p, it->help, (size_t)len);
}

static const char *const EQ_CELLS[3][2] = { { "DRESS_ICON", "DRESS_GOLD" }, { "EQUIP_ICON", "EQUIP_GOLD" }, { "ARMS_ICON", "ARMS_GOLD" } };

static void image_from_game(SaveImage *im)
{
    int i, k;
    s16 *c;
    memset(im, 0, sizeof(*im));
    for (i = 0; i < SD_TABLES; i++) {
        c = cells(BLOCK_FIRST[i], SD_TBL_LEN[i]);
        if (!c) { plog("savedata: %s missing", BLOCK_FIRST[i]); continue; }
        for (k = 0; k < SD_TBL_LEN[i]; k++) {
            s16 *h = (i == 1) ? pcalc_hidden_cell(k) : NULL;
            im->tbl[i][k] = h ? *h : c[k];
        }
    }
    resolve_names();
    memcpy(im->name[0], g_nm[0], SD_NAME_LEN);
    memcpy(im->name[1], g_nm[1], SD_NAME_LEN);
    memcpy(im->name[2], g_nm[2], SD_NAME_LEN);
    memcpy(im->name[3], g_nm[3], SD_NAME_LEN);
    memcpy(im->first, g_nm[0], SD_PROFILE_NAME);
    memcpy(im->family, g_nm[2], SD_PROFILE_NAME);
    if ((c = cells("VAL_YEAR", 4)) != NULL) { im->year = c[0]; im->month = c[1]; im->week = c[2]; im->day = c[3]; }
    if ((c = cells("ROOM_PIC", 1)) != NULL) im->room_pic = *c;
    if ((c = cells("DRESS_NUM", 1)) != NULL) im->dress_num = *c;
    for (i = 0; i < 3; i++) {
        if ((c = cells(EQ_CELLS[i][0], 1)) != NULL) im->eq[i].icon = *c;
        if ((c = cells(EQ_CELLS[i][1], 1)) != NULL) im->eq[i].gold = *c;
        get_item_texts(&im->eq[i], i + 1, 0);
    }
    if ((c = cells("ITEM_MAX", 1)) != NULL) im->item_max = *c;
    for (i = 0; i < SD_ITEMS; i++) {
        if ((c = cells("ITEM_ICON", SD_ITEMS)) != NULL) im->item[i].icon = c[i];
        if ((c = cells("ITEM_GOLD", SD_ITEMS)) != NULL) im->item[i].gold = c[i];
        if ((c = cells("ITEM_ATTR", SD_ITEMS)) != NULL) im->item[i].attr = c[i];
        get_item_texts(&im->item[i], 0, i);
    }
    resolve_names();
    memcpy(im->health, g_health, SD_HEALTH_LEN);
}

static void game_from_image(const SaveImage *im)
{
    int i, k;
    s16 *c;
    for (i = 0; i < SD_TABLES; i++) {
        c = cells(BLOCK_FIRST[i], SD_TBL_LEN[i]);
        if (!c) continue;
        for (k = 0; k < SD_TBL_LEN[i]; k++) {
            s16 *h = (i == 1) ? pcalc_hidden_cell(k) : NULL;
            if (h) *h = im->tbl[i][k]; else c[k] = im->tbl[i][k];
        }
    }
    resolve_names();
    for (i = 0; i < 4; i++) { memcpy(g_nm[i], im->name[i], SD_NAME_LEN); g_nm[i][SD_NAME_LEN - 1] = 0; }
    if ((c = cells("ROOM_PIC", 1)) != NULL) *c = im->room_pic;
    if ((c = cells("DRESS_NUM", 1)) != NULL) *c = im->dress_num;
    for (i = 0; i < 3; i++) {
        if ((c = cells(EQ_CELLS[i][0], 1)) != NULL) *c = im->eq[i].icon;
        if ((c = cells(EQ_CELLS[i][1], 1)) != NULL) *c = im->eq[i].gold;
        put_item_texts(&im->eq[i], i + 1, 0);
    }
    if ((c = cells("ITEM_MAX", 1)) != NULL) *c = im->item_max;
    for (i = 0; i < SD_ITEMS; i++) {
        if ((c = cells("ITEM_ICON", SD_ITEMS)) != NULL) c[i] = im->item[i].icon;
        if ((c = cells("ITEM_GOLD", SD_ITEMS)) != NULL) c[i] = im->item[i].gold;
        if ((c = cells("ITEM_ATTR", SD_ITEMS)) != NULL) c[i] = im->item[i].attr;
        put_item_texts(&im->item[i], 0, i);
    }
    memset(g_health, 0, sizeof(g_health));
    memcpy(g_health, im->health, SD_HEALTH_LEN);
    g_health[SD_HEALTH_LEN - 1] = 0;
    items_publish_all();
}

/* ------------------------------------------------------------------ FFDISK */

static int read_image(int n, SaveImage *im)       /* 0 = ok, 1 = error, 101 = not found */
{
    char fn[16];
    u32 size = 0;
    u8 *d;
    int rc;
    savedata_file_name(n, fn);
    if (fs_loose_size(fn) < 0) return 101;
    d = fs_read_loose(fn, &size);
    if (!d) return 1;
    if (size > LOAD_DATA_LENGTH * 4u) { free(d); return 1; }
    rc = savedata_decode(d, size, im);
    free(d);
    return rc ? 1 : 0;
}

int savedata_save(int n)
{
    static SaveImage im;
    static u8 buf[8192];
    char fn[16];
    u32 len;
    image_from_game(&im);
    len = savedata_encode(&im, buf, sizeof(buf));
    if (!len) return 1;
    savedata_file_name(n, fn);
    if (fs_write_loose(fn, buf, len) != 0) { plog("savedata: cannot write %s", fn); return 1; }
    return 0;
}

int savedata_load(int n)
{
    static SaveImage im;
    int rc = read_image(n, &im);
    if (rc) return rc;
    game_from_image(&im);
    return 0;
}

int savedata_check(int n, int *y, int *m, int *w, int *d, char *name, size_t cap)
{
    static SaveImage im;
    int rc = read_image(n, &im);
    char a[SD_PROFILE_NAME + 1], b[SD_PROFILE_NAME + 1];
    if (rc) return rc;
    memcpy(a, im.first, SD_PROFILE_NAME);   a[SD_PROFILE_NAME] = 0;
    memcpy(b, im.family, SD_PROFILE_NAME);  b[SD_PROFILE_NAME] = 0;
    *y = im.year; *m = im.month; *w = im.week; *d = im.day;
    snprintf(name, cap, "%s %s", a, b);
    return 0;
}

/* FFDISK(1,n) save, (2,n) load, (3,n) check. In: AX function, BX slot. Out: AX result; (3) BX year, CX month, DX weekday,
 * SI day, DI the name as a text handle. */
void savedata_ffdisk(void)
{
    static char name[2][48];
    static int flip;
    int fn = (u16)g_var[0], n = (u16)g_var[1];
    int y = 0, m = 0, w = 0, d = 0, rc;
    switch (fn) {
    case 1: g_var[0] = (s16)savedata_save(n); break;
    case 2: g_var[0] = (s16)savedata_load(n); break;
    case 3:
        flip ^= 1;
        rc = savedata_check(n, &y, &m, &w, &d, name[flip], sizeof(name[flip]));
        g_var[0] = (s16)rc;
        if (rc == 0) {
            g_var[1] = (s16)y; g_var[2] = (s16)m; g_var[3] = (s16)w; g_var[4] = (s16)d;
            g_var[5] = (s16)bb_str_temp(name[flip]);
        }
        break;
    default: break;
    }
}
