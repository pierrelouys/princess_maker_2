/* gm.c - General MIDI music as a software synthesizer behind the interface of gm.h; used by every target without the PSP's hardware
 * synthesizer (the PSP builds psp/src/sas.c instead and does not compile this file).
 *
 * Bank: PM2GM.PHD / PM2GM.PBD, read exactly like psp/src/sas.c does (same layout, tools/sf2_to_phd.py): tones have a note
 * range, a waveform, volume 0..4096, pan, centre note and detune, and the envelope as times (attack ms, decay ms to the
 * sustain level, sustain permille, release ms from full level). The ADPCM is the PSX / SAS form (filters 60/64, 115/64 -
 * 52/64, 98/64 - 55/64, 122/64 - 60/64; block header byte 0 = filter << 4 | shift, byte 1 = loop flag 6 start / 3 end /
 * 7 end of playback) and is decoded with the inverse of the encoder in sf2_to_phd.py.
 * Channel handling and the MUSIC(2) fade are the same as sas.c (fade value f, FO_SPEED 3, 7 steps per second).
 * Deviations from sas.c: no reverb; pitch by linear interpolation; the envelope is linear in amplitude.
 * Everything runs inside gm_mix() on the audio callback's thread; the game thread only queues commands.
 */
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "gm.h"
#include "mmd.h"
#include "fs.h"
#include "log.h"
#include "platform.h"
#include "pmd.h"
#include "settings.h"

#define NVOICES     48
#define MAX_LAYERS  4
#define GRAIN       256
#define MASTER      0.45f
#define FO_SPEED    3
#define FO_STEP_HZ  7.0f
#define STOP_MS     20
#define MAX_BEND_ST 24
#define BANK_PHD    (g_set.bank ? "PM2GM2.PHD" : "PM2GM.PHD")     /* Settings > Bank */
#define BANK_PBD    (g_set.bank ? "PM2GM2.PBD" : "PM2GM.PBD")
#define RATE        ((float)MMD_RATE)

/* ------------------------------------------------------------------------------------------------ the bank */

typedef struct { s16 *pcm; u32 n, ls, le, fs; u8 loop; } Wave;
typedef struct { u16 lo, hi, wave, vol; u8 pan, center; signed char cdet; u16 att, dec, rel, sus; } Tone;

static u8   *g_phd;
static Wave *g_wave;
static Tone *g_tone;
static u32   g_nwave, g_ntone;
static u32   g_prog_off[128];
static u32   g_drum_off;

static u32 rd32(const u8 *p) { return (u32)p[0] | ((u32)p[1] << 8) | ((u32)p[2] << 16) | ((u32)p[3] << 24); }

static void wave_decode(Wave *w, const u8 *a, u32 size, int loop, u32 fs)
{
    static const int C0[5] = { 0, 60, 115, 98, 122 }, C1[5] = { 0, 0, -52, -55, -60 };
    u32 nb = size / 16, b, i, out = 0;
    int s1 = 0, s2 = 0;
    memset(w, 0, sizeof(*w));
    w->fs = fs; w->loop = (u8)loop;
    w->pcm = (s16 *)malloc(sizeof(s16) * 28 * (nb ? nb : 1));
    if (!w->pcm) return;
    for (b = 0; b < nb; b++) {
        const u8 *blk = a + 16 * b;
        int f = blk[0] >> 4, sh = blk[0] & 15, flag = blk[1];
        if (f > 4) f = 0;
        if (flag == 7 && !(loop && b + 1 < nb)) break;        /* the extra end-of-playback block of a one-shot */
        if (loop && flag == 6) w->ls = out;
        for (i = 0; i < 28; i++) {
            int q = (blk[2 + i / 2] >> ((i & 1) * 4)) & 15, v;
            if (q > 7) q -= 16;
            v = ((s1 * C0[f] + s2 * C1[f] + 32) >> 6) + q * (1 << (12 - (sh > 12 ? 12 : sh)));
            v = v < -32768 ? -32768 : v > 32767 ? 32767 : v;
            s2 = s1; s1 = v;
            w->pcm[out++] = (s16)v;
        }
        if (loop && flag == 3) { w->le = out; break; }
    }
    w->n = out;
    if (loop && (w->le <= w->ls || w->le > w->n)) w->le = w->n;
    if (loop && w->le < w->ls + 4) w->loop = 0;
}

