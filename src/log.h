/* log.h - line-by-line text log (open/append/close per line, so nothing is lost if the program dies). Written to
 * pm2_log.txt (relative path, current directory). Can be switched off in Settings (settings.h, log=off). */
#ifndef PM2_LOG_H
#define PM2_LOG_H

void log_init(void);
void plog(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
void log_stage(const char *name);      /* what the main thread is doing; the watchdog thread reports it */
void log_set_enabled(int on);          /* Settings: logging on/off at run time (also starts/stops the perf lines) */
void log_flush(void);                  /* write buffered lines out now (PSP buffers; no-op elsewhere) */
int  log_enabled(void);      /* what the main thread is doing; the watchdog thread reports it */

#endif
