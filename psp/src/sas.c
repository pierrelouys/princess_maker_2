/* sas.c - General MIDI music on sceSasCore. See gm.h.
 *
 * Sources: the PSP documents (SAS Overview, libsas Overview / Reference, PHD_PBD_Format) and the SDK's pspsascore.h
 * and sascore sample. What they define is used as written:
 *   - init: both AV modules loaded, 64 byte aligned core and mix buffer, grain 256, 32 voices, stereo, 44100 Hz.
 *   - a voice is configured again (SetVoice) before every key on; its VAG data is plain ADPCM blocks (no .vag header);
 *     the loop flag asks for the loop information inside the blocks (6 start, 3 end, 7 end of playback).
 *   - pitch: PSP_SAS_PITCH_BASE (0x1000) = the waveform at its own sampling rate scaled by 1x, so a waveform that was
 *     recorded at fs Hz plays at 0x1000 * fs / 44100, as the SDK sample does.
 *   - ADSR: SetADSRmode (curves), SetADSR (rates), SetSL (sustain level), SetVolume (dry left / right, send 0).
 *   - reverb: SAS effect unit on (Hall), dry and wet enabled, per-voice send = dry level * CC91 (default 40) * REV_K.
 *   - all SAS parameter changes take effect in the next __sceSasCore; end flags are read after it.
 *   - the output buffer is double buffered and 64 byte aligned; the thread has a high priority and ends by itself.
 *
 * The one thing the documents do not give is the unit of an envelope rate (the figures of the SAS Overview are not in
 * the document set). It is measured at start-up on SAS itself: a silent voice gets a linear attack, the envelope
 * height is read back with __sceSasGetEnvelopeHeight after two grains, and the height gained per grain per rate unit
 * gives the rate for any wanted time. Nothing about the envelope is computed on the CPU.
 */
#include "gm.h"
#include "mmd.h"
#include "fs.h"
#include "log.h"
#include "perf.h"
#include "platform.h"
#include "pmd.h"
#include "settings.h"

#include <math.h>
#include <malloc.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <pspkernel.h>
#include <pspaudio.h>
#include <psputility.h>
#include <pspsascore.h>

#define GRAIN       PSP_SAS_GRAIN_SIZE
#define NVOICES     PSP_SAS_VOICES_MAX
#define MAX_LAYERS  4                   /* tones one note may start */
#define MASTER      0.50f               /* headroom for many voices (0.35 peaked at 5k..17k of 32767 in the log; no clipping seen) */
/* MUSIC(2): the same fade as the FM driver (pmd.c, PMDL.COM 0x9D5..0x9E0 / 0xCF6 / 0x1318, DMUSIC.ASM FO_SPEED): fade value f
 * (0..255) scales the volume by (256 - f) / 256, FO_SPEED is added every 1 / FO_STEP_HZ s, the song stops when f overflows:
 * 85 steps, about 12 s. It was a flat 1.5 s ramp, so the music ended about 10 s early. Here f scales the output volume. */
#define FO_SPEED    3
#define FO_STEP_HZ  7.0f
#define STOP_MS     20                  /* release time when everything is cut */
#define THREAD_PRIO 0x11
#define BANK_PHD    (g_set.bank ? "PM2GM2.PHD" : "PM2GM.PHD")     /* Settings > Bank */
#define BANK_PBD    (g_set.bank ? "PM2GM2.PBD" : "PM2GM.PBD")
#define MAX_BEND_ST 24
#define REV_TYPE    PSP_SAS_EFFECT_TYPE_HALL
#define REV_EVOL    PSP_SAS_VOLUME_MAX  /* effect output level */
#define REV_DEFAULT 40                  /* GM default reverb send (CC 91) */
#define REV_K       1.6f                /* wet send = dry * (CC91 / 127) * REV_K, so the default send is about half of the dry level */

/* ------------------------------------------------------------------------------------------------ the bank
 * PM2GM.PHD / PM2GM.PBD, layout in tools/sf2_to_phd.py (the PHD/PBD format of the documents). */

typedef struct { u32 off, fs, size, loop; } Vag;
typedef struct { u16 lo, hi, vag, vol; u8 pan, center; s8 cdet; u16 att, dec, rel, sus; } Tone;

static u8   *g_phd;
static u8   *g_pbd;
static int   g_bank_id;                                /* g_set.bank the loaded bank came from */
static Vag  *g_vag;
static Tone *g_tone;
static u32   g_nvag, g_ntone, g_pbd_size;
static u32   g_prog_off[128];
static u32   g_drum_off;

