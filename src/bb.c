/* bb.c - Princess BASIC: script unlock, loader and interpreter.
 *
 * Behaviour is taken from the PC-98 sources (BBCOMPIL.ASM: LINEALZE/COND/CALC, the nest table
 * searches BBCOMPFSKP/BBCOMPBSKP, BBCLRUN tags) and from the shipped scripts. Lines are parsed
 * as they execute instead of being compiled into a binary stream; the accepted grammar is the
 * one tools/bbcheck.py validates against every script.
 */
#include "bb.h"
#include "perf.h"
#include "fs.h"
#include "platform.h"
#include "log.h"

const char *game_strvar(int word_addr);      /* game.c: text kept by STRCOPY in a script text buffer, or NULL */
void game_strbuf_forget(int word_addr, int words);   /* game.c: these cells are no longer text buffers */
void game_strbuf_reset(void);                         /* game.c: a new script starts: no cell is a text buffer */

/* ------------------------------------------------------------------ strings */

#define LIT_MAX 4096
#define BB_TMP_MAX 64

static char *g_lit[LIT_MAX];
static int   g_nlit;
static char *g_tmp[BB_TMP_MAX];
static int   g_tmpn;

static char *dup_n(const char *s, int n)
{
    char *d = (char *)malloc((size_t)n + 1);
    if (!d) return NULL;
    memcpy(d, s, (size_t)n);
    d[n] = 0;
    return d;
}

static u16 lit_add(const char *s, int n)
{
    int i;
    for (i = 0; i < g_nlit; i++)
        if ((int)strlen(g_lit[i]) == n && memcmp(g_lit[i], s, (size_t)n) == 0) return (u16)(i + 1);
    if (g_nlit >= LIT_MAX) return 0;
    g_lit[g_nlit] = dup_n(s, n);
    if (!g_lit[g_nlit]) return 0;
    return (u16)(++g_nlit);
}

/* String pointers. In the original a string is an address in the data segment, so scripts do pointer arithmetic on it
 * (EEWORK: SI++ on the result of VALSTR, C2 = C1 + 4 on a literal, then STRCOPY(C2) writes into the literal: BBCTOOL.ASM
 * BBC_STRCOPY copies the bytes to the address in AX). The port's strings are handles, so an address inside a string is a
 * handle of its own (0xC000 + n) that remembers the base handle and the offset. They come only from arithmetic on a string
 * handle (str_arith), so no other handle changes. */
#define PTR_BASE 0xC000
#define PTR_MAX 64
static struct { u16 base; int off; } g_ptr[PTR_MAX];
static int g_ptrn;
static u16 g_strtag[VAR_WORDS];       /* the handle a variable got from `X = "text"`: tells a string handle from a number */

static const char *str_base(u16 h) { return bb_str(h); }

const char *bb_str(u16 h)
{
    if (h == 0) return "";
    if (h >= PTR_BASE) {
        int i = h - PTR_BASE, n;
        const char *b;
        if (i >= PTR_MAX) return "";
        b = str_base(g_ptr[i].base);
        n = (int)strlen(b);
        return b + (g_ptr[i].off < 0 ? 0 : (g_ptr[i].off > n ? n : g_ptr[i].off));
    }
    if (h < 0x8000) return (h <= g_nlit) ? g_lit[h - 1] : "";
    h = (u16)(h - 0x8000);
    return (h < BB_TMP_MAX && g_tmp[h]) ? g_tmp[h] : "";
}

u16 bb_str_temp(const char *s)
{
    int i = g_tmpn;
    g_tmpn = (g_tmpn + 1) % BB_TMP_MAX;
    free(g_tmp[i]);
    g_tmp[i] = dup_n(s, (int)strlen(s));
    return (u16)(0x8000 + i);
}

/* a handle that stays valid for the whole run: item names and effects live as long as the game */
u16 bb_str_perm(const char *s)
{
    u16 h;
    if (!*s) return 0;
    h = lit_add(s, (int)strlen(s));
    return h ? h : bb_str_temp(s);      /* literal table full: fall back to the ring of temporaries */
}

/* is the value of variable `addr` a string handle (temporary, pointer, or the literal the variable was assigned) */
static int is_strh(int addr, u16 v)
{
    if (v >= PTR_BASE) return v - PTR_BASE < PTR_MAX;
    if (v >= 0x8000) return v - 0x8000 < BB_TMP_MAX;
    return v != 0 && addr >= 0 && addr < VAR_WORDS && g_strtag[addr] == v;
}

/* handle v moved on by delta bytes (a pointer into the same string) */
static u16 str_arith(u16 v, int delta)
{
    int base = v, off = delta, i;
    if (v >= PTR_BASE) { base = g_ptr[v - PTR_BASE].base; off += g_ptr[v - PTR_BASE].off; }
    if (off == 0) return (u16)base;
    i = g_ptrn;
    g_ptrn = (g_ptrn + 1) % PTR_MAX;
    g_ptr[i].base = (u16)base; g_ptr[i].off = off;
    return (u16)(PTR_BASE + i);
}

/* STRCOPY(src) with the target held in variable addr: if it holds a string pointer the bytes go to that place in the string
 * (all of src plus the terminator; the port keeps the string's own length as the limit). Returns 1 if it did. */
