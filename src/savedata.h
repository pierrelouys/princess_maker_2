/* savedata.h - save slots of the game: FFDISK(1,2,3) = PDISK_SAVE / PDISK_LOAD / PDISK_CHECK of KOSO6/PARADISK.ASM.
 * Owner: Mr Teal (docs/AGENTS.md). Reads and writes the file of the English DOS version byte for byte ("PM2/ver1.02",
 * F101.GNX .. F110.GNX in the game folder), so saves made by the DOS game load here and the other way round.
 */
#ifndef PM2_SAVEDATA_H
#define PM2_SAVEDATA_H
#include "common.h"

/* ---- the file as a plain structure (pure: no game state) ---- */
#define SD_TABLES    10
#define SD_TBL_MAX   161
#define SD_ITEMS     50
#define SD_NAME_LEN  32          /* NAME_FIRST_LEN: one name text buffer */
#define SD_INAME_LEN 16
#define SD_IPROG_LEN 64
#define SD_IHELP_LEN 18
#define SD_HEALTH_LEN 16
#define SD_PROFILE_NAME 18       /* header: first and family name, 18 bytes each */

typedef struct { s16 icon, gold, attr; char name[SD_INAME_LEN], prog[SD_IPROG_LEN], help[SD_IHELP_LEN]; } SdItem;

typedef struct {
    char first[SD_PROFILE_NAME], family[SD_PROFILE_NAME];   /* header copy of the girl's name */
    s16  year, month, week, day;
    s16  tbl[SD_TABLES][SD_TBL_MAX];                        /* parameter blocks, lengths in SD_TBL_LEN */
    char name[4][SD_NAME_LEN];                              /* NAME_FIRST, NAME_FIRST[2], NAME_FAMILY, NAME_FAMILY[2] */
    s16  room_pic, dress_num;
    SdItem eq[3];                                           /* dress, equip, arms (icon, gold, texts; attr unused) */
    s16  item_max;
    SdItem item[SD_ITEMS];
    char health[SD_HEALTH_LEN];
} SaveImage;

extern const int SD_TBL_LEN[SD_TABLES];                     /* words of each parameter block */

int  savedata_decode(const u8 *d, u32 n, SaveImage *im);    /* 0 = ok, 1 = not a save */
u32  savedata_encode(const SaveImage *im, u8 *out, u32 cap);/* bytes written, 0 if cap is too small */
void savedata_file_name(int n, char *out);                  /* 1..10 -> "F101.GNX" .. "F110.GNX" (DECSTR digits 3 and 4) */

/* ---- the game ---- */
int  savedata_save(int n);                                  /* FFDISK(1): 0 = ok, 1 = error */
int  savedata_load(int n);                                  /* FFDISK(2): 0 = ok, 1 = error, 101 = not found */
int  savedata_check(int n, int *y, int *m, int *w, int *d, char *name, size_t cap);   /* FFDISK(3) */
void savedata_ffdisk(void);                                 /* the FFDISK(1..3) primitives: registers in, registers out */

/* NAME_FIRST / NAME_FAMILY text: the EXE reserves two words for each (pointers in the original), too little for text */
const char *savedata_strvar(int addr);                      /* the text buffer of that cell, or NULL */
int         savedata_strcopy(int addr, const char *src);    /* 1 = handled */

#endif