static u32 rd32(const u8 *p) { return (u32)p[0] | ((u32)p[1] << 8) | ((u32)p[2] << 16) | ((u32)p[3] << 24); }

static int bank_load(void)
{
    u32 n = 0, m = 0, i, po, to, vo, dr;
    u8 *f, *b;
    if (g_pbd && g_bank_id == g_set.bank) return 0;
    if (g_pbd) { free(g_vag); free(g_tone); free(g_pbd); g_vag = NULL; g_tone = NULL; g_pbd = NULL; }   /* other bank chosen in Settings (the thread is stopped: gm_close) */
    f = fs_read_loose(BANK_PHD, &n);
    if (!f) { plog("sas: %s not found", BANK_PHD); return -1; }
    b = fs_read_loose(BANK_PBD, &m);
    if (!b) { plog("sas: %s not found", BANK_PBD); free(f); return -1; }
    if (n < 64 || memcmp(f, "PPHD", 4) != 0 || rd32(f + 8) != 0x00010000) { plog("sas: bad %s", BANK_PHD); free(f); free(b); return -1; }
    po = rd32(f + 16); to = rd32(f + 20); vo = rd32(f + 24); dr = rd32(f + 28);
    if (po + 8 + 24 + 128 * 4 > n || to + 32 > n || vo + 32 > n || dr + 8 > n ||
        memcmp(f + po, "PPPG", 4) || memcmp(f + to, "PPTN", 4) || memcmp(f + vo, "PPVA", 4) || memcmp(f + dr, "PPDR", 4)) {
        plog("sas: bad attributes in %s", BANK_PHD); free(f); free(b); return -1;
    }
    g_nvag = rd32(f + vo + 20) + 1;
    g_ntone = rd32(f + to + 20) + 1;
    if (vo + 32 + 16ull * g_nvag > n || to + 32 + 96ull * g_ntone > n) { plog("sas: bad sizes in %s", BANK_PHD); free(f); free(b); return -1; }
    g_vag = (Vag *)malloc(sizeof(Vag) * g_nvag);
    g_tone = (Tone *)malloc(sizeof(Tone) * g_ntone);
    g_pbd = (u8 *)memalign(64, m ? m : 64);     /* SAS reads it through the Media Engine: aligned, and written out of the cache */
    if (!g_vag || !g_tone || !g_pbd) { plog("sas: out of memory for the bank"); free(f); free(b); free(g_vag); free(g_tone); free(g_pbd); g_vag = NULL; g_tone = NULL; g_pbd = NULL; return -1; }
    for (i = 0; i < g_nvag; i++) {
        const u8 *r = f + vo + 32 + 16 * i;
        g_vag[i].off = rd32(r); g_vag[i].fs = rd32(r + 4); g_vag[i].size = rd32(r + 8); g_vag[i].loop = rd32(r + 12) & 1;
        if ((uint64_t)g_vag[i].off + g_vag[i].size > m || (g_vag[i].size & 15) || g_vag[i].fs == 0) g_vag[i].size = 0;
    }
    for (i = 0; i < g_ntone; i++) {
        const u8 *r = f + to + 32 + 96 * i;
        Tone *t = &g_tone[i];
        t->vag = (u16)rd32(r);  t->lo = (u16)rd32(r + 16); t->hi = (u16)rd32(r + 20);
        t->vol = (u16)rd32(r + 32); t->pan = (u8)rd32(r + 36);
        t->center = (u8)rd32(r + 48); t->cdet = (s8)(s32)rd32(r + 52);
        t->att = (u16)(rd32(r + 80) & 0xFFFF); t->dec = (u16)(rd32(r + 80) >> 16);
        t->rel = (u16)(rd32(r + 84) & 0xFFFF); t->sus = (u16)(rd32(r + 84) >> 16);
        if (t->vag >= g_nvag) t->vag = 0;
    }
    for (i = 0; i < 128; i++) g_prog_off[i] = rd32(f + po + 32 + 4 * i);
    g_drum_off = dr + 8;
    memcpy(g_pbd, b, m);
    g_pbd_size = m;
    g_bank_id = g_set.bank;
    free(b);
    g_phd = f;
    sceKernelDcacheWritebackInvalidateAll();
    plog("sas: bank loaded, %u waveforms, %u tones, %u bytes of ADPCM", (unsigned)g_nvag, (unsigned)g_ntone, (unsigned)m);
    return 0;
}