static int bank_load(void)
{
    u32 n = 0, m = 0, i, po, to, vo, dr;
    u8 *f, *b;
    if (g_wave) return 0;
    f = fs_read_loose(BANK_PHD, &n);
    if (!f) { plog("gm: %s not found", BANK_PHD); return -1; }
    b = fs_read_loose(BANK_PBD, &m);
    if (!b) { plog("gm: %s not found", BANK_PBD); free(f); return -1; }
    if (n < 64 || memcmp(f, "PPHD", 4) != 0 || rd32(f + 8) != 0x00010000) { plog("gm: bad %s", BANK_PHD); free(f); free(b); return -1; }
    po = rd32(f + 16); to = rd32(f + 20); vo = rd32(f + 24); dr = rd32(f + 28);
    if (po + 8 + 24 + 128 * 4 > n || to + 32 > n || vo + 32 > n || dr + 8 > n ||
        memcmp(f + po, "PPPG", 4) || memcmp(f + to, "PPTN", 4) || memcmp(f + vo, "PPVA", 4) || memcmp(f + dr, "PPDR", 4)) {
        plog("gm: bad attributes in %s", BANK_PHD); free(f); free(b); return -1;
    }
    g_nwave = rd32(f + vo + 20) + 1;
    g_ntone = rd32(f + to + 20) + 1;
    if (vo + 32 + 16ull * g_nwave > n || to + 32 + 96ull * g_ntone > n) { plog("gm: bad sizes in %s", BANK_PHD); free(f); free(b); return -1; }
    g_wave = (Wave *)calloc(g_nwave, sizeof(Wave));
    g_tone = (Tone *)calloc(g_ntone, sizeof(Tone));
    if (!g_wave || !g_tone) { plog("gm: out of memory for the bank"); free(g_wave); free(g_tone); g_wave = NULL; g_tone = NULL; free(f); free(b); return -1; }
    for (i = 0; i < g_nwave; i++) {
        const u8 *r = f + vo + 32 + 16 * i;
        u32 off = rd32(r), fs = rd32(r + 4), size = rd32(r + 8);
        if ((u64)off + size > m || (size & 15) || fs == 0) continue;
        wave_decode(&g_wave[i], b + off, size, (int)(rd32(r + 12) & 1), fs);
    }
    for (i = 0; i < g_ntone; i++) {
        const u8 *r = f + to + 32 + 96 * i;
        Tone *t = &g_tone[i];
        t->wave = (u16)rd32(r); t->lo = (u16)rd32(r + 16); t->hi = (u16)rd32(r + 20);
        t->vol = (u16)rd32(r + 32); t->pan = (u8)rd32(r + 36);
        t->center = (u8)rd32(r + 48); t->cdet = (signed char)(s32)rd32(r + 52);
        t->att = (u16)(rd32(r + 80) & 0xFFFF); t->dec = (u16)(rd32(r + 80) >> 16);
        t->rel = (u16)(rd32(r + 84) & 0xFFFF); t->sus = (u16)(rd32(r + 84) >> 16);
        if (t->wave >= g_nwave) t->wave = 0;
    }
    for (i = 0; i < 128; i++) g_prog_off[i] = rd32(f + po + 32 + 4 * i);
    g_drum_off = dr + 8;
    g_phd = f;
    free(b);
    plog("gm: bank loaded, %u waveforms, %u tones (decoded to PCM)", (unsigned)g_nwave, (unsigned)g_ntone);
    return 0;
}

static void bank_free(void)
{
    u32 i;
    if (g_wave) for (i = 0; i < g_nwave; i++) free(g_wave[i].pcm);
    free(g_wave); free(g_tone); free(g_phd);
    g_wave = NULL; g_tone = NULL; g_phd = NULL; g_nwave = g_ntone = 0;
}

static int find_tones(u32 poff, int note, int *idx)
{
    u32 cnt, i;
    int n = 0;
    if (poff == 0xFFFFFFFFu || poff + 16 > 0x7FFFFFFFu) return 0;
    cnt = rd32(g_phd + poff);
    for (i = 0; i < cnt && n < MAX_LAYERS; i++) {
        u32 ti = rd32(g_phd + poff + 16 + 4 * i);
        if (ti >= g_ntone) continue;
        if (note >= g_tone[ti].lo && note <= g_tone[ti].hi && g_wave[g_tone[ti].wave].n > 1) idx[n++] = (int)ti;
    }
    return n;
}

/* ------------------------------------------------------------------------------------------------ voices */

