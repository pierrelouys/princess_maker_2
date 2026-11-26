/* mmd.c - MMD sequence player. Format, as read from MMD.COM 2.0 (its tick routine at 0x4AB, command table at 0x5A4):
 *
 * File header
 *   byte 0        tempo in beats per minute (sent to the MPU-401 as command E0)
 *   byte 1        global transpose in semitones, added to every part
 *   bytes 2..     18 part entries of 4 bytes: offset (u16), transpose, channel. Channel >= 16 = part unused.
 *                 Transpose bit 7 set = this part is not transposed at all (drums), otherwise bit 6 is sign-extended.
 *   then          one more u16 (end of the last part), the title (Shift-JIS, zero ended) and the part data.
 *   The driver runs the MPU-401 at 48 ticks per quarter note (command C2).
 *
 * Part data = a stream of events with four running fields: F0 note or command, F1 length in ticks, F2 gate time in
 * ticks (note) or first argument, F3 velocity (note) or second argument.
 *   00..7F, 90..FD  new event, followed by the three bytes F1 F2 F3
 *   80..8F          update mask: bit 3 = F0 follows, bit 2 = F1, bit 1 = F2, bit 0 = F3; the event then repeats with
 *                   the changed fields. This is how chords and repeated lengths are packed.
 *   FE              end of the part
 *   After the fields are read: F0 < 80 is a note (MIDI note = F0 + transpose, velocity F3, held F2 ticks); F0 >= 80 is
 *   a command. Then the part waits F1 ticks; F1 = 0 goes straight on to the next event (chords).
 *   Commands that matter for General MIDI: EB control change (F2 = controller, F3 = value), EC program change (F2),
 *   EE pitch bend (F2 = lsb, F3 = msb), E7 relative tempo (F2, 64 = normal), E6 set channel (F2),
 *   F9 loop start, F8 loop end (F1 = repeat count, 0 = forever). Roland/Yamaha SysEx macros (90..97, C0..DF) and the
 *   rest are skipped. A note that is already sounding is not struck again; its gate time is extended instead.
 */
#include "mmd.h"

static int rd16(const u8 *p) { return p[0] | (p[1] << 8); }

int mmd_load(Mmd *m, const u8 *data, u32 size)
{
    int k;
    int gtr;
    memset(m, 0, sizeof(*m));
    if (!data || size < 0x50) return -1;
    m->data = data;
    m->size = size;
    m->bpm = data[0] ? data[0] : 120;
    m->rel = 64;
    gtr = (int)(signed char)data[1];
    m->nparts = MMD_PARTS;
    for (k = 0; k < MMD_PARTS; k++) {
        const u8 *e = data + 2 + 4 * k;
        MmdPart *p = &m->part[k];
        int off = rd16(e), b2 = e[2], i;
        p->ch = e[3];
        for (i = 0; i < 16; i++) { p->slot_note[i] = -1; p->slot_timer[i] = 0; }
        if (p->ch >= 16 || off < 0x50 || (u32)off >= size) { p->ch = 255; continue; }
        if (!(b2 & 0x80)) {
            int t = ((b2 << 1) & 0x80) | b2;
            p->transpose = (int)(signed char)(u8)(t + gtr);
        }
        p->p = data + off;
        p->end = data + size;
        p->wait = 1;
        p->active = 1;
    }
    return 0;
}

static void part_release(MmdPart *p, const MmdOut *out)
{
    int i;
    for (i = 0; i < 16; i++) {
        if (p->slot_note[i] >= 0) { if (out && p->ch < 16) out->note_off(p->ch, p->slot_note[i]); p->slot_note[i] = -1; }
        p->slot_timer[i] = 0;
    }
}

static void note_event(MmdPart *p, const MmdOut *out)
{
    int note = (p->f[0] + p->transpose) & 0x7F;
    int i, freeslot = -1;
    if (p->f[2] == 0 || p->f[3] == 0) return;           /* gate 0 or velocity 0 = rest */
    for (i = 0; i < 16; i++) {
        if (p->slot_note[i] == note) { p->slot_timer[i] = p->f[2]; return; }
        if (p->slot_note[i] < 0 && freeslot < 0) freeslot = i;
    }
    if (freeslot < 0) return;
    p->slot_note[freeslot] = note;
    p->slot_timer[freeslot] = p->f[2];
    out->note_on(p->ch, note, p->f[3] > 127 ? 127 : p->f[3]);
}

