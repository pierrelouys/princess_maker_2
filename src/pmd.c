/* pmd.c - P.M.D. .M sequencer and a small OPL-style (2-operator) FM synth.
 *
 * Everything here follows PMDL.COM ("P.M.D. for IBMPC/OPL 4.5e", the Sound Blaster driver); the addresses
 * in the comments are its load addresses (disassembly offsets, COM origin 0x100).
 *
 * File layout (checked on all 38 files): byte 0 is the driver mode, always 2 here (PMDL stores it at 0x14C4;
 * mode 2 means "tones come from the song", and it switches off the PC-98 style scaling of detune, LFO step and
 * part volume that applies to parts G..I in mode 0). From byte 1 there are 16-bit offsets counted from byte 1:
 * parts A..F, G..I, J (ADPCM), K (rhythm), the rhythm table and the tone area. PMDL plays the nine melodic
 * parts A..I on the nine OPL channels, so every part here is one voice.
 *
 * Tone area (verified: the ids cover every tone number the songs select, in all 38 files): records of 10 bytes,
 * [id][20m][20c][40m][40c][60m][60c][80m][80c][C0], i.e. the OPL registers of operator 1 (modulator) and
 * operator 2 (carrier) in the order PMDL writes them (0xA89), ended by 00 FF. Wave select is never written, so
 * every operator is a sine. Carrier total level is raised by (63 - part volume) (0x9E2); for additive tones
 * (C0 bit 0) both operators are carriers.
 *
 * Pitch (0x908, 0x934, 0x97D): note byte = [octave<<4 | key], key 0..11, 0xF = rest. The OPL block is the octave
 * after transposition and the F-number comes from a 12-entry table (C = 0x159). Detune, LFO value and portamento
 * are added to the F-number itself; the sum is brought back into 0x159..0x2B1 by moving the block, with
 * +-0x159 per step (the driver's own approximation).
 *
 * Timing: one music tick per timer IRQ, the IRQ rate being 1193182 / (344 * (256 - timerB)) (FC sets timerB,
 * default 200). Checked against the scripts: SSRUNS plays jingle B7 and holds its title card for MUSIC(8,450) =
 * 7.5 s, and B7's last note ends 6.5 s in at this rate (13 s at half the rate). PMDL's INT 8 handler (0x121C)
 * does count IRQs in a word at 0x184 up to 2 before calling the tick, which would halve the rate; that reading
 * made every jingle run twice as long as the game's own waits, so it is not used. TICK_DIV below is the switch.
 *
 * Commands (bytes after the command byte) come from the jump table of PMDL.COM at 0x520, indexed by 0xFF - cmd:
 *   FF tone  FE q  C4 qr  FD vol  FC tempo  FB tie  FA detune  D5 detune+  F5 transpose  E7 transpose+
 *   F4/F3 volume +-4  E3/E2 volume +-n  DD next-note volume -n  F2 LFO set  F1 LFO on/off  D6 LFO step ramp
 *   DA portamento note  F9/F8/F7 counted loop  F6 part loop point.  Everything else is skipped by length.
 * Not done: sound effects (MUSIC(6,n) / PM2EFC.EFC), rhythm and ADPCM parts (empty in P1.M), the register poke
 * commands (EF, E0), volume LFO, LFO types other than the triangle (none of the 38 files uses them), pan.
 */
#include <math.h>
#include "pmd.h"
#include "perf.h"
#include "fs.h"
#include "platform.h"

#define SR       PMD_RATE
#define BLOCK    PMD_BLOCK          /* frames per audio block */
#define SUB      8                  /* envelope / tick granularity in samples; divides BLOCK */
#define NPARTS   9
#define MAXTONE  48
#define ATT_MAX  511                /* envelope attenuation units of 0.1875 dB, like the OPL */
#define TICK_DIV 1                  /* timer IRQs per music tick; see the header comment */
#define MOD_CYCLES 4.0f             /* phase swing of operator 2 at full modulator output, in cycles (see voice_block) */

/* ------------------------------------------------------------------ command lengths */

static const signed char CMDLEN[256] = {
    /* 0x00..0xC2 unused */
    [0xC3]=2,[0xC4]=1,[0xC5]=1,[0xC6]=6,[0xC7]=3,[0xC8]=3,[0xC9]=1,[0xCA]=1,[0xCB]=1,[0xCC]=1,[0xCD]=5,[0xCE]=6,
    [0xCF]=1,[0xD0]=1,[0xD1]=1,[0xD2]=1,[0xD3]=1,[0xD4]=1,[0xD5]=2,[0xD6]=2,[0xD7]=1,[0xD8]=1,[0xD9]=1,
    [0xDA]=3,[0xDB]=1,[0xDC]=1,[0xDD]=1,[0xDE]=1,[0xDF]=1,[0xE0]=1,[0xE1]=1,[0xE2]=1,[0xE3]=1,[0xE4]=1,
    [0xE5]=2,[0xE6]=1,[0xE7]=1,[0xE8]=1,[0xE9]=1,[0xEA]=1,[0xEB]=1,[0xEC]=1,[0xED]=1,[0xEE]=1,[0xEF]=2,
    [0xF0]=4,[0xF1]=1,[0xF2]=4,[0xF3]=0,[0xF4]=0,[0xF5]=1,[0xF6]=0,[0xF7]=2,[0xF8]=4,[0xF9]=2,[0xFA]=2,
    [0xFB]=0,[0xFC]=1,[0xFD]=1,[0xFE]=1,[0xFF]=1
};

/* ------------------------------------------------------------------ OPL tables */

