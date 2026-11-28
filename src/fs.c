/* fs.c - LIBINDEX.DIR resolver and LBX member reader. */
#include "perf.h"
#include "fs.h"
#include "log.h"
#include "platform.h"
#include <ctype.h>
#include <errno.h>
#include <unistd.h>

#define MAX_LIBS 96
#define REC_LEN  11

typedef struct { char name[13]; u32 off, size; } LbxEnt;
typedef struct {
    char    lib[8];
    int     state;            /* 0 = not tried, 1 = ok, -1 = unavailable */
    LbxEnt *ent;
    int     n;
} Lib;

static char g_dir[512];
static u8  *g_idx;
static u32  g_idx_len;
static Lib  g_libs[MAX_LIBS];
static int  g_nlibs;

static u16 rd16(const u8 *p) { return (u16)(p[0] | (p[1] << 8)); }
static u32 rd32(const u8 *p) { return (u32)p[0] | ((u32)p[1] << 8) | ((u32)p[2] << 16) | ((u32)p[3] << 24); }

static u8 *fs_read_loose_impl(const char *name, u32 *size)
{
    char path[560];
    FILE *f;
    long n;
    u8 *buf;

    snprintf(path, sizeof(path), "%s%s", g_dir, name);
    f = fopen(path, "rb");
    if (!f) { plog("fs: loose open FAILED '%s' errno=%d", path, errno); return NULL; }
    fseek(f, 0, SEEK_END);
    n = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (n <= 0) { plog("fs: loose '%s' empty/unsized (n=%ld)", path, n); fclose(f); return NULL; }
    plog("fs: loose ok '%s' %ld bytes", path, n);
    buf = (u8 *)malloc((size_t)n + 1);
    if (!buf) { fclose(f); return NULL; }
    if (fread(buf, 1, (size_t)n, f) != (size_t)n) { free(buf); fclose(f); return NULL; }
    fclose(f);
    buf[n] = 0;
    if (size) *size = (u32)n;
    return buf;
}

u8 *fs_read_loose(const char *name, u32 *size)
{
    u8 *d;
    PERF_ENTER(PF_IO);
    d = fs_read_loose_impl(name, size);
    PERF_LEAVE();
    return d;
}

static int list_dir_cb(const char *name, int is_dir, void *ud)
{
    int *n = (int *)ud;
    if (*n >= 80) return 1;
    plog("fs:   %s%s", name, is_dir ? "/" : "");
    (*n)++;
    return 0;
}

static void list_dir(const char *path)
{
    int n = 0;
    if (plat_list_dir(path, list_dir_cb, &n) < 0) { plog("fs: dir '%s' cannot be opened", path); return; }
    plog("fs: dir '%s' listed (%d entries)", path, n);
}

/* Where the game files may be: next to the EBOOT, or (repo layout: build in psp/, files in ../data/)
 * in a data folder of one of the parent folders. */
int fs_init(const char *dir)
{
    char cwd[512], base[512], cand[8][1100];   /* > base + "/" + dir, so snprintf cannot truncate */
    int n = 0, i, up;

    {
        const char *pd = plat_data_dir();       /* the platform may know a better place (app folder, Android storage) */
        if (pd && *pd) snprintf(cand[n++], sizeof(cand[0]), "%s", pd);
    }
    snprintf(cand[n++], sizeof(cand[0]), "%s", dir);
    if (getcwd(cwd, sizeof(cwd))) {
        size_t l = strlen(cwd);
        char *q;
        for (q = cwd; *q; q++) if (*q == '\\') *q = '/';      /* Windows */
        snprintf(base, sizeof(base), "%s", cwd);
        while (l > 1 && base[l - 1] == '/') base[--l] = 0;
        list_dir(base);
        snprintf(cand[n++], sizeof(cand[0]), "%s/%s", base, dir);
        snprintf(cand[n++], sizeof(cand[0]), "%s/", base);
        for (up = 0; up < 3 && n + 1 < 8; up++) {
            char *slash = strrchr(base, '/');
            if (!slash || slash == base || slash[-1] == ':') break;   /* reached the drive root */
            *slash = 0;
            snprintf(cand[n++], sizeof(cand[0]), "%s/%s", base, dir);
        }
    } else {
        plog("fs: getcwd failed");
    }
    for (i = 0; i < n; i++) {
        size_t l = strlen(cand[i]);
        if (l >= sizeof(g_dir) - 1) continue;
        memcpy(g_dir, cand[i], l + 1);
        plog("fs_init: trying folder '%s'", g_dir);
        g_idx = fs_read_loose("LIBINDEX.DIR", &g_idx_len);
        if (g_idx) { plog("fs_init: using folder '%s'", g_dir); return 0; }
    }
    return -1;
}

