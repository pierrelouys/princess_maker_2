/* pt1.h - PT1 pattern files: image records (type 2/3) and palette records (type 4). */
#ifndef PM2_PT1_H
#define PM2_PT1_H
#include "common.h"

typedef struct Pat {
    int xb, y;          /* record origin: x in byte columns (8 px), y in pixels */
    int wb, h;          /* width in bytes, height in pixels */
    u8 *pix;            /* (wb*8) * h palette indices 0..15 */
    u8 *mask;           /* NULL or same size as pix; 1 = transparent */
} Pat;

typedef struct { u16 hsb[48]; } PalRec;   /* hue[16] contrast[16] brightness[16], L half then H half */

/* Raw record numbering (what PTX/PTMF/PTPLT index): every record counts, masks and palettes too. */
enum { REC_PAT = 1, REC_MASK = 2, REC_PAL = 3 };
typedef struct { u8 kind; int idx; } RecRef;   /* idx: Pat index, or palette index */

typedef struct Bank {
    Pat    *pat;  int npat, cap;
    PalRec *pal;  int npal, pcap;
    RecRef *rec;  int nrec, rcap;
} Bank;

void pat_free(Pat *p);                       /* frees pixel data only */
void bank_clear(Bank *b);
int  bank_append(Bank *b, const u8 *data, u32 len);   /* 0 = ok, <0 = malformed */
int  bank_add_pat(Bank *b, Pat *p);                    /* takes ownership of p->pix; 0 = ok */
const Pat *bank_rec_pat(const Bank *b, int rec);       /* image of raw record rec (mask -> its image) */
const PalRec *bank_rec_pal(const Bank *b, int rec);

#endif