int bb_strcopy_ptr(int addr, const char *src)
{
    u16 v;
    char *dst;
    int i, n, avail;
    if (addr < 0 || addr >= VAR_WORDS) return 0;
    v = (u16)g_var[addr];
    if (v < PTR_BASE || v - PTR_BASE >= PTR_MAX) return 0;
    i = v - PTR_BASE;
    {
        u16 b = g_ptr[i].base;
        if (b == 0 || (b >= 0x8000 && (b - 0x8000 >= BB_TMP_MAX || !g_tmp[b - 0x8000])) || (b < 0x8000 && b > g_nlit)) return 1;
        dst = b < 0x8000 ? g_lit[b - 1] : g_tmp[b - 0x8000];
    }
    avail = (int)strlen(dst) - g_ptr[i].off;
    if (g_ptr[i].off < 0 || avail < 0) return 1;
    n = (int)strlen(src);
    if (n > avail) n = avail;
    memcpy(dst + g_ptr[i].off, src, (size_t)n);
    if (n == (int)strlen(src)) dst[g_ptr[i].off + n] = 0;
    return 1;
}

void bb_str_clear(void)
{
    int i;
    for (i = 0; i < BB_TMP_MAX; i++) { free(g_tmp[i]); g_tmp[i] = NULL; }
    g_tmpn = 0;
}

/* ------------------------------------------------------------------ unlock */

static const u8 KEY[6] = { 0x13, 0xA2, 0xB4, 0x6C, 0x79, 0x4C };

static u16 rd16(const u8 *p) { return (u16)(p[0] | (p[1] << 8)); }

static int grow(u8 **buf, u32 *cap, u32 need)
{
    if (need <= *cap) return 0;
    {
        u32 nc = *cap ? *cap : 4096;
        u8 *nb;
        while (nc < need) nc *= 2;
        nb = (u8 *)realloc(*buf, nc);
        if (!nb) return -1;
        *buf = nb; *cap = nc;
    }
    return 0;
}

/* LZ unwrap (signature 0x0401, six byte key, word command stream). */
static u8 *unwrap(const u8 *raw, u32 n, u32 *outn)
{
    u8 *t, *out = NULL;
    u32 cap = 0, len = 0, pos = 2, i;

    if (n < 4 || rd16(raw) != 0x0401) return NULL;
    t = (u8 *)malloc(n);
    if (!t) return NULL;
    memcpy(t, raw, n);
    for (i = 2; i < n; i++) t[i] = (u8)(t[i] - KEY[(i - 2) % 6]);

    for (;;) {
        u16 code;
        u32 count, nb, k;
        if (pos + 2 > n) goto fail;
        code = rd16(t + pos); pos += 2;
        if (code == 0) break;
        if (code & 0x8000) {
            u16 dist;
            count = code & 0x7FFF;
            if (count == 0 || pos + 2 > n) goto fail;
            dist = rd16(t + pos); pos += 2;
            nb = count * 2;
            if (dist == 0 || dist > len) goto fail;
            if (len + nb > (4u << 20) || grow(&out, &cap, len + nb)) goto fail;
            for (k = 0; k < nb; k++) { out[len] = out[len - dist]; len++; }
        } else {
            nb = (u32)code * 2;
            if (pos + nb > n) goto fail;
            if (len + nb > (4u << 20) || grow(&out, &cap, len + nb)) goto fail;
            memcpy(out + len, t + pos, nb);
            pos += nb; len += nb;
        }
    }
    free(t);
    *outn = len;
    if (!out) { out = (u8 *)malloc(1); *outn = 0; }
    return out;
fail:
    free(t); free(out);
    return NULL;
}

static int sjis_lead(int c) { return (c >= 0x81 && c <= 0x9F) || (c >= 0xE0 && c <= 0xFC); }

/* LZ unwrap + KANFUKU + UNPACHANKA. Result is cut at the end-of-text mark and NUL terminated. */
static u8 *unlock(const u8 *raw, u32 n, u32 *outn)
{
    u32 len = 0, i, o = 0;
    u8 *s = unwrap(raw, n, &len);
    u8 *k, *r;
    int kana = 0, ended = 0;

    if (!s) return NULL;
    k = (u8 *)malloc((size_t)len * 2 + 8);
    if (!k) { free(s); return NULL; }
    for (i = 0; i < len && !ended;) {
        u8 c = s[i++];
        if (c == 0x0C) { k[o++] = 0x0D; k[o++] = 0x0A; }
        else if (c == 0x0B) { k[o++] = 0x1A; ended = 1; }
        else if (sjis_lead(c)) {
            k[o++] = c;
            if (i < len) k[o++] = s[i++];
        }
        else if (c >= 0xA0 && c <= 0xDF) { k[o++] = 0x82; k[o++] = (u8)(c - 0xA0 + 0x9F); }
        else if (c >= 0x0D && c <= 0x1F) { k[o++] = 0x82; k[o++] = (u8)(c - 0x0D + 0xDF); }
        else k[o++] = c;
    }
    free(s);

    r = (u8 *)malloc((size_t)o + 2);
    if (!r) { free(k); return NULL; }
    {
        u32 w = 0;
        for (i = 0; i < o; i++) {
            u8 c = k[i];
            if (c == 0x1A) break;
            if (c == 0x02) { kana = 1; continue; }
            if (c == 0x03) { kana = 0; continue; }
            r[w++] = kana ? (u8)(c + 0x80) : c;
        }
        r[w] = 0;
        *outn = w;
    }
    free(k);
    return r;
}