/* tones of a program parameter (count, reserve[3], indices) that cover the note */
static int find_tones(u32 poff, int note, const Tone **out, int *idx)
{
    u32 cnt, i;
    int n = 0;
    if (poff == 0xFFFFFFFFu || poff + 16 > 0x7FFFFFFFu) return 0;
    cnt = rd32(g_phd + poff);
    for (i = 0; i < cnt && n < MAX_LAYERS; i++) {
        u32 ti = rd32(g_phd + poff + 16 + 4 * i);
        if (ti >= g_ntone) continue;
        if (note >= g_tone[ti].lo && note <= g_tone[ti].hi && g_vag[g_tone[ti].vag].size) { out[n] = &g_tone[ti]; idx[n] = (int)ti; n++; }
    }
    return n;
}

/* ------------------------------------------------------------------------------------------------ SAS state */

static SceSasCore g_core __attribute__((aligned(64)));
static s16 g_mix[2][GRAIN * 4] __attribute__((aligned(64)));
static s16 g_zero[64] __attribute__((aligned(64)));
static int   g_inited;
static float g_rate_k;                  /* envelope height gained per grain per rate unit (measured) */

/* envelope rate that takes ms to cross the whole height range */
static int rate_for_ms(int ms)
{
    double grains = (double)(ms < 1 ? 1 : ms) * PSP_SAS_SAMPLE_RATE / 1000.0 / GRAIN;
    double r = ((double)PSP_SAS_ENVELOPE_HEIGHT_MAX / grains) / g_rate_k;
    /* Merlin bank only (as pm2_20261128 RQC23HK): no rate above RATE_CAP, one grain already crosses the whole range at this rate
     * (8000000 * 256 > 0x40000000); the TimGM6mb bank keeps the old limit PSP_SAS_ENVELOPE_FREQ_MAX. */
    if (g_set.bank) return r < 1.0 ? 1 : (r > 8000000.0 ? 8000000 : (int)r);
    return r < 1.0 ? 1 : (r > (double)PSP_SAS_ENVELOPE_FREQ_MAX ? PSP_SAS_ENVELOPE_FREQ_MAX : (int)r);
}

static int cal_try(int rate)
{
    int h1, h2, k;
    if (__sceSasSetVoicePCM(&g_core, 0, g_zero, 64, 0) < 0) return -1;     /* silent, looping */
    __sceSasSetPitch(&g_core, 0, PSP_SAS_PITCH_BASE);
    __sceSasSetADSRmode(&g_core, 0, PSP_SAS_ADSR_ATTACK | PSP_SAS_ADSR_RELEASE, PSP_SAS_ADSR_CURVE_MODE_LINEAR_INCREASE, 0, 0, PSP_SAS_ADSR_CURVE_MODE_DIRECT);
    __sceSasSetADSR(&g_core, 0, PSP_SAS_ADSR_ATTACK | PSP_SAS_ADSR_RELEASE, rate, 0, 0, 0);
    __sceSasSetVolume(&g_core, 0, 0, 0, 0, 0);
    __sceSasSetKeyOn(&g_core, 0);
    for (k = 0; k < 2; k++) __sceSasCore(&g_core, g_mix[0]);
    h1 = __sceSasGetEnvelopeHeight(&g_core, 0);
    __sceSasCore(&g_core, g_mix[0]);
    h2 = __sceSasGetEnvelopeHeight(&g_core, 0);
    __sceSasSetKeyOff(&g_core, 0);                                          /* direct release at 0: instant */
    __sceSasCore(&g_core, g_mix[0]);
    __sceSasCore(&g_core, g_mix[0]);
    if (h1 < 0 || h2 <= h1 || h2 > PSP_SAS_ENVELOPE_HEIGHT_MAX / 2) return -1;
    return h2 - h1;
}

