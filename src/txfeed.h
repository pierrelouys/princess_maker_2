/* txfeed.h - text feed timer: how long the text windows wait after each character (owned by Mr Pink).
 *
 * Follows KOSO4/TALKER.ASM (CHARPUT, TKTWAIT, TKTWTIME, TKTCOUNT), KOSO4/WIDTEXT.ASM (WID_TEXT_PAC, WID_TEXT_TIMER) and the
 * TXF wrappers of KOSO/BBCTOOL3.ASM. Ticks are 1/60 s: the English build is DOS/V and KOSO2/VPCTIMER.ASM runs its V-SYNC
 * timer at 60 ticks per second (the PC-98 one is 56.4).
 *
 * This module only decides the number of ticks. The waiting itself is done by the text printer in prims.c, which keeps the
 * screen and the pad polled.
 */
#ifndef PM2_TXFEED_H
#define PM2_TXFEED_H
#include "common.h"

/* WID_TEXT_PAC(timer): 0 = feed off, otherwise feed on with `timer` ticks per character.
 * TXF(7, n) = txfeed_pac(n), TXF(10) = txfeed_pac(2), TXF(11) = TXF(12) = txfeed_pac(0). Off at start-up, as in TALKER.ASM. */
void txfeed_pac(int timer);
int  txfeed_on(void);                       /* FLAG_TIMER1 */
int  txfeed_timer(void);                    /* WAIT_TIMER1 */

/* CHARPUT: ticks to wait for one character in a window of this text type (0 = no wait). `kutohten` is a Japanese
 * punctuation mark (waits 4 times as long); English text never sets it. Window type 4 never waits. */
int  txfeed_char_ticks(int win_type, int kutohten);

/* CHR_SHOW_CNT: characters shown since the window was opened, cleared or restyled (a 1 byte character counts 1, a 2 byte one 2). */
void txfeed_count_reset(void);              /* TKTSTL (window open, @1..@9) and TKTCLR (window open, clear) */
void txfeed_count_add(int n);
int  txfeed_count(void);

/* WID_TEXT_TIMER (the @T escape): ticks to wait = characters shown, or that plus 60 when it is under 60. */
int  txfeed_reading_ticks(void);

#endif
