/* sasb.c - sceSasCore backend for the MMD General MIDI sequences. See sasb.h. */
#include "sasb.h"
#include "mmd.h"
#include "fs.h"
#include "log.h"

#ifndef PSP

int  sasb_available(void) { return 0; }
int  sasb_open(void)      { return -1; }
void sasb_close(void)     { }
int  sasb_enabled(void)   { return 0; }
void sasb_play(int n)     { (void)n; }
void sasb_stop(void)      { }
void sasb_fade(void)      { }
int  sasb_playing(void)   { return 0; }

#else /* PSP */

#include <math.h>
#include <malloc.h>
#include <pspkernel.h>
#include <pspaudio.h>
#include <psputility.h>
#include <pspsascore.h>

#define GRAIN      PSP_SAS_GRAIN_SIZE         /* 256 frames = 5.8 ms per mixer pass */
#define NVOICES    PSP_SAS_VOICES_MAX
#define MASTER     0.45f                      /* headroom for many voices */
#define FADE_SECS  1.5f
#define ENV_MAX    PSP_SAS_ENVELOPE_HEIGHT_MAX
#define MAX_LAYERS 2                          /* voices one note may start (SoundFont layers) */
#define BANK_NAME  "PM2GM.BNK"

/* ------------------------------------------------------------------------------------------------ instrument bank
 * PM2GM.BNK is made from TimGM6mb.sf2 by tools/sf2_to_bank.py (layout described there): 129 presets (GM programs
 * 0..127 and the standard drum kit as preset 128), regions with key/velocity ranges, 16-bit mono PCM samples that are
 * already cut at their loop end, and per region tuning, gain, pan and a volume envelope. */

typedef struct { u32 off, len, loop, rate; } BSamp;
typedef struct { u8 klo, khi, vlo, vhi; u16 samp; u8 root, excl; s16 cents; u16 gain; s8 pan; u8 sus; u16 att, dec, rel; } BReg;

static BSamp *g_bs;
static BReg  *g_br;
static u32    g_pstart[130];
static u32    g_nreg;
static u8    *g_pcm;
static int    g_bank_ok = -1;          /* -1 not checked, 0 missing, 1 present (file exists; loaded by the SAS thread) */

static u32 rd32(const u8 *p) { return (u32)p[0] | ((u32)p[1] << 8) | ((u32)p[2] << 16) | ((u32)p[3] << 24); }
static int rd16(const u8 *p) { return p[0] | (p[1] << 8); }

