/* mmd.h - KAJA "MMD" MIDI sequence player (the General Midi set: G1..G31.MMD in MG.LBX, B1G..B7G.MMD in MB.LBX).
 *
 * Platform independent: it only turns the .MMD data into MIDI-style calls (note on/off, program, controller,
 * pitch bend). The sound comes from whatever implements MmdOut; on the PSP that is the sceSasCore backend (sasb.c).
 * The format was read out of MMD.COM ("mmd player ver.2.0"), details at the top of mmd.c.
 */
#ifndef PM2_MMD_H
#define PM2_MMD_H
#include "common.h"

#define MMD_PARTS 18
#define MMD_RATE  44100

typedef struct {
    void (*note_on)(int ch, int note, int vel);
    void (*note_off)(int ch, int note);
    void (*program)(int ch, int prog);
    void (*control)(int ch, int cc, int val);
    void (*bend)(int ch, int val);          /* 0..16383, 8192 = centre */
} MmdOut;

typedef struct {
    const u8 *p, *end;
    int ch, transpose, wait, active;
    u8  f[4];                               /* running fields: note-or-command, length, gate, velocity/arg */
    int sp;
    const u8 *lpos[12];
    u8  lf[12][4];
    u8  lcnt[12];
    int slot_note[16];                      /* sounding notes, -1 = free */
    int slot_timer[16];                     /* ticks until the note is released */
} MmdPart;

typedef struct {
    const u8 *data;                         /* not owned */
    u32 size;
    int bpm, rel;                           /* tempo in beats per minute, relative tempo (64 = 1.0) */
    float acc;                              /* output frames collected towards the next tick */
    int nparts;
    MmdPart part[MMD_PARTS];
} Mmd;

int  mmd_load(Mmd *m, const u8 *data, u32 size);     /* 0 = ok; data must outlive m */
void mmd_run(Mmd *m, int frames, const MmdOut *out); /* advance by frames of output at MMD_RATE */
void mmd_silence(Mmd *m, const MmdOut *out);         /* release every sounding note, stop all parts */
int  mmd_active(const Mmd *m);                       /* a part is still running or a note is still held */

#endif