static int sas_start(void)
{
    static const int cal_rates[] = { 0x400, 0x4000, 0x40000, 0x400000, 0x4000000 };
    int r, i, step = -1, rate = 0;
    if (g_inited) return 0;
    r = sceUtilityLoadModule(PSP_MODULE_AV_AVCODEC);
    if (r < 0 && (u32)r != 0x80111102u) { plog("sas: AV_AVCODEC module 0x%08X", (unsigned)r); return -1; }
    r = sceUtilityLoadModule(PSP_MODULE_AV_SASCORE);
    if (r < 0 && (u32)r != 0x80111102u) { plog("sas: AV_SASCORE module 0x%08X", (unsigned)r); return -1; }
    r = __sceSasInit(&g_core, GRAIN, NVOICES, PSP_SAS_OUTPUTMODE_STEREO, PSP_SAS_SAMPLE_RATE);
    if (r < 0 && (u32)r != (u32)PSP_SAS_ERROR_ALRDYINIT) { plog("sas: __sceSasInit 0x%08X", (unsigned)r); return -1; }
    /* the original GM module plays everything through a reverb (a wash that fills the gaps between notes); the SAS effect unit does that:
     * effect type on, dry and wet enabled, effect output volume up, per-voice send set in vol_of() */
    r = __sceSasRevType(&g_core, REV_TYPE);
    if (r < 0) plog("sas: __sceSasRevType 0x%08X", (unsigned)r);
    r = __sceSasRevVON(&g_core, 1, 1);
    if (r < 0) plog("sas: __sceSasRevVON 0x%08X", (unsigned)r);
    r = __sceSasRevEVOL(&g_core, REV_EVOL, REV_EVOL);
    if (r < 0) plog("sas: __sceSasRevEVOL 0x%08X", (unsigned)r);
    for (i = 0; i < 5 && step < 0; i++) { step = cal_try(cal_rates[i]); rate = cal_rates[i]; }
    if (step <= 0) { plog("sas: could not measure the envelope rate unit"); return -1; }
    g_rate_k = (float)step / (float)rate;
    plog("sas: envelope: %d height per grain at rate %d", step, rate);
    g_inited = 1;
    return 0;
}

/* ------------------------------------------------------------------------------------------------ voices and channels */

typedef struct { u8 busy, off, held, ch, note, vel; u16 tone; u32 age; } Voice;
typedef struct { u8 prog, vol, expr, pan, sus, rpn_hi, rpn_lo, range, rev; int bend; } Chan;

static Voice g_vo[NVOICES];
static Chan  g_ch[16];
static u32   g_tick;

/* Self-measurement (no recording needed): every SAS call's return value is checked here (the first errors of each call are logged
 * with the call name and code), and the thread measures its own output (see audio_thread: peak, clipped samples, zero-crossing
 * rate = noisiness, active voices, notes dropped because every voice was held). */
static u32 g_err_n[16], g_dropped, g_notes, g_steals, g_folds;
static int chk(int slot, const char *what, int r)
{
    if (r < 0) {
        if (g_err_n[slot]++ < 8) plog("sas: %s returned 0x%08X", what, (unsigned)r);
    }
    return r;
}

static void chan_reset(Chan *c)
{
    c->prog = 0; c->vol = 100; c->expr = 127; c->pan = 64; c->sus = 0; c->rev = REV_DEFAULT; c->rpn_hi = c->rpn_lo = 127; c->range = 2; c->bend = 8192;
}

static void vol_of(const Voice *v, int *l, int *r, int *sl, int *sr)
{
    const Tone *t = &g_tone[v->tone];
    const Chan *c = &g_ch[v->ch];
    float a = (float)v->vel / 127.0f, cv = (float)c->vol / 127.0f, ce = (float)c->expr / 127.0f, p;
    int pan = t->pan + (c->pan - 64);
    pan = pan < 0 ? 0 : (pan > 127 ? 127 : pan);
    p = (float)pan / 127.0f * 1.5707963f;
    a = a * a * cv * cv * ce * ce * ((float)t->vol / 4096.0f) * MASTER;
    *l = (int)(a * cosf(p) * PSP_SAS_VOLUME_MAX);
    *r = (int)(a * sinf(p) * PSP_SAS_VOLUME_MAX);
    if (*l > PSP_SAS_VOLUME_MAX) *l = PSP_SAS_VOLUME_MAX;
    if (*r > PSP_SAS_VOLUME_MAX) *r = PSP_SAS_VOLUME_MAX;
    /* send to the SAS effect unit: the voice's own level times the channel's reverb send */
    { float k = (float)c->rev / 127.0f * REV_K; *sl = (int)(*l * k); *sr = (int)(*r * k);
      if (*sl > PSP_SAS_VOLUME_MAX) *sl = PSP_SAS_VOLUME_MAX;
      if (*sr > PSP_SAS_VOLUME_MAX) *sr = PSP_SAS_VOLUME_MAX; }
}