static int bank_load(void)
{
    u32 n = 0, ns, nr, boff, bsz, o, i;
    u8 *f;
    if (g_pcm) return 0;
    f = fs_read_loose(BANK_NAME, &n);
    if (!f) { plog("sasb: %s not found", BANK_NAME); return -1; }
    if (n < 544 || memcmp(f, "PM2G", 4) != 0 || rd32(f + 4) != 1) { plog("sasb: bad bank header"); free(f); return -1; }
    ns = rd32(f + 8); nr = rd32(f + 12); boff = rd32(f + 16); bsz = rd32(f + 20);
    o = 24 + 130 * 4;
    if ((uint64_t)o + 16ull * ns + 24ull * nr > boff || (uint64_t)boff + bsz > n) { plog("sasb: bad bank sizes"); free(f); return -1; }
    for (i = 0; i < 130; i++) g_pstart[i] = rd32(f + 24 + 4 * i);
    g_bs = (BSamp *)malloc(sizeof(BSamp) * (ns ? ns : 1));
    g_br = (BReg *)malloc(sizeof(BReg) * (nr ? nr : 1));
    g_pcm = (u8 *)memalign(64, bsz ? bsz : 64);
    if (!g_bs || !g_br || !g_pcm) { plog("sasb: out of memory for the bank"); free(f); free(g_bs); free(g_br); free(g_pcm); g_bs = NULL; g_br = NULL; g_pcm = NULL; return -1; }
    for (i = 0; i < ns; i++) {
        const u8 *r = f + o + 16 * i;
        g_bs[i].off = rd32(r); g_bs[i].len = rd32(r + 4); g_bs[i].loop = rd32(r + 8); g_bs[i].rate = rd32(r + 12);
        if ((uint64_t)g_bs[i].off + 2ull * g_bs[i].len > bsz) g_bs[i].len = 0;
    }
    o += 16 * ns;
    for (i = 0; i < nr; i++) {
        const u8 *r = f + o + 24 * i;
        BReg *g = &g_br[i];
        g->klo = r[0]; g->khi = r[1]; g->vlo = r[2]; g->vhi = r[3];
        g->samp = (u16)rd16(r + 4); g->root = r[6]; g->excl = r[7];
        g->cents = (s16)rd16(r + 8); g->gain = (u16)rd16(r + 10); g->pan = (s8)r[12]; g->sus = r[13];
        g->att = (u16)rd16(r + 14); g->dec = (u16)rd16(r + 16); g->rel = (u16)rd16(r + 18);
        if (g->samp >= ns) g->samp = 0;
    }
    g_nreg = nr;
    memcpy(g_pcm, f + boff, bsz);
    free(f);
    sceKernelDcacheWritebackInvalidateAll();     /* the SAS reads RAM directly: push the samples out of the CPU cache */
    plog("sasb: bank loaded, %u samples, %u regions, %u bytes of PCM", (unsigned)ns, (unsigned)nr, (unsigned)bsz);
    return 0;
}

/* regions that sound for (preset, note, velocity): up to max of them; if none covers the note, the nearest one */
static int find_regions(int preset, int note, int vel, const BReg **out, int max)
{
    u32 i, a = g_pstart[preset], b = g_pstart[preset + 1];
    int n = 0, bestd = 1000;
    const BReg *best = NULL;
    for (i = a; i < b && n < max; i++) {
        const BReg *r = &g_br[i];
        if (note >= r->klo && note <= r->khi && vel >= r->vlo && vel <= r->vhi) out[n++] = r;
    }
    if (n) return n;
    for (i = a; i < b; i++) {
        const BReg *r = &g_br[i];
        int d = note < r->klo ? r->klo - note : (note > r->khi ? note - r->khi : 0);
        if (vel >= r->vlo && vel <= r->vhi && d < bestd) { bestd = d; best = r; }
    }
    if (best) out[n++] = best;
    return n;
}

/* ------------------------------------------------------------------------------------------------ SAS state */

static SceSasCore g_core __attribute__((aligned(64)));
static s16 g_mix[GRAIN * 4] __attribute__((aligned(64)));
static int g_inited;

typedef struct { int used, ch, note, drum, released, vel, phase; float env, relfrom; u32 age; const BReg *reg; const BSamp *smp; } Voice;
/* phase: 0 attack, 1 decay, 2 sustain, 3 release, 4 keyed off (waiting for the voice to end) */
static Voice g_vo[NVOICES];
static u32 g_age;

static int g_vol[16], g_expr[16], g_pan[16], g_prog[16], g_bend[16], g_brange[16], g_rpn[16];

static void voice_volume(int v)
{
    const Voice *vo = &g_vo[v];
    float g, p, l, r;
    int il, ir, is;
    g = (float)vo->vel / 127.0f;
    g = g * sqrtf(g);
    g *= (float)g_vol[vo->ch] / 127.0f * (float)g_vol[vo->ch] / 127.0f;
    g *= (float)g_expr[vo->ch] / 127.0f * (float)g_expr[vo->ch] / 127.0f;
    g *= (float)vo->reg->gain / 1000.0f;
    g *= vo->env;                                        /* software envelope, see env_step() */
    p = (float)g_pan[vo->ch] / 127.0f + (float)vo->reg->pan / 63.0f * 0.5f;
    if (p < 0.0f) p = 0.0f;
    if (p > 1.0f) p = 1.0f;
    p *= 1.5707963f;
    l = cosf(p) * 1.4142f; r = sinf(p) * 1.4142f;
    if (l > 1.0f) l = 1.0f;
    if (r > 1.0f) r = 1.0f;
    il = (int)(g * l * MASTER * (float)PSP_SAS_VOLUME_MAX);
    ir = (int)(g * r * MASTER * (float)PSP_SAS_VOLUME_MAX);
    is = 0;                                              /* no reverb */
    if (il > PSP_SAS_VOLUME_MAX) il = PSP_SAS_VOLUME_MAX;
    if (ir > PSP_SAS_VOLUME_MAX) ir = PSP_SAS_VOLUME_MAX;
    __sceSasSetVolume(&g_core, v, il, ir, is, is);
}