/* Wildcard match exactly as the original index scan (DSKCH2.ASM).
 * rec: 11-byte record. name: upper-case, zero padded to >= 16 bytes.
 * Returns number of record chars consumed, or -1 for no match. */
static int match_record(const u8 *rec, const u8 *name)
{
    int i = 0, j = 0, cnt;

    if (rec[0] == 0 || rec[0] != name[0]) return -1;
    for (cnt = 0; cnt < 8; cnt++) {
        u8 a = rec[i++];
        u8 b = name[j++];
        if (a <= ' ') {
            if (b <= ' ') return i;
            return -1;                          /* pattern ended, name did not */
        }
        if (a == '*') {
            if (rec[i] != '.') return i;        /* plain trailing wildcard */
            /* "*.EXT": jump the name to its '.' and keep comparing */
            j--;
            for (;;) {
                b = name[j++];
                if (b <= ' ') return -1;
                if (b == '.') { j--; break; }
            }
            continue;
        }
        if (a == '?') continue;
        if (a != b) return -1;
    }
    return i;
}

static int resolve_lib(const char *name, char *lib /* >= 5 */)
{
    u8 up[24];
    u32 pos = 0;
    size_t n = strlen(name), k;

    memset(up, 0, sizeof(up));
    for (k = 0; k < n && k < 12; k++) up[k] = (u8)toupper((unsigned char)name[k]);

    lib[0] = 0;
    while (g_idx && pos < g_idx_len) {
        u8 c = g_idx[pos];
        if (c == 0 || c == 0x1A) break;
        if (c < ' ') { pos++; continue; }
        if (c == '#' || c == '$') { pos += REC_LEN; continue; }
        if (pos + REC_LEN > g_idx_len) break;
        {
            int used = match_record(g_idx + pos, up);
            if (used >= 0) {
                int rem = 10 - used, q = used, o = 0;
                while (rem > 0 && g_idx[pos + q] <= ' ') { q++; rem--; }
                while (rem > 0 && o < 4 && g_idx[pos + q] > ' ') {
                    lib[o++] = (char)toupper(g_idx[pos + q]);
                    q++; rem--;
                }
                lib[o] = 0;
                return o > 0;
            }
        }
        pos += REC_LEN;
    }
    return 0;
}

/* Open-handle cache for the .LBX files. Each fopen/fclose is a round trip to the storage (about 15 ms over
 * PSPLINK host0), and every member read used to pay for both. Eight handles, least recently used is closed first. */
#define FC_N 8
static struct { char lib[8]; FILE *f; unsigned tick; } g_fc[FC_N];
static unsigned g_fc_tick;