static int pitch_of(const Voice *v)
{
    const Tone *t = &g_tone[v->tone];
    float bend = (float)(g_ch[v->ch].bend - 8192) / 8192.0f * (float)g_ch[v->ch].range;
    float st = (float)((int)v->note - (int)t->center) - (float)t->cdet / 100.0f + bend;
    float p = 4096.0f * (float)g_vag[t->vag].fs / (float)PSP_SAS_SAMPLE_RATE * exp2f(st / 12.0f);
    /* SAS cannot play above PSP_SAS_PITCH_MAX (4x): the wide single zones (e.g. tone 237, keys 12..119) ran out at about key 96 and
     * those notes came out flat. Deviation: such a note is folded down whole octaves, so it keeps its pitch class. */
    while (p > (float)PSP_SAS_PITCH_MAX) { p *= 0.5f; g_folds++; }
    return p < (float)PSP_SAS_PITCH_MIN ? PSP_SAS_PITCH_MIN : (int)p;
}

static void voice_update(int i)
{
    int l, r, sl, sr;
    vol_of(&g_vo[i], &l, &r, &sl, &sr);
    chk(1, "SetVolume", __sceSasSetVolume(&g_core, i, l, r, sl, sr));
    chk(2, "SetPitch", __sceSasSetPitch(&g_core, i, pitch_of(&g_vo[i])));
}

static void voice_off(int i, int ms)
{
    if (!g_vo[i].busy || g_vo[i].off) return;
    if (ms > 0) chk(4, "SetADSR(release)", __sceSasSetADSR(&g_core, i, PSP_SAS_ADSR_RELEASE, 0, 0, 0, rate_for_ms(ms)));
    chk(3, "SetKeyOff", __sceSasSetKeyOff(&g_core, i));
    g_vo[i].off = 1;
    g_vo[i].held = 0;
}

static int voice_alloc(void)
{
    int i, best = -1;
    u32 bage = 0xFFFFFFFFu;
    for (i = 0; i < NVOICES; i++) if (!g_vo[i].busy) return i;
    for (i = 0; i < NVOICES; i++) if (g_vo[i].off && g_vo[i].age < bage) { bage = g_vo[i].age; best = i; }
    if (best < 0) {                                 /* every voice still sounds: steal the oldest instead of dropping the new note */
        for (i = 0; i < NVOICES; i++) if (g_vo[i].age < bage) { bage = g_vo[i].age; best = i; }
        if (best >= 0) g_steals++;
    }
    return best;
}

static int voice_start(int i, int ch, int note, int vel, int ti)
{
    const Tone *t = &g_tone[ti];
    const Vag *vg = &g_vag[t->vag];
    int dec_rate, sl;
    if (chk(5, "SetVoice", __sceSasSetVoice(&g_core, i, g_pbd + vg->off, (int)vg->size, (int)vg->loop)) < 0) return -1;
    g_vo[i].busy = 1; g_vo[i].off = 0; g_vo[i].held = 0; g_vo[i].ch = (u8)ch; g_vo[i].note = (u8)note; g_vo[i].vel = (u8)vel;
    g_vo[i].tone = (u16)ti; g_vo[i].age = ++g_tick;
    /* envelope, all on SAS: attack linear up, decay linear down to the sustain level, sustain holds (rate 0), release linear down */
    chk(6, "SetADSRmode", __sceSasSetADSRmode(&g_core, i, PSP_SAS_ADSR_EVERYTHING, PSP_SAS_ADSR_CURVE_MODE_LINEAR_INCREASE, PSP_SAS_ADSR_CURVE_MODE_LINEAR_DECREASE,
                        PSP_SAS_ADSR_CURVE_MODE_LINEAR_DECREASE, PSP_SAS_ADSR_CURVE_MODE_LINEAR_DECREASE));
    if (t->sus >= 1000 || t->dec == 0) { dec_rate = g_set.bank ? 1024 : PSP_SAS_ENVELOPE_FREQ_MAX; sl = PSP_SAS_ENVELOPE_HEIGHT_MAX; }   /* 1024: Merlin bank, a tiny step, never an overflow (RQC23HK) */
    else { dec_rate = rate_for_ms((int)((long)t->dec * 1000 / (1000 - t->sus))); sl = (int)((double)t->sus / 1000.0 * PSP_SAS_ENVELOPE_HEIGHT_MAX); }
    chk(7, "SetADSR", __sceSasSetADSR(&g_core, i, PSP_SAS_ADSR_EVERYTHING, (t->att <= 2 && !g_set.bank) ? PSP_SAS_ENVELOPE_FREQ_MAX : rate_for_ms(t->att), dec_rate, 0, rate_for_ms(t->rel)));
    if (g_notes++ < 12) plog("sas: note ch%d key%d vel%d tone%d vag%d fs%u pitch=0x%X att=%dms dec=%dms sus=%d rel=%dms rates a=%d d=%d r=%d", ch, note, vel, ti, (int)t->vag, (unsigned)vg->fs, pitch_of(&g_vo[i]), (int)t->att, (int)t->dec, (int)t->sus, (int)t->rel, (t->att <= 2 && !g_set.bank) ? PSP_SAS_ENVELOPE_FREQ_MAX : rate_for_ms(t->att), dec_rate, rate_for_ms(t->rel));
    chk(8, "SetSL", __sceSasSetSL(&g_core, i, sl));
    voice_update(i);
    chk(9, "SetKeyOn", __sceSasSetKeyOn(&g_core, i));
    return 0;
}

