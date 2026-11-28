/* pointer.h - the mouse cursor (original: KOSO2/VMUSCOR.ASM MSCSRT / MSCSTP / MSCMOV, 32x32 sprite MUSCURSOLE_1..4).
 * One module for both targets. The pointer position comes from plat_mouse() (SDL: the mouse; PSP: the analog stick, integrated in
 * platform_psp.c). The sprite is not left in the screen: it is put on the screen right before every present and the area under it is
 * put back right after (pointer_pre_present / pointer_post_present, called by each backend's present()), so no drawing code of the
 * game ever sees it. Windows turn it on while they wait for a choice (pointer_show(1) = MSCSRT, 0 = MSCSTP). */
#ifndef PM2_POINTER_H
#define PM2_POINTER_H

void pointer_show(int on);          /* MSCSRT (1) / MSCSTP (0) */
int  pointer_visible(void);
void pointer_poll(void);            /* called by plat_frame(): reads plat_mouse(), marks the screen dirty when the sprite moved */
int  pointer_moved(int *x, int *y); /* 1 if the pointer moved since the last call (a window's own latch); x, y = hot spot, 640x400 */
void pointer_pos(int *x, int *y);
void pointer_set(int x, int y);     /* a pad / key selection moved: the one cursor jumps onto the item (no hover is reported) */
void pointer_pre_present(void);
void pointer_post_present(void);

/* hit test helper: 1 if the hot spot is inside the pixel rectangle x, y, w, h */
int  pointer_in(int x, int y, int w, int h);

#endif