enum { ST_ATT = 0, ST_DEC, ST_SUS, ST_REL };
typedef struct { u8 busy, held, ch, note, vel, stage; u16 tone; u32 age; double pos; float env, rel_step; } Voice;
typedef struct { u8 prog, vol, expr, pan, sus, rpn_hi, rpn_lo, range; int bend; } Chan;

static Voice g_vo[NVOICES];
static Chan  g_ch[16];
static u32   g_tick;

static void chan_reset(Chan *c)
{
    c->prog = 0; c->vol = 100; c->expr = 127; c->pan = 64; c->sus = 0; c->rpn_hi = c->rpn_lo = 127; c->range = 2; c->bend = 8192;
}

static void voice_off(int i, int ms)
{
    Voice *v = &g_vo[i];
    if (!v->busy || v->stage == ST_REL) return;
    if (ms <= 0) ms = g_tone[v->tone].rel;
    v->rel_step = 1.0f / ((float)(ms < 1 ? 1 : ms) * RATE / 1000.0f);
    v->stage = ST_REL;
    v->held = 0;
}

static int voice_alloc(void)
{
    int i, best = -1;
    u32 bage = 0xFFFFFFFFu;
    for (i = 0; i < NVOICES; i++) if (!g_vo[i].busy) return i;
    for (i = 0; i < NVOICES; i++) if (g_vo[i].stage == ST_REL && g_vo[i].age < bage) { bage = g_vo[i].age; best = i; }
    if (best < 0) for (i = 0; i < NVOICES; i++) if (g_vo[i].age < bage) { bage = g_vo[i].age; best = i; }
    return best;
}

static void silence_all(void) { int i; for (i = 0; i < NVOICES; i++) voice_off(i, STOP_MS); }

static void ev_note_off(int ch, int note)
{
    int i;
    if (ch == 9) return;                            /* drums play out */
    for (i = 0; i < NVOICES; i++)
        if (g_vo[i].busy && g_vo[i].stage != ST_REL && g_vo[i].ch == ch && g_vo[i].note == note) {
            if (g_ch[ch].sus) g_vo[i].held = 1; else voice_off(i, 0);
        }
}

static void ev_note_on(int ch, int note, int vel)
{
    int idx[MAX_LAYERS], n, k;
    if (ch < 0 || ch > 15) return;
    if (vel <= 0) { ev_note_off(ch, note); return; }
    n = find_tones(ch == 9 ? g_drum_off : g_prog_off[g_ch[ch].prog], note, idx);
    if (!n) return;
    if (ch != 9) { int i; for (i = 0; i < NVOICES; i++) if (g_vo[i].busy && g_vo[i].stage != ST_REL && g_vo[i].ch == ch && g_vo[i].note == note) voice_off(i, 5); }
    for (k = 0; k < n; k++) {
        int i = voice_alloc();
        Voice *v;
        if (i < 0) break;
        v = &g_vo[i];
        memset(v, 0, sizeof(*v));
        v->busy = 1; v->ch = (u8)ch; v->note = (u8)note; v->vel = (u8)vel; v->tone = (u16)idx[k]; v->age = ++g_tick;
        v->stage = g_tone[idx[k]].att <= 1 ? ST_DEC : ST_ATT;
        v->env = v->stage == ST_DEC ? 1.0f : 0.0f;
    }
}

static void ev_program(int ch, int prog) { if (ch >= 0 && ch < 16) g_ch[ch].prog = (u8)(prog & 127); }

static void ev_control(int ch, int cc, int val)
{
    Chan *c;
    int i;
    if (ch < 0 || ch > 15) return;
    c = &g_ch[ch];
    switch (cc) {
    case 7:   c->vol = (u8)val; break;
    case 10:  c->pan = (u8)val; break;
    case 11:  c->expr = (u8)val; break;
    case 64:
        c->sus = val >= 64;
        if (!c->sus) for (i = 0; i < NVOICES; i++) if (g_vo[i].busy && g_vo[i].ch == ch && g_vo[i].held) voice_off(i, 0);
        break;
    case 101: c->rpn_hi = (u8)val; break;
    case 100: c->rpn_lo = (u8)val; break;
    case 6:   if (c->rpn_hi == 0 && c->rpn_lo == 0) c->range = (u8)(val > MAX_BEND_ST ? MAX_BEND_ST : val); break;
    case 120: for (i = 0; i < NVOICES; i++) if (g_vo[i].busy && g_vo[i].ch == ch) voice_off(i, STOP_MS); break;
    case 123: for (i = 0; i < NVOICES; i++) if (g_vo[i].busy && g_vo[i].ch == ch) voice_off(i, 0); break;
    case 121: { u8 p = c->prog; chan_reset(c); c->prog = p; } break;
    default: break;
    }
}

