/* pmd.h - P.M.D. (KAJA) music player: .M sequencer plus a small OPL-style FM synth.
 * The synth is platform independent; the platform layer owns the audio device and calls pmd_mix().
 *
 * Reads P<n>.M (n = 1..31) from MP.LBX and B<n>.M (jingles, PLAY 1001..1007) from MB.LBX through fs_read.
 * The sequencer follows the command set of PMDL.COM ("P.M.D. for IBMPC/OPL 4.5e"); the tones are the OPL
 * patches stored inside each .M file, so the timbres are the Sound Blaster ones. Details at the top of pmd.c.
 */
#ifndef PM2_PMD_H
#define PM2_PMD_H
#include "common.h"

#define PMD_RATE  44100          /* output: 16-bit stereo, interleaved */
#define PMD_BLOCK 1024           /* frames per audio block the platform asks for */

void pmd_init(void);          /* opens the audio output (plat_audio_open); safe to call once */
void pmd_mix(s16 *out, int frames);   /* audio thread / callback: fill frames of stereo samples */
void pmd_shutdown(void);
void pmd_play(int n);         /* PLAY(n): 1..31 song, 1001..1007 jingle; no-op if that track is already playing */
void pmd_stop(void);          /* MUSIC(1) */
void pmd_fade(void);          /* MUSIC(2): fade out, then stop */
void pmd_effect(int n);       /* MUSIC(6,n): sound effect n of PM2EFC.EFC, mixed over the song */
void pmd_effect_external(int on);   /* SAS backend: effects are mixed by the caller through pmd_effect_add() */
int  pmd_effect_busy(void);         /* an effect is sounding or queued (external mode) */
void pmd_effect_add(s16 *io, int frames);  /* add the effect part to a stereo s16 buffer at PMD_RATE */
int  pmd_playing(void);       /* a track is sounding (a fade still counts) */
int  pmd_enabled(void);       /* the audio thread is running */

#endif
