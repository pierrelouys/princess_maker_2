/* music.h - the music front door. The scripts' PLAY / MUSIC calls land here and go to the audio option the player
 * picked under Settings on the title menu:
 *   MUSIC_FM   P.M.D. FM music (.M files, pmd.c), the built-in synth; every target.
 *   MUSIC_GM  General MIDI (.MMD files, mmd.c) through gm.h (sceSasCore on the PSP, a software synth on SDL).
 * The choice is kept in PM2PORT.CFG next to the EBOOT / PRX / exe (settings.h).
 */
#ifndef PM2_MUSIC_H
#define PM2_MUSIC_H
#include "common.h"

enum { MUSIC_FM = 0, MUSIC_GM = 1 };
#ifdef PSP                                   /* what the General MIDI backend is called in logs and the Settings window */
#define MUSIC_GM_NAME "SAS (General MIDI)"
#define MUSIC_GM_TAG  "SAS"
#else
#define MUSIC_GM_NAME "General MIDI"
#define MUSIC_GM_TAG  "GM"
#endif

void music_init(void);                  /* reads the setting, starts the chosen backend */
void music_shutdown(void);
int  music_gm_available(void);         /* the General MIDI option is offered */
int  music_mode(void);
int  music_reload_bank(void);           /* General MIDI only: reopen the backend with g_set.bank (no FM detour); the track is carried over; 0 = ok */
int  music_set_mode(int mode);          /* switches backend, restarts the current track; returns the mode in effect */
void music_play(int n);                 /* PLAY(n) */
void music_stop(void);                  /* MUSIC(1) */
void music_fade(void);                  /* MUSIC(2) */
void music_effect(int n);               /* MUSIC(6,n): sound effect (FM: pmd_mix; SAS: sas.c adds the same synth output) */
int  music_enabled(void);               /* a backend is running (MUSIC(8) only waits when it is) */

#endif