static int voice_alloc(void)
{
    int i, best = 0;
    u32 oldest = 0xFFFFFFFFu;
    for (i = 0; i < NVOICES; i++) if (!g_vo[i].used) return i;
    for (i = 0; i < NVOICES; i++) if (g_vo[i].released && g_vo[i].age < oldest) { oldest = g_vo[i].age; best = i; }
    if (oldest == 0xFFFFFFFFu)
        for (i = 0; i < NVOICES; i++) if (g_vo[i].age < oldest) { oldest = g_vo[i].age; best = i; }
    return best;
}

static int voice_pitch(const Voice *vo)
{
    float cents = (float)((vo->note - vo->reg->root) * 100 + vo->reg->cents);
    float ratio;
    int p;
    cents += (float)(g_bend[vo->ch] - 8192) / 8192.0f * (float)g_brange[vo->ch] * 100.0f;
    ratio = (float)vo->smp->rate / (float)PSP_SAS_SAMPLE_RATE * powf(2.0f, cents / 1200.0f);
    p = (int)(ratio * (float)PSP_SAS_PITCH_BASE + 0.5f);
    return p < PSP_SAS_PITCH_MIN ? PSP_SAS_PITCH_MIN : (p > PSP_SAS_PITCH_MAX ? PSP_SAS_PITCH_MAX : p);
}

/* The SAS envelope is only used the way the SDK sample uses it (instant attack, direct release); the real envelope is
 * done here, once per mixer pass, through the voice volume. That keeps it independent of the SAS rate units. */
static void voice_release(int i)
{
    Voice *vo = &g_vo[i];
    if (!vo->used || vo->released) return;
    vo->released = 1;
    vo->phase = 3;
    vo->relfrom = vo->env > 0.001f ? vo->env : 0.001f;
}

static void env_step(void)
{
    const float dt = (float)GRAIN * 1000.0f / (float)PSP_SAS_SAMPLE_RATE;
    int i;
    for (i = 0; i < NVOICES; i++) {
        Voice *vo = &g_vo[i];
        float sus, prev;
        if (!vo->used || vo->phase >= 4) continue;
        prev = vo->env;
        sus = (float)vo->reg->sus / 100.0f;
        if (vo->phase == 0) {
            if ((float)vo->reg->att <= dt) vo->env = 1.0f; else vo->env += dt / (float)vo->reg->att;
            if (vo->env >= 1.0f) { vo->env = 1.0f; vo->phase = 1; }
        } else if (vo->phase == 1) {
            if (vo->env > sus) {
                if ((float)vo->reg->dec <= dt) vo->env = sus; else vo->env -= (1.0f - sus) * dt / (float)vo->reg->dec;
                if (vo->env <= sus) { vo->env = sus; vo->phase = 2; }
            } else {
                vo->phase = 2;
            }
        } else if (vo->phase == 3) {
            float rel = vo->reg->rel < 12 ? 12.0f : (float)vo->reg->rel;
            vo->env -= vo->relfrom * dt / rel;
            if (vo->env <= 0.002f) {
                vo->env = 0.0f;
                vo->phase = 4;
                voice_volume(i);
                __sceSasSetKeyOff(&g_core, i);
                continue;
            }
        }
        if (vo->env != prev) voice_volume(i);
    }
}

