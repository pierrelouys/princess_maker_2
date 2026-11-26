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
long fs_loose_size(const char *name);                                   /* size of a file in the game folder, -1 if missing  */
int  fs_write_loose(const char *name, const void *data, u32 size);   /* into the game folder; 0 = ok */

/* Start-up pass of the original ("reading data"): opens every .LBX in the data folder, reads its directory and
 * calls cb for each member name, library by library. Returns the number of members, or -1 if the folder
 * cannot be listed. Later fs_read calls then find every library already open. */
int  fs_preload(void (*cb)(const char *name));

#endif
