/* txfeed.c - text feed timer. See txfeed.h. Sources: KOSO4/TALKER.ASM, KOSO4/WIDTEXT.ASM, KOSO/BBCTOOL3.ASM, KOSO2/VPCTIMER.ASM.
 *
 * Original behaviour kept:
 *  - FLAG_TIMER1 and WAIT_TIMER1 are global (not part of the per window handle), both 0 at start-up.
 *  - WID_TEXT_PAC(0) clears both; any other value sets the flag and stores the word as the wait.
 *  - CHARPUT waits only while the flag is on, the window type is not 4 and the demo flag TALKDEMO is not 55.
 *    A wait of 0 sets no timer. A Japanese punctuation mark (flag_kutohten, set by TK2WDCHR only) waits 4 times longer.
 *  - CHR_SHOW_CNT counts bytes shown (TK1CHR +1, TK2WDCHR +2); TKTSTL and TKTCLR set it to 0.
 *  - WID_TEXT_TIMER (DOS PM2.EXE 12aea, not the PC-98 source): AX = CHR_SHOW_CNT * 3, at least 180; then waits that many ticks.
 * Not ported: TALKDEMO (demo mode 55, nothing in the scripts sets it that this port has seen).
 */
#include "txfeed.h"

static int g_flag;      /* FLAG_TIMER1 */
static int g_wait;      /* WAIT_TIMER1, a 16 bit word */
static int g_count;     /* CHR_SHOW_CNT, a 16 bit word */

void txfeed_pac(int timer)
{
    timer &= 0xFFFF;
    g_flag = timer != 0;
    g_wait = timer;
}

int txfeed_on(void)    { return g_flag; }
int txfeed_timer(void) { return g_wait; }

int txfeed_char_ticks(int win_type, int kutohten)
{
    int t;
    if (!g_flag || win_type == 4) return 0;
    t = g_wait;
    if (t != 0 && kutohten) t = (t << 2) & 0xFFFF;     /* SHL AX,1 twice */
    return t;
}

void txfeed_count_reset(void) { g_count = 0; }
void txfeed_count_add(int n)  { g_count = (g_count + n) & 0xFFFF; }
int  txfeed_count(void)       { return g_count; }

int txfeed_reading_ticks(void)
{
    /* DOS PM2.EXE WID_TEXT_TIMER (12aea): count * 3, at least 180 ticks. The PC-98 source (count, plus 60 below 60) is not the English build. */
    int c = (g_count * 3) & 0xFFFF;
    if (c < 180) c = 180;
    return c;
}
