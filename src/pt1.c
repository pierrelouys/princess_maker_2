/* pt1.c - PT1 decoder. Format as established in docs/resource-formats.md:
 *   record = 6 x uint16 (kind, x_byte, y, width_bytes, height, payload_size) + payload
 *   payload = 16-bit command stream: 0 ends; bit15 set = back reference by byte distance,
 *   else literal run; low 15 bits = word count.
 *   type 2 = four bit-planes, type 3 = mask plane (or a 4-plane image), type 4 = palette.
 *   Plane layout: byte_x * height + y; bit 7 is the leftmost pixel.
 */
#include "perf.h"
#include "pt1.h"
#include "gfx_backend.h"

#define HDR 12
#define MAX_DIM 1024

static u16 rd16(const u8 *p) { return (u16)(p[0] | (p[1] << 8)); }

/* returns decoded length or -1 */
static int unpack(const u8 *src, u32 srclen, u8 *out, u32 cap)
{
    u32 pos = 0, n = 0;

    for (;;) {
        u16 cmd;
        u32 count, k;
        if (pos + 2 > srclen) return -1;
        cmd = rd16(src + pos); pos += 2;
        count = (u32)(cmd & 0x7FFF) * 2;
        if (count == 0) return pos == srclen ? (int)n : -1;
        if (n + count > cap) return -1;
        if (cmd & 0x8000) {
            u16 dist;
            if (pos + 2 > srclen) return -1;
            dist = rd16(src + pos); pos += 2;
            if (dist == 0 || dist > n) return -1;
            for (k = 0; k < count; k++) { out[n] = out[n - dist]; n++; }
        } else {
            if (pos + count > srclen) return -1;
            memcpy(out + n, src + pos, count);
            n += count; pos += count;
        }
    }
}

void pat_free(Pat *p)
{
    if (!p) return;
    if (p->pix) gfxb_pix_free(p->pix);
    free(p->pix); free(p->mask);
    p->pix = NULL; p->mask = NULL;
}

void bank_clear(Bank *b)
{
    int i;
    for (i = 0; i < b->npat; i++) pat_free(&b->pat[i]);
    b->npat = 0;
    b->npal = 0;
    b->nrec = 0;
}

static Pat *bank_new_pat(Bank *b)
{
    if (b->npat == b->cap) {
        int nc = b->cap ? b->cap * 2 : 16;
        Pat *np = (Pat *)realloc(b->pat, sizeof(Pat) * (size_t)nc);
        if (!np) return NULL;
        b->pat = np; b->cap = nc;
    }
    memset(&b->pat[b->npat], 0, sizeof(Pat));
    return &b->pat[b->npat++];
}

static PalRec *bank_new_pal(Bank *b)
{
    if (b->npal == b->pcap) {
        int nc = b->pcap ? b->pcap * 2 : 16;
        PalRec *np = (PalRec *)realloc(b->pal, sizeof(PalRec) * (size_t)nc);
        if (!np) return NULL;
        b->pal = np; b->pcap = nc;
    }
    return &b->pal[b->npal++];
}

static int rec_add(Bank *b, int kind, int idx)
{
    if (b->nrec == b->rcap) {
        int nc = b->rcap ? b->rcap * 2 : 32;
        RecRef *nr = (RecRef *)realloc(b->rec, sizeof(RecRef) * (size_t)nc);
        if (!nr) return -1;
        b->rec = nr; b->rcap = nc;
    }
    b->rec[b->nrec].kind = (u8)kind;
    b->rec[b->nrec].idx = idx;
    b->nrec++;
    return 0;
}