static const u16 FNUM[12] = { 0x159, 0x16D, 0x183, 0x19A, 0x1B2, 0x1CC, 0x1E8, 0x205, 0x223, 0x244, 0x267, 0x28B };

static const float MULT[16] = { 0.5f, 1.0f, 2.0f, 3.0f, 4.0f, 5.0f, 6.0f, 7.0f, 8.0f, 9.0f, 10.0f, 10.0f, 12.0f, 12.0f, 15.0f, 15.0f };

/* key scale level at block 7 per top four F-number bits, dB at the 6 dB/octave setting */
static const float KSLDB[16] = { 0.0f, 9.0f, 12.0f, 13.875f, 15.0f, 16.125f, 16.875f, 17.625f,
                                 18.0f, 18.75f, 19.125f, 19.5f, 19.875f, 20.25f, 20.625f, 21.0f };

/* feedback depth in cycles per unit of (y1 + y2); FB 7 is about 4 pi peak */
static const float FBS[8] = { 0.0f, 1.0f / 64.0f, 1.0f / 32.0f, 1.0f / 16.0f, 1.0f / 8.0f, 0.25f, 0.5f, 1.0f };

static float g_sin[1024];
static float g_amp[ATT_MAX + 1];    /* attenuation units -> linear amplitude */

static float g_am;                  /* tremolo (1 dB depth) in attenuation units, updated per SUB block */
static float g_vibf;                /* vibrato factor on the operator frequency (7 cent depth) */
static float g_amph, g_vibph;

/* ------------------------------------------------------------------ patch */

typedef struct {
    u8 am[2], vib[2], egt[2], ksr[2], mult[2], ksl[2], tl[2], ar[2], dr[2], sl[2], rr[2];
    u8 fb, cnt;
} Patch;

/* t = the nine data bytes of a tone record */
static void patch_parse(Patch *p, const u8 *t)
{
    int o;
    for (o = 0; o < 2; o++) {
        p->am[o]   = (u8)((t[o] >> 7) & 1);
        p->vib[o]  = (u8)((t[o] >> 6) & 1);
        p->egt[o]  = (u8)((t[o] >> 5) & 1);
        p->ksr[o]  = (u8)((t[o] >> 4) & 1);
        p->mult[o] = (u8)(t[o] & 15);
        p->ksl[o]  = (u8)(t[2 + o] >> 6);
        p->tl[o]   = (u8)(t[2 + o] & 63);
        p->ar[o]   = (u8)(t[4 + o] >> 4);
        p->dr[o]   = (u8)(t[4 + o] & 15);
        p->sl[o]   = (u8)(t[6 + o] >> 4);
        p->rr[o]   = (u8)(t[6 + o] & 15);
    }
    p->fb  = (u8)((t[8] >> 1) & 7);
    p->cnt = (u8)(t[8] & 1);
}

/* PMDL's built-in tone (0x1496), used here only if a song selects a tone it does not carry */
static const u8 DEFTONE[9] = { 0x22, 0x21, 0x1B, 0x00, 0xF0, 0xF0, 0x0F, 0x0F, 0x0E };

/* ------------------------------------------------------------------ FM voice */

enum { E_OFF = 0, E_ATT, E_DEC, E_SUS, E_REL };

typedef struct {
    int   on;                   /* a carrier is still sounding */
    Patch pt;
    int   blk, fnum;
    float ph[2];                /* operator phase, cycles */
    float att[2];               /* envelope attenuation, 0 = full level */
    float base[2];              /* total level + key scale, attenuation units */
    int   st[2];
    float afac[2];              /* attack: att *= afac per SUB block (0 = instant) */
    float dinc[2], rinc[2];     /* decay / release: att += inc per SUB block */
    float slv[2];               /* sustain level, attenuation units */
    float amp1[2];              /* amplitude at the end of the previous block */
    float incb[2];              /* cycles per sample */
    float y1, y2;               /* operator 1 feedback history */
} Voice;

static int ks_of(const Voice *v, int o)
{
    int kc = (v->blk << 1) | ((v->fnum >> 9) & 1);
    return v->pt.ksr[o] ? kc : (kc >> 2);
}

static float dec_rate(int r, int ks)        /* decay and release: attenuation units per SUB block */
{
    int e;
    float ms;
    if (r <= 0) return 0.0f;
    e = r * 4 + ks;
    if (e > 63) e = 63;
    ms = 39280.0f / powf(2.0f, (float)(e - 4) * 0.25f);     /* time for 96 dB */
    return 512.0f * (float)SUB * 1000.0f / (ms * (float)SR);
}

static float att_factor(int r, int ks)      /* attack: multiplier per SUB block; 0 = instant, 1 = never */
{
    int e;
    float ms, tau;
    if (r <= 0) return 1.0f;
    e = r * 4 + ks;
    if (e >= 60) return 0.0f;
    ms = 2826.24f / powf(2.0f, (float)(e - 4) * 0.25f);     /* time for the full rise */
    tau = ms * 0.001f / 6.24f;
    return expf(-(float)SUB / (tau * (float)SR));
}

static float ksl_units(const Voice *v, int o)
{
    float db;
    int k = v->pt.ksl[o];
    if (k == 0) return 0.0f;
    db = KSLDB[(v->fnum >> 6) & 15] - 6.0f * (float)(7 - v->blk);
    if (db < 0.0f) db = 0.0f;
    if (k == 1) db *= 0.5f;             /* 3 dB/oct */
    else if (k == 2) db *= 0.25f;       /* 1.5 dB/oct */
    return db / 0.1875f;
}

