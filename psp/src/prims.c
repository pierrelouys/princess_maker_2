/* prims.c - native implementations of the Princess BASIC primitives used by OPENING.TXT,
 * plus the ENDING.COM child-program functions (PARC(2,n)) that script reaches.
 *
 * Argument convention (BBCTOOL*.ASM): numeric arguments fill AX,BX,CX,DX,SI,DI,BP,ES in
 * order; a quoted string argument goes to SI and takes no numeric slot.
 */
#include <pspctrl.h>
#include "bb.h"
#include "fs.h"
#include "gfx.h"
#include "pt1.h"
#include "platform.h"
#include "prims.h"
#include "log.h"

/* ------------------------------------------------------------------ input and timing */

static int g_skip;          /* START pressed: skip request, read by PARC(4) */
static int g_ok;            /* CROSS/CIRCLE pressed: ends a text pause early */
static u32 g_t1;            /* TIMER1 deadline in 1/60 s ticks */

static void poll(void)
{
    u32 e;
    plat_frame();
    e = plat_pressed();
    if (e & PSP_CTRL_START) g_skip = 1;
    if (e & (PSP_CTRL_CROSS | PSP_CTRL_CIRCLE)) g_ok = 1;
}

static int timer_done(void) { return (int)(plat_ticks60() - g_t1) >= 0; }

static void wait_ticks(int n)
{
    u32 end = plat_ticks60() + (u32)(n > 0 ? n : 0);
    while ((int)(plat_ticks60() - end) < 0 && !g_skip) poll();
}

/* ------------------------------------------------------------------ banks */

#define BANKS 32
static Bank g_bank[BANKS];
static int  g_bk;

static Bank *cur_bank(void) { return &g_bank[g_bk]; }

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

/* PTGT(x,y,xl,yl): copy a screen rectangle (x, xl in byte columns) into the bank as record 0 */
static void p_PTGT(void)
{
    Pat p;
    bank_clear(cur_bank());
    if (gfx_get(&p, R_AX * 8, R_BX, R_CX * 8, R_DX) == 0)
        if (bank_add_pat(cur_bank(), &p)) pat_free(&p);
}

/* PTX(x,y,rec): plain put at absolute position, x in byte columns */
static void p_PTX(void)
{
    const Pat *p = bank_rec_pat(cur_bank(), R_CX);
    if (p) gfx_put(p, R_AX * 8, R_BX, 0);
}

/* PTMF(x,y,rec): masked put, offset from the record's own origin */
static void p_PTMF(void)
{
    const Pat *p = bank_rec_pat(cur_bank(), R_CX);
    if (p) gfx_put(p, (p->xb + R_AX) * 8, p->y + R_BX, 1);
}