/* --- MmdOut --- */

static void o_note_on(int ch, int note, int vel)
{
    const BReg *rs[MAX_LAYERS];
    int n, k, drum = (ch == 9);
    if (!g_pcm) return;
    n = find_regions(drum ? 128 : (g_prog[ch] & 127), note, vel, rs, MAX_LAYERS);
    for (k = 0; k < n; k++) {
        const BReg *r = rs[k];
        const BSamp *s = &g_bs[r->samp];
        int v;
        if (s->len < 4) continue;
        if (drum && r->excl) {                                   /* drum exclusive class: a closed hat cuts an open one */
            int i;
            for (i = 0; i < NVOICES; i++)
                if (g_vo[i].used && !g_vo[i].released && g_vo[i].drum && g_vo[i].reg->excl == r->excl) {
                    voice_release(i);
                }
        }
        v = voice_alloc();
        g_vo[v].used = 1; g_vo[v].ch = ch; g_vo[v].note = note; g_vo[v].vel = vel; g_vo[v].released = 0;
        g_vo[v].drum = drum; g_vo[v].age = ++g_age; g_vo[v].reg = r; g_vo[v].smp = s;
        __sceSasSetVoicePCM(&g_core, v, g_pcm + s->off, (int)s->len, s->loop == 0xFFFFFFFFu ? -1 : (int)s->loop);
        __sceSasSetPitch(&g_core, v, voice_pitch(&g_vo[v]));
        /* as in the SDK sample: instant attack and release on the SAS side */
        __sceSasSetADSRmode(&g_core, v, PSP_SAS_ADSR_ATTACK | PSP_SAS_ADSR_RELEASE,
                            PSP_SAS_ADSR_CURVE_MODE_LINEAR_INCREASE, 0, 0, PSP_SAS_ADSR_CURVE_MODE_DIRECT);
        __sceSasSetADSR(&g_core, v, PSP_SAS_ADSR_ATTACK | PSP_SAS_ADSR_RELEASE, PSP_SAS_ENVELOPE_FREQ_MAX, 0, 0, 0);
        g_vo[v].phase = 0;
        g_vo[v].env = (float)r->att > (float)GRAIN * 1000.0f / (float)PSP_SAS_SAMPLE_RATE ? 0.0f : 1.0f;
        g_vo[v].relfrom = 0.0f;
        voice_volume(v);
        __sceSasSetKeyOn(&g_core, v);
    }
}

static void o_note_off(int ch, int note)
{
    int i;
    if (ch == 9) return;                                 /* drums are one-shots: let them ring */
    for (i = 0; i < NVOICES; i++) {
        Voice *vo = &g_vo[i];
        if (vo->used && !vo->released && vo->ch == ch && vo->note == note) {
            voice_release(i);
        }
    }
}

static void o_program(int ch, int prog) { g_prog[ch & 15] = prog & 127; }

static void revoice(int ch, int pitch_too)
{
    int i;
    for (i = 0; i < NVOICES; i++) {
        Voice *vo = &g_vo[i];
        if (!vo->used || vo->ch != ch) continue;
        voice_volume(i);
        if (pitch_too) __sceSasSetPitch(&g_core, i, voice_pitch(vo));
    }
}