/* ------------------------------------------------------------------ script image */

#define LABEL_MAX 2048

typedef struct { const u8 *s; int n; u8 depth; u8 blank; } Line;
typedef struct { char name[32]; int line; } Label;

static u8    *g_text;
static u32    g_textlen;
static Line  *g_lines;
static u16   *g_defdone;     /* per line: column + 1 of the last '.' definition applied (a line may hold several, e.g. ".PXX.PYY") */
static int    g_nlines;
static Label  g_label[LABEL_MAX];
static int    g_nlabel;
static char   g_name[64];

static int is_symch(int ch)
{
    return (ch >= 'A' && ch <= 'Z') || (ch >= 'a' && ch <= 'z') || (ch >= '0' && ch <= '9') ||
           ch == '_' || ch == '$';
}
static int up(int ch) { return (ch >= 'a' && ch <= 'z') ? ch - 32 : ch; }

static void script_free(void)
{
    free(g_text); free(g_lines); free(g_defdone);
    g_text = NULL; g_lines = NULL; g_defdone = NULL;
    g_nlines = 0; g_nlabel = 0; g_textlen = 0;
}

static int script_index(void)
{
    u32 i = 0, start = 0;
    int cap = 0, n = 0;

    g_lines = NULL;
    while (i <= g_textlen) {
        if (i == g_textlen || g_text[i] == '\n') {
            u32 e = i;
            Line *ln;
            int d = 0, k;
            if (e > start && g_text[e - 1] == '\r') e--;
            if (n == cap) {
                Line *nl;
                cap = cap ? cap * 2 : 512;
                nl = (Line *)realloc(g_lines, sizeof(Line) * (size_t)cap);
                if (!nl) return -1;
                g_lines = nl;
            }
            ln = &g_lines[n++];
            ln->s = g_text + start;
            ln->n = (int)(e - start);
            while (d < ln->n && ln->s[d] == '\t') d++;
            ln->depth = (u8)(d > 255 ? 255 : d);
            ln->blank = 1;
            for (k = 0; k < ln->n; k++)
                if (ln->s[k] != ' ' && ln->s[k] != '\t') { ln->blank = 0; break; }
            start = i + 1;
        }
        i++;
    }
    /* a final empty fragment after the last line break is not a line */
    if (n > 0 && g_lines[n - 1].n == 0) n--;
    g_nlines = n;
    g_defdone = (u16 *)calloc((size_t)(n ? n : 1), sizeof(u16));
    if (!g_defdone) return -1;

    g_nlabel = 0;
    for (i = 0; (int)i < n; i++) {
        const Line *ln = &g_lines[i];
        int p = 0, k = 0;
        while (p < ln->n && (ln->s[p] == ' ' || ln->s[p] == '\t')) p++;
        if (p < ln->n && ln->s[p] == '*') {
            p++;
            while (p < ln->n && (is_symch(ln->s[p]) || ln->s[p] == '+' || ln->s[p] == '-')) {
                if (k < 31 && g_nlabel < LABEL_MAX) g_label[g_nlabel].name[k++] = (char)up(ln->s[p]);
                p++;
            }
            if (k > 0 && g_nlabel < LABEL_MAX) {
                g_label[g_nlabel].name[k] = 0;
                g_label[g_nlabel].line = (int)i;
                g_nlabel++;
            }
        }
    }
    return 0;
}

static int label_find(const char *name)
{
    int i;
    for (i = 0; i < g_nlabel; i++)
        if (strcmp(g_label[i].name, name) == 0) return g_label[i].line;
    return -1;
}

/* ------------------------------------------------------------------ user symbols */

#define USER_SYM_MAX 512
typedef struct { char name[32]; int addr, size; } USym;
static USym g_user[USER_SYM_MAX];
static int  g_nuser, g_uused;

static int user_find(const char *name)
{
    int i;
    for (i = g_nuser - 1; i >= 0; i--)
        if (strcmp(g_user[i].name, name) == 0) return i;
    return -1;
}

/* base word of a data symbol, or -1 */
static int var_addr(const char *name)
{
    int u = user_find(name);
    if (u >= 0) return g_user[u].addr;
    {
        const Sym *s = symtab_find(name);
        if (s && s->is_data) return s->addr;
    }
    return -1;
}

/* ------------------------------------------------------------------ VM state */

typedef struct { int line, col; } Frame;
#define STACK_MAX 128

static int   g_line, g_col, g_run, g_sp;
static Frame g_stack[STACK_MAX];
static char  g_pending[64];
static int   g_have_pending;
static char  g_reason[160];
static char  g_unimpl[32];
static int   g_unimpl_n;
static u32   g_budget;

const char *bb_stop_reason(void) { return g_reason; }
int bb_running(void) { return g_run; }
const char *bb_script_name(void) { return g_name; }
const char *bb_last_unimplemented(void) { return g_unimpl; }
int bb_unimplemented_count(void) { return g_unimpl_n; }

