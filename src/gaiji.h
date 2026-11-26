/* gaiji.h - the 16x16 user-defined characters (Shift-JIS 0xF040..0xF0BB) of the English build. */
#ifndef PM2_GAIJI_H
#define PM2_GAIJI_H
#include "common.h"

#define GAIJI_LEAD   0xF0
#define GAIJI_FIRST  0x40
#define GAIJI_COUNT  124        /* trail bytes 0x40..0xBB; 0x7F is a real slot in the table (no script uses it) */

/* Reads the glyph table from PM2.EXE. 0 = ok, -1 = not found or not the expected build (no glyphs, nothing drawn). */
int gaiji_load(const char *exe_name);
int gaiji_ready(void);

/* 32 bytes (16 rows of 2 bytes, bit 7 of the first byte = left pixel) for the two-byte code lead:trail, or NULL when
 * the code is not a loaded gaiji (also for trail == 0, so it is safe to pass s[0], s[1] of a C string). */
const u8 *gaiji_glyph(u8 lead, u8 trail);

#endif
