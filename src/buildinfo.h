/* buildinfo.h - when this binary was built. The stamp is UTC and says so, so logs from different machines compare. */
#ifndef PM2_BUILDINFO_H
#define PM2_BUILDINFO_H

const char *pm2_build_stamp(void);      /* "2026-11-28 00:05:12 UTC" (from the build system; else compiler date, zone unknown) */

#endif