void bb_note_unimplemented(const char *what)
{
    snprintf(g_unimpl, sizeof(g_unimpl), "%s", what ? what : "?");
    g_unimpl_n++;
}

void bb_stop(const char *why)
{
    snprintf(g_reason, sizeof(g_reason), "%s", why ? why : "");
    plog("bb_stop: '%s'", g_reason);
    g_run = 0;
}

static void fail(int line, const char *msg)
{
    char b[160];
    snprintf(b, sizeof(b), "%s line %d: %s", g_name, line + 1, msg);
    plog("bb fail: %s", b);
    bb_stop(b);
}

int bb_init(void)
{
    g_nuser = 0; g_uused = 0; g_sp = 0; g_run = 0; g_have_pending = 0;
    g_reason[0] = 0;
    return 0;
}

int bb_load(const char *names)
{
    char tok[64];
    u8 *all = NULL;
    u32 alllen = 0, allcap = 0;
    const char *p = names;
    int first = 1;

    script_free();
    g_name[0] = 0;
    while (*p) {
        int k = 0;
        char fname[80];
        u8 *raw, *txt;
        u32 rawn = 0, txtn = 0;
        while (*p && *p != ',' && k < 60) tok[k++] = (char)up((u8)*p++);
        tok[k] = 0;
        if (*p == ',') p++;
        if (!k) continue;
        snprintf(fname, sizeof(fname), "%s.TXT", tok);
        raw = fs_read(fname, &rawn);
        plog("bb_load: '%s' raw=%s size=%u", fname, raw ? "ok" : "MISSING", (unsigned)rawn);
        if (!raw) { free(all); return -1; }
        txt = unlock(raw, rawn, &txtn);
        free(raw);
        plog("bb_load: unlock %s, text size=%u", txt ? "ok" : "FAILED", (unsigned)txtn);
        if (!txt) { free(all); return -2; }
        if (grow(&all, &allcap, alllen + txtn + 3)) { free(txt); free(all); return -3; }
        memcpy(all + alllen, txt, txtn);
        alllen += txtn;
        all[alllen++] = '\r'; all[alllen++] = '\n';
        free(txt);
        if (first) { snprintf(g_name, sizeof(g_name), "%s", tok); first = 0; }
    }
    if (!all) return -1;
    g_text = all;
    g_textlen = alllen;
    {
        int irc = script_index();
        plog("bb_load: script_index rc=%d lines=%d textlen=%u", irc, g_nlines, (unsigned)g_textlen);
        if (irc) { script_free(); return -3; }
    }

    g_nuser = 0; g_uused = 0; g_sp = 0;
    game_strbuf_reset();                /* the cells are laid out again: marks of the old script would hit the new script's tables */
    g_line = 0; g_col = 0;
    g_have_pending = 0;
    return 0;
}

void bb_request_load(const char *names)
{
    snprintf(g_pending, sizeof(g_pending), "%s", names);
    g_have_pending = 1;
}

/* ------------------------------------------------------------------ parsing helpers */

typedef struct { const u8 *s; int n, p; } Cur;

static void skipsp(Cur *c)
{
    while (c->p < c->n && (c->s[c->p] == ' ' || c->s[c->p] == '\t')) c->p++;
}

static int getsym(Cur *c, char *out, int cap)
{
    int q, k = 0;
    skipsp(c);
    q = c->p;
    if (q < c->n && (c->s[q] == '+' || c->s[q] == '-')) { if (k < cap - 1) out[k++] = (char)c->s[q]; q++; }
    while (q < c->n && is_symch(c->s[q])) {
        if (k < cap - 1) out[k++] = (char)up(c->s[q]);
        q++;
    }
    out[k] = 0;
    c->p = q;
    return k;
}

static int is_num(const char *s)
{
    int i = 0;
    if (s[i] == '+' || s[i] == '-') i++;
    if (!s[i]) return 0;
    for (; s[i]; i++)
        if (s[i] < '0' || s[i] > '9') return 0;
    return 1;
}

static int num_val(const char *s) { return (int)(s16)atoi(s); }

/* [ ] / [n] / [var] -> word offset. 0 = ok, -1 = syntax */
static int parse_dim(Cur *c, int *off)
{
    char sy[32];
    *off = 0;
    skipsp(c);
    if (c->p >= c->n || c->s[c->p] != '[') return 0;
    c->p++;
    skipsp(c);
    if (c->p < c->n && c->s[c->p] == ']') { c->p++; return 0; }
    if (!getsym(c, sy, sizeof(sy))) return -1;
    if (is_num(sy)) *off = atoi(sy);
    else {
        int a = var_addr(sy);
        if (a < 0) return -1;
        *off = g_var[a];
    }
    skipsp(c);
    if (c->p >= c->n || c->s[c->p] != ']') return -1;
    c->p++;
    return 0;
}

/* variable with optional dimension -> word address or -1 */
static int parse_var(Cur *c, const char *name)
{
    int base = var_addr(name), off;
    if (base < 0) return -1;
    if (parse_dim(c, &off)) return -1;
    base += off;
    if (base < 0 || base >= VAR_WORDS) return -1;
    return base;
}