/* total level of both operators; carriers follow the part volume (0x9E2) */
static void voice_levels(Voice *v, int vol)
{
    int o;
    for (o = 0; o < 2; o++) {
        int tl = v->pt.tl[o];
        int car = v->pt.cnt ? 1 : (o == 1);
        if (car) {
            tl += 63 - vol;
            if (tl > 63) tl = 63;
        }
        v->base[o] = (float)tl * 4.0f + ksl_units(v, o);    /* 0.75 dB = 4 units */
    }
}

static void voice_pitch(Voice *v, int blk, int fnum)
{
    float f;
    v->blk = blk;
    v->fnum = fnum;
    f = (float)fnum * 49716.0f / (float)(1 << (20 - blk));
    v->incb[0] = f * MULT[v->pt.mult[0] & 15] / (float)SR;
    v->incb[1] = f * MULT[v->pt.mult[1] & 15] / (float)SR;
}

static float voice_amp(const Voice *v, int o)
{
    float a = v->att[o] + v->base[o];
    if (v->pt.am[o]) a += g_am;
    if (a >= (float)ATT_MAX) return 0.0f;
    return g_amp[(int)a];
}

static void voice_on(Voice *v, const Patch *pt, int blk, int fnum, int vol)
{
    int o, was = v->on;
    v->pt = *pt;
    voice_pitch(v, blk, fnum);
    voice_levels(v, vol);
    for (o = 0; o < 2; o++) {
        int ks = ks_of(v, o);
        v->ph[o] = 0.0f;
        if (!was) v->att[o] = (float)ATT_MAX;       /* a retrigger continues from the current level */
        v->afac[o] = att_factor(pt->ar[o], ks);
        v->dinc[o] = dec_rate(pt->dr[o], ks);
        v->rinc[o] = dec_rate(pt->rr[o] ? pt->rr[o] : 1, ks);  /* RR 0 would never end the note */
        v->slv[o]  = (float)(pt->sl[o] == 15 ? 31 : pt->sl[o]) * 16.0f;
        v->st[o]   = E_ATT;
        if (v->afac[o] == 0.0f) { v->att[o] = 0.0f; v->st[o] = E_DEC; }
    }
    v->y1 = v->y2 = 0.0f;
    v->amp1[0] = voice_amp(v, 0);
    v->amp1[1] = voice_amp(v, 1);
    v->on = 1;
}

static void voice_off(Voice *v)
{
    int o;
    if (!v->on) return;
    for (o = 0; o < 2; o++) if (v->st[o] != E_OFF) v->st[o] = E_REL;
}

static void voice_kill(Voice *v)
{
    int o;
    v->on = 0;
    for (o = 0; o < 2; o++) { v->st[o] = E_OFF; v->att[o] = (float)ATT_MAX; }
}

static void voice_env_block(Voice *v)
{
    int o;
    for (o = 0; o < 2; o++) {
        switch (v->st[o]) {
        case E_ATT:
            v->att[o] *= v->afac[o];
            if (v->att[o] < 1.0f) { v->att[o] = 0.0f; v->st[o] = E_DEC; }
            break;
        case E_DEC:
            v->att[o] += v->dinc[o];
            if (v->att[o] >= v->slv[o]) { v->att[o] = v->slv[o]; v->st[o] = E_SUS; }
            break;
        case E_SUS:
            if (!v->pt.egt[o]) {        /* EG type 0: keeps falling at the release rate while the key is down */
                v->att[o] += v->rinc[o];
                if (v->att[o] >= (float)ATT_MAX) { v->att[o] = (float)ATT_MAX; v->st[o] = E_OFF; }
            }
            break;
        case E_REL:
            v->att[o] += v->rinc[o];
            if (v->att[o] >= (float)ATT_MAX) { v->att[o] = (float)ATT_MAX; v->st[o] = E_OFF; }
            break;
        default: break;
        }
    }
    v->on = (v->st[1] != E_OFF) || (v->pt.cnt && v->st[0] != E_OFF);
}

/* adds SUB samples of this voice to out[] */
static void voice_block(Voice *v, float *out)
{
    float t0, t1, a0, a1, d0, d1, fbs, vf0, vf1, inc0, inc1, fbm, o0, o1, y;
    int i, i0, i1;

    if (!v->on) return;
    voice_env_block(v);
    t0 = voice_amp(v, 0);
    t1 = voice_amp(v, 1);
    a0 = v->amp1[0];
    a1 = v->amp1[1];
    d0 = (t0 - a0) * (1.0f / (float)SUB);
    d1 = (t1 - a1) * (1.0f / (float)SUB);
    fbs = FBS[v->pt.fb & 7];
    vf0 = v->pt.vib[0] ? g_vibf : 1.0f;
    vf1 = v->pt.vib[1] ? g_vibf : 1.0f;
    inc0 = v->incb[0] * vf0;
    inc1 = v->incb[1] * vf1;

    for (i = 0; i < SUB; i++) {
        a0 += d0;
        a1 += d1;
        v->ph[0] += inc0;
        v->ph[0] -= (float)(int)v->ph[0];
        v->ph[1] += inc1;
        v->ph[1] -= (float)(int)v->ph[1];

        fbm = (v->y1 + v->y2) * fbs;
        i0 = (int)((v->ph[0] + fbm + 16.0f) * 1024.0f) & 1023;
        o0 = g_sin[i0] * a0;
        v->y2 = v->y1;
        v->y1 = o0;

        if (v->pt.cnt) {                /* additive: both operators are heard */
            i1 = (int)((v->ph[1] + 16.0f) * 1024.0f) & 1023;
            y = (o0 + g_sin[i1] * a1) * 0.7f;
        } else {                        /* operator 1 modulates operator 2; full scale = 4 cycles (MOD_CYCLES) */
            /* The OPL adds the modulator's output (peak 4084, the exp ROM output) straight onto the 10-bit
             * carrier phase (1024 steps per cycle): 4084 / 1024 = 4 cycles. With 2 cycles the upper partials
             * were 4 to 8 dB too weak against a recording of the real game (1.2 to 9.6 kHz, P3.M), and the
             * timbre sounded dull. The feedback table FBS already assumes the same scale (FB 7 = 4 pi). */
            i1 = (int)((v->ph[1] + o0 * MOD_CYCLES + 16.0f) * 1024.0f) & 1023;
            o1 = g_sin[i1] * a1;
            y = o1;
        }
        out[i] += y;
    }
    v->amp1[0] = a0;
    v->amp1[1] = a1;
}