static FILE *fc_get(const char *lib, const char *path)
{
    int i, v = 0;
    for (i = 0; i < FC_N; i++)
        if (g_fc[i].f && strcmp(g_fc[i].lib, lib) == 0) { g_fc[i].tick = ++g_fc_tick; return g_fc[i].f; }
    for (i = 0; i < FC_N; i++) {
        if (!g_fc[i].f) { v = i; break; }
        if (g_fc[i].tick < g_fc[v].tick) v = i;
    }
    if (g_fc[v].f) { fclose(g_fc[v].f); g_fc[v].f = NULL; }
    g_fc[v].f = fopen(path, "rb");
    if (!g_fc[v].f) return NULL;
    strncpy(g_fc[v].lib, lib, sizeof(g_fc[v].lib) - 1);
    g_fc[v].lib[sizeof(g_fc[v].lib) - 1] = 0;
    g_fc[v].tick = ++g_fc_tick;
    return g_fc[v].f;
}

static Lib *open_lib(const char *lib)
{
    int i;
    Lib *L;
    char path[560];
    FILE *f;
    long sz;
    u8 foot[6];
    int count;
    u32 dirpos;
    u8 *raw;
    int k;

    for (i = 0; i < g_nlibs; i++)
        if (strcmp(g_libs[i].lib, lib) == 0) return g_libs[i].state > 0 ? &g_libs[i] : NULL;
    if (g_nlibs >= MAX_LIBS) return NULL;

    L = &g_libs[g_nlibs++];
    memset(L, 0, sizeof(*L));
    strncpy(L->lib, lib, sizeof(L->lib) - 1);
    L->state = -1;

    snprintf(path, sizeof(path), "%s%s.LBX", g_dir, lib);
    f = fopen(path, "rb");
    if (!f) { plog("fs: lib open FAILED '%s'", path); return NULL; }
    fseek(f, 0, SEEK_END);
    sz = ftell(f);
    if (sz < 6) { plog("fs: lib '%s' too small (%ld)", path, sz); fclose(f); return NULL; }
    fseek(f, sz - 6, SEEK_SET);
    if (fread(foot, 1, 6, f) != 6) { fclose(f); return NULL; }
    count = rd16(foot);
    dirpos = (u32)sz - 6 - (u32)count * 20;
    plog("fs: lib '%s' size=%ld count=%d dirpos=%u footer_dirpos=%u", path, sz, count, (unsigned)dirpos, (unsigned)rd32(foot + 2));
    if (count == 0 || (long)dirpos < 0 || rd32(foot + 2) != dirpos) { plog("fs: lib '%s' footer check FAILED", path); fclose(f); return NULL; }
    raw = (u8 *)malloc((size_t)count * 20);
    L->ent = (LbxEnt *)malloc(sizeof(LbxEnt) * (size_t)count);
    if (!raw || !L->ent) { free(raw); free(L->ent); L->ent = NULL; fclose(f); return NULL; }
    fseek(f, (long)dirpos, SEEK_SET);
    if (fread(raw, 1, (size_t)count * 20, f) != (size_t)count * 20) {
        free(raw); free(L->ent); L->ent = NULL; fclose(f); return NULL;
    }
    fclose(f);
    for (k = 0; k < count; k++) {
        const u8 *r = raw + k * 20;
        int m = 0;
        while (m < 12 && r[m] != 0) { L->ent[k].name[m] = (char)toupper(r[m]); m++; }
        while (m > 0 && L->ent[k].name[m - 1] == ' ') m--;
        L->ent[k].name[m] = 0;
        L->ent[k].off = rd32(r + 12);
        L->ent[k].size = rd32(r + 16);
    }
    free(raw);
    L->n = count;
    L->state = 1;
    return L;
}

long fs_loose_size(const char *name)
{
    char path[560];
    long n;
    FILE *f;
    snprintf(path, sizeof(path), "%s%s", g_dir, name);
    f = fopen(path, "rb");
    if (!f) return -1;
    fseek(f, 0, SEEK_END);
    n = ftell(f);
    fclose(f);
    return n;
}

int fs_write_loose(const char *name, const void *data, u32 size)
{
    char path[560];
    FILE *f;
    int ok;
    snprintf(path, sizeof(path), "%s%s", g_dir, name);
    f = fopen(path, "wb");
    if (!f) return -1;
    ok = fwrite(data, 1, size, f) == size;
    fclose(f);
    return ok ? 0 : -1;
}