/* number or variable operand -> 0 ok */
static int operand(Cur *c, int *val)
{
    char sy[32];
    int a;
    if (!getsym(c, sy, sizeof(sy))) return -1;
    if (is_num(sy)) { *val = num_val(sy); return 0; }
    a = parse_var(c, sy);
    if (a < 0) return -1;
    *val = g_var[a];
    return 0;
}

static int cond1(Cur *c, int *truth)
{
    char sy[32];
    int a, lhs, rhs, op;
    if (!getsym(c, sy, sizeof(sy)) || is_num(sy)) return -1;
    a = parse_var(c, sy);
    if (a < 0) return -1;
    lhs = (s16)g_var[a];
    skipsp(c);
    if (c->p + 1 < c->n) {
        int c0 = c->s[c->p], c1 = c->s[c->p + 1];
        if ((c0 == '<' && c1 == '=') || (c0 == '=' && c1 == '<')) { op = 'l'; c->p += 2; goto have; }
        if ((c0 == '>' && c1 == '=') || (c0 == '=' && c1 == '>')) { op = 'g'; c->p += 2; goto have; }
    }
    if (c->p < c->n && (c->s[c->p] == '=' || c->s[c->p] == '<' || c->s[c->p] == '>' || c->s[c->p] == '!')) {
        op = c->s[c->p]; c->p++;
        goto have;
    }
    *truth = lhs != 0;      /* logical */
    return 0;
have:
    skipsp(c);
    if (operand(c, &rhs)) return -1;
    rhs = (s16)rhs;
    switch (op) {
    case '=': *truth = lhs == rhs; break;
    case '<': *truth = lhs < rhs; break;
    case '>': *truth = lhs > rhs; break;
    case '!': *truth = lhs != rhs; break;
    case 'l': *truth = lhs <= rhs; break;
    default:  *truth = lhs >= rhs; break;
    }
    return 0;
}

/* ( a b ) ( c ): conditions inside a group are ANDed, groups are ORed. */
static int cond(Cur *c, int *result)
{
    skipsp(c);
    if (c->p >= c->n || c->s[c->p] != '(') return cond1(c, result);
    c->p++;
    {
        int any = 0, grp = 1;
        for (;;) {
            skipsp(c);
            if (c->p >= c->n) return -1;
            if (c->s[c->p] == ')') {
                c->p++;
                if (grp) any = 1;
                skipsp(c);
                if (c->p < c->n && c->s[c->p] == '(') { c->p++; grp = 1; continue; }
                *result = any;
                return 0;
            }
            {
                int t;
                if (cond1(c, &t)) return -1;
                if (!t) grp = 0;
            }
        }
    }
}

/* ------------------------------------------------------------------ line searches */

static int fskp(int L)
{
    int d = g_lines[L].depth, i;
    for (i = L + 1; i < g_nlines; i++) {
        if (g_lines[i].blank) continue;
        if (g_lines[i].depth <= d) return i;
    }
    return g_nlines;
}

static int bskp(int L)
{
    int d = g_lines[L].depth, i;
    for (i = L - 1; i >= 0; i--) {
        if (g_lines[i].blank) continue;
        if (g_lines[i].depth <= d) return i + 1;
    }
    return 0;
}

/* ------------------------------------------------------------------ statements */

/* Word address of the variable each argument slot was read from (-1 = number or no variable).
 * String primitives (STRCOPY, TXA) need the address of a text buffer, not its first word. */
static int g_argaddr[8];

int bb_arg_addr(int slot) { return (slot >= 0 && slot < 8) ? g_argaddr[slot] : -1; }

/* arguments of a call: numbers/variables fill AX,BX,CX,... ; quoted strings go to SI */
static int call_args(Cur *c)
{
    int k = 0, i;
    for (i = 0; i < 8; i++) g_argaddr[i] = -1;
    skipsp(c);
    if (c->p >= c->n || c->s[c->p] != '(') return 0;
    c->p++;
    for (;;) {
        int ch;
        while (c->p < c->n && (c->s[c->p] == ' ' || c->s[c->p] == '\t' || c->s[c->p] == ',')) c->p++;
        if (c->p >= c->n) return -1;
        ch = c->s[c->p];
        if (ch == ')') { c->p++; return 0; }
        if (ch == '"' || ch == '\'') {
            int q = c->p + 1;
            while (q < c->n && c->s[q] != ch) q++;
            R_SI = (s16)lit_add((const char *)c->s + c->p + 1, q - c->p - 1);
            c->p = (q < c->n) ? q + 1 : q;
            continue;
        }
        {
            int v, va = -1, save = c->p;
            char sy[32];
            if (getsym(c, sy, sizeof(sy)) && !is_num(sy)) {
                int base = var_addr(sy), off = 0;
                if (base >= 0 && parse_dim(c, &off) == 0) va = base + off;
            }
            c->p = save;
            if (operand(c, &v)) return -1;
            if (k < 8) { g_var[k] = (s16)v; g_argaddr[k] = va; }
            k++;
        }
    }
}