static void silence_all(void)
{
    int i;
    for (i = 0; i < NVOICES; i++) voice_off(i, STOP_MS);
}

/* ------------------------------------------------------------------------------------------------ MIDI events from mmd.c */

static void ev_note_off(int ch, int note)
{
    int i;
    if (ch == 9) return;                            /* drums play out */
    for (i = 0; i < NVOICES; i++)
        if (g_vo[i].busy && !g_vo[i].off && g_vo[i].ch == ch && g_vo[i].note == note) {
            if (g_ch[ch].sus) g_vo[i].held = 1; else voice_off(i, 0);
        }
}

static void ev_note_on(int ch, int note, int vel)
{
    const Tone *tn[MAX_LAYERS];
    int idx[MAX_LAYERS], n, k;
    if (ch < 0 || ch > 15) return;
    if (vel <= 0) { ev_note_off(ch, note); return; }
    n = find_tones(ch == 9 ? g_drum_off : g_prog_off[g_ch[ch].prog], note, tn, idx);
    if (!n) return;
    if (ch != 9) { int i; for (i = 0; i < NVOICES; i++) if (g_vo[i].busy && !g_vo[i].off && g_vo[i].ch == ch && g_vo[i].note == note) voice_off(i, 5); }
    for (k = 0; k < n; k++) {
        int v = voice_alloc();
        if (v < 0) { g_dropped++; break; }
        voice_start(v, ch, note, vel, idx[k]);
    }
}

static void ev_program(int ch, int prog) { if (ch >= 0 && ch < 16) g_ch[ch].prog = (u8)(prog & 127); }

static void ch_update(int ch) { int i; for (i = 0; i < NVOICES; i++) if (g_vo[i].busy && !g_vo[i].off && g_vo[i].ch == ch) voice_update(i); }

static void ev_control(int ch, int cc, int val)
{
    Chan *c;
    int i;
    if (ch < 0 || ch > 15) return;
    c = &g_ch[ch];
    switch (cc) {
    case 7:   c->vol = (u8)val; ch_update(ch); break;
    case 10:  c->pan = (u8)val; ch_update(ch); break;
    case 11:  c->expr = (u8)val; ch_update(ch); break;
    case 91:  c->rev = (u8)val; ch_update(ch); break;
    case 64:
        c->sus = val >= 64;
        if (!c->sus) for (i = 0; i < NVOICES; i++) if (g_vo[i].busy && g_vo[i].ch == ch && g_vo[i].held) voice_off(i, 0);
        break;
    case 101: c->rpn_hi = (u8)val; break;
    case 100: c->rpn_lo = (u8)val; break;
    case 6:   if (c->rpn_hi == 0 && c->rpn_lo == 0) c->range = (u8)(val > MAX_BEND_ST ? MAX_BEND_ST : val); ch_update(ch); break;
    case 120: for (i = 0; i < NVOICES; i++) if (g_vo[i].busy && g_vo[i].ch == ch) voice_off(i, STOP_MS); break;
    case 123: for (i = 0; i < NVOICES; i++) if (g_vo[i].busy && g_vo[i].ch == ch) voice_off(i, 0); break;
    case 121: { u8 p = c->prog; chan_reset(c); c->prog = p; ch_update(ch); } break;
    default: break;
    }
}

static void ev_bend(int ch, int val) { if (ch >= 0 && ch < 16) { g_ch[ch].bend = val; ch_update(ch); } }

static const MmdOut g_out = { ev_note_on, ev_note_off, ev_program, ev_control, ev_bend };

/* ------------------------------------------------------------------------------------------------ thread */

enum { CMD_NONE = 0, CMD_PLAY, CMD_STOP, CMD_FADE };