static u8 *fs_read_impl(const char *name, u32 *size)
{
    char lib[8];
    char up[16];
    size_t n = strlen(name), k;

    if (n > 12) return NULL;
    for (k = 0; k < n; k++) up[k] = (char)toupper((unsigned char)name[k]);
    up[n] = 0;

    if (resolve_lib(up, lib)) {
        Lib *L = open_lib(lib);
        plog("fs_read '%s' -> lib '%s' open=%s", up, lib, L ? "yes" : "NO");
        if (L) {
            int i;
            for (i = 0; i < L->n; i++) {
                if (strcmp(L->ent[i].name, up) == 0) {
                    char path[560];
                    FILE *f;
                    u8 *buf;
                    snprintf(path, sizeof(path), "%s%s.LBX", g_dir, lib);
                    f = fc_get(lib, path);
                    if (!f) return NULL;
                    buf = (u8 *)malloc(L->ent[i].size + 1);
                    if (!buf) return NULL;
                    fseek(f, (long)L->ent[i].off, SEEK_SET);
                    if (fread(buf, 1, L->ent[i].size, f) != L->ent[i].size) {
                        free(buf); return NULL;
                    }
                    buf[L->ent[i].size] = 0;
                    if (size) *size = L->ent[i].size;
                    return buf;
                }
            }
        }
    }
    plog("fs_read '%s': not found in a library, trying loose file", up);
    return fs_read_loose(up, size);
}

u8 *fs_read(const char *name, u32 *size)
{
    u32 n = 0;
    u8 *d;
    PERF_ENTER(PF_IO);
    d = fs_read_impl(name, &n);
    if (d) { PERF_COUNT(PC_READS, 1); PERF_COUNT(PC_READ_BYTES, n); }
    if (d && size) *size = n;
    PERF_LEAVE();
    return d;
}

static int cmp_lib(const void *a, const void *b) { return strcmp((const char *)a, (const char *)b); }

typedef struct { char names[MAX_LIBS][12]; int n; } LibNames;

static int collect_lib(const char *nm, int is_dir, void *ud)
{
    LibNames *L = (LibNames *)ud;
    size_t n = strlen(nm);
    int k;
    if (L->n >= MAX_LIBS) return 1;
    if (!is_dir && n > 4 && n <= 11 &&
        toupper((unsigned char)nm[n - 4]) == '.' && toupper((unsigned char)nm[n - 3]) == 'L' &&
        toupper((unsigned char)nm[n - 2]) == 'B' && toupper((unsigned char)nm[n - 1]) == 'X') {
        for (k = 0; k < (int)n - 4; k++) L->names[L->n][k] = (char)toupper((unsigned char)nm[k]);
        L->names[L->n][n - 4] = 0;
        L->n++;
    }
    return 0;
}

int fs_preload(void (*cb)(const char *name))
{
    char dir[512];
    static LibNames ln;
    size_t l = strlen(g_dir);
    int nn, i, k, total = 0;

    if (l >= sizeof(dir)) return -1;
    memcpy(dir, g_dir, l + 1);
    if (l > 1 && dir[l - 1] == '/' && dir[l - 2] != ':') dir[l - 1] = 0;
    ln.n = 0;
    if (plat_list_dir(dir, collect_lib, &ln) < 0) { plog("fs_preload: cannot list '%s'", dir); return -1; }
    nn = ln.n;
    qsort(ln.names, (size_t)nn, sizeof(ln.names[0]), cmp_lib);

    for (i = 0; i < nn; i++) {
        Lib *L = open_lib(ln.names[i]);
        if (!L) continue;
        for (k = 0; k < L->n; k++) {
            if (cb) cb(L->ent[k].name);
            total++;
        }
    }
    plog("fs_preload: %d libraries listed, %d members", nn, total);
    return total;
}
