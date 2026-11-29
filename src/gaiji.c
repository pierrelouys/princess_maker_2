/* gaiji.c - gaiji glyph table of the English PM2.EXE.
 *
 * The English scripts write many window labels as runs of user-defined two-byte codes 0xF040..0xF0BB (for example the
 * ability names "Constitution", "Intelligence", "Refinement", "Sensitivity", the two-line "Magical / Reputation" style
 * labels, "Temperament", "Stress", "Popularity"). The PC-98 source has no glyph data for them (KOSO2/GETFONT.ASM asks the
 * host through DOS/V INT 15h AX=5000h); the English build carries its own table inside the executable's data segment.
 *
 * Found by rendering the data segment as bitmaps: 124 glyphs of 32 bytes (16 rows x 2 bytes, MSB = left pixel), directly
 * indexed by (trail byte - 0x40), so 0xF07F is a slot too and the codes after it are not shifted. A word is drawn across
 * consecutive glyphs (four 16 px glyphs = one 64 px label). Every run of codes in the 258 English scripts renders as
 * whole words with this indexing (tools/gaijicheck.py renders them).
 *
 * The table lies 0x1268 bytes before the 8x8 ASCII table that font_load() finds (file offset 0x1D75C in the English
 * PM2.EXE of 157,308 bytes; it was 0x1264 / 0x1D760 until 2026-11-29: that read every glyph 2 rows late, which cut off the
 * top two rows of the first line of the two-line labels and added the top of the next glyph under every glyph). The position is found from the ASCII table and then checked with a hash of the whole table, so
 * another build of the executable simply gets no gaiji instead of garbage.
 */
#include "gaiji.h"
#include "fs.h"
#include "log.h"

#define TABLE_BYTES   (GAIJI_COUNT * 32)
#define BELOW_ASCII   0x1268u
#define TABLE_FNV     0xFA12319Bu

static u8  g_tab[TABLE_BYTES];
static int g_ok;

static u32 fnv1a(const u8 *p, u32 n)
{
    u32 h = 0x811C9DC5u;
    while (n--) { h ^= *p++; h *= 0x01000193u; }
    return h;
}

int gaiji_ready(void) { return g_ok; }

int gaiji_load(const char *exe_name)
{
    /* the same two glyphs font_load() looks for: '!' at +1 and 'A' at +33 glyphs from the space glyph */
    static const u8 BANG[8] = { 0x20, 0x70, 0x70, 0x20, 0x20, 0x00, 0x60, 0x00 };
    static const u8 CAPA[8] = { 0x18, 0x3C, 0x66, 0x66, 0x7E, 0x66, 0x66, 0x00 };
    u32 n = 0, i, h = 0;
    u8 *d = fs_read_loose(exe_name, &n);

    g_ok = 0;
    if (!d) return -1;
    for (i = 8; i + 8 * 96 <= n; i++) {
        if (d[i] == BANG[0] && memcmp(d + i, BANG, 8) == 0 && memcmp(d + i + 32 * 8, CAPA, 8) == 0) {
            u32 ascii = i - 8;
            if (ascii >= BELOW_ASCII) {
                u32 t = ascii - BELOW_ASCII;
                if (t + TABLE_BYTES <= n) {
                    h = fnv1a(d + t, TABLE_BYTES);
                    if (h == TABLE_FNV) { memcpy(g_tab, d + t, TABLE_BYTES); g_ok = 1; }
                }
            }
            break;
        }
    }
    free(d);
    plog("gaiji_load: %s (table hash %08X)", g_ok ? "ok" : "not found or different build; no gaiji glyphs", (unsigned)h);
    return g_ok ? 0 : -1;
}

const u8 *gaiji_glyph(u8 lead, u8 trail)
{
    if (!g_ok || lead != GAIJI_LEAD) return NULL;
    if (trail < GAIJI_FIRST || trail >= GAIJI_FIRST + GAIJI_COUNT) return NULL;
    return g_tab + (unsigned)(trail - GAIJI_FIRST) * 32u;
}
