/* ge_texcache.c - RAM texture cache of the GE renderer (docs/GE-RENDERER-PLAN.md, "Texture cache").
 * Pat data is one byte per pixel with a row pitch the GE cannot read, so each 64 px column strip of a Pat is copied once into a
 * GE-ready texture: CLUT8, swizzled in 16 x 8 byte blocks (= the texture cache lines, texture-cache page), pitch = strip width
 * rounded up to 16 bytes, 16-byte aligned. Index 0..15 = colour, index 16 = transparent (the mask merged in; the fixed CLUT of
 * gfx_ge.c maps 16 to alpha 0 and a masked put is alpha test GREATER 0).
 * Large Pats (kept by pointer, e.g. pictures) are cached per (pix, strip, masked) with LRU eviction. Small Pats (<= TRANSIENT_PX
 * pixels) are often stack temporaries or rewritten in place (musya.c put_buf), so a pointer key would go stale: they are
 * swizzled into a scratch arena that is reused after the GE has finished the list (generation counter).
 * Rules from the docs: the texture cache of the GE is not coherent, so the CPU writes back the D-cache after building
 * (texture-cache, libgu-Overview 4); an entry is never evicted or overwritten while the list that may read it is not yet
 * synced (same generation); VRAM is not used. Budget: starts at TEXCACHE_START bytes, grows by 1 MB steps to TEXCACHE_MAX when
 * nothing is evictable, then the list is synced and entries evicted. Not compiled or run. */
#include "gfx_backend.h"
#include "log.h"

#include <malloc.h>
#include <stdint.h>
#include <string.h>
#include <stdio.h>
#include <pspkernel.h>

#define TEXCACHE_START   (3u << 20)
#define TEXCACHE_MAX     (8u << 20)
#define TEXCACHE_STEP    (1u << 20)
#define TRANSIENT_PX     2048
#define ARENA_BYTES      (256u << 10)
#define NENT             4096
#define NHASH            4096

typedef struct {
    const u8 *pix, *mask;
    u8 *data;
    u32 size, gen, tick;
    int next;                    /* hash chain, or free list */
    s16 w, h;
    u8 strip, masked;
} Ent;

static Ent g_ent[NENT];
static int g_head[NHASH], g_free = -1, g_nent;
static int g_ready;
static u32 g_bytes, g_limit = TEXCACHE_START, g_gen = 1, g_tick;
static u8 *g_arena;
static u32 g_arena_pos;
static u32 g_hits, g_misses, g_evict, g_syncs, g_arena_flush, g_peak;

void gfxge_sync(void);           /* gfx_ge.c: finish and sync the list; calls ge_texcache_new_gen() */

static void init(void)
{
    int i;
    for (i = 0; i < NHASH; i++) g_head[i] = -1;
    g_arena = (u8 *)memalign(16, ARENA_BYTES);
    g_ready = 1;
    if (!g_arena) plog("ge: texcache arena alloc failed");
}

static unsigned hash_of(const u8 *pix, int strip, int masked)
{
    return (unsigned)((((uintptr_t)pix >> 4) * 2654435761u) ^ ((unsigned)strip * 40503u) ^ (unsigned)masked * 977u) % NHASH;
}

/* Swizzled copy of strip `strip` of a w x h byte image into dst (pitch bytes wide, hp rows). */
static void build(u8 *dst, const u8 *pix, int w, int h, const u8 *mask, int strip, int pitch, int hp)
{
    int x, y, sx0 = strip * 64, sw = w - sx0, nblk = pitch / 16;
    if (sw > pitch) sw = pitch;
    for (y = 0; y < hp; y++) {
        u8 *row0 = dst + (size_t)(y >> 3) * (size_t)nblk * 128u + (size_t)(y & 7) * 16u;
        const u8 *sp = y < h ? pix + (size_t)y * (size_t)w + (size_t)sx0 : NULL;
        const u8 *mp = (y < h && mask) ? mask + (size_t)y * (size_t)w + (size_t)sx0 : NULL;
        for (x = 0; x < pitch; x++) {
            u8 v = 16;
            if (sp && x < sw) v = (mp && mp[x]) ? 16 : (u8)(sp[x] & 15);
            row0[(size_t)(x >> 4) * 128u + (size_t)(x & 15)] = v;
        }
    }
    (void)nblk;
}

static void unlink_ent(int i)
{
    Ent *e = &g_ent[i];
    int *pp = &g_head[hash_of(e->pix, e->strip, e->masked)];
    while (*pp >= 0 && *pp != i) pp = &g_ent[*pp].next;
    if (*pp == i) *pp = e->next;
    free(e->data);
    g_bytes -= e->size;
    e->data = NULL; e->pix = NULL;
    e->next = g_free; g_free = i;
}

/* Evict the least recently used entry that the GE cannot still be reading. -1 if none. */
static int evict_one(void)
{
    int i, best = -1;
    for (i = 0; i < g_nent; i++)
        if (g_ent[i].data && g_ent[i].gen != g_gen && (best < 0 || g_ent[i].tick < g_ent[best].tick)) best = i;
    if (best < 0) return -1;
    unlink_ent(best);
    g_evict++;
    return best;
}

static int room_for(u32 size)
{
    while (g_bytes + size > g_limit) {
        if (evict_one() >= 0) continue;
        if (g_limit < TEXCACHE_MAX) { g_limit += TEXCACHE_STEP; plog("ge: texcache limit %u KB", g_limit >> 10); continue; }
        g_syncs++;
        gfxge_sync();                       /* everything is evictable after a sync */
        if (evict_one() < 0) return 0;
    }
    return 1;
}

