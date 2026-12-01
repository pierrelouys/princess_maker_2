/* settings.h - user settings kept in a plain text file, PM2PORT.CFG, at a RELATIVE path: the folder of the
 * EBOOT / PRX / exe (the current directory, host0:/ under PSPLINK). One "key=value" per line:
 *   audio=fm | sas     music backend (music.c)
 *   log=on | off       pm2_log.txt and the perf lines (log.h, perf.h)
 *   units=metric | imperial   body measures: cm and kg (default), or feet / inches and pounds as in the DOS build
 *   filter=nearest | linear | box | blend | catmull   filtering of the final scale to the screen. SDL: nearest (integer scale, the
 *                     default) or linear (smooth, any scale); box, blend and catmull count as linear there. PSP: all five
 *                     (default linear): box = 2 x 2 average, blend = sharp + box, catmull = Catmull-Rom low-pass (gfx_ge.c)
 *   bank=timgm | merlin   General MIDI sound bank (gm.c, psp/src/sas.c): PM2GM.* or PM2GM2.* in the game folder
 *   mopi=0 | 1        (hidden, never written unless present) developer entries "Mad Eddy's" / "Beta Shop" in the town list (KAIMONO; the DOS PM2.CNF key MOPI)
 *   soften=0..100     PSP, filter=blend: weight of the box layer (default 35)
 * *scroll=instant | smooth   (default smooth) a full dialogue window: the one line jump of the DOS build (default) or an animated move; a press of
 *                     CIRCLE / CROSS / click during the move ends it and counts as the press of the next @P pause
 */
#ifndef PM2_SETTINGS_H
#define PM2_SETTINGS_H
#include "common.h"

typedef struct {
    int audio;      /* MUSIC_FM = 0, MUSIC_GM = 1 (music.h) */
    int log;        /* 1 = logging on */
    int imperial;   /* 1 = imperial units (inches, pounds) */
    int filter;     /* FLT_* : 0 nearest, 1 bilinear, 2 box, 3 blend, 4 Catmull-Rom (SDL: 0 or 1) */
    int soften;     /* 0..100, filter blend */
    int scroll;     /* 0 = instant (DOS), 1 = smooth: a full text window moves up one line step by step */
    int mopi;       /* 1 = developer entries in the town list (IDBG[5], the MOPI key of PM2.CNF in the DOS build) */
    int bank;       /* General MIDI sound bank: 0 = PM2GM.PHD / .PBD (TimGM6mb), 1 = PM2GM2.PHD / .PBD (Merlin Gold, on trial) */
} Settings;

enum { FLT_NEAREST, FLT_LINEAR, FLT_BOX, FLT_BLEND, FLT_CATMULL, FLT_COUNT };

extern Settings g_set;

void settings_load(void);       /* defaults first, then the file if there is one; call before log_init */
void settings_save(void);       /* writes the whole file */

#endif