static void lfo_global_step(void)
{
    float tri;
    g_amph += 3.7f * (float)SUB / (float)SR;
    if (g_amph >= 1.0f) g_amph -= 1.0f;
    tri = g_amph < 0.5f ? g_amph * 2.0f : 2.0f - g_amph * 2.0f;
    g_am = 1.0f / 0.1875f * tri;                        /* 1 dB */
    g_vibph += 6.1f * (float)SUB / (float)SR;
    if (g_vibph >= 1.0f) g_vibph -= 1.0f;
    tri = g_vibph < 0.5f ? g_vibph * 4.0f - 1.0f : 3.0f - g_vibph * 4.0f;
    g_vibf = 1.0f + 0.004f * tri;                       /* 7 cent */
}

/* ------------------------------------------------------------------ sequencer */

typedef struct {
    int   active;
    int   pos, loop;            /* file indices; loop 0 = none */
    int   rem, gate;
    int   q, qr;
    int   vol;                  /* 0..63 */
    int   onedn;                /* DD: volume reduction for the next note only */
    int   shift, det;
    int   tone;
    int   tied, off;
    int   blk, fnum;            /* note after transposition: OPL block and F-number */
    int   lfo_flags;            /* F1: bit 0 pitch LFO on */
    int   ldelay, lspeed, lstep0, ltime;        /* F2 values as stored (PMDL 0x18..0x1B) */
    int   ldel, lsc, lstep, ltc, lval;          /* LFO run state (0x14..0x17, 0x0A) */
    int   rn, rn_reload, rinc;                  /* D6: LFO step ramp (0x1F, 0x20, 0x1E) */
    int   glide, port, pq, pr;                  /* DA: portamento offset and its per-tick increment */
    Voice v;
} Part;

typedef struct {
    u8  *data;
    int  size;
    int  id;
    int  tb;                    /* timer B value from 0xFC */
    float spt;                  /* samples per tick */
    float acc;
    int  tail;                  /* samples since the last part ended */
    int  nton;
    u8   tid[MAXTONE];
    Patch tone[MAXTONE];
    Patch deftone;
    Part part[NPARTS];
} Song;

static Song g_song;
static volatile int g_playing;

/* MUSIC(2): the driver's fade-out. PMDL keeps a fade value f (0..255, 0x14F1); every part volume is scaled by
 * (256 - f) / 256 before it becomes the carrier total level (0x9D5..0x9E0). FADEOUT sets the speed (the game uses 3,
 * DMUSIC.ASM FO_SPEED); every 8th call of the 28 Hz timer routine at 0x1318 (0xCF6) adds the speed to f, and when f
 * overflows the song is stopped. That is 85 steps and about 12 s at the rate measured on a recording of the real game
 * (P3.M faded from 12.2 s to 24.3 s). The port used a flat 1.5 s amplitude ramp before. */
#define FO_SPEED   3
#define FO_STEP_HZ 7.0f
static int   g_fo;                  /* fade value f */
static int   g_fo_on;               /* a fade is running */
static float g_fo_acc;              /* samples since the last step */
static int fo_vol(int vol) { return (vol * (256 - g_fo)) >> 8; }

static int rd16(const u8 *d, int p) { return d[p] | (d[p + 1] << 8); }

static void set_tempo(Song *s, int tb)
{
    float hz;
    if (tb < 1) tb = 1;
    if (tb > 254) tb = 254;
    s->tb = tb;
    hz = 1193182.0f / (344.0f * (float)(256 - tb) * (float)TICK_DIV);
    s->spt = (float)SR / hz;
}

static int clampv(int v) { return v < 0 ? 0 : (v > 63 ? 63 : v); }

static const Patch *song_tone(const Song *s, int id)
{
    int i;
    for (i = 0; i < s->nton; i++) if (s->tid[i] == (u8)id) return &s->tone[i];
    return &s->deftone;
}

/* transposition (0x8B3) and F-number (0x908) of a note byte */
static void note_set(Part *p, int b)
{
    int n = (b >> 4) * 12 + (b & 15) + p->shift;
    int oct = n >= 0 ? n / 12 : -((-n + 11) / 12);
    int key = n - oct * 12;
    if (oct < 0) { oct = 0; key = 0; }
    if (oct > 7) { oct = 7; key = 11; }
    p->blk = oct;
    p->fnum = FNUM[key];
}

/* block and F-number actually sounding: note + portamento + LFO + detune, brought into range (0x934, 0x97D) */
static void part_calc_pitch(const Part *p, int *blk_out, int *f_out)
{
    int f = p->fnum + p->port + ((p->lfo_flags & 1) ? p->lval : 0) + p->det;
    int blk = p->blk;
    for (;;) {
        if (f < 0x159) {
            if (blk == 0) { f = 0x159; break; }
            blk--;
            f += 0x159;
        } else if (f >= 0x2B2) {
            if (blk == 7) { f = 0x2B2; break; }
            blk++;
            f -= 0x159;
        } else break;
    }
    *blk_out = blk;
    *f_out = f;
}

