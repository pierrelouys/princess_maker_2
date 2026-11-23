/* symtab.c - extract the builtin symbol table from PM2.EXE and lay out variable memory. */
#include "symtab.h"
#include "fs.h"
#include <ctype.h>

#define MAX_SYM 512
#define HASH_N  2048

Sym g_sym[MAX_SYM];
int g_nsym;
s16 g_var[VAR_WORDS];

static short g_hash[HASH_N];
static const u16 *g_sort_off;

static u16 rd16(const u8 *p) { return (u16)(p[0] | (p[1] << 8)); }

static unsigned hash_name(const char *s)
{
    unsigned h = 5381;
    while (*s) h = h * 33u + (unsigned char)*s++;
    return h & (HASH_N - 1);
}

static int cmp_idx(const void *a, const void *b)
{
    int ia = *(const int *)a, ib = *(const int *)b;
    if (g_sort_off[ia] != g_sort_off[ib]) return g_sort_off[ia] < g_sort_off[ib] ? -1 : 1;
    return ia - ib;
}

int symtab_load(const char *exe_name)
{
    static const u8 SIG[] = { 2,'A','X', 2,'B','X', 2,'C','X', 2,'D','X',
                              2,'S','I', 2,'D','I', 2,'B','P', 2,'E','S' };
    static const char *REG[8] = { "AX", "BX", "CX", "DX", "SI", "DI", "BP", "ES" };
    static u16 offs[MAX_SYM], segs[MAX_SYM];
    static int order[MAX_SYM];
    u32 n = 0, i, p, off;
    u8 *d = fs_read_loose(exe_name, &n);
    int cnt = 0, k, found = 0, nord = 0, cursor, g;
    u16 dseg;

    if (!d) return -1;
    for (i = 0; i + sizeof(SIG) < n; i++)
        if (d[i] == 2 && memcmp(d + i, SIG, sizeof(SIG)) == 0) break;
    if (i + sizeof(SIG) >= n) { free(d); return -2; }

    p = i;
    while (p < n && d[p] != 0 && cnt < MAX_SYM) {
        int len = d[p], m;
        if (p + 1 + (u32)len > n) { free(d); return -3; }
        for (m = 0; m < len && m < 27; m++) g_sym[cnt].name[m] = (char)toupper(d[p + 1 + m]);
        g_sym[cnt].name[m] = 0;
        p += 1 + (u32)len;
        cnt++;
    }
    if (cnt < 8) { free(d); return -3; }

    /* parallel (offset, segment) table: first eight entries are the registers, 2 bytes apart */
    for (off = p; off + 64 <= n && off < p + 12000; off++) {
        u16 s0 = rd16(d + off + 2);
        int ok = 1;
        for (k = 0; k < 8 && ok; k++) {
            if (rd16(d + off + 4 * k + 2) != s0) ok = 0;
            if (k > 0 && (u16)(rd16(d + off + 4 * k) - rd16(d + off + 4 * (k - 1))) != 2) ok = 0;
        }
        if (ok) { found = 1; break; }
    }
    if (!found || off + (u32)cnt * 4 > n) { free(d); return -4; }

    for (k = 0; k < cnt; k++) {
        offs[k] = rd16(d + off + 4 * k);
        segs[k] = rd16(d + off + 4 * k + 2);
    }
    dseg = segs[0];
    free(d);

    for (k = 0; k < 8; k++)
        if (strcmp(g_sym[k].name, REG[k]) != 0) return -5;

    g_nsym = cnt;
    for (k = 0; k < cnt; k++) {
        g_sym[k].is_data = (segs[k] == dseg);
        g_sym[k].fn = NULL;
        g_sym[k].addr = 0;
        g_sym[k].size = 0;
    }

    /* registers occupy words 0..7 */
    for (k = 0; k < 8; k++) { g_sym[k].addr = (u16)k; g_sym[k].size = 1; }

    /* remaining data symbols: lay out in EXE-offset order; size = distance to the next offset */
    for (k = 8; k < cnt; k++) if (g_sym[k].is_data) order[nord++] = k;
    g_sort_off = offs;
    qsort(order, (size_t)nord, sizeof(int), cmp_idx);

    cursor = 8;
    for (g = 0; g < nord; ) {
        int first = g, last = g, size;
        u16 o = offs[order[g]];
        while (last + 1 < nord && offs[order[last + 1]] == o) last++;
        if (last + 1 < nord) size = (int)(offs[order[last + 1]] - o) / 2;
        else size = 16;
        if (size < 1) size = 1;
        if (size > 512) size = 512;
        if (cursor + size > BUILTIN_MAX) size = 1;
        if (cursor + size > BUILTIN_MAX) cursor = BUILTIN_MAX - 1;
        for (k = first; k <= last; k++) {
            g_sym[order[k]].addr = (u16)cursor;
            g_sym[order[k]].size = (u16)size;
        }
        cursor += size;
        g = last + 1;
    }

    for (k = 0; k < HASH_N; k++) g_hash[k] = -1;
    for (k = 0; k < cnt; k++) {
        unsigned h = hash_name(g_sym[k].name);
        while (g_hash[h] >= 0) h = (h + 1) & (HASH_N - 1);
        g_hash[h] = (short)k;
    }
    memset(g_var, 0, sizeof(g_var));
    return 0;
}

const Sym *symtab_find(const char *name)
{
    unsigned h = hash_name(name);
    while (g_hash[h] >= 0) {
        if (strcmp(g_sym[g_hash[h]].name, name) == 0) return &g_sym[g_hash[h]];
        h = (h + 1) & (HASH_N - 1);
    }
    return NULL;
}

void symtab_bind(const PrimEntry *table)
{
    int i;
    for (i = 0; table[i].name; i++) {
        Sym *s = (Sym *)symtab_find(table[i].name);
        if (s && !s->is_data) s->fn = table[i].fn;
    }
}

int symtab_unbound(void)
{
    int i, c = 0;
    for (i = 0; i < g_nsym; i++) if (!g_sym[i].is_data && !g_sym[i].fn) c++;
    return c;
}