static void o_control(int ch, int cc, int val)
{
    int i;
    ch &= 15;
    switch (cc) {
    case 7:  g_vol[ch] = val;  revoice(ch, 0); break;
    case 11: g_expr[ch] = val; revoice(ch, 0); break;
    case 10: g_pan[ch] = val;  revoice(ch, 0); break;
    case 101: g_rpn[ch] = (g_rpn[ch] & 0x7F) | (val << 7); break;      /* RPN select, msb */
    case 100: g_rpn[ch] = (g_rpn[ch] & 0x3F80) | val; break;           /* lsb */
    case 6:   if (g_rpn[ch] == 0) { g_brange[ch] = val; revoice(ch, 1); } break;   /* RPN 0 = pitch bend range */
    case 121: g_vol[ch] = 100; g_expr[ch] = 127; g_pan[ch] = 64; g_bend[ch] = 8192; break;
    case 120: case 123:
        for (i = 0; i < NVOICES; i++)
            if (g_vo[i].used && !g_vo[i].released && g_vo[i].ch == ch) voice_release(i);
        break;
    default: break;                                      /* 1 (modulation) and the rest: no vibrato here */
    }
}

static void o_bend(int ch, int val) { g_bend[ch & 15] = val; revoice(ch & 15, 1); }

static const MmdOut OUT = { o_note_on, o_note_off, o_program, o_control, o_bend };

static void reset_channels(void)
{
    int c;
    for (c = 0; c < 16; c++) {
        g_vol[c] = 100; g_expr[c] = 127; g_pan[c] = 64; g_prog[c] = 0; g_bend[c] = 8192;
        g_brange[c] = 12;                                /* INITGM.MMD sets 12 semitones */
        g_rpn[c] = 0x3FFF;
    }
}

static void voices_keyoff_all(void)
{
    int i;
    for (i = 0; i < NVOICES; i++)
        if (g_vo[i].used && !g_vo[i].released) { __sceSasSetKeyOff(&g_core, i); g_vo[i].released = 1; g_vo[i].phase = 4; }
}

/* ------------------------------------------------------------------------------------------------ thread */

enum { R_NONE, R_PLAY, R_STOP, R_FADE };

static volatile int g_req;
static u8 *volatile g_req_data;
static volatile u32 g_req_size;

static volatile int g_run, g_ready, g_playing;
static int g_thread = -1;
static Mmd g_mmd;
static u8 *g_data;
static float g_gain = 1.0f;
static int g_fading;

static void song_stop(void)
{
    if (g_mmd.data) mmd_silence(&g_mmd, &OUT);
    voices_keyoff_all();
    g_playing = 0;
    g_fading = 0;
    g_gain = 1.0f;
}

static void handle_req(void)
{
    int r = g_req;
    if (r == R_NONE) return;
    if (r == R_PLAY) {
        u8 *d = g_req_data;
        u32 sz = g_req_size;
        song_stop();
        memset(&g_mmd, 0, sizeof(g_mmd));
        free(g_data);
        g_data = d;
        reset_channels();
        if (g_data && mmd_load(&g_mmd, g_data, sz) == 0) g_playing = 1;
    } else if (r == R_STOP) {
        song_stop();
    } else if (r == R_FADE) {
        if (g_playing) g_fading = 1;
    }
    g_req = R_NONE;
}

static int sas_init_once(void)
{
    int r;
    if (g_inited) return 0;
    r = sceUtilityLoadModule(PSP_MODULE_AV_AVCODEC);
    if (r < 0 && r != (int)0x80111102) return -1;       /* 0x80111102 = already loaded */
    r = sceUtilityLoadModule(PSP_MODULE_AV_SASCORE);
    if (r < 0 && r != (int)0x80111102) return -1;
    r = __sceSasInit(&g_core, GRAIN, NVOICES, PSP_SAS_OUTPUTMODE_STEREO, PSP_SAS_SAMPLE_RATE);
    if (r < 0 && r != (int)PSP_SAS_ERROR_ALRDYINIT) return -1;
    if (bank_load() < 0) return -1;
    __sceSasRevType(&g_core, PSP_SAS_EFFECT_TYPE_OFF);          /* reverb off, as the SDK sample starts */
    __sceSasRevVON(&g_core, 1, 0);
    __sceSasRevEVOL(&g_core, 0, 0);
    g_inited = 1;
    return 0;
}