static volatile int  g_cmd;
static volatile int  g_quit;
static volatile int  g_running;
static u8 *volatile  g_req_data;
static volatile u32  g_req_size;
static SceUID        g_thread = -1;
static int           g_audio_ch = -1;
static Mmd           g_mmd;
static u8           *g_song;
static int           g_playing, g_fading;
static float         g_gain = 1.0f;
static int           g_fo;                  /* fade value f */
static float         g_fo_acc;              /* samples since the last step */

static void do_cmd(void)
{
    int c = g_cmd;
    if (c == CMD_NONE) return;
    if (c == CMD_PLAY) {
        u8 *d = g_req_data;
        u32 sz = g_req_size;
        int i;
        if (g_playing) mmd_silence(&g_mmd, &g_out);
        silence_all();
        g_playing = 0;
        free(g_song); g_song = NULL;
        for (i = 0; i < 16; i++) chan_reset(&g_ch[i]);
        if (d && mmd_load(&g_mmd, d, sz) == 0) { g_song = d; g_playing = 1; g_fading = 0; g_gain = 1.0f; g_fo = 0; g_fo_acc = 0.0f; }
        else { free(d); plog("sas: song would not load"); }
    } else if (c == CMD_STOP) {
        if (g_playing) mmd_silence(&g_mmd, &g_out);
        silence_all();
        g_playing = 0;
    } else if (c == CMD_FADE) {
        if (g_playing && !g_fading) { g_fading = 1; g_fo = 0; g_fo_acc = 0.0f; }
    }
    g_cmd = CMD_NONE;
}

static int audio_thread(SceSize args, void *argp)
{
    int side = 0, i;
    (void)args; (void)argp;
    g_running = 1;
    while (!g_quit) {
        int vol;
        u32 t0, t1, t2, t3;
        t0 = plat_time_us();
        do_cmd();
        if (g_playing) {
            mmd_run(&g_mmd, GRAIN, &g_out);
            if (g_fading) {
                g_fo_acc += (float)GRAIN;
                while (g_fo_acc >= (float)PSP_SAS_SAMPLE_RATE / FO_STEP_HZ) {
                    g_fo_acc -= (float)PSP_SAS_SAMPLE_RATE / FO_STEP_HZ;
                    g_fo += FO_SPEED;
                    if (g_fo > 255) break;
                }
                if (g_fo > 255) { g_gain = 0.0f; g_fo = 0; mmd_silence(&g_mmd, &g_out); silence_all(); g_playing = 0; g_fading = 0; }
                else g_gain = (float)(256 - g_fo) / 256.0f;
            }
        }
        t1 = plat_time_us();
        __sceSasCore(&g_core, g_mix[side]);
        t2 = plat_time_us();
        {                                                       /* measure what SAS produced, once per second */
            static u32 grains, clipped, zc, nsamp, peak;
            static int last = 0;
            s16 *m = g_mix[side];
            int k, act = 0;
            sceKernelDcacheInvalidateRange(m, sizeof(s16) * GRAIN * 2);
            for (k = 0; k < GRAIN * 2; k += 2) {
                int a = m[k] < 0 ? -m[k] : m[k];
                if (a > (int)peak) peak = (u32)a;
                if (a >= 32700) clipped++;
                if ((m[k] < 0) != (last < 0)) zc++;
                last = m[k]; nsamp++;
            }
            if (++grains >= 172) {
                for (k = 0; k < NVOICES; k++) if (g_vo[k].busy) act++;
                if (g_playing) plog("sas: out peak=%u clipped=%u zcr=%u/1000 voices=%d dropped=%u steals=%u folds=%u", (unsigned)peak, (unsigned)clipped, (unsigned)(zc * 1000 / (nsamp ? nsamp : 1)), act, (unsigned)g_dropped, (unsigned)g_steals, (unsigned)g_folds);
                grains = clipped = zc = nsamp = peak = 0;
            }
        }
        {
            u32 ef = __sceSasGetEndFlag(&g_core);               /* valid after the synthesis call */
            for (i = 0; i < NVOICES; i++) if (g_vo[i].busy && PSP_SAS_GET_FLAG_AT(ef, i)) g_vo[i].busy = 0;
        }
        /* The music fade used to be the output volume; that also muted the effects (and g_gain stays 0 after a fade until the next
         * PLAY). Now the fade scales the SAS block on the CPU and MUSIC(6,n) effects (PM2EFC.EFC through the FM synth) are added
         * after it, so the output volume is always full. */
        if (g_gain < 1.0f || pmd_effect_busy()) {
            s16 *b = g_mix[side];
            sceKernelDcacheInvalidateRange(b, sizeof(s16) * GRAIN * 2);
            if (g_gain < 1.0f) for (i = 0; i < GRAIN * 2; i++) b[i] = (s16)((float)b[i] * g_gain);
            pmd_effect_add(b, GRAIN);
            sceKernelDcacheWritebackRange(b, sizeof(s16) * GRAIN * 2);
        }
        vol = PSP_AUDIO_VOLUME_MAX;
        sceAudioOutputPannedBlocking(g_audio_ch, vol, vol, g_mix[side]);
        t3 = plat_time_us();
        perf_sas(t1 - t0, t2 - t1, t3 - t2);          /* the SAS thread is not part of the main-thread total */
        side ^= 1;
    }
    /* let the cut-off voices finish their release before SAS is left alone (nothing keeps sounding into the next open) */
    if (g_playing) mmd_silence(&g_mmd, &g_out);
    silence_all();
    for (i = 0; i < 24; i++) {
        __sceSasCore(&g_core, g_mix[side]);
        sceAudioOutputPannedBlocking(g_audio_ch, 0, 0, g_mix[side]);
        side ^= 1;
    }
    g_running = 0;
    sceKernelExitThread(0);
    return 0;
}