static void ev_bend(int ch, int val) { if (ch >= 0 && ch < 16) g_ch[ch].bend = val; }

static const MmdOut g_out = { ev_note_on, ev_note_off, ev_program, ev_control, ev_bend };

/* one voice, n frames, added into acc (interleaved float stereo) */
static void voice_mix(Voice *v, float *acc, int n)
{
    const Tone *t = &g_tone[v->tone];
    const Wave *w = &g_wave[t->wave];
    const Chan *c = &g_ch[v->ch];
    float a = (float)v->vel / 127.0f, cv = (float)c->vol / 127.0f, ce = (float)c->expr / 127.0f, p, gl, gr, step;
    float sl = t->sus >= 1000 || t->dec == 0 ? 1.0f : (float)t->sus / 1000.0f;
    float att = 1.0f / ((float)(t->att < 1 ? 1 : t->att) * RATE / 1000.0f);
    float dec = t->dec ? (1.0f - sl) / ((float)t->dec * RATE / 1000.0f) : 0.0f;
    int pan = t->pan + (c->pan - 64), i;
    pan = pan < 0 ? 0 : (pan > 127 ? 127 : pan);
    p = (float)pan / 127.0f * 1.5707963f;
    a = a * a * cv * cv * ce * ce * ((float)t->vol / 4096.0f) * MASTER;
    gl = a * cosf(p); gr = a * sinf(p);
    {
        float bend = (float)(c->bend - 8192) / 8192.0f * (float)c->range;
        float st = (float)((int)v->note - (int)t->center) - (float)t->cdet / 100.0f + bend;
        step = (float)w->fs / RATE * exp2f(st / 12.0f);
    }
    /* dec above is the fall per sample for the whole decay time given as "time to the sustain level" */
    if (t->dec) dec = (1.0f - sl) / ((float)t->dec * RATE / 1000.0f);
    for (i = 0; i < n; i++) {
        u32 ip = (u32)v->pos;
        float fr, s;
        if (ip + 1 >= w->n) {
            if (!w->loop) { v->busy = 0; return; }
        }
        {
            u32 i1 = ip + 1;
            if (w->loop && i1 >= w->le) i1 = w->ls + (i1 - w->le);
            if (i1 >= w->n) i1 = w->n - 1;
            fr = (float)(v->pos - (double)ip);
            s = (float)w->pcm[ip] + ((float)w->pcm[i1] - (float)w->pcm[ip]) * fr;
        }
        switch (v->stage) {
        case ST_ATT: v->env += att; if (v->env >= 1.0f) { v->env = 1.0f; v->stage = ST_DEC; } break;
        case ST_DEC: v->env -= dec; if (v->env <= sl) { v->env = sl; v->stage = ST_SUS; } break;
        case ST_REL: v->env -= v->rel_step; if (v->env <= 0.0f) { v->busy = 0; return; } break;
        default: break;
        }
        s *= v->env * (1.0f / 32768.0f);
        acc[2 * i] += s * gl; acc[2 * i + 1] += s * gr;
        v->pos += step;
        if (w->loop && v->pos >= (double)w->le) v->pos -= (double)(w->le - w->ls);
    }
}

/* ------------------------------------------------------------------------------------------------ commands and mixing */

enum { CMD_PLAY = 1, CMD_STOP, CMD_FADE };
#define QN 8
typedef struct { int cmd; u8 *data; u32 size; } Cmd;

static Cmd           g_q[QN];
static volatile int  g_qh, g_qt;        /* game thread writes g_qh, the callback reads up to it */
static volatile int  g_on;
static Mmd           g_mmd;
static u8           *g_song;
static int           g_playing, g_fading, g_fo;
static float         g_gain = 1.0f, g_fo_acc;