static int sas_thread(SceSize args, void *argp)
{
    int ch, i;
    (void)args;
    (void)argp;
    if (sas_init_once() < 0) { g_ready = -1; return 0; }
    ch = sceAudioChReserve(PSP_AUDIO_NEXT_CHANNEL, GRAIN, PSP_AUDIO_FORMAT_STEREO);
    if (ch < 0) { g_ready = -1; return 0; }
    reset_channels();
    g_ready = 1;
    while (g_run) {
        u32 ended;
        handle_req();
        if (g_playing) {
            mmd_run(&g_mmd, GRAIN, &OUT);
            if (g_fading) {
                g_gain -= (float)GRAIN / (FADE_SECS * (float)PSP_SAS_SAMPLE_RATE);
                if (g_gain <= 0.0f) { song_stop(); }
            } else if (!mmd_active(&g_mmd)) {
                g_playing = 0;                           /* a jingle that has finished; releases ring out */
            }
        }
        env_step();
        __sceSasCore(&g_core, g_mix);
        if (g_gain < 0.999f) {
            for (i = 0; i < GRAIN * 2; i++) g_mix[i] = (s16)((float)g_mix[i] * g_gain);
        }
        ended = __sceSasGetEndFlag(&g_core);
        for (i = 0; i < NVOICES; i++)
            if (g_vo[i].used && ((ended >> i) & 1)) g_vo[i].used = 0;
        sceAudioOutputPannedBlocking(ch, PSP_AUDIO_VOLUME_MAX, PSP_AUDIO_VOLUME_MAX, g_mix);
    }
    voices_keyoff_all();
    sceAudioChRelease(ch);
    return 0;
}

/* ------------------------------------------------------------------------------------------------ control (main thread) */

int sasb_available(void)
{
    if (g_bank_ok < 0) g_bank_ok = fs_loose_size(BANK_NAME) > 0 ? 1 : 0;      /* offered only when the bank file is there */
    return g_bank_ok;
}
int sasb_enabled(void)   { return g_thread >= 0 && g_run; }

int sasb_open(void)
{
    int tries;
    if (g_thread >= 0) return 0;
    g_run = 1;
    g_ready = 0;
    g_req = R_NONE;
    g_thread = sceKernelCreateThread("sas_audio", sas_thread, 0x20, 0x10000, 0, NULL);
    if (g_thread < 0) { g_run = 0; return -1; }
    sceKernelStartThread(g_thread, 0, NULL);
    for (tries = 0; tries < 300 && g_ready == 0; tries++) sceKernelDelayThread(10000);
    if (g_ready <= 0) { g_run = 0; sceKernelDelayThread(50000); g_thread = -1; plog("sasb: start failed (ready=%d)", (int)g_ready); return -1; }
    return 0;
}

void sasb_close(void)
{
    if (g_thread < 0) return;
    g_run = 0;
    sceKernelDelayThread(80000);
    g_thread = -1;
    g_playing = 0;
}

static int post(int req, u8 *data, u32 size)
{
    int tries;
    for (tries = 0; tries < 20 && g_req != R_NONE; tries++) sceKernelDelayThread(2000);
    if (g_req != R_NONE) { free(data); return -1; }
    g_req_data = data;
    g_req_size = size;
    g_req = req;
    return 0;
}

void sasb_play(int n)
{
    char name[16];
    u32 sz = 0;
    u8 *d;
    if (!sasb_enabled()) return;
    if (n >= 1 && n <= 31) snprintf(name, sizeof(name), "G%d.MMD", n);
    else if (n >= 1001 && n <= 1007) snprintf(name, sizeof(name), "B%dG.MMD", n - 1000);
    else return;
    d = fs_read(name, &sz);
    if (!d) return;
    post(R_PLAY, d, sz);
}

void sasb_stop(void) { if (sasb_enabled()) post(R_STOP, NULL, 0); }
void sasb_fade(void) { if (sasb_enabled()) post(R_FADE, NULL, 0); }
int  sasb_playing(void) { return g_playing; }

#endif /* PSP */
