/* settings.h - user settings kept in a plain text file, PM2PORT.CFG, at a RELATIVE path: the folder of the
 * EBOOT / PRX / exe (the current directory, host0:/ under PSPLINK). One "key=value" per line:
 *   audio=fm | sas     music backend (music.c)
 *   log=on | off       pm2_log.txt and the perf lines (log.h, perf.h)
 *   units=metric | imperial   body measures: cm and kg (default), or feet / inches and pounds as in the DOS build
 */
#ifndef PM2_SETTINGS_H
#define PM2_SETTINGS_H
#include "common.h"

typedef struct {
    int audio;      /* MUSIC_FM = 0, MUSIC_SAS = 1 (music.h) */
    int log;        /* 1 = logging on */
    int imperial;   /* 1 = imperial units (inches, pounds) */
} Settings;

extern Settings g_set;

void settings_load(void);       /* defaults first, then the file if there is one; call before log_init */
void settings_save(void);       /* writes the whole file */

#endif