static void command_event(Mmd *m, MmdPart *p, const MmdOut *out)
{
    switch (p->f[0]) {
    case 0xEB: out->control(p->ch, p->f[2] & 0x7F, p->f[3] & 0x7F); break;
    case 0xEC: out->program(p->ch, p->f[2] & 0x7F); break;
    case 0xEE: out->bend(p->ch, (p->f[2] & 0x7F) | ((p->f[3] & 0x7F) << 7)); break;
    case 0xE7: if (p->f[2]) m->rel = p->f[2]; break;
    case 0xE6: part_release(p, out); p->ch = p->f[2]; if (p->ch >= 16) p->active = 0; break;
    default: break;
    }
}

static void fetch(Mmd *m, MmdPart *p, const MmdOut *out)
{
    int guard = 0;
    while (p->active) {
        u8 b;
        if (++guard > 8192) { p->active = 0; return; }      /* zero length loop: the original would hang */
        if (p->p >= p->end) { p->active = 0; return; }
        b = *p->p++;
        if (b == 0xFE) { p->active = 0; return; }
        if (b < 0x80 || b >= 0x90) {
            if (p->p + 3 > p->end) { p->active = 0; return; }
            p->f[0] = b; p->f[1] = p->p[0]; p->f[2] = p->p[1]; p->f[3] = p->p[2];
            p->p += 3;
        } else {
            int j;
            for (j = 0; j < 4; j++) {
                if ((b >> (3 - j)) & 1) {
                    if (p->p >= p->end) { p->active = 0; return; }
                    p->f[j] = *p->p++;
                }
            }
        }
        if (p->f[0] & 0x80) {
            if (p->f[0] == 0xFD) continue;                   /* no-op, no wait */
            if (p->f[0] == 0xF9) {                           /* loop start */
                if (p->sp < 12) {
                    p->lpos[p->sp] = p->p;
                    memcpy(p->lf[p->sp], p->f, 4);
                    p->lcnt[p->sp] = 0;
                    p->sp++;
                }
                continue;
            }
            if (p->f[0] == 0xF8) {                           /* loop end */
                int d = p->sp - 1;
                if (d < 0) continue;
                if (p->f[1] != 0) {
                    if (++p->lcnt[d] >= p->f[1]) { p->sp--; continue; }
                }
                p->p = p->lpos[d];
                memcpy(p->f, p->lf[d], 4);
                continue;
            }
            command_event(m, p, out);
        } else {
            note_event(p, out);
        }
        if (p->f[1] != 0) { p->wait = p->f[1]; return; }
    }
}

static void tick(Mmd *m, const MmdOut *out)
{
    int k, i;
    for (k = 0; k < MMD_PARTS; k++) {
        MmdPart *p = &m->part[k];
        if (p->ch >= 16) continue;
        for (i = 0; i < 16; i++) {
            if (p->slot_note[i] >= 0 && --p->slot_timer[i] <= 0) {
                out->note_off(p->ch, p->slot_note[i]);
                p->slot_note[i] = -1;
            }
        }
        if (p->active && --p->wait <= 0) fetch(m, p, out);
    }
}

void mmd_run(Mmd *m, int frames, const MmdOut *out)
{
    float spt;
    m->acc += (float)frames;
    for (;;) {
        spt = 3528000.0f / ((float)m->bpm * (float)m->rel);     /* frames per tick at 48 ticks per quarter */
        if (m->acc < spt) break;
        m->acc -= spt;
        tick(m, out);
    }
}

void mmd_silence(Mmd *m, const MmdOut *out)
{
    int k;
    for (k = 0; k < MMD_PARTS; k++) { part_release(&m->part[k], out); m->part[k].active = 0; }
}

int mmd_active(const Mmd *m)
{
    int k, i;
    for (k = 0; k < MMD_PARTS; k++) {
        const MmdPart *p = &m->part[k];
        if (p->ch >= 16) continue;
        if (p->active) return 1;
        for (i = 0; i < 16; i++) if (p->slot_note[i] >= 0) return 1;
    }
    return 0;
}