static int bank_append_impl(Bank *b, const u8 *data, u32 len)
{
    u32 off = 0;
    u8 *pend_mask = NULL;
    int pw = 0, ph = 0, px = 0, py = 0;
    int rc = 0;

    while (off + HDR <= len) {
        int kind = rd16(data + off), xb = rd16(data + off + 2), y = rd16(data + off + 4);
        int wb = rd16(data + off + 6), h = rd16(data + off + 8);
        u32 csz = rd16(data + off + 10);
        const u8 *payload = data + off + HDR;
        u8 *raw;
        int got;

        if (csz == 0 || off + HDR + csz > len) { rc = -1; break; }

        if (kind == 4) {
            u8 tmp[128];
            got = unpack(payload, csz, tmp, sizeof(tmp));
            if (got == 96) {
                PalRec *pr = bank_new_pal(b);
                int k;
                if (!pr) { rc = -2; break; }
                for (k = 0; k < 48; k++) pr->hsb[k] = rd16(tmp + k * 2);
                if (rec_add(b, REC_PAL, b->npal - 1)) { rc = -2; break; }
            }
        } else if (kind == 2 || kind == 3) {
            u32 pb, cap;
            if (wb <= 0 || h <= 0 || wb * 8 > MAX_DIM || h > MAX_DIM) { rc = -1; break; }
            pb = (u32)wb * (u32)h;
            cap = pb * 4 + 2;
            raw = (u8 *)malloc(cap);
            if (!raw) { rc = -2; break; }
            got = unpack(payload, csz, raw, cap);
            if (got < 0) { free(raw); rc = -1; break; }

            /* A type-3 record with four planes that is followed by a type-2 record of the same origin and size is a mask
             * too (19 records of the data: FRMVACNM, FXCMN2, FXBLOOD, SSBASEDN ...). Its mask is plane 0 (set = transparent);
             * the other three planes are not part of it. Without a matching colour record it stays a picture. */
            int mask4 = 0;
            if (kind == 3 && (u32)got == pb * 4) {
                u32 nx = off + HDR + csz;
                if (nx + HDR <= len && rd16(data + nx) == 2 && rd16(data + nx + 2) == xb && rd16(data + nx + 4) == y &&
                    rd16(data + nx + 6) == wb && rd16(data + nx + 8) == h)
                    mask4 = 1;
            }
            if (kind == 3 && ((u32)got <= pb + 1 || mask4)) {
                /* mask plane for the colour record that follows */
                free(pend_mask);
                pend_mask = (u8 *)malloc(pb + 2);
                if (!pend_mask) { free(raw); rc = -2; break; }
                memcpy(pend_mask, raw, mask4 ? (size_t)pb : (size_t)got);
                pw = wb; ph = h; px = xb; py = y;
                free(raw);
                if (rec_add(b, REC_MASK, b->npat)) { rc = -2; break; }
            } else if ((u32)got == pb * 4) {
                Pat *pt = bank_new_pat(b);
                int w = wb * 8, bx, yy, bit, plane;
                if (!pt) { free(raw); rc = -2; break; }
                pt->xb = xb; pt->y = y; pt->wb = wb; pt->h = h;
                pt->pix = (u8 *)calloc((size_t)w * (size_t)h, 1);
                if (!pt->pix) { b->npat--; free(raw); rc = -2; break; }
                for (plane = 0; plane < 4; plane++) {
                    const u8 *pl = raw + (u32)plane * pb;
                    for (bx = 0; bx < wb; bx++)
                        for (yy = 0; yy < h; yy++) {
                            u8 v = pl[bx * h + yy];
                            if (v) {
                                u8 *row = pt->pix + (size_t)yy * (size_t)w + (size_t)bx * 8;
                                for (bit = 0; bit < 8; bit++)
                                    if (v & (0x80 >> bit)) row[bit] |= (u8)(1 << plane);
                            }
                        }
                }
                if (pend_mask && kind == 2 && pw == wb && ph == h && px == xb && py == y) {
                    pt->mask = (u8 *)calloc((size_t)w * (size_t)h, 1);
                    if (pt->mask) {
                        for (bx = 0; bx < wb; bx++)
                            for (yy = 0; yy < h; yy++) {
                                u8 v = pend_mask[bx * h + yy];
                                if (v) {
                                    u8 *row = pt->mask + (size_t)yy * (size_t)w + (size_t)bx * 8;
                                    for (bit = 0; bit < 8; bit++)
                                        if (v & (0x80 >> bit)) row[bit] = 1;
                                }
                            }
                    }
                }
                free(pend_mask); pend_mask = NULL;
                free(raw);
                if (rec_add(b, REC_PAT, b->npat - 1)) { rc = -2; break; }
            } else {
                free(raw);
                rc = -1;
                break;
            }
        } else {
            rc = -1;
            break;
        }
        off += HDR + csz;
    }
    free(pend_mask);
    return rc;
}

int bank_append(Bank *b, const u8 *data, u32 len)
{
    int r;
    PERF_ENTER(PF_PT1);
    r = bank_append_impl(b, data, len);
    PERF_LEAVE();
    return r;
}

int bank_add_pat(Bank *b, Pat *p)
{
    Pat *dst = bank_new_pat(b);
    if (!dst) return -1;
    *dst = *p;
    if (rec_add(b, REC_PAT, b->npat - 1)) return -1;
    return 0;
}

const Pat *bank_rec_pat(const Bank *b, int rec)
{
    if (rec < 0 || rec >= b->nrec) return NULL;
    if (b->rec[rec].kind == REC_PAL) return NULL;
    if (b->rec[rec].idx < 0 || b->rec[rec].idx >= b->npat) return NULL;
    return &b->pat[b->rec[rec].idx];
}

const PalRec *bank_rec_pal(const Bank *b, int rec)
{
    if (rec < 0 || rec >= b->nrec) return NULL;
    if (b->rec[rec].kind != REC_PAL) return NULL;
    return &b->pal[b->rec[rec].idx];
}
