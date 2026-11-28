/* ending.c - ENDING.COM edit buffer functions. See ending.h.
 *
 * Source: KOSO10/MAINLP.ASM (the function table, ENDTEXT1N, ENDTEXT2PRN, VRMPRINT, VRMPRINT_LIN, VRM_IMAGE_CHK),
 * KOSO10/EDTTEXT.ASM (EDT_CENTER, EDT_RIGHTCUT), KOSO10/PRNTEXT.ASM (TX2PRN), KOSO2/VRTEXT.ASM (the text drawing).
 *
 * What the original does
 *  - 6 / 8 rewrite the edit buffer: every line is cut into pieces of at most `width` characters (width 2..80), and for 6 each
 *    piece is centred with (width - length) / 2 blanks in front. The buffer then holds the new lines, so EDTX(5) counts them.
 *  - 4 prints the lines at (x, y) with the line height of function 11, colour 0, "OR" type, straight on the screen.
 *  - 18 draws all lines into a white virtual plane (colour 0 text, line height of function 11) and then shows them like a
 *    typewriter in a 52 column x 276 row view at column 10, row 84: 12 lines of 23 rows. A line is shown 16 pixel cell by 16
 *    pixel cell; each cell waits 6 ticks, 0 when it is empty, and 60 / 20 ticks when it holds almost nothing (a full stop or
 *    comma: weight <= 3 / <= 5). From the 13th line on, the view scrolls up 23 rows in 5 steps of 3 ticks before the line is
 *    drawn on the bottom row. The text goes to plane 1 of the screen only (bit value 2); the picture's palette makes it readable.
 *  - 19 sets how many lines 18 shows.
 *  - 13 prints the buffer into a 320 x 1630 virtual plane, 12 scrolls a window of it onto screen plane 1 (staff roll, see below).
 * Deviations
 *  - The original cuts a line exactly at `width` bytes. The English texts are long lines meant to wrap, so a piece ends at the
 *    last blank within the width when there is one (a word is cut only when it is longer than the width). This is an assumption
 *    about the English ENDING.COM, which is not in the sources.
 *  - The line break rule for ". , ) -" at the line start (GET_KINSOKU) is for two byte characters and is not ported.
 *  - A START press ends the typewriter waits at once (the lines still appear); the original has no such key.
 *  - At most 64 lines are shown (the virtual plane holds 1000 rows = 43 lines of 23).
 * Not verified: nothing compiled or run; palette and position of the text were not looked at on screen.
 */
#include <stdlib.h>
#include <string.h>
#include "ending.h"
#include "gfx.h"
#include "log.h"
#include "platform.h"
#include "prims.h"

enum {
    STRBUFLEN = 80,
    VIEW_X = 10, VIEW_Y = 84, VIEW_COLS = 52, VIEW_H = 276, VIEW_LINES = 12,
    CELL_W = 16, CELL_H = 23, PLANE_W = VIEW_COLS * 8, MAX_LINES = 64
};

static int g_tx = 5, g_ty = 152, g_lh = 22;      /* function 5 and 11 */
static int g_line_cnt = 10;                      /* function 19 */

/* function 9 / 10 (ROLL_WTIME1, ROLL_COUNT, ROLL_STEP / ROLL_V_PNT_X, _Y, _V_SIZ_X, _Y): the scroll of function 12 */
static int g_rl_wait = 4, g_rl_count = 100, g_rl_step = 2;
static int g_rl_x = 10, g_rl_y = 140, g_rl_sx = 60, g_rl_sy = 200;

void ending_note(int fn, int sub, int p1, int p2, int p3)
{
    if (fn == 5)  { g_tx = sub; g_ty = p1; }
    if (fn == 11) g_lh = sub;
    if (fn == 9)  { g_rl_wait = sub; g_rl_count = p1; g_rl_step = p2; }
    if (fn == 10) { g_rl_x = sub; g_rl_y = p1; g_rl_sx = p2; g_rl_sy = p3; }
}

/* ------------------------------------------------------------------ EDT_CENTER / EDT_RIGHTCUT */

int ending_reflow(const char *src, int n, int width, int center, char *dst, int cap)
{
    int o = 0, i = 0;
    if (width > STRBUFLEN) width = STRBUFLEN;
    if (width < 2) width = 2;
    for (;;) {
        int j = i, len, pos = 0;
        while (j < n && src[j] != '\n') j++;
        len = j - i;
        if (len > 0 && src[i + len - 1] == '\r') len--;
        do {
            int take = len - pos, next, k, brk = 0;
            if (take > width) {                                   /* break at the last blank within the width */
                k = width;
                while (k > 0 && src[i + pos + k] != ' ') k--;
                if (k > 0) { take = k; brk = 1; } else take = width;
            }
            next = pos + take;
            if (brk) {                                            /* the blanks at the break are not kept */
                while (take > 0 && src[i + pos + take - 1] == ' ') take--;
                while (next < len && src[i + next] == ' ') next++;
            }
            if (center && take > 0 && take < width) {       /* an empty line is not padded (STRLENG = 0) */
                int pad = (width - take) / 2;
                while (pad-- > 0 && o < cap - 1) dst[o++] = ' ';
            }
            for (k = 0; k < take && o < cap - 1; k++) dst[o++] = src[i + pos + k];
            pos = next;
            if (pos < len && o < cap - 1) dst[o++] = '\n';
        } while (pos < len);
        if (j >= n) break;
        if (o < cap - 1) dst[o++] = '\n';
        i = j + 1;
    }
    dst[o] = 0;
    return o;
}