static void part_pitch(Part *p)
{
    int blk, f;
    if (!p->v.on) return;
    part_calc_pitch(p, &blk, &f);
    voice_pitch(&p->v, blk, f);
}

/* volume of the note being started; DD applies to this one note only */
static int part_note_vol(Part *p)
{
    int vol = p->vol - p->onedn;
    p->onedn = 0;
    if (vol < 0) vol = 0;
    return fo_vol(vol);
}

static void part_keyon(Song *s, Part *p)
{
    int blk, f;
    part_calc_pitch(p, &blk, &f);
    voice_on(&p->v, song_tone(s, p->tone), blk, f, part_note_vol(p));
    p->off = 0;
}

static void part_deactivate(Part *p)
{
    voice_off(&p->v);
    p->active = 0;
}

/* 0xCD1: LFO restart */
static void lfo_reset(Part *p)
{
    p->lval = 0;
    p->ldel = p->ldelay;
    p->lsc = p->lspeed;
    p->lstep = p->lstep0;
    p->ltc = p->ltime;
}

/* 0xC63: every rn-th zero crossing the step grows by rinc */
static void lfo_ramp(Part *p)
{
    int a;
    p->rn = (p->rn - 1) & 255;
    if (p->rn != 0) return;
    p->rn = p->rn_reload;
    a = p->lstep >= 0 ? p->lstep + p->rinc : p->lstep - p->rinc;
    if (a > 127 || a <= -128) return;
    p->lstep = a;
}

/* 0xB98, triangle type */
static void lfo_tick(Part *p)
{
    int t;
    if (p->ldel > 0) { p->ldel--; return; }
    if (p->lsc != 1) { p->lsc = (p->lsc - 1) & 255; return; }
    p->lsc = p->lspeed;
    p->lval += p->lstep;
    if (p->lval == 0) lfo_ramp(p);
    t = p->ltc & 255;
    if (t == 0xFF) return;
    t = (t - 1) & 255;
    if (t != 0) { p->ltc = t; return; }
    p->ltc = (p->ltime * 2) & 255;
    p->lstep = -p->lstep;
}

/* 0x618 */
static void port_step(Part *p)
{
    p->port += p->pq;
    if (p->pr > 0) { p->pr--; p->port++; }
    else if (p->pr < 0) { p->pr++; p->port--; }
}

static void part_command(Song *s, Part *p, int b)
{
    u8 *d = s->data;
    int pos = p->pos;                       /* first operand byte */
    int n = CMDLEN[b];
    int y;

    if (n < 0 || !(b >= 0xC3) || pos + n > s->size) { part_deactivate(p); return; }
    p->pos = pos + n;

    switch (b) {
    case 0xFF: p->tone = d[pos]; break;
    case 0xFE: p->q = d[pos]; break;
    case 0xC4: p->qr = d[pos]; break;
    case 0xFD: p->vol = clampv((int)d[pos] - 0x40); break;
    case 0xFC: set_tempo(s, d[pos]); break;
    case 0xFB: p->tied = 1; break;
    case 0xFA: p->det = (int)(short)rd16(d, pos); break;
    case 0xD5: p->det += (int)(short)rd16(d, pos); break;
    case 0xF9:
        y = rd16(d, pos);
        if (y + 2 < s->size) d[y + 2] = 0;
        break;
    case 0xF8:
        y = pos - 1;                        /* index of the F8 itself */
        if (y + 5 > s->size) { part_deactivate(p); break; }
        if (d[y + 1] == 0) {
            p->pos = rd16(d, y + 3) + 3;
        } else {
            d[y + 2]++;
            if (d[y + 2] == d[y + 1]) p->pos = y + 5;
            else p->pos = rd16(d, y + 3) + 3;
        }
        break;
    case 0xF7:
        y = rd16(d, pos);
        if (y + 5 <= s->size && d[y + 2] == (u8)(d[y + 1] - 1)) p->pos = y + 5;
        break;
    case 0xF6: p->loop = p->pos; break;
    case 0xF5: p->shift = (int)(signed char)d[pos]; break;
    case 0xE7: p->shift += (int)(signed char)d[pos]; break;
    case 0xF4: p->vol = clampv(p->vol + 4); break;
    case 0xF3: p->vol = clampv(p->vol - 4); break;
    case 0xE3: p->vol = clampv(p->vol + d[pos]); break;
    case 0xE2: p->vol = clampv(p->vol - d[pos]); break;
    case 0xDD: p->onedn = d[pos]; break;
    case 0xF2:
        p->ldelay = d[pos];
        p->lspeed = d[pos + 1];
        p->lstep0 = (int)(signed char)d[pos + 2];
        p->ltime  = d[pos + 3];
        break;
    case 0xF1:
        p->lfo_flags = (d[pos] & 0xF8) ? 1 : (d[pos] & 7);
        lfo_reset(p);
        break;
    case 0xD6:
        p->rn = d[pos];
        p->rn_reload = d[pos];
        p->rinc = (int)(signed char)d[pos + 1];
        break;
    default: break;                         /* operands skipped */
    }
}

