/* sasb.h - General MIDI music through the PSP's sceSasCore (software audio synthesizer).
 *
 * The .MMD sequences (mmd.h) are played by a thread that feeds a 32 voice sceSasCore mixer and hands its output to
 * sceAudio. The instrument bank is generated at start-up (no sample files): looping single-cycle PCM waves per GM
 * instrument family with an ADSR each, and one-shot PCM drums for channel 10.
 * Only the PSP build has it; elsewhere sasb_available() is 0 and the rest do nothing.
 */
#ifndef PM2_SASB_H
#define PM2_SASB_H
#include "common.h"

int  sasb_available(void);      /* this build can use sceSasCore */
int  sasb_open(void);           /* start the SAS thread; 0 = running */
void sasb_close(void);
int  sasb_enabled(void);        /* the SAS thread is running */
void sasb_play(int n);          /* PLAY(n): 1..31 song, 1001..1007 jingle */
void sasb_stop(void);
void sasb_fade(void);
int  sasb_playing(void);

#endif