static void edit_reflow(int width, int center)
{
    static char out[8192];
    const char *s;
    int n, m;
    host_edit_expand();
    s = host_edit_get(&n);
    m = ending_reflow(s, n, width, center, out, sizeof(out));
    host_edit_set(out, m);
}

/* ------------------------------------------------------------------ function 3 / 4: print on the screen */

static void print_lines(int color, int outline)
{
    int n, i = 0, row = 0;
    const char *s;
    char line[STRBUFLEN * 2 + 8];
    host_edit_expand();
    s = host_edit_get(&n);
    while (i <= n) {
        int j = i, len;
        while (j < n && s[j] != '\n') j++;
        len = j - i;
        if (len > (int)sizeof(line) - 1) len = (int)sizeof(line) - 1;
        memcpy(line, s + i, (size_t)len);
        line[len] = 0;
        if (len) gfx_text(g_tx * 8, g_ty + row * g_lh, line, color, outline);
        row++;
        if (j >= n) break;
        i = j + 1;
    }
}

/* ------------------------------------------------------------------ function 18: typewriter */

int ending_cell_ticks(int weight)
{
    if (weight == 0) return 0;
    if (weight <= 3) return 60;
    if (weight <= 5) return 20;
    return 6;
}

/* VRM_IMAGE_CHK: 16 rows x 2 bytes; an empty byte counts 0, a full byte 3, a mixed byte 1 */
static int cell_weight(const u8 *plane, int sx, int sy, int rows)
{
    int r, b, w = 0;
    for (r = 0; r < 16 && sy + r < rows; r++)
        for (b = 0; b < 2; b++) {
            int c, g = 0;
            for (c = 0; c < 8; c++) g += plane[(size_t)(sy + r) * PLANE_W + (size_t)(sx + b * 8 + c)] ? 1 : 0;
            w += g == 0 ? 0 : (g == 8 ? 3 : 1);
        }
    return w;
}

/* copy a plane rectangle to screen plane 1: glyph pixels clear bit 1, the rest sets it (white virtual plane, black text) */
static void blit_s(const u8 *plane, int stride, int rows, int sx, int sy, int w, int h, int dx, int dy)
{
    /* rows of the plane that exist go with their pixels, rows above/below it count as empty (bit 1 set) */
    int r0 = 0, r1 = h;
    if (sy < 0) r0 = -sy;
    if (sy + h > rows) r1 = rows - sy;
    if (r1 < r0) r1 = r0;
    if (r0 > 0) gfx_bits_put(NULL, 0, w, r0, dx, dy, 2, 0, 2);
    if (r1 > r0) gfx_bits_put(plane + (size_t)(sy + r0) * (size_t)stride + (size_t)sx, stride, w, r1 - r0, dx, dy + r0, 2, 0, 2);
    if (h > r1) gfx_bits_put(NULL, 0, w, h - r1, dx, dy + r1, 2, 0, 2);
}

static void blit(const u8 *plane, int rows, int sx, int sy, int w, int h, int dx, int dy)
{
    blit_s(plane, PLANE_W, rows, sx, sy, w, h, dx, dy);
}