static int define_stmt(Cur *c, int L)
{
    char name[32], sy[32];
    int size = 1, addr = 0, apply, k = 0;
    int dcol = c->p;

    apply = (dcol + 1 > (int)g_defdone[L]);   /* each definition of the line is applied once, by column */
    c->p++;                       /* '.' */
    if (!getsym(c, name, sizeof(name))) return -1;
    skipsp(c);
    if (c->p < c->n && c->s[c->p] == '[') {
        c->p++;
        if (!getsym(c, sy, sizeof(sy))) return -1;
        if (is_num(sy)) size = atoi(sy);
        else { int a = var_addr(sy); size = a >= 0 ? g_var[a] : 1; }
        skipsp(c);
        if (c->p < c->n && c->s[c->p] == ']') c->p++;
        if (size < 1) size = 1;
    }
    /* .NAME="text" is a text buffer of that length in the original (STR_WORK of SSBATL); STRCOPY into it must not run over the next
     * variables, so reserve the bytes. Cell 0 still holds the literal handle until a STRCOPY writes the text. */
    if (size == 1) {
        int q0 = c->p;
        while (q0 < c->n && (c->s[q0] == ' ' || c->s[q0] == '\t')) q0++;
        if (q0 + 1 < c->n && c->s[q0] == '=') {
            q0++;
            while (q0 < c->n && (c->s[q0] == ' ' || c->s[q0] == '\t')) q0++;
            if (q0 < c->n && (c->s[q0] == '"' || c->s[q0] == '\'')) {
                int ch0 = c->s[q0], q1 = q0 + 1;
                while (q1 < c->n && c->s[q1] != ch0) q1++;
                if (q1 - q0 - 1 > 2) size = (q1 - q0 - 1 + 2) / 2;
            }
        }
    }
    if (apply) {
        if (g_uused + size > USER_WORDS || g_nuser >= USER_SYM_MAX) return -2;
        addr = BUILTIN_MAX + g_uused;
        g_uused += size;
        memset(&g_var[addr], 0, sizeof(s16) * (size_t)size);
        game_strbuf_forget(addr, size);
        snprintf(g_user[g_nuser].name, sizeof(g_user[g_nuser].name), "%s", name);
        g_user[g_nuser].addr = addr;
        g_user[g_nuser].size = size;
        g_nuser++;
        g_defdone[L] = (u16)(dcol + 1);
    }
    skipsp(c);
    if (c->p < c->n && c->s[c->p] == '=') {
        for (;;) {
            int ch, v = 0;
            c->p++;
            skipsp(c);
            ch = c->p < c->n ? c->s[c->p] : 0;
            if (ch == '"' || ch == '\'') {
                int q = c->p + 1;
                while (q < c->n && c->s[q] != ch) q++;
                v = (int)(s16)lit_add((const char *)c->s + c->p + 1, q - c->p - 1);
                c->p = (q < c->n) ? q + 1 : q;
            } else {
                if (!getsym(c, sy, sizeof(sy))) return -1;
                if (is_num(sy)) v = num_val(sy);
                else { int a = var_addr(sy); if (a < 0) return -1; v = g_var[a]; }
            }
            if (apply && k < size) g_var[addr + k] = (s16)v;
            k++;
            skipsp(c);
            if (c->p >= c->n || c->s[c->p] != ',') break;
        }
    }
    return 0;
}