static void do_cmds(void)
{
    while (g_qt != g_qh) {
        Cmd c = g_q[g_qt % QN];
        g_qt++;
        if (c.cmd == CMD_PLAY) {
            int i;
            if (g_playing) mmd_silence(&g_mmd, &g_out);
            silence_all();
            g_playing = 0;
            free(g_song); g_song = NULL;
            for (i = 0; i < 16; i++) chan_reset(&g_ch[i]);
            if (c.data && mmd_load(&g_mmd, c.data, c.size) == 0) { g_song = c.data; g_playing = 1; g_fading = 0; g_gain = 1.0f; g_fo = 0; g_fo_acc = 0.0f; }
            else { free(c.data); plog("gm: song would not load"); }
        } else if (c.cmd == CMD_STOP) {
            if (g_playing) mmd_silence(&g_mmd, &g_out);
            silence_all();
            g_playing = 0;
        } else if (c.cmd == CMD_FADE) {
            if (g_playing && !g_fading) { g_fading = 1; g_fo = 0; g_fo_acc = 0.0f; }
        }
    }
}

void gm_mix(s16 *out, int frames)
{
    int done = 0;
    do_cmds();
    while (done < frames) {
        float acc[GRAIN * 2];
        int n = frames - done > GRAIN ? GRAIN : frames - done, i;
        memset(acc, 0, sizeof(float) * 2 * (size_t)n);
        if (g_playing) {
            mmd_run(&g_mmd, n, &g_out);
            if (g_fading) {
                g_fo_acc += (float)n;
                while (g_fo_acc >= RATE / FO_STEP_HZ) {
                    g_fo_acc -= RATE / FO_STEP_HZ;
                    g_fo += FO_SPEED;
                    if (g_fo > 255) break;
                }
                if (g_fo > 255) { g_gain = 0.0f; g_fo = 0; mmd_silence(&g_mmd, &g_out); silence_all(); g_playing = 0; g_fading = 0; }
                else g_gain = (float)(256 - g_fo) / 256.0f;
            }
        }
        for (i = 0; i < NVOICES; i++) if (g_vo[i].busy) voice_mix(&g_vo[i], acc, n);
        for (i = 0; i < n * 2; i++) {
            float x = acc[i] * g_gain * 32767.0f;
            out[2 * done + i] = (s16)(x > 32767.0f ? 32767.0f : x < -32768.0f ? -32768.0f : x);
        }
        pmd_effect_add(out + 2 * done, n);          /* MUSIC(6,n) effects (PM2EFC.EFC) through the FM synth, after the fade */
        done += n;
    }
}

/* ------------------------------------------------------------------------------------------------ interface */

int gm_available(void) { return 1; }
int gm_enabled(void)   { return g_on; }
int gm_playing(void)   { return g_on && g_playing && mmd_active(&g_mmd); }

int gm_open(void)
{
    int i;
    if (g_on) return 0;
    if (bank_load() != 0) return -1;
    memset(g_vo, 0, sizeof(g_vo));
    for (i = 0; i < 16; i++) chan_reset(&g_ch[i]);
    memset(&g_mmd, 0, sizeof(g_mmd));
    g_playing = g_fading = 0; g_gain = 1.0f; g_fo = 0; g_fo_acc = 0.0f; g_qh = g_qt = 0; g_tick = 0;
    g_song = NULL;
    pmd_effect_external(1);
    g_on = 1;
    if (plat_audio_open() != 0) { g_on = 0; bank_free(); plog("gm: no audio device"); return -1; }
    return 0;
}

void gm_close(void)
{
    if (!g_on) return;
    g_on = 0;                                       /* the callback falls back to pmd_mix() */
    plat_audio_close();
    g_playing = 0;
    free(g_song); g_song = NULL;
    bank_free();
}

static void post(int cmd, u8 *data, u32 size)
{
    int tries;
    for (tries = 0; tries < 200 && g_qh - g_qt >= QN; tries++) plat_sleep_us(2000);
    if (g_qh - g_qt >= QN) { free(data); return; }
    g_q[g_qh % QN].cmd = cmd; g_q[g_qh % QN].data = data; g_q[g_qh % QN].size = size;
    g_qh++;
}

void gm_play(int n)
{
    char name[16];
    u32 size = 0;
    u8 *d;
    if (!g_on) return;
    if (n >= 1 && n <= 31) snprintf(name, sizeof(name), "G%d.MMD", n);
    else if (n >= 1001 && n <= 1007) snprintf(name, sizeof(name), "B%dG.MMD", n - 1000);
    else return;
    d = fs_read(name, &size);
    if (!d) { plog("gm: %s not found", name); gm_stop(); return; }
    post(CMD_PLAY, d, size);
}

void gm_stop(void) { if (g_on) post(CMD_STOP, NULL, 0); }
void gm_fade(void) { if (g_on) post(CMD_FADE, NULL, 0); }
