/* vvram.h - virtual VRAM (PIC 8..13): rect moves, draw-target switch, OVLAP dissolve.
 * From KOSO4/PICTUER.ASM PICTUR_08N..13N and KOSO2/OVLAP.ASM. Owner: Mr Gray. Written, not compiled. */
#ifndef PM2_VVRAM_H
#define PM2_VVRAM_H
#include "common.h"
void vvram_pic(int fn);   /* fn 8..13; args in R_BX..R_BP like the other PIC functions */
#endif