static int calc_stmt(Cur *c, const char *name)
{
    int dst = parse_var(c, name), acc, v, op;
    if (dst < 0) return -1;
    skipsp(c);
    if (c->p + 1 < c->n) {
        int c0 = c->s[c->p], c1 = c->s[c->p + 1];
        if (c0 == '+' && c1 == '+') { c->p += 2; g_var[dst] = is_strh(dst, (u16)g_var[dst]) ? (s16)str_arith((u16)g_var[dst], 1) : (s16)(g_var[dst] + 1); return 0; }
        if (c0 == '-' && c1 == '-') { c->p += 2; g_var[dst] = is_strh(dst, (u16)g_var[dst]) ? (s16)str_arith((u16)g_var[dst], -1) : (s16)(g_var[dst] - 1); return 0; }
        if ((c0 == '+' || c0 == '-' || c0 == '*' || c0 == '/') && c1 == '=') {
            acc = g_var[dst];
            op = c0;
            c->p += 2;
            skipsp(c);
            if (operand(c, &v)) return -1;
            if ((op == '+' || op == '-') && is_strh(dst, (u16)acc)) { g_var[dst] = (s16)str_arith((u16)acc, op == '+' ? v : -v); return 0; }
            goto apply1;
        }
    }
    if (c->p < c->n && c->s[c->p] == '=') {
        int ch;
        c->p++;
        skipsp(c);
        ch = c->p < c->n ? c->s[c->p] : 0;
        if (ch == '"' || ch == '\'') {
            int q = c->p + 1;
            while (q < c->n && c->s[q] != ch) q++;
            g_var[dst] = (s16)lit_add((const char *)c->s + c->p + 1, q - c->p - 1);
            g_strtag[dst] = (u16)g_var[dst];
            c->p = (q < c->n) ? q + 1 : q;
            return 0;
        }
        {   /* P = Q + n / P = Q - n with Q a string handle: a pointer into the string (C2 = C1 + 4 of EEWORK) */
            int save = c->p, a = -1, sg = 0, k = 0;
            char sy2[32];
            if (getsym(c, sy2, sizeof(sy2)) && !is_num(sy2)) a = parse_var(c, sy2);
            skipsp(c);
            if (a >= 0 && c->p < c->n && (c->s[c->p] == '+' || c->s[c->p] == '-') && is_strh(a, (u16)g_var[a])) {
                sg = c->s[c->p] == '+' ? 1 : -1;
                c->p++;
                skipsp(c);
                if (operand(c, &k) == 0) {
                    int end;
                    skipsp(c);
                    end = c->p >= c->n || (c->s[c->p] != '+' && c->s[c->p] != '-' && c->s[c->p] != '*' && c->s[c->p] != '/');
                    if (end) { g_var[dst] = (s16)str_arith((u16)g_var[a], sg * k); return 0; }
                }
            }
            c->p = save;
        }
        {   /* V = TEXTBUF (single operand): the buffer's address in the original (NAME_FIRST is a pointer cell, STR_WORK a buffer;
             * SSCOOK `R_NAME = NAME_FIRST`, SSBATL `SI = STR_WORK`); here a handle of its text. SI gets a temporary (used at once),
             * any other variable a permanent one (SSCOOK keeps the name in TBL_NAME[] until the results). */
            int save = c->p, a = -1, nx;
            char sy2[32];
            if (getsym(c, sy2, sizeof(sy2)) && !is_num(sy2)) a = parse_var(c, sy2);
            skipsp(c);
            nx = c->p < c->n ? c->s[c->p] : 0;
            if (a >= 0 && nx != '+' && nx != '-' && nx != '*' && nx != '/') {
                const char *t = game_strvar(a);
                if (t) { g_var[dst] = (s16)(dst == 4 ? bb_str_temp(t) : bb_str_perm(t)); return 0; }
            }
            c->p = save;
        }
        if (operand(c, &v)) return -1;
        acc = v;
        goto chain;
    }
    return 0;   /* bare variable: nothing to do */

apply1:
    switch (op) {
    case '+': acc = (s16)(acc + v); break;
    case '-': acc = (s16)(acc - v); break;
    case '*': acc = (s16)(acc * v); break;
    default:  acc = v ? (s16)((s16)acc / (s16)v) : 0; break;
    }
chain:
    for (;;) {
        int r;
        skipsp(c);
        r = c->p < c->n ? c->s[c->p] : 0;
        if (r != '+' && r != '-' && r != '*' && r != '/' && r != '=') break;
        c->p++;
        skipsp(c);
        if (operand(c, &v)) return -1;
        switch (r) {
        case '+': acc = (s16)(acc + v); break;
        case '-': acc = (s16)(acc - v); break;
        case '*': acc = (s16)(acc * v); break;
        case '/': acc = v ? (s16)((s16)acc / (s16)v) : 0; break;
        default:  acc = v; break;
        }
    }
    g_var[dst] = (s16)acc;
    game_strbuf_forget(dst, 1);
    g_strtag[dst] = 0;                  /* a number now, not the literal handle of an earlier X = "text" */
    return 0;
}

/* BBTX2BUF (KOSO/BBTEXT.ASM): a tab in the text is not copied into the edit buffer (BBTX2BUF_TAB only advances the read pointer),
 * so the indentation of text inside IF blocks never reaches the printer (it was drawn as '?'). */
static void edit_append_notab(const char *s, int n)
{
    int i, a = 0;
    for (i = 0; i <= n; i++) {
        if (i == n || s[i] == '\t') {
            if (i > a) host_edit_append(s + a, i - a);
            a = i + 1;
        }
    }
}

/* @G ... @@ : raw text into the edit buffer. Returns 0 and sets g_line/g_col after the @@. */
static int capture(int L, int p)
{
    int line = L, col = p, first = 1;
    for (;;) {
        const u8 *s = g_lines[line].s;
        int n = g_lines[line].n, i, found = -1;
        for (i = col; i + 1 < n; i++)
            if (s[i] == '@' && s[i + 1] == '@') { found = i; break; }
        if (found >= 0) {
            int j, blank = 1;
            for (j = col; j < found; j++) if (s[j] != ' ' && s[j] != '\t') { blank = 0; break; }
            if (!blank) edit_append_notab((const char *)s + col, found - col);
            g_line = line; g_col = found + 2;
            return 0;
        }
        {
            int j, blank = 1;
            for (j = col; j < n; j++) if (s[j] != ' ' && s[j] != '\t') { blank = 0; break; }
            if (!(first && blank)) {
                edit_append_notab((const char *)s + col, n - col);
                host_edit_append("\n", 1);
            }
        }
        first = 0;
        line++; col = 0;
        if (line >= g_nlines) return -1;
    }
}

static int count_budget(void)
{
    PERF_COUNT(PC_STEPS, 1);
    if (++g_budget >= 4096) { g_budget = 0; plat_frame(); }
    return g_run;
}

