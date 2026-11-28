/* sas.h - General MIDI music on the PSP's sceSasCore (the software audio synthesizer on the Media Engine).
 *
 * The .MMD sequences (mmd.h) are played by a high priority thread: once per grain it advances the sequence, lets
 * sceSasCore mix one grain and hands the result to sceAudio. Every voice runs on SAS: ADPCM (VAG) waveforms from the
 * PM2GM.PHD / PM2GM.PBD bank (tools/sf2_to_phd.py), SAS pitch, SAS ADSR envelope (curves, rates and sustain level) and
 * SAS per-voice volume. The master fade is the volume given to the audio output.
 * Only the PSP build has it; elsewhere sas_available() is 0 and the rest do nothing.
 */
#ifndef PM2_SAS_H
#define PM2_SAS_H
#include "common.h"

int  sas_available(void);       /* this build can use sceSasCore */
int  sas_open(void);            /* load the bank, start SAS and its thread; 0 = running */
void sas_close(void);
int  sas_enabled(void);         /* the SAS thread is running */
void sas_play(int n);           /* PLAY(n): 1..31 song, 1001..1007 jingle */
void sas_stop(void);
void sas_fade(void);
int  sas_playing(void);

#endif
