/* common.h - shared types and limits for the PM2 native PSP port. */
#ifndef PM2_COMMON_H
#define PM2_COMMON_H

/* PSP-only code is behind #ifdef PSP (the PSP Makefile also defines it). */
#if defined(__PSP__) && !defined(PSP)
#define PSP 1
#endif

#include <stdint.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef uint8_t  u8;
typedef uint16_t u16;
typedef int16_t  s16;
typedef int32_t  s32;
typedef uint32_t u32;
#ifndef PSP
typedef uint64_t u64;               /* the PSP SDK's psptypes.h already has u64 */
#endif

#define GFX_W 640
#define GFX_H 400

/* Variable memory: one flat array of 16-bit words, like the original DATA segment.
 * Words 0..7 are the call registers AX BX CX DX SI DI BP ES. */
#define VAR_WORDS      8192
#define BUILTIN_MAX    5632
#define USER_WORDS     2048

/* Application directory (set by main) and original-asset directory below it. */
#define DATA_DIR "data/"

#endif