/* DA: portamento note. Operands: start note, end note, length (0x634). */
static void part_glide(Song *s, Part *p)
{
    u8 *d = s->data;
    int a, b, len, blk1, f1, blk2, f2, delta;
    if (p->pos + 3 > s->size) { part_deactivate(p); return; }
    a = d[p->pos];
    b = d[p->pos + 1];
    len = d[p->pos + 2];
    p->pos += 3;
    p->tied = 0;
    p->port = 0;
    if ((p->lfo_flags & 3) && !(p->lfo_flags & 4)) lfo_reset(p);

    note_set(p, b);
    blk2 = p->blk;
    f2 = p->fnum;
    note_set(p, a);
    blk1 = p->blk;
    f1 = p->fnum;
    delta = (blk2 - blk1) * 0x159 + (f2 - f1);

    p->rem = len ? len : 256;
    p->gate = (p->qr ? ((len * p->qr) >> 8) : 0) + p->q;
    p->pq = delta / p->rem;
    p->pr = delta % p->rem;
    p->glide = 1;
    part_keyon(s, p);
}

static void part_fetch(Song *s, Part *p)
{
    u8 *d = s->data;
    int guard;

    p->glide = 0;
    for (guard = 0; guard < 256; guard++) {
        int b, len;
        if (p->pos < 1 || p->pos >= s->size) { part_deactivate(p); return; }
        b = d[p->pos++];

        if (b == 0x80) {
            p->pos--;
            if (p->loop) { p->pos = p->loop; continue; }
            part_deactivate(p);
            return;
        }
        if (b == 0xDA) { part_glide(s, p); return; }   /* portamento is a note of its own */
        if (b > 0x80) { part_command(s, p, b); if (!p->active) return; continue; }

        /* note or rest */
        if (p->pos >= s->size) { part_deactivate(p); return; }
        len = d[p->pos++];
        p->rem = len ? len : 256;
        p->gate = (p->qr ? ((len * p->qr) >> 8) : 0) + p->q;

        if ((b & 15) == 15) {               /* rest (0xCA3: clears the tie flag) */
            voice_off(&p->v);
            p->off = 1;
            p->tied = 0;
            p->onedn = 0;
            return;
        }
        note_set(p, b);
        if (p->tied && p->v.on) {           /* tie: new pitch and volume, no new key-on */
            p->tied = 0;
            voice_levels(&p->v, part_note_vol(p));
            part_pitch(p);
        } else {
            p->tied = 0;
            p->port = 0;
            if ((p->lfo_flags & 3) && !(p->lfo_flags & 4)) lfo_reset(p);
            part_keyon(s, p);
        }
        return;
    }
    p->rem = 1;
}

static void part_tick(Song *s, Part *p)
{
    if (!p->active) return;
    p->rem--;
    if (!p->off && p->rem <= p->gate && !(p->pos < s->size && s->data[p->pos] == 0xFB)) {
        voice_off(&p->v);
        p->off = 1;
    }
    if (p->rem > 0) {
        if (p->lfo_flags & 3) lfo_tick(p);
        if (p->glide) port_step(p);
        if ((p->lfo_flags & 1) || p->glide) part_pitch(p);
        return;
    }
    part_fetch(s, p);
}

static void song_unload(Song *s)
{
    int i;
    for (i = 0; i < NPARTS; i++) { voice_kill(&s->part[i].v); s->part[i].active = 0; }
    if (s->data) { free(s->data); s->data = NULL; }
    s->size = 0;
    s->nton = 0;
}

static int song_load(Song *s, u8 *data, int size, int id)
{
    int i, toff;
    song_unload(s);
    if (!data || size < 30) { free(data); return -1; }
    s->data = data;
    s->size = size;
    s->id = id;
    s->tail = 0;
    set_tempo(s, 200);                      /* PMDL default (0xD3C) */
    s->acc = 0.0f;

    patch_parse(&s->deftone, DEFTONE);
    s->nton = 0;
    toff = rd16(data, 1 + 2 * 12) + 1;      /* tone area: header word 12 */
    while (toff > 0 && toff + 10 <= size && s->nton < MAXTONE) {
        if (data[toff] == 0x00 && data[toff + 1] == 0xFF) break;    /* end marker */
        s->tid[s->nton] = data[toff];
        patch_parse(&s->tone[s->nton], data + toff + 1);
        s->nton++;
        toff += 10;
    }

    for (i = 0; i < NPARTS; i++) {
        Part *p = &s->part[i];
        int off = rd16(data, 1 + 2 * i) + 1;
        memset(p, 0, sizeof(*p));
        p->pos = off;
        p->vol = 44;                        /* 0x2C, set by the driver at start (0x272) */
        p->rem = 1;
        p->off = 1;
        p->active = (off > 0 && off < size && data[off] != 0x80) ? 1 : 0;
    }
    return 0;
}

/* ------------------------------------------------------------------ sound effects (MUSIC(6,n), PM2EFC.EFC) */

/* PM2EFC.EFC (member of ROOT.LBX, 912 bytes) is laid out like a .M file without the leading byte: a table of 128
 * words at offset 0, word n = start of effect n (effect 0 is a lone 0x80, the entries from 17 up point into
 * 0x80 padding), the effect data, then the tone records at the offset in the last table word (10 bytes each: id,
 * then the nine OPL bytes; the list ends with 00 FF) - the same tone records as the songs. Each effect is one part
 * in the ordinary command language (FF tone, FD volume, F2/F1 LFO, F9/F8/F3 loops, 80 end). The original hands the
 * number to the resident driver (DSOUND.ASM SNDON: FM_EFFECT_ON, AL = effect number), which plays it on its own FM
 * channel next to the music; here it is one more part with its own voice, mixed over the song and played even
 * when no song is running. A new effect cuts the one still sounding. Effects run at the driver's default tempo
 * (timer B 200); no effect sets another one. Not checked: how the real driver scales an effect's volume against
 * the song (the mix level here is the same as for a song part). */