/* ------------------------------------------------------------------------------------------------ interface */

int gm_available(void) { return 1; }
int gm_enabled(void)   { return g_thread >= 0 && g_running; }
int gm_playing(void)   { return gm_enabled() && g_playing && mmd_active(&g_mmd); }

int gm_open(void)
{
    int i;
    if (g_thread >= 0) return 0;
    if (bank_load() != 0) return -1;
    if (sas_start() != 0) return -1;
    memset(g_vo, 0, sizeof(g_vo));
    for (i = 0; i < 16; i++) chan_reset(&g_ch[i]);
    memset(&g_mmd, 0, sizeof(g_mmd));
    g_playing = g_fading = 0; g_gain = 1.0f; g_fo = 0; g_fo_acc = 0.0f; g_cmd = CMD_NONE; g_quit = 0; g_tick = 0;
    memset(g_mix, 0, sizeof(g_mix));
    g_audio_ch = sceAudioChReserve(PSP_AUDIO_NEXT_CHANNEL, GRAIN, PSP_AUDIO_FORMAT_STEREO);
    if (g_audio_ch < 0) { plog("sas: no audio channel 0x%08X", (unsigned)g_audio_ch); return -1; }
    g_thread = sceKernelCreateThread("pm2_sas", audio_thread, THREAD_PRIO, 0x8000, PSP_THREAD_ATTR_USER, NULL);
    if (g_thread < 0) { plog("sas: thread 0x%08X", (unsigned)g_thread); sceAudioChRelease(g_audio_ch); g_audio_ch = -1; g_thread = -1; return -1; }
    sceKernelStartThread(g_thread, 0, NULL);
    for (i = 0; i < 100 && !g_running; i++) sceKernelDelayThread(1000);
    return 0;
}

void gm_close(void)
{
    if (g_thread < 0) return;
    g_quit = 1;                                         /* the thread ends itself; it is never terminated from outside */
    sceKernelWaitThreadEnd(g_thread, NULL);
    sceKernelDeleteThread(g_thread);
    g_thread = -1;
    sceAudioChRelease(g_audio_ch);
    g_audio_ch = -1;
    free(g_song); g_song = NULL;
    g_playing = 0;
}

static int post(int cmd)
{
    int i;
    if (!gm_enabled()) return -1;
    for (i = 0; i < 200 && g_cmd != CMD_NONE; i++) sceKernelDelayThread(1000);
    g_cmd = cmd;
    return 0;
}

void gm_play(int n)
{
    char name[16];
    u32 size = 0;
    u8 *d;
    int i;
    if (!gm_enabled()) return;
    if (n >= 1 && n <= 31) snprintf(name, sizeof(name), "G%d.MMD", n);
    else if (n >= 1001 && n <= 1007) snprintf(name, sizeof(name), "B%dG.MMD", n - 1000);
    else return;
    d = fs_read(name, &size);
    if (!d) { plog("sas: %s not found", name); gm_stop(); return; }
    for (i = 0; i < 200 && g_cmd != CMD_NONE; i++) sceKernelDelayThread(1000);
    g_req_data = d; g_req_size = size;
    g_cmd = CMD_PLAY;
}

void gm_stop(void) { post(CMD_STOP); }
void gm_fade(void) { post(CMD_FADE); }
