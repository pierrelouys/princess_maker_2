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
#include "game.h"
#include "loadscr.h"
#include "log.h"

static void win_flush_all(void);     /* text windows: lay out a word that is still being collected */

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
    loadscr_release();
    bank_clear(cur_bank());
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
static void p_PTMF(void)
{
    const Pat *p;
    loadscr_release();
    p = bank_rec_pat(cur_bank(), R_CX);
    if (p) gfx_put(p, (p->xb + R_AX) * 8, p->y + R_BX, 1);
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

static void ramp(int l0, int w0, int l1, int w1, int frames)
{
    int i;
    for (i = 1; i <= frames; i++) {
        set_fade(l0 + (l1 - l0) * i / frames, w0 + (w1 - w0) * i / frames);
        poll();
    }
}

/* the start-up window (loadscr.h) stays until the script draws something */
static void p_GRPCLS(void) { if (loadscr_held()) return; win_flush_all(); gfx_clear(0); }

static void p_EFC(void)
{
    loadscr_release();
    win_flush_all();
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
static int g_pic_color = 15;      /* PIC(16): colour of the standard text */

static void p_PIC(void)
{
    loadscr_release();
    switch (R_AX) {
    case 15:    /* standard text: x in 8-pixel columns, y in pixels (size and type of PIC(16) are not used yet) */
        gfx_text(R_BX * 8, R_CX, bb_str((u16)R_SI), g_pic_color, 0);
        break;
    case 16:    /* standard text setup: colour, size, type */
        g_pic_color = R_BX & 15;
        break;
    case 18:    /* BOX x1,y1,x2,y2,color; x in byte columns, bounds inclusive */
        gfx_box(R_BX * 8, R_CX, R_DX * 8 + 7, R_SI, R_DI);
        break;
    case 19:    /* palette set: code,hue,contrast,brightness. A real palette write: it ends a fade-out or
                 * white-out left by EFC, like PALET_SET (OPENING sets the text colours after EFC(1)) */
        gfx_palette_entry(R_BX, R_CX, R_DX, R_SI);
        set_fade(256, 0);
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
static void telop_draw(int src)
{
    int vx = g_vx * 8, w = g_vsx * 8, i, c;
    if (w > VV_W) w = VV_W;
    if (vx + w > GFX_W) w = GFX_W - vx;
    if (w <= 0) return;
    for (i = 0; i < g_vsy; i++) {
        int sy = src + i, dy = g_vy + i;
        u8 *d;
        const u8 *s;
        if (dy < 0 || dy >= GFX_H || sy < 0 || sy >= VV_H) continue;
        d = &gfx_fb[dy][vx];
        s = g_vv[sy];
        for (c = 0; c < w; c++) d[c] = (u8)((d[c] & 7) | (s[c] ? 8 : 0));
    }
    gfx_dirty = 1;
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

static int cmd_window(void)
{
    Pat back;
    int done = -2, sel;
    if (!g_cmd_loaded) {
        load_pt1(&g_cmdbank, "FXCMND");
        load_pt1(&g_cmdbank, "FXCMN2");
        load_pt1(&g_cmdbank, "FXCMN3");
        g_cmd_loaded = 1;
    }
    sel = CMD_GRID[g_cmd_row][g_cmd_col];
    if (g_cmd_off[sel]) { g_cmd_row = 2; g_cmd_col = 0; sel = 0; }
    memset(&back, 0, sizeof(back));
    gfx_get(&back, CMD_X, CMD_Y0, 160, 160);
    cmd_paint(sel);
    while (done == -2) {
        u32 e;
        int nr = g_cmd_row, nc = g_cmd_col, ns;
        plat_frame();
        e = plat_pressed();
        if (e & PSP_CTRL_UP)    { if (nr > 0) nr--; }
        if (e & PSP_CTRL_DOWN)  { if (nr < 2) nr++; }
        if (nr < 2) {
            if (e & PSP_CTRL_LEFT)  nc = (nc + 3) % 4;
            if (e & PSP_CTRL_RIGHT) nc = (nc + 1) % 4;
        }
        if (nr != g_cmd_row || nc != g_cmd_col) {
            ns = CMD_GRID[nr][nc];
            if (!g_cmd_off[ns]) {
                g_cmd_row = nr; g_cmd_col = nc; sel = ns;
                cmd_paint(sel);
            }
        }
        if (e & PSP_CTRL_CIRCLE) done = sel;
    }
    gfx_put(&back, CMD_X, CMD_Y0, 0);
    pat_free(&back);
    return done;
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
    default:
        snprintf(what, sizeof(what), "DSKTOOL(%d)", fn);      /* data select windows 2..9: save and load */
        bb_note_unimplemented(what);
        break;
    }
}

/* PARC(2,function,sub,p1,p2,p3,p4,p5) = ENDING.COM MAINLP(AX=function,BX=sub,CX=p1,DX=p2,SI=p3,...) */
static void child_run(void)
{
    int fn = R_BX, sub = R_CX, p1 = R_DX, p2 = R_SI, p3 = R_DI;
    if (g_child_dsk) { dsk_run(); return; }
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
    win_flush_all();
    switch (R_AX) {
    case 1:                                               /* child load/run: the child is native */
        g_child_dsk = strncmp(bb_str((u16)R_SI), "DSKTOOL", 7) == 0;
        R_AX = 0; R_BX = 0;
        break;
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

void prims_set_timer1(int ticks) { g_t1 = plat_ticks60() + (u32)(ticks > 0 ? ticks : 0); }
static void p_STRSCLEAR(void) { bb_str_clear(); }
/* Scripts the port can run so far. A LOAD of anything else ends the run and names the script,
 * so the end-of-run note shows exactly where the next slice has to continue. */
static const char *const WIRED[] = { "PARAINIT", "OPENING", "MAINEVNT", "MAINBORN", "MAINLOOP", NULL };

static void p_LOAD(void)
{
    const char *n = bb_str((u16)R_SI);
    int i;
    win_flush_all();
    for (i = 0; WIRED[i]; i++)
        if (strcmp(n, WIRED[i]) == 0) { bb_request_load(n); return; }
    bb_stop(n);
}

static void p_WAIT1(void)       /* wait for TIMER1 to run out */
{
    win_flush_all();
    while (!timer_done() && !g_skip) poll();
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
    { 28, 284, 24,  98, 0,  0,   0,  0,   0, 0,  2, 24,  82, 22, 4, 22 },  /* 12 tournament */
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

static void win_paint_frame(const Win *w)
{
    const WinDef *d = wdef(w);
    int x = w->xb * 8;
    gfx_box(x, w->y, x + d->xl * 8 - 1, w->y + d->yl - 1, WIN_EDGE);
    gfx_box(x + 2, w->y + 2, x + d->xl * 8 - 3, w->y + d->yl - 3, WIN_BG);
}

/* face frame plus the portrait (if one is loaded); redrawing it replaces the previous expression */
static void win_paint_face(const Win *w)
{
    const WinDef *d = wdef(w);
    int x = w->fbx * 8;
    if (!win_can_face(w) || !w->fpos) return;
    gfx_box(x, w->fby, x + d->xfl * 8 - 1, w->fby + d->yfl - 1, WIN_EDGE);
    gfx_box(x + 2, w->fby + 2, x + d->xfl * 8 - 3, w->fby + d->yfl - 3, WIN_BG);
    if (w->fbank.npat > 0) gfx_put(&w->fbank.pat[0], w->fx * 8, w->fy, 0);
}

static void win_clear_text(Win *w)
{
    const WinDef *d = wdef(w);
    int x = win_tx(w), y = win_ty(w);
    gfx_box(x, y, x + d->tw * 8 - 1, y + d->th - 1, WIN_BG);
    w->cx = 0; w->cy = 0; w->soft = 0; w->wn = 0;
}

/* move the text area up by one line step and clear the bottom line */
static void win_scroll(Win *w)
{
    const WinDef *d = wdef(w);
    int x = win_tx(w), y = win_ty(w), wpx = d->tw * 8, r;
    if (x < 0 || x + wpx > GFX_W) return;
    for (r = 0; r + d->step < d->th; r++) {
        int dy = y + r, sy = y + r + d->step;
        if (dy < 0 || sy >= GFX_H) continue;
        memmove(&gfx_fb[dy][x], &gfx_fb[sy][x], (size_t)wpx);
    }
    gfx_box(x, y + d->th - d->step, x + wpx - 1, y + d->th - 1, WIN_BG);
}

static void win_newline(Win *w, int soft)
{
    const WinDef *d = wdef(w);
    w->cx = 0;
    w->soft = soft;
    if (w->cy + 1 >= d->rows) win_scroll(w);
    else w->cy++;
}

static void win_draw_chars(Win *w, const char *s, int n)
{
    const WinDef *d = wdef(w);
    int i;
    for (i = 0; i < n; i++) {
        char t[2];
        t[0] = s[i]; t[1] = 0;
        gfx_text(win_tx(w) + w->cx * 8, win_ty(w) + w->cy * d->step, t, WIN_TEXT, 0);
        w->cx++;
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
    if (ch == ' ')  { win_flush(w); win_space(w); return; }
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
    for (i = 0; i < m; i++) {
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
    if (!win_valid(t)) return;
    if (t != g_cur) win_flush(wcur());
    g_cur = t;
    w = &g_win[t];
    d = &WDEF[t];
    if (w->open) return;
    pat_free(&w->back);
    pat_free(&w->fback);
    gfx_get(&w->back, w->xb * 8, w->y, d->xl * 8, d->yl);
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

static void p_TXT(void) { const char *s = bb_str((u16)R_SI); win_puts(s, (int)strlen(s)); }
static void p_TXA(void)
{
    const char *s = game_strvar(bb_arg_addr(0));      /* a STRCOPY text buffer, else a string handle */
    if (!s) s = bb_str((u16)R_AX);
    win_puts(s, (int)strlen(s));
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

static void pause_wait(void)
{
    g_ok = 0;
    while (!timer_done() && !g_ok && !g_skip) poll();
}

void host_direct(int ch)
{
    Win *w = wcur();
    switch (ch) {
    case 'P':
        win_flush(w);
        pause_wait();
        break;
    case 'C':
        win_flush(w);
        pause_wait();
        if (w->open) win_clear_text(w);     /* text only: frame and portrait stay */
        break;
    case 'L':
        win_flush(w);
        if (w->open) win_newline(w, 0);
        break;
    default: break;      /* @T and @1..@9 (text speed / parameters) are not needed here */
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

static void slc_draw(char items[][SLC_ITEM], int n, int sel, int x, int y, int w, int h)
{
    int i;
    gfx_box(x, y, x + w - 1, y + h - 1, WIN_EDGE);
    gfx_box(x + 2, y + 2, x + w - 3, y + h - 3, WIN_BG);
    for (i = 0; i < n; i++) {
        int ty = y + 6 + i * 20;
        if (i == sel) gfx_box(x + 4, ty - 2, x + w - 5, ty + 17, WIN_EDGE);
        gfx_text(x + 12, ty, items[i], i == sel ? WIN_BG : WIN_TEXT, 0);
    }
}

/* SLCT("a,b,c") / SLCTX: choose with up/down and CIRCLE; CROSS cancels (-1) unless cancelling is disabled.
 * Result: ISLCT and DX = chosen index from 0. */
static void slc_run(int allow_cancel)
{
    char items[SLC_MAX][SLC_ITEM];
    const char *s = bb_str((u16)R_SI);
    int n = 0, i, k, w, h, x, y, sel = 0, maxw = 0, result = -2;
    Pat back;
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
    for (i = 0; i < n; i++) { int tw = gfx_text_w(items[i]); if (tw > maxw) maxw = tw; }
    w = maxw + 32;
    h = n * 20 + 12;
    x = g_slc_x; y = g_slc_y;
    if (x + w > GFX_W) x = GFX_W - w;
    if (y + h > GFX_H) y = GFX_H - h;
    if (x < 0) x = 0;
    if (y < 0) y = 0;

    memset(&back, 0, sizeof(back));
    gfx_get(&back, x, y, w, h);
    slc_draw(items, n, sel, x, y, w, h);

    while (result == -2) {
        u32 e;
        plat_frame();
        e = plat_pressed();
        if (e & PSP_CTRL_UP)   { sel = (sel + n - 1) % n; slc_draw(items, n, sel, x, y, w, h); }
        if (e & PSP_CTRL_DOWN) { sel = (sel + 1) % n;     slc_draw(items, n, sel, x, y, w, h); }
        if (e & PSP_CTRL_CIRCLE) result = sel;
        if ((e & PSP_CTRL_CROSS) && allow_cancel) result = -1;
        if (e & PSP_CTRL_START) g_skip = 1;
    }
    gfx_put(&back, x, y, 0);
    pat_free(&back);
    if (is && is->is_data) g_var[is->addr] = (s16)result;
    R_DX = (s16)result;
}

static void p_SLCT(void)  { slc_run(1); }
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
    { "PTMF",      p_PTMF },
    { "PTPLT",     p_PTPLT },
    { "EDTX",      p_EDTX },
    { "TXLC",      p_TXLC },
    { "TXOPEN",    p_TXOPEN },
    { "TXCLOSE",   p_TXCLOSE },
    { "TXFACE",    p_TXFACE },
    { "TXGIRL",    p_TXGIRL },
    { "TXT",       p_TXT },
    { "TXA",       p_TXA },
    { "TXLF",      p_TXLF },
    { "TXGOLD",    p_TXGOLD },
    { "TXPOINT",   p_TXPOINT },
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