static Song           g_efc;
static u8            *g_efc_orig;         /* pristine copy: counted loops write their counters into the data */
static int            g_efc_size;
static int            g_efc_loaded;       /* 1 = parsed, -1 = missing (do not retry) */
static volatile int   g_efc_req;          /* effect number + 1, 0 = none (main thread -> audio thread) */
static int            g_efc_on;           /* audio thread: an effect part or voice is alive */

static int efc_load(void)
{
    u32 sz = 0;
    u8 *d;
    int i, toff;
    if (g_efc_loaded) return g_efc_loaded > 0;
    g_efc_loaded = -1;
    d = fs_read("PM2EFC.EFC", &sz);
    if (!d || sz < 300) { free(d); return 0; }
    g_efc_orig = d;
    g_efc_size = (int)sz;
    g_efc.data = (u8 *)malloc(sz);
    if (!g_efc.data) { free(d); g_efc_orig = NULL; return 0; }
    memcpy(g_efc.data, d, sz);
    g_efc.size = (int)sz;
    patch_parse(&g_efc.deftone, DEFTONE);
    g_efc.nton = 0;
    toff = rd16(d, 254);
    while (toff > 0 && toff + 10 <= (int)sz && g_efc.nton < MAXTONE) {
        if (d[toff] == 0x00 && d[toff + 1] == 0xFF) break;
        g_efc.tid[g_efc.nton] = d[toff];
        patch_parse(&g_efc.tone[g_efc.nton], d + toff + 1);
        g_efc.nton++;
        toff += 10;
    }
    for (i = 0; i < NPARTS; i++) g_efc.part[i].active = 0;
    g_efc_loaded = 1;
    return 1;
}

/* audio thread: start effect n */
static void efc_start(int n)
{
    Song *s = &g_efc;
    Part *p = &s->part[0];
    int off;
    if (g_efc_loaded <= 0 || n < 0 || n >= 127) return;
    voice_kill(&p->v);
    memcpy(s->data, g_efc_orig, (size_t)g_efc_size);
    memset(p, 0, sizeof(*p));
    off = rd16(s->data, 2 * n);
    set_tempo(s, 200);
    s->acc = 0.0f;
    p->pos = off;
    p->vol = 44;
    p->rem = 1;
    p->off = 1;
    p->active = (off > 0 && off < s->size && s->data[off] != 0x80) ? 1 : 0;
    g_efc_on = 1;
}

/* audio thread, once per SUB block: advance and mix the effect part */
static void efc_block(float *mix)
{
    Song *s = &g_efc;
    Part *p = &s->part[0];
    if (!g_efc_on) return;
    s->acc -= (float)SUB;
    while (s->acc <= 0.0f) {
        part_tick(s, p);
        s->acc += s->spt;
    }
    if (!g_playing) lfo_global_step();      /* the song block does it when a song is running */
    voice_block(&p->v, mix);
    if (!p->active && !p->v.on) g_efc_on = 0;
}

/* SAS backend (PSP): the General MIDI music has no effect channel, so the SAS thread asks this synth for the effect
 * part only and adds it to its own output (pmd_effect_add). Deviation: the PC-98 driver plays effects on the FM chip
 * beside the song; here they are a second source over the SAS mix, and the SAS output volume (music fade) scales both. */
static volatile int g_efc_ext;
static void tables_init(void);
static void tables_init_once(void)
{
    static int done;
    if (!done) { tables_init(); done = 1; }
}

void pmd_effect_external(int on)
{
    if (on) { tables_init_once(); }
    g_efc_ext = on;
}

int pmd_effect_busy(void) { return g_efc_ext && (g_efc_on || g_efc_req); }

/* frames of interleaved stereo s16 at PMD_RATE; frames must be a multiple of 8 (SAS grain sizes are) */
void pmd_effect_add(s16 *io, int frames)
{
    int i, j;
    float emix[SUB];
    if (!g_efc_ext) return;
    if (g_efc_req) { int e = g_efc_req - 1; g_efc_req = 0; efc_start(e); }
    for (i = 0; i + SUB <= frames; i += SUB) {
        if (!g_efc_on) break;
        for (j = 0; j < SUB; j++) emix[j] = 0.0f;
        efc_block(emix);
        for (j = 0; j < SUB; j++) {
            int k = 2 * (i + j);
            float m = emix[j] * 0.29f;
            int v;
            if (m > 1.0f) m = 1.0f;
            if (m < -1.0f) m = -1.0f;
            v = io[k] + (int)(m * 30000.0f);
            if (v > 32767) v = 32767;
            if (v < -32768) v = -32768;
            io[k] = (s16)v;
            io[k + 1] = (s16)v;
        }
    }
}

/* ------------------------------------------------------------------ audio thread and mailbox */

enum { REQ_NONE = 0, REQ_PLAY, REQ_STOP, REQ_FADE };

static volatile int   g_req;
static u8 *volatile   g_req_data;
static volatile int   g_req_size;
static volatile int   g_req_id;
static int            g_started;          /* audio output is open */
static int            g_cur_id;           /* main-thread view of the track last requested */


static void apply_request(void)
{
    int r = g_req;
    if (r == REQ_NONE) return;
    if (r == REQ_PLAY) {
        g_fo = 0; g_fo_on = 0; g_fo_acc = 0.0f;
        if (song_load(&g_song, g_req_data, g_req_size, g_req_id) == 0) g_playing = 1;
        else g_playing = 0;
    } else if (r == REQ_STOP) {
        song_unload(&g_song);
        g_fo = 0; g_fo_on = 0; g_fo_acc = 0.0f;
        g_playing = 0;
    } else if (r == REQ_FADE) {
        if (g_playing && !g_fo_on) { g_fo_on = 1; g_fo_acc = 0.0f; }
    }
    g_req = REQ_NONE;
}

