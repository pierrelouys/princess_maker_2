/* music.h - the music front door. The scripts' PLAY / MUSIC calls land here and go to the audio option the player
 * picked under Settings on the title menu:
 *   MUSIC_FM   P.M.D. FM music (.M files, pmd.c), the built-in synth; every target.
 *   MUSIC_SAS  General MIDI (.MMD files, mmd.c) through the PSP's sceSasCore (sasb.c); PSP only.
 * The choice is kept in PM2PORT.CFG next to the EBOOT / PRX / exe (settings.h).
 */
#ifndef PM2_MUSIC_H
#define PM2_MUSIC_H
#include "common.h"

enum { MUSIC_FM = 0, MUSIC_SAS = 1 };

void music_init(void);                  /* reads the setting, starts the chosen backend */
void music_shutdown(void);
int  music_sas_available(void);         /* the SAS option is offered (PSP builds) */
int  music_mode(void);
int  music_set_mode(int mode);          /* switches backend, restarts the current track; returns the mode in effect */
void music_play(int n);                 /* PLAY(n) */
void music_stop(void);                  /* MUSIC(1) */
void music_fade(void);                  /* MUSIC(2) */
void music_effect(int n);               /* MUSIC(6,n): sound effect (FM backend only; the GM backend has none yet) */
int  music_enabled(void);               /* a backend is running (MUSIC(8) only waits when it is) */

#endif
