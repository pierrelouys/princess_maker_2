/* buildinfo.c - see buildinfo.h. This file is rebuilt on every build (psp/Makefile: FORCE rule; CMake: pm2_buildinfo target
 * writes buildinfo_gen.h each time), so the stamp is the time of the build, not of the last change to a source. */
#include "buildinfo.h"

#if !defined(PM2_BUILD_STAMP) && defined(PM2_BUILD_HEADER)
#include "buildinfo_gen.h"
#endif
#ifndef PM2_BUILD_STAMP
#define PM2_BUILD_STAMP __DATE__ " " __TIME__ " (compiler clock, zone unknown)"
#endif

const char *pm2_build_stamp(void) { return PM2_BUILD_STAMP; }
