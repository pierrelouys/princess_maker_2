/* loadscr.h - the start-up "reading data" window of the original: a small framed box in the middle of a black
 * screen, listing the member names as the libraries are read, twelve to a page in three columns.
 *
 * It stays up (held) until the game script first draws something: GRPCLS leaves it alone while held, and the
 * first EFC, PTX, PTMF, PTPLT or PIC drawing call, a text window or the final message takes it away
 * (loadscr_release). That covers the picture loads at the top of PARAINIT, which used to run on a black screen
 * with the title music already playing.
 */
#ifndef PM2_LOADSCR_H
#define PM2_LOADSCR_H

void loadscr_begin(void);               /* needs the font; does nothing without it */
void loadscr_name(const char *name);    /* next name in the grid */
int  loadscr_held(void);                /* window is on screen */
void loadscr_release(void);             /* black screen, default palette; no-op if not held */

#endif