/* PTPLT(rec,table): palette record -> active palette */
static void p_PTPLT(void)
{
    const PalRec *pr = bank_rec_pal(cur_bank(), R_AX);
    u8 rgb[16][3];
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

static void ramp(int l0, int w0, int l1, int w1, int frames)
{
    int i;
    for (i = 1; i <= frames; i++) {
        set_fade(l0 + (l1 - l0) * i / frames, w0 + (w1 - w0) * i / frames);
        poll();
    }
}

static void p_GRPCLS(void) { gfx_clear(0); }

static void p_EFC(void)
{
    switch (R_AX) {
    case 0:  ramp(0, 0, 256, 0, 16); break;                    /* fade in */
    case 1:  ramp(g_level, g_white, 0, 0, 16); break;          /* fade out */
    case 2:  ramp(256, 0, 256, 256, 6); ramp(256, 256, 256, 0, 10); break;   /* white flash */
    case 3:  ramp(256, 256, 256, 0, 16); break;                /* white in */
    case 4:  ramp(256, 0, 256, 256, 16); break;                /* white out */
    case 7:  set_fade(0, 0); break;                            /* blackout */
    case 8:  set_fade(256, 256); break;                        /* white */
    case 9:  ramp(128, 0, 256, 0, 16); break;                  /* 50% to normal */
    case 10: ramp(256, 0, 128, 0, 16); break;                  /* 50% down */
    case 16: set_fade(256, 0); break;                          /* normal colour */
    case 17: set_fade(128, 0); break;                          /* 50% down, instant */
    default: break;     /* 5,6,11-15,18-25: palette animation effects, not implemented */
    }
}

/* PIC(function,...) */
static void p_PIC(void)
{
    switch (R_AX) {
    case 18:    /* BOX x1,y1,x2,y2,color; x in byte columns, bounds inclusive */
        gfx_box(R_BX * 8, R_CX, R_DX * 8 + 7, R_SI, R_DI);
        break;
    case 19:    /* palette set: code,hue,contrast,brightness */
        gfx_palette_entry(R_BX, R_CX, R_DX, R_SI);
        break;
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

/* placeholders until the name-entry screens exist: father (@F) and daughter (@R) */
const char *host_name_first(void)  { return "Hero"; }
const char *host_name_family(void) { return "Princess"; }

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

/* Inline escapes while copying: @F father's name, @R girl's name, @L line feed. */
static int expand(const char *src, int n, char *dst, int cap)
{
    int i, o = 0;
    for (i = 0; i < n && o < cap - 1; i++) {
        if (src[i] == '@' && i + 1 < n && (src[i + 1] == 'F' || src[i + 1] == 'R')) {
            const char *nm = src[i + 1] == 'F' ? host_name_first() : host_name_family();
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

/* ------------------------------------------------------------------ opening telop (ENDING.COM) */

#define VV_W (47 * 8)
#define VV_H 1380
static u8  g_vv[VV_H][VV_W];       /* single plane virtual screen */
static int g_tx = 5, g_ty = 300, g_cw = 70, g_lh = 22;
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
        n = expand(g_ed + i, j - i, line, sizeof(line));
        x = g_tx * 8 + ((g_cw - n) > 0 ? (g_cw - n) / 2 : 0) * 8;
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
static void telop_scroll(void)
{
    int step, i;
    int vx = g_vx * 8, w = g_vsx * 8;
    if (w > VV_W) w = VV_W;
    for (step = 0; step < g_roll_count && !g_skip; step++) {
        int src = step * g_roll_step;
        wait_ticks(g_roll_wait);
        for (i = 0; i < g_vsy; i++) {
            int sy = src + i, dy = g_vy + i, c;
            if (dy < 0 || dy >= GFX_H || sy < 0 || sy >= VV_H) continue;
            for (c = 0; c < w && vx + c < GFX_W; c++)
                gfx_fb[dy][vx + c] = (u8)((gfx_fb[dy][vx + c] & 7) | (g_vv[sy][c] ? 8 : 0));
        }
        gfx_dirty = 1;
    }
}

/* PARC(2,function,sub,p1,p2,p3,p4,p5) = ENDING.COM MAINLP(AX=function,BX=sub,CX=p1,DX=p2,SI=p3,...) */
static void child_run(void)
{
    int fn = R_BX, sub = R_CX, p1 = R_DX, p2 = R_SI, p3 = R_DI;
    switch (fn) {
    case 5:  g_tx = sub; g_ty = p1; break;                /* text position */
    case 6:  g_cw = sub; break;                           /* centring width */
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
    switch (R_AX) {
    case 1:  R_AX = 0; R_BX = 0; break;                   /* child load/run: the child is native */
    case 2:  child_run(); break;
    case 3:  R_ES = 0; R_DI = 0; break;                   /* buffer address: unused natively */
    case 4:                                               /* timer 1 wait and key check */
        while (!timer_done() && !g_skip) poll();
        R_AX = g_skip ? 1 : 0;
        g_skip = 0;
        break;
    default: R_AX = 0; R_BX = 0; break;
    }
}

static void p_TIMER1(void) { g_t1 = plat_ticks60() + (u32)(u16)R_AX; }
static void p_STRSCLEAR(void) { bb_str_clear(); }
static void p_LOAD(void)
{
    const char *n = bb_str((u16)R_SI);
    if (strcmp(n, bb_script_name()) == 0) bb_request_load(n);
    else bb_stop(n);        /* only the opening is wired up in this slice */
}

/* ------------------------------------------------------------------ text windows */

typedef struct {
    int open, xb, y, face, w, h, cx, cy;
    Pat back;
    Bank fbank;
} Win;

#define NWIN 20
static Win g_win[NWIN];
static int g_cur = 1;

static Win *wcur(void) { return (g_cur >= 0 && g_cur < NWIN) ? &g_win[g_cur] : &g_win[1]; }

static int win_text_x(const Win *w)
{
    int x = w->xb * 8 + 12;
    if (w->face == 1 && w->fbank.npat > 0) x += w->fbank.pat[0].wb * 8 + 8;
    return x;
}

static void win_draw_frame(Win *w)
{
    int x = w->xb * 8;
    gfx_box(x, w->y, x + w->w * 8 - 1, w->y + w->h - 1, 15);
    gfx_box(x + 2, w->y + 2, x + w->w * 8 - 3, w->y + w->h - 3, 0);
    if (w->fbank.npat > 0 && w->face) {
        const Pat *f = &w->fbank.pat[0];
        int fx = (w->face == 2) ? x + w->w * 8 - 8 - f->wb * 8 : x + 8;
        gfx_put(f, fx, w->y + (w->h - f->h) / 2, 0);
    }
    w->cx = 0; w->cy = 0;
}

static void p_TXLC(void)
{
    int t = R_AX;
    if (t < 0 || t >= NWIN) return;
    g_win[t].xb = R_BX; g_win[t].y = R_CX; g_win[t].face = R_DX;
}

static void p_TXOPEN(void)
{
    int t = R_AX;
    Win *w;
    if (t < 0 || t >= NWIN) return;
    g_cur = t;
    w = &g_win[t];
    if (w->open) return;
    w->w = 46;
    if (w->xb + w->w > 80) w->w = 80 - w->xb;
    w->h = 100;
    pat_free(&w->back);
    gfx_get(&w->back, w->xb * 8, w->y, w->w * 8, w->h);
    w->open = 1;
    win_draw_frame(w);
}

static void p_TXCLOSE(void)
{
    int t = R_AX;
    Win *w;
    if (t < 0 || t >= NWIN) return;
    w = &g_win[t];
    if (w->open && w->back.pix) gfx_put(&w->back, w->xb * 8, w->y, 0);
    pat_free(&w->back);
    bank_clear(&w->fbank);
    w->open = 0;
}

static void p_TXFACE(void)
{
    Win *w = wcur();
    bank_clear(&w->fbank);
    load_pt1(&w->fbank, bb_str((u16)R_SI));
    if (w->open) {
        if (w->back.pix) gfx_put(&w->back, w->xb * 8, w->y, 0);
        win_draw_frame(w);
    }
}

static void win_newline(Win *w)
{
    w->cx = 0;
    w->cy++;
    if ((w->cy + 1) * 20 > w->h - 12) {      /* out of rows: start over on a clean window */
        if (w->back.pix) gfx_put(&w->back, w->xb * 8, w->y, 0);
        win_draw_frame(w);
    }
}

static void win_puts(const char *s, int n)
{
    Win *w = wcur();
    char buf[512];
    int i, m, cols;
    if (!w->open) return;
    m = expand(s, n, buf, sizeof(buf));
    cols = (w->xb * 8 + w->w * 8 - 12 - win_text_x(w)) / 8;
    for (i = 0; i < m; i++) {
        unsigned char ch = (unsigned char)buf[i];
        char t[2];
        if (ch == '\n') { win_newline(w); continue; }
        if (ch >= 0x80) { i++; continue; }        /* double-byte text: no CJK font in this build */
        if (w->cx >= cols) win_newline(w);
        t[0] = (char)ch; t[1] = 0;
        gfx_text(win_text_x(w) + w->cx * 8, w->y + 10 + w->cy * 20, t, 15, 0);
        w->cx++;
    }
}

static void p_TXT(void) { const char *s = bb_str((u16)R_SI); win_puts(s, (int)strlen(s)); }
static void p_TXA(void) { const char *s = bb_str((u16)R_AX); win_puts(s, (int)strlen(s)); }

void host_print_line(const u8 *s, int n)
{
    Win *w = wcur();
    win_puts((const char *)s, n);
    if (w->open) win_newline(w);
}

static void pause_wait(void)
{
    g_ok = 0;
    while (!timer_done() && !g_ok && !g_skip) poll();
}

void host_direct(int ch)
{
    Win *w = wcur();
    switch (ch) {
    case 'P': pause_wait(); break;
    case 'C':
        pause_wait();
        if (w->open) {
            if (w->back.pix) gfx_put(&w->back, w->xb * 8, w->y, 0);
            win_draw_frame(w);
        }
        break;
    case 'L': if (w->open) win_newline(w); break;
    default: break;      /* @T and @1..@9 (text speed / parameters) are not needed here */
    }
}

/* ------------------------------------------------------------------ table */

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
    { "PTMF",      p_PTMF },
    { "PTPLT",     p_PTPLT },
    { "EDTX",      p_EDTX },
    { "TXLC",      p_TXLC },
    { "TXOPEN",    p_TXOPEN },
    { "TXCLOSE",   p_TXCLOSE },
    { "TXFACE",    p_TXFACE },
    { "TXT",       p_TXT },
    { "TXA",       p_TXA },
    { NULL, NULL }
};

void prims_init(void)
{
    memset(g_vv, 0, sizeof(g_vv));
    g_skip = g_ok = 0;
    g_t1 = 0;
    symtab_bind(TABLE);
}

/* a pad press during the splash or the closing screen */
int prims_wait_button(int max_ticks)
{
    u32 end = plat_ticks60() + (u32)max_ticks;
    g_ok = 0; g_skip = 0;
    while ((int)(plat_ticks60() - end) < 0 && !g_ok && !g_skip) poll();
    return g_ok || g_skip;
}
