/* pmd.h - P.M.D. (KAJA) music player: .M sequencer plus a small OPL-style FM synth, output through sceAudio.
 *
 * Reads P<n>.M (n = 1..31) from MP.LBX and B<n>.M (jingles, PLAY 1001..1007) from MB.LBX through fs_read.
 * The sequencer follows the command set of PMDL.COM ("P.M.D. for IBMPC/OPL 4.5e"); the tones are the OPL
 * patches stored inside each .M file, so the timbres are the Sound Blaster ones. Details at the top of pmd.c.
 */
#ifndef PM2_PMD_H
#define PM2_PMD_H
#include "common.h"

void pmd_init(void);          /* starts the audio thread; safe to call once */
void pmd_shutdown(void);
void pmd_play(int n);         /* PLAY(n): 1..31 song, 1001..1007 jingle; no-op if that track is already playing */
void pmd_stop(void);          /* MUSIC(1) */
void pmd_fade(void);          /* MUSIC(2): fade out, then stop */
int  pmd_playing(void);       /* a track is sounding (a fade still counts) */
int  pmd_enabled(void);       /* the audio thread is running */

#endif