static void typewriter(void)
{
    const char *s;
    int n, nl = 0, i = 0, rows, k, now = 0, y2 = VIEW_Y, scrl = 0, lh = g_lh > 0 ? g_lh : CELL_H;
    u8 *plane;
    char line[STRBUFLEN * 2 + 8];
    host_edit_expand();
    s = host_edit_get(&n);
    rows = MAX_LINES * (lh > CELL_H ? lh : CELL_H) + g_ty + 16;
    plane = (u8 *)calloc((size_t)rows * PLANE_W, 1);
    if (!plane) return;
    while (i <= n && nl < MAX_LINES) {                      /* all lines into the plane first, as ENDTEXT2PRN does */
        int j = i, len;
        while (j < n && s[j] != '\n') j++;
        len = j - i;
        if (len > (int)sizeof(line) - 1) len = (int)sizeof(line) - 1;
        memcpy(line, s + i, (size_t)len);
        line[len] = 0;
        if (len) gfx_text_mask(g_tx * 8, g_ty + nl * lh, line, plane, PLANE_W, rows);
        nl++;
        if (j >= n) break;
        i = j + 1;
    }
    for (k = 0; k < g_line_cnt; k++) {
        int cx, cols = VIEW_COLS / 2;
        if (now >= VIEW_LINES) {                            /* scroll up one line: 4 steps of 5 rows and one of 3 */
            static const int STEP[5] = { 5, 10, 15, 20, 23 };
            int st;
            for (st = 0; st < 5; st++) {
                blit(plane, rows, 0, scrl + STEP[st], PLANE_W, VIEW_H - STEP[st], VIEW_X * 8, VIEW_Y);
                prims_wait_ticks(3);
            }
            scrl += CELL_H;
        }
        for (cx = 0; cx < cols; cx++) {
            int w = cell_weight(plane, cx * CELL_W, k * CELL_H, rows);
            blit(plane, rows, cx * CELL_W, k * CELL_H, CELL_W, CELL_H, VIEW_X * 8 + cx * CELL_W, y2);
            prims_wait_ticks(ending_cell_ticks(w));
        }
        now++;
        if (now < VIEW_LINES) y2 += CELL_H;
    }
    free(plane);
}

/* ------------------------------------------------------------------ functions 13 / 12: staff roll */

/* ENDTEXT3GET (13, sub 1..3 = ARA006 / 007 / 008): the edit buffer is printed into a tall virtual plane 40 byte columns (320
 * pixels) wide, box colour 15 first, characters 16x16 in colour 0, OR type, from the position of function 5 with the line height of
 * function 11. The plane is 1630 rows (1290 for sub 2). ENDTEXT3N (12, sub) then runs VRMSCROLL: count times, wait `wait` ticks,
 * copy the plane window (0, y1, size_x * 8, size_y) to (point_x * 8, point_y) of screen plane 1 (bit value 2: glyph pixels
 * clear it, the rest set it, as the typewriter does), then y1 += step. y1 starts at 0. */
enum { ROLL_W = 40 * 8 };
static u8 *g_roll_plane[3];
static int g_roll_rows[3];

static void roll_get(int sub)
{
    int idx = sub == 2 ? 1 : (sub == 3 ? 2 : 0), rows = sub == 2 ? 1290 : 1630;
    int n, i = 0, row = 0, lh = g_lh > 0 ? g_lh : 22;
    const char *s;
    char line[STRBUFLEN * 2 + 8];
    free(g_roll_plane[idx]);
    g_roll_plane[idx] = (u8 *)calloc((size_t)rows * ROLL_W, 1);
    g_roll_rows[idx] = g_roll_plane[idx] ? rows : 0;
    if (!g_roll_plane[idx]) return;
    host_edit_expand();
    s = host_edit_get(&n);
    while (i <= n) {
        int j = i, len;
        while (j < n && s[j] != '\n') j++;
        len = j - i;
        if (len > (int)sizeof(line) - 1) len = (int)sizeof(line) - 1;
        memcpy(line, s + i, (size_t)len);
        line[len] = 0;
        if (len) gfx_text_mask(g_tx * 8, g_ty + row * lh, line, g_roll_plane[idx], ROLL_W, rows);
        row++;
        if (j >= n) break;
        i = j + 1;
    }
}

/* The schedule is absolute (step n at start + n * wait ticks), like telop_scroll in prims.c: a late frame skips steps instead of
 * delaying the rest. START ends the roll. */
static void roll_scroll(int sub)
{
    int idx = sub == 2 ? 1 : (sub == 3 ? 2 : 0), done = 0, wait = g_rl_wait > 0 ? g_rl_wait : 1;
    int w = g_rl_sx * 8;
    u32 t0 = plat_ticks60();
    if (!g_roll_plane[idx]) return;
    if (w > ROLL_W) w = ROLL_W;
    while (done < g_rl_count) {
        int due = (int)((plat_ticks60() - t0) / (u32)wait);
        if (due > g_rl_count) due = g_rl_count;
        if (due > done) {
            done = due;
            blit_s(g_roll_plane[idx], ROLL_W, g_roll_rows[idx], 0, (done - 1) * g_rl_step, w, g_rl_sy, g_rl_x * 8, g_rl_y);
        }
        if (prims_wait_ticks(1)) break;
    }
}

/* ------------------------------------------------------------------ dispatch */

int ending_run(int fn, int sub)
{
    switch (fn) {
    case 3:  print_lines(15, 1); return 1;
    case 4:  print_lines(0, 0);  return 1;
    case 6:  edit_reflow(sub, 1); return 1;
    case 8:  edit_reflow(sub, 0); return 1;
    case 18: typewriter();       return 1;
    case 12: roll_scroll(sub);   return 1;
    case 13: roll_get(sub);      return 1;
    case 19: g_line_cnt = sub < 0 ? 0 : (sub > MAX_LINES ? MAX_LINES : sub); return 1;
    default: return 0;
    }
}
