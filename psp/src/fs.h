/* fs.h - original DOS asset access: loose files and FLIB (.LBX) libraries.
 *
 * Name resolution follows DSKCH2.ASM: LIBINDEX.DIR holds 11-byte records
 * (8-char wildcard pattern, library name, disk letter). The first record that
 * matches picks the library; records with no library name are loose files.
 */
#ifndef PM2_FS_H
#define PM2_FS_H
#include "common.h"

int  fs_init(const char *dir);                 /* dir ends with '/'; 0 = ok */
u8  *fs_read(const char *name, u32 *size);     /* "OPN01L.PT1" etc; malloc'd or NULL */
u8  *fs_read_loose(const char *name, u32 *size);

#endif
