/* log.h - line-by-line text log written straight to the memory stick (open/append/close per line,
 * so nothing is lost if the program dies). Written to <EBOOT folder>/pm2_log.txt and ms0:/pm2_log.txt. */
#ifndef PM2_LOG_H
#define PM2_LOG_H

void log_init(void);
void plog(const char *fmt, ...) __attribute__((format(printf, 1, 2)));
void log_stage(const char *name);      /* what the main thread is doing; the watchdog thread reports it */

#endif