static void render(s16 *out, int n)
{
    int i, j, k;
    Song *s = &g_song;
    float mix[SUB], emix[SUB];

    if (g_efc_req) { int e = g_efc_req - 1; g_efc_req = 0; efc_start(e); }

    for (i = 0; i < n; i += SUB) {

        for (j = 0; j < SUB; j++) { mix[j] = 0.0f; emix[j] = 0.0f; }

        if (g_playing) {
            int alive_part = 0, alive_voice = 0;

            s->acc -= (float)SUB;
            while (s->acc <= 0.0f) {
                for (k = 0; k < NPARTS; k++) part_tick(s, &s->part[k]);
                s->acc += s->spt;
            }
            lfo_global_step();
            for (k = 0; k < NPARTS; k++) {
                voice_block(&s->part[k].v, mix);
                if (s->part[k].active) alive_part = 1;
                if (s->part[k].v.on) alive_voice = 1;
            }

            if (g_fo_on) {
                g_fo_acc += (float)SUB;
                while (g_fo_acc >= (float)SR / FO_STEP_HZ) {
                    g_fo_acc -= (float)SR / FO_STEP_HZ;
                    g_fo += FO_SPEED;
                    if (g_fo > 255) break;
                }
                if (g_fo > 255) { song_unload(s); g_playing = 0; g_fo = 0; g_fo_on = 0; }
                else for (k = 0; k < NPARTS; k++)       /* the new volume reaches the notes that are sounding (0x9E2) */
                    if (s->part[k].v.on) voice_levels(&s->part[k].v, fo_vol(clampv(s->part[k].vol)));
            } else if (!alive_part) {
                s->tail += SUB;
                if (!alive_voice || s->tail > SR * 3) { song_unload(s); g_playing = 0; }
            }
        }

        efc_block(emix);                    /* effects are not part of the song fade */

        for (j = 0; j < SUB; j++) {
            float m = (mix[j] + emix[j]) * 0.29f;   /* was 0.22: the port was 2.4 dB under the recording of P3.M (rms 1900 against 2500) */
            int v;
            if (m > 1.0f) m = 1.0f;
            if (m < -1.0f) m = -1.0f;
            v = (int)(m * 30000.0f);
            out[2 * (i + j)] = (s16)v;
            out[2 * (i + j) + 1] = (s16)v;
        }
    }
}

/* Called by the platform audio thread (PSP) or audio callback (SDL). frames should be a multiple of SUB;
 * any remainder is filled with silence. */
void pmd_mix(s16 *out, int frames)
{
    int n = frames - (frames % SUB), i;
    apply_request();
    render(out, n);
    for (i = n; i < frames; i++) { out[2 * i] = 0; out[2 * i + 1] = 0; }
}

/* ------------------------------------------------------------------ public interface */

static int post(int req, u8 *data, int size, int id)
{
    int tries;
    PERF_ENTER(PF_AUDIO_SYNC);
    for (tries = 0; tries < 200 && g_req != REQ_NONE; tries++) plat_sleep_us(2000);
    PERF_LEAVE();
    if (g_req != REQ_NONE) { free(data); return -1; }
    g_req_data = data;
    g_req_size = size;
    g_req_id = id;
    g_req = req;
    return 0;
}

static void tables_init(void)
{
    int i;
    for (i = 0; i < 1024; i++) g_sin[i] = sinf(6.28318530718f * (float)i / 1024.0f);
    for (i = 0; i < ATT_MAX; i++) g_amp[i] = powf(10.0f, -((float)i * 0.1875f) / 20.0f);
    g_amp[ATT_MAX] = 0.0f;
    g_am = 0.0f;
    g_vibf = 1.0f;
}

void pmd_init(void)
{
    if (g_started) return;
    tables_init();
    if (plat_audio_open() == 0) g_started = 1;
}

void pmd_shutdown(void)
{
    if (!g_started) return;
    g_started = 0;
    plat_audio_close();
}

int pmd_enabled(void) { return g_started; }

int pmd_playing(void) { return g_playing; }

void pmd_play(int n)
{
    char name[16];
    u32 sz = 0;
    u8 *d;
    if (!pmd_enabled()) return;
    if (n >= 1 && n <= 31) snprintf(name, sizeof(name), "P%d.M", n);
    else if (n >= 1001 && n <= 1007) snprintf(name, sizeof(name), "B%d.M", n - 1000);
    else return;
    if (n == g_cur_id) return;          /* like the driver: the last started number is kept even after the track ended */
    d = fs_read(name, &sz);
    if (!d) return;
    if (post(REQ_PLAY, d, (int)sz, n) == 0) g_cur_id = n;
}

void pmd_stop(void)
{
    if (!pmd_enabled()) return;
    g_cur_id = 0;
    post(REQ_STOP, NULL, 0, 0);
}

void pmd_fade(void)
{
    if (!pmd_enabled()) return;
    g_cur_id = 0;
    post(REQ_FADE, NULL, 0, 0);
}

/* MUSIC(6,n): sound effect n (1..16 are defined in PM2EFC.EFC). Does nothing when the FM audio is not running. */
void pmd_effect(int n)
{
    int tries;
    if ((!pmd_enabled() && !g_efc_ext) || !efc_load()) return;
    PERF_ENTER(PF_AUDIO_SYNC);
    for (tries = 0; tries < 200 && g_efc_req != 0; tries++) plat_sleep_us(2000);
    PERF_LEAVE();
    g_efc_req = n + 1;
}