void ge_texcache_new_gen(void) { g_gen++; g_arena_pos = 0; }

void ge_texcache_drop(const u8 *pix)
{
    int i;
    if (!g_ready || !pix) return;
    for (i = 0; i < g_nent; i++)
        if (g_ent[i].data && g_ent[i].pix == pix) {
            if (g_ent[i].gen == g_gen) gfxge_sync();   /* the open list may read it */
            unlink_ent(i);
        }
}

/* Texture data of strip `strip`. *pitch = bytes per row (16..64). hp = rows rounded up to 8. NULL = out of memory. */
const u8 *ge_texcache_get(const u8 *pix, int w, int h, const u8 *mask, int masked, int strip, int *pitch)
{
    int sw = w - strip * 64, pt, hp = (h + 7) & ~7, i;
    u32 size;
    if (!g_ready) init();
    if (sw > 64) sw = 64;
    pt = (sw + 15) & ~15;
    size = (u32)pt * (u32)hp;
    *pitch = pt;
    if (!masked) mask = NULL;

    if (w * h <= TRANSIENT_PX) {
        u8 *d;
        if (!g_arena) return NULL;
        if (g_arena_pos + size > ARENA_BYTES) { g_arena_flush++; gfxge_sync(); }
        d = g_arena + g_arena_pos;
        g_arena_pos += size;
        build(d, pix, w, h, mask, strip, pt, hp);
        sceKernelDcacheWritebackRange(d, size);
        return d;
    }

    for (i = g_head[hash_of(pix, strip, masked)]; i >= 0; i = g_ent[i].next) {
        Ent *e = &g_ent[i];
        if (e->pix == pix && e->strip == strip && e->masked == masked) {
            if (e->w == w && e->h == h && e->mask == mask) { e->gen = g_gen; e->tick = ++g_tick; g_hits++; return e->data; }
            break;                           /* same pointer, different shape: stale, rebuild below */
        }
    }
    if (i >= 0) { if (g_ent[i].gen == g_gen) gfxge_sync(); unlink_ent(i); }
    g_misses++;
    if (!room_for(size)) return NULL;
    if (g_free >= 0) { i = g_free; g_free = g_ent[i].next; }
    else if (g_nent < NENT) i = g_nent++;
    else { i = evict_one(); if (i < 0) { gfxge_sync(); i = evict_one(); if (i < 0) return NULL; } g_free = g_ent[i].next; }
    {
        Ent *e = &g_ent[i];
        e->data = (u8 *)memalign(16, size);
        if (!e->data) { e->next = g_free; g_free = i; return NULL; }
        build(e->data, pix, w, h, mask, strip, pt, hp);
        sceKernelDcacheWritebackRange(e->data, size);
        e->pix = pix; e->mask = mask; e->w = (s16)w; e->h = (s16)h; e->strip = (u8)strip; e->masked = (u8)masked;
        e->size = size; e->gen = g_gen; e->tick = ++g_tick;
        e->next = g_head[hash_of(pix, strip, masked)];
        g_head[hash_of(pix, strip, masked)] = i;
        g_bytes += size;
        if (g_bytes > g_peak) g_peak = g_bytes;
        return e->data;
    }
}

/* One column strip (sw <= 64 px) of a byte array as a one-shot texture: texel = (src != 0), swizzled like the Pat strips, in the
 * scratch arena (reused after the GE has finished the list). For gfxb_bits_put. NULL = no arena. */
const u8 *ge_texcache_bitmap(const u8 *src, int stride, int x0, int sw, int h, int *pitch)
{
    int pt = (sw + 15) & ~15, hp = (h + 7) & ~7, x, y, nblk = pt / 16;
    u32 size = (u32)pt * (u32)hp;
    u8 *d;
    if (!g_ready) init();
    if (!g_arena) return NULL;
    if (g_arena_pos + size > ARENA_BYTES) { g_arena_flush++; gfxge_sync(); }
    d = g_arena + g_arena_pos;
    g_arena_pos += size;
    for (y = 0; y < hp; y++) {
        u8 *row0 = d + (size_t)(y >> 3) * (size_t)nblk * 128u + (size_t)(y & 7) * 16u;
        const u8 *sp = y < h ? src + (size_t)y * (size_t)stride + (size_t)x0 : NULL;
        for (x = 0; x < pt; x++) row0[(size_t)(x >> 4) * 128u + (size_t)(x & 15)] = (sp && x < sw && sp[x]) ? 1 : 0;
    }
    sceKernelDcacheWritebackRange(d, size);
    *pitch = pt;
    return d;
}

void ge_texcache_log(void)
{
    plog("ge: texcache hits=%u misses=%u bytes=%u peak=%u limit=%u evict=%u syncs=%u arena_flush=%u ents=%d",
         g_hits, g_misses, g_bytes, g_peak, g_limit, g_evict, g_syncs, g_arena_flush, g_nent);
}

/* One short text for the perf line (src/perf.c): counters since start. */
void ge_texcache_stats(char *b, unsigned n)
{
    snprintf(b, n, "tex hit=%u miss=%u kb=%u evict=%u syncs=%u", g_hits, g_misses, (unsigned)(g_bytes >> 10), g_evict, g_syncs);
}