/* Execute the statements of one line starting at column g_col. */
static void step_line(void)
{
    int L = g_line;
    Cur c;
    char sy[32];

    c.s = g_lines[L].s; c.n = g_lines[L].n; c.p = g_col;
    g_line = L + 1; g_col = 0;


    for (;;) {
        int ch;
        skipsp(&c);
        if (c.p >= c.n) return;
        ch = c.s[c.p];

        if (sjis_lead(ch)) {
            int q = c.p;
            while (q + 1 < c.n && sjis_lead(c.s[q])) q += 2;
            host_print_line(c.s + c.p, q - c.p);
            c.p = q;
            continue;
        }
        if (ch == '"') {
            int q = c.p + 1;
            while (q < c.n && c.s[q] >= 0x20 && c.s[q] != '"') q++;
            host_print_line(c.s + c.p + 1, q - c.p - 1);
            c.p = (q < c.n && c.s[q] == '"') ? q + 1 : q;
            if (g_have_pending || !g_run) return;
            continue;
        }
        if (ch == ';' || ch == ':') return;
        if (ch == '.') {
            int rc = define_stmt(&c, L);
            if (rc == -1) { fail(L, "bad definition"); return; }
            if (rc == -2) { fail(L, "out of user variable space"); return; }
            continue;
        }
        if (ch == '*') {
            while (c.p < c.n && c.s[c.p] != ' ' && c.s[c.p] != '\t') c.p++;
            continue;
        }
        if (ch == '@') {
            int d = (c.p + 1 < c.n) ? c.s[c.p + 1] : 0;
            if (d == 'G') {
                if (capture(L, c.p + 2)) { fail(L, "unterminated @G"); }
                return;
            }
            if (d) host_direct(d);
            c.p += d ? 2 : 1;
            if (g_have_pending || !g_run) return;
            continue;
        }
        if (ch == '?') {
            int t;
            c.p++;
            if (cond(&c, &t)) { fail(L, "bad condition"); return; }
            if (!t) return;           /* rest of the line is skipped */
            continue;
        }

        if (!getsym(&c, sy, sizeof(sy))) { fail(L, "syntax error"); return; }

        if (strcmp(sy, "IF") == 0) {
            int t;
            if (cond(&c, &t)) { fail(L, "bad IF condition"); return; }
            if (!t) { g_line = fskp(L); g_col = 0; return; }
            continue;
        }
        if (strcmp(sy, "GOTO") == 0) {
            char lab[32];
            int tl;
            if (!getsym(&c, lab, sizeof(lab))) { fail(L, "GOTO without label"); return; }
            tl = label_find(lab);
            if (tl < 0) { fail(L, "unknown label"); return; }
            g_line = tl; g_col = 0;
            return;
        }
        if (strcmp(sy, "RET") == 0) {
            if (g_sp > 0) { g_sp--; g_line = g_stack[g_sp].line; g_col = g_stack[g_sp].col; }
            else { g_line = 0; g_col = 0; }
            return;
        }
        if (strcmp(sy, "LOOP") == 0) {
            char v[32];
            int a, cnt;
            if (!getsym(&c, v, sizeof(v))) { fail(L, "LOOP without variable"); return; }
            a = parse_var(&c, v);
            if (a < 0) { fail(L, "bad LOOP variable"); return; }
            cnt = (u16)g_var[a];
            if (cnt == 0) continue;
            cnt--;
            g_var[a] = (s16)cnt;
            if (cnt == 0) continue;
            g_line = bskp(L); g_col = 0;
            return;
        }
        {
            int tl = label_find(sy);
            if (tl >= 0) {
                if (call_args(&c)) { fail(L, "bad call arguments"); return; }
                if (g_sp >= STACK_MAX) { fail(L, "call stack overflow"); return; }
                g_stack[g_sp].line = L; g_stack[g_sp].col = c.p; g_sp++;
                g_line = tl; g_col = 0;
                return;
            }
        }
        {
            int u = user_find(sy);
            const Sym *s = (u >= 0) ? NULL : symtab_find(sy);
            if (u >= 0 || (s && s->is_data)) {
                if (calc_stmt(&c, sy)) { fail(L, "bad assignment"); return; }
                continue;
            }
            if (!s) { char b[64]; snprintf(b, sizeof(b), "undefined symbol %s", sy); fail(L, b); return; }
            if (call_args(&c)) { fail(L, "bad call arguments"); return; }
            {
                static int ncall;
                ncall++;
                plog("call #%d line %d %s%s ax=%d bx=%d cx=%d dx=%d si=%d di=%d", ncall, L + 1, sy,
                     s->fn ? "" : " (UNIMPLEMENTED)", R_AX, R_BX, R_CX, R_DX, R_SI, R_DI);
                log_stage(sy);
            }
            if (s->fn) s->fn();
            else { snprintf(g_unimpl, sizeof(g_unimpl), "%s", sy); g_unimpl_n++; }
            if (g_have_pending || !g_run) return;
            if (!count_budget()) return;
        }
    }
}

void bb_run(void)
{
    g_run = 1;
    g_budget = 0;
    while (g_run) {
        if (g_have_pending) {
            char nm[64];
            snprintf(nm, sizeof(nm), "%s", g_pending);
            g_have_pending = 0;
            if (bb_load(nm)) { bb_stop("script load failed"); break; }
            continue;
        }
        if (g_line >= g_nlines) { bb_stop("end of script"); break; }
        step_line();
        if (!count_budget()) break;
    }
}
