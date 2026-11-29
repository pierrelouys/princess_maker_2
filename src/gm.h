/* gm.h - the General MIDI music backend (the .MMD songs, mmd.h), one implementation per target.
 *
 * The .MMD sequences (mmd.h) are played by a high priority thread: once per grain it advances the sequence, lets
 * sceSasCore mix one grain and hands the result to sceAudio. Every voice runs on SAS: ADPCM (VAG) waveforms from the
 * PM2GM.PHD / PM2GM.PBD bank (tools/sf2_to_phd.py), SAS pitch, SAS ADSR envelope (curves, rates and sustain level) and
 * SAS per-voice volume. The master fade is the volume given to the audio output.
 * Implemented by psp/src/sas.c on the PSP (the sceSasCore hardware synthesizer, which only the PSP has) and by src/gm.c everywhere else
 * (a software synthesizer; the platform's audio callback calls gm_mix() while gm_enabled(), see platform_sdl.c). Both read the PM2GM.PHD / PM2GM.PBD bank and are driven by mmd.c.
 */
#ifndef PM2_GM_H
#define PM2_GM_H
#include "common.h"

int  gm_available(void);       /* this target has a General MIDI backend */
int  gm_open(void);            /* load the bank, start the synth; 0 = running */
void gm_close(void);
int  gm_enabled(void);         /* the backend is running */
void gm_play(int n);           /* PLAY(n): 1..31 song, 1001..1007 jingle */
void gm_stop(void);
void gm_fade(void);
int  gm_playing(void);
void gm_mix(s16 *out, int frames);   /* software backend only: stereo s16 at 44100 Hz for the audio callback */

#endif
