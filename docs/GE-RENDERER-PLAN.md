# Plan: all PSP rendering on the GE

**Rules for whoever continues this work** (same text in `docs/TODO.md`): read the PSP docs in full, not by keyword search;
no VRAM stuffing (VRAM = render targets only, everything else in RAM); zero CPU fallbacks on the PSP.

Decision (user, 2026-11-28): on the PSP the CPU renderer is **deleted**. No old path, no fallback, no side-by-side
mode. Every `gfx_*` call becomes GE commands in a display list. The SDL target keeps its CPU drawing code, moved
out of the shared file into an SDL-only backend (the one place target-specific code is mandated).

Nobody compiles in these sessions: each step below is written, then the user builds, plays and reports.
Each step is sized for about 2 minutes of implementation and ends with something visible on the PSP.

## What the docs say (what the plan is built on)

Sources: `PSP_DOCS/graphics` (GE-Overview, libgu-Overview, libgu-Reference) and `psp-hardware/gpu`
(ge-overview, display-lists, block-transfers, raster-pipeline, texture-cache, image-formats).

1. **Draw into VRAM only, read from RAM.** The GE can only draw into VRAM, but reads textures, CLUTs, vertices and
   display lists from main RAM at a slightly reduced rate (`ge-overview`, "Framebuffers and memory"). So VRAM holds
   render targets and nothing else. All pattern data, glyphs and saved areas stay in RAM. How many 640x400 surfaces
   are resident in VRAM is one constant (`GE_SURF_SLOTS`), not a design driver.
2. **Index surface by casting.** A render target can be textured as another format; a 16-bit target read as CLUT16
   with shift and mask picks out the bits (`image-formats`). Targets are RGBA4444 (`AAAABBBB GGGGRRRR`): the index
   0..15 is the R nibble, the alpha nibble is a free 4-bit stencil. CLUT mask 0x0F, shift 0.
   Palette change and fade = reload the 16-entry CLUT in the final pass. No pixel work.
3. **Bit operations are native.** Pixel mask (per bit), logic ops, colour test and alpha test are exact on hardware
   (`raster-pipeline`, "Per-pixel operations"; `sceGuPixelMask`, `sceGuLogicalOp`). They map directly to the PC-98
   plane semantics: OR text, XOR box, bitmask put.
4. **Display lists run in parallel.** `SCEGU_IMMEDIATE` draws while the list is written, so the GE works while the
   game logic runs (`libgu-Overview` 3.1). Synchronise only when presenting. Vertex data comes from
   `sceGuGetMemory` inside the list (RAM). Prebuilt `SCEGU_CALL` lists nest only 2 deep (`display-lists`).
5. **Draw in 64-pixel strips.** Sprites take their UV from planes with 14-bit gradients: a wide 1:1 sprite whose area
   is not a power of two can drift a texel (`raster-pipeline`, "Consequences"), and 64-wide strips are what the
   memory system prefers for CLUT8 (`ge-overview`). Every blit is cut into strips of at most 64 px.
6. **Textures are limited to 512x512, widths 16-byte aligned, and the texture cache (8 KB) is not coherent.**
   After the CPU builds a texture: `sceKernelDcacheWritebackRange`. After a block transfer that is then read as a
   texture: `sceGuTexSync`. When a texture is replaced: `sceGuTexFlush` (`texture-cache`, `libgu-Reference`).
7. **Block transfer = `sceGuCopyImage`** (16 or 32 bit, any RAM or VRAM address, 16-byte aligned base). Overlapping
   source and destination give neither a forward nor a backward copy (`block-transfers`), so an overlapping
   `gfx_copy` goes through a bounce rectangle.

## Texture cache (RAM, size decided by the code)

`Pat` data is one byte per pixel with a row pitch that is not 16-byte aligned, so the GE cannot read it as it is.
A cache in RAM (`psp/src/ge_texcache.c`) holds GE-ready copies: one entry per (Pat, 64 px column strip, masked or
not), pitch 64, 16-byte aligned, swizzled (16 x 8 blocks = the GE's cache lines, `texture-cache`). The mask is
merged in as index 16, which the CLUT maps to alpha 0, so a masked put is alpha test GREATER 0.

- Budget: `GE_TEXCACHE_BYTES` default, grown on demand up to a ceiling, never preallocated in VRAM.
  The perf log line gets `texcache hits/misses/bytes/evictions` so the size is tuned from logs, not guessed.
- LRU eviction only of entries not used since the last `sceGuSync` (the GE may still be reading them). If nothing
  is evictable: sync, then evict, and count it in the log.
- `pat_free()` / `bank_clear()` call `ge_texcache_drop(pix)` (one line each in `pt1.c`).

## Steps

| # | Step | You should see |
|---|---|---|
| 0 | **Done 2026-11-28**, result below. | nothing |
| 1 | **Written 2026-11-28, not compiled.** Seam. New `src/gfx_backend.h` (backend calls: begin/end frame, target, fill, put strip, copy, rop fill, bits put). Move the CPU drawing code of `gfx.c` unchanged into `src/gfx_cpu.c` (SDL list only, removed from `psp/Makefile`). `gfx.c` keeps palette, HSB, fade, font, clipping and calls the backend. New `psp/src/gfx_ge.c`: every backend call is a stub that `plog`s once. | PSP builds, black screen, log lists the calls the game makes first |
| 2 | **Written 2026-11-28, not compiled.** Frame and final pass. Screen surface (RGBA4444, stride 640) in VRAM, persistent. `begin_frame` = `sceGuStart(GU_DIRECT)`. `present` = CLUT16 pass in 64 px strips scaled to 435x272 (the existing strip loop, minus `sceGuCopyImage` and `g_tex`), `sceGuSync`, swap. `gfx_clear`, `gfx_box`, `gfx_hline`: untextured sprites, colour = index nibble (`idx<<4 \| idx`), dither and blend off. | Backgrounds and boxes in the right colours. Wrong colours here means the cast trick failed: fall back to an RGBA8888 surface read as CLUT32 (doc: CLUT32 is 8 of 32 bits), one constant |
| 3 | **Written 2026-11-28, not compiled.** `ge_texcache.c` + `gfx_put`, `gfx_put_clip` (scissor for the clip). | All pictures, sprites, window chrome |
| 4 | **Written 2026-11-28, not compiled.** Text. Glyph atlas (ANK from `font_load`, gaiji from `gaiji_glyph`, built at start from the loaded data, no new assets) as cache entries; `gfx_text` = one sprite per glyph, colour by `sceGuClutCopyLoad`, outline = 4 offset passes plus centre. `gfx_text_w` and `gfx_text_mask` stay CPU (they never touch the screen). | All text |
| 5 | **Written 2026-11-28, not compiled.** Surfaces and copy. `gfx_set_target` re-points the draw buffer (`sceGuDrawBufferList`); non-resident surfaces live in RAM and are block-copied in and out; `gfx_copy` = `sceGuCopyImage` + `sceGuTexSync`, overlap via bounce rect. | PIC 8..13 transitions, WWANIME planes, scrolling |
| 6 | **Written 2026-11-28, not compiled.** Bit operations. `gfx_box_xor` = logic op XOR; `gfx_text_or` = logic op OR (replaces the CPU shape trick); `gfx_bits_put` = pixel mask `~bitmask` with a one-shot strip whose CLUT maps 0 to `off`, nonzero to `on`; `gfx_checker` = 2x2 repeat texture. | Status / graph windows, highlights, checker fills |
| 7 | **Written 2026-11-28, not compiled.** Saved areas. `gfx_get` = block copy VRAM to a RAM rectangle (no CPU readback), the `Pat` carries it; `gfx_put` of a saved `Pat` = block copy back. Callers found in step 0 that read `.pix` of a saved area are converted. `gfx_pixel` stays as a rare synced single read from VRAM (3 callers). | Windows open and close without damage |
| 8 | **Written 2026-11-28, not compiled.** Dissolve. `gfx_copy_masked` (PIC 13): pass A draws the 8x8 pattern (repeat) into the alpha/stencil nibble, pass B copies the source with stencil test, then the stencil is cleared. | Dissolve transitions |
| 9 | **Written 2026-11-28, not compiled** (see "Step 9 as written"). Delete: `gfx_fb` and the `present()` pixel scan from the PSP build, the `gfx_dirty` CPU bookkeeping that only served the CPU path; add `ge:` counters to the perf line. | Log shows `ge:` counters; `cpu` time of the frame drops |

## Not verified

Everything here is derived from the documents. Nothing was compiled or run. The least certain points, checked first
by step 2 and step 8: the RGBA4444 to CLUT16 cast (documented as possible, not tried here), pixel mask polarity
(`sceGuPixelMask` example: `0x1f` masks red, so a set bit protects), and the stencil dissolve.

## Step 0 result (audit of CPU pixel access)

- **`gfx_fb`**: used outside `gfx.c` only by `sdl/platform_sdl.c` and `psp/src/platform_psp.c`. No game module touches pixel
  memory, so the seam already existed. `gfx_fb` now lives in the CPU backend (`gfx_cpu.h`, SDL only).
- **`gfx_get` (18 call sites)** are all "save the area under a window, `gfx_put` it back" (schedule, ivent, wingrp, prims,
  dsksel, itemwin, anime, PTGT) except two, to be handled in step 7:
  - `girlwin.c` `Cv` canvas: reads and writes `c->p.pix` on the CPU (composites girl parts onto a copy of the screen
    rectangle, puts it back). Convert to: copy the rectangle to a scratch surface, draw the parts with `gfx_put_clip` with
    that surface as target, copy back with `gfx_copy`.
  - `prims.c` `PTGT` and `ivent.c` store a saved area in a `Bank` record; `prims.c:477` (virtual VRAM of the pattern put
    family) reads `p->pix` of bank records. Only matters if a saved area is fed to `PTM`; check when step 7 is written.
  - `itemwin.c:252` only tests `.pix != NULL`: the saved `Pat` must keep a non-NULL `pix`-like handle.
- **`gfx_pixel` (3 calls)**: `namein.c` twice (reads a background colour), the rest inside `gfx.c`. Stays as a rare synced
  single read.
- **`gfx_text_mask` (4 calls)** draws into a byte buffer, never the screen: stays on the CPU (in `gfx.c`, `sink_glyph`).
- **`gfx_dirty`** is set directly by `musya.c`, `vvram.c`, `prims.c`, `dsksel.c` and both platform files. It stays as the
  "shown screen changed" flag; every `gfx_*` call on the screen target sets it in `gfx.c`.

## Step 1 as written

`src/gfx_backend.h` (backend calls), `src/gfx.c` (API, palette, fade, font, glyph layout, perf counters, dirty flag),
`src/gfx_cpu.c` + `gfx_cpu.h` (the old renderer, moved, SDL only; added to `CMakeLists.txt`), `psp/src/gfx_ge.c` (stubs that
log `ge: stub <name>` once; added to `psp/Makefile`), `psp/src/platform_psp.c` (texture halves and the `gfx_fb` upload removed;
`present()` clears to black). Behaviour changes on SDL: none intended. The glyph code now always draws from a 96 x 16 table
(the 8x8 fallback font doubled when the 8x16 table is not found in `PM2.EXE`; same pixels as before). `gfx_text_or` no longer
uses the draw-then-restore trick, it ORs the glyph pixels directly (same result). `gfx_text_mask` no longer saves and restores
`gfx_dirty` (it never reaches the backend). `gcc -fsyntax-only -Wall -Wextra` clean on `gfx.c`, `gfx_cpu.c`, `gfx_ge.c`;
`platform_psp.c` and `platform_sdl.c` not checked (no SDK / SDL headers here). **Expect on the PSP: black screen, sound and
input working, log lines `ge: stub ...`.**

## Step 2 as written (2026-11-28)

`psp/src/gfx_ge.c`: the screen surface (RGBA4444, stride 640, VRAM offset 0x88000, ends 0x105000), the frame list, `gfxb_init`,
`gfxb_clear`, `gfxb_box` (untextured sprites in 64 px strips, colour `idx * 17`, dither / blend / alpha test off), and the final
pass. `psp/src/platform_psp.c`: `g_list` and the GU set-up moved into `gfx_ge.c` (`gfxge_init_gu()`); `present()` calls
`gfxge_present_commands()`, syncs, waits for vblank, `gfxge_swap()`.

Design points and where they come from:
- **One GU_DIRECT list per frame**, opened on the first `gfxb_*` call (or by `present()`), ended with `sceGuFinish` in the final pass.
  The GE draws while the game writes (libgu-Overview 2.1, 3.1). `sceGuStart` re-sends the back-buffer pointer
  (libgu source), so `surface_state()` re-points the draw buffer with `sceGuDrawBufferList(GU_PSM_4444, surface)` after every start.
  The list cannot wrap: at `GE_LIST_LIMIT` bytes it is finished, synced and restarted (logged as `ge: list full`).
- **Final pass** (image-formats: a render target can be textured as another format; GE-Overview: CLUT16 takes shift and mask):
  `sceGuTexMode(GU_PSM_T16)`, `sceGuClutMode(GU_PSM_8888, 0, 0x0F, 0)`, `sceGuClutLoad(2, gfx_clut)` (16 entries = 2 blocks of 8;
  `sceKernelDcacheWritebackRange` first: texture and CLUT memory are not coherent). Ten 64 px strips; each strip sets its own
  texture base (`x0 - 8` texels, 16-byte aligned, so the bilinear filter sees the real left neighbour; width 512, buffer width 640,
  height 512), sprite UV (u0, 0)-(u0 + 64, 400) to x = 22 + sx * 435 / 640, y 0..272. Filter is `GE_FINAL_FILTER` (GU_LINEAR; one
  constant). Filtering runs after the CLUT lookup (raster-pipeline "Texturing": CLUT entries are expanded before filtering).
- **VRAM map**: 0x00000 and 0x44000 display buffers (480x272 RGB565, stride 512), 0x88000 screen surface, depth pointer parked at
  0x1FE000 (depth test is off, never written). Room for two more 640x400 surfaces at 0x105000 and 0x182000 (ends 0x1FF000): that is
  `GE_SURF_SLOTS` = 3 for step 5, with the depth parking spot overlapping the last 4 KB (harmless, never written).
- Off-screen surfaces (`GFX_VIRT`, `GFX_PLANE_A/B`) are still stubs that log once; all other backend calls are the old stubs.

What to expect on the PSP: backgrounds (`gfx_clear`) and boxes in their palette colours, fades and palette changes working
(CLUT rewrite); no pictures, text or windows yet (step 3, 4). Log: `ge: GU ready ...`, `ge: stub put` etc. once each.
If the colours are wrong or everything is one colour, the 4444-as-CLUT16 cast failed: switch the surface to RGBA8888 read as CLUT32
(mask 0x0F, shift 0; stride 640 x 4 bytes = 0xFA000 per surface, so only one fits beside the display buffers).

Not verified: the whole step. Least certain: the cast (documented, not tried here); `sceGuDrawBufferList` with a surface at a VRAM
offset that is not a display buffer; texture height 512 on a 400 row surface; the 64 px strip + 8 texel margin seam.
Docs read in full for this step: WORKFLOW.md, this plan, all of `psp-hardware/gpu` except that I only read the introductions of
`curves` and `lighting` (2D drawing does not use them), `PSP_DOCS` GE-Overview and libgu-Overview, and the libgu source for
`sceGuStart`, `sceGuDrawBuffer(List)`, `sceGuSwapBuffers`, `sceGuGetMemory`, `sceGuClutMode/Load`, `sceGuTexImage`. Not read in full: the
libgu-Reference entries beyond those function signatures in `pspgu.h`.

## Step 3 as written (2026-11-28)

New `psp/src/ge_texcache.c` (in `psp/Makefile`), `gfxb_put` in `gfx_ge.c`, `gfxb_pix_free()` in `gfx_backend.h` (no-op in `gfx_cpu.c`,
drops cache entries on the PSP) called from `pat_free()` in `src/pt1.c` (one include, one line; `bank_clear` goes through `pat_free`).
- Texture = one 64 px column strip of a Pat: CLUT8, swizzled 16 x 8 blocks, pitch = strip width rounded to 16, 16-byte aligned,
  D-cache written back after the build (texture-cache, libgu-Overview 4). Index 16 = mask, fixed CLUT (0..15 = `idx * 17` opaque,
  16 = alpha 0), alpha test GREATER 0, REPLACE, nearest. Sprite UV = source pixel, so the draw is exactly 1:1.
- Pats over 2048 pixels are cached by (pix pointer, strip, masked), 3 MB budget growing in 1 MB steps to 8 MB, then LRU eviction of
  entries not used in the current list generation; if none, the list is synced and evicted. Smaller Pats (stack temporaries such as
  `musya.c` `put_buf`, rewritten in place) go through a 256 KB scratch arena reset after each sync; a pointer key would go stale for them.
- Log every 300 presents: `ge: texcache hits/misses/bytes/peak/limit/evict/syncs/arena_flush`. Tune `TEXCACHE_*` from it.
- Clip: the visible rectangle is computed on the CPU and cut into strips (no scissor).
Known risk: a Pat above 2048 pixels that is rewritten in place at the same pointer (`girlwin.c` canvas) keeps a stale entry until step 7
converts it. `gfx_get` is still a stub, so saved areas are not restored yet (windows will not erase). Not verified: everything; the
swizzle layout (16 x 8 blocks, row-band major), T8 + swizzle=1 with non power-of-two pitch (width parameter is rounded up, buffer width is the pitch).

## Step 4 as written (2026-11-28)

`gfxb_glyph` in `psp/src/gfx_ge.c` (no other file). Only `gfx_text` / `gfx_text_or` reach it; `gfx_text_w` and `gfx_text_mask` stay in `gfx.c` (they never touch the screen).
- **Glyph atlas in RAM**: one T8 texture 512 x 256, swizzled in 16 x 8 blocks (texture-cache: a swizzled block is one cache line), 512 slots of 16 x 16.
  A glyph is added on first draw, keyed by its stable `rows` pointer (font table or `gaiji_glyph()`), never evicted (96 + 124 glyphs). Built from the data the
  game already loaded: no new assets. Texel 0 = transparent, 1 = glyph. Written back from the D-cache per slot; `sceGuTexImage` (which emits the texture
  flush, libgu source) is re-issued after a slot was added.
- **Colour = CLUT**: 16 one-block CLUTs (entry 0 alpha 0, entry 1 = idx * 17), `sceGuClutLoad(1, ..)` only when the colour changes. Alpha test GREATER 0,
  REPLACE, nearest, 1:1 sprites of 8 x 16 / 16 x 16 (area a power of two, so the plane gradients are exact: raster-pipeline "Consequences").
- **Outline** needs nothing new: `gfx.c` already issues the four offset passes in colour 0, then the centre.
- **OR text** = `GU_COLOR_LOGIC_OP` + `GU_OR` on the 4444 target (glyph colour A 15, R idx ORed with the destination: A stays 15, index nibble ORs;
  raster-pipeline "Per-pixel operations"). Logic op is switched off again by fills, puts, `surface_state()` and the final pass.
- Clipped to the surface on the CPU (UV offset), no scissor change. Off-screen targets are still step 5 (logged once).
Not verified: everything. Least certain: logic op + alpha test together on a 4444 target; CLUT mask 0xFF with a 1-block CLUT of 8 entries (entries 2..255 are
never indexed); T8 + swizzle with the 512-byte pitch of the atlas.
Docs read in full for this step: WORKFLOW.md, this plan, TODO.md, all of `psp-hardware/gpu` (ge-overview, display-lists, block-transfers, raster-pipeline,
texture-cache, image-formats, ge-vertex-pipeline, arithmetic, curves, lighting), `PSP_DOCS` GE-Overview and libgu-Overview. libgu-Reference: only the
entries used (`sceGuLogicalOp`, `sceGuClutLoad`, `sceGuTexImage` via the SDK header and source).

## Step 5 as written (2026-11-28)

`psp/src/gfx_ge.c` only. Every backend draw call (`gfxb_clear`, `gfxb_box`, `gfxb_put`, `gfxb_glyph`) now takes any surface: after `list_room()` it calls `bind(surf)`.
- **Slots**: VRAM holds `GE_SURF_SLOTS` = 3 surfaces of 640 x 400 RGBA4444 (0x88000, 0x105000, 0x182000). Slot 0 is the screen, always resident. Of the other three
  surfaces (`GFX_VIRT`, `GFX_PLANE_A`, `GFX_PLANE_B`) two are resident, the third sits in a RAM backing store (512000 bytes, allocated at the first eviction).
- **Swap**: `ensure()` evicts the least recently used slot by `sceGuCopyImage` (16 bit, VRAM to RAM), then copies the wanted surface in (RAM to VRAM). All in the
  frame list, in order with the drawing; the CPU never touches a surface. A surface that was never drawn on is cleared to colour 0 when it gets its first slot;
  `gfxb_clear` of a non-resident surface skips the swap in (old contents not needed). `bind()` re-points `sceGuDrawBufferList`; a list start resets it to the screen.
- **`gfxb_copy`**: clipped on both rectangles, source and destination made resident (the source is protected while the destination is brought in), then one
  `sceGuCopyImage`. Same surface and overlapping: through a RAM bounce buffer (two transfers), because an overlapping transfer is neither a forward nor a
  backward copy (block-transfers page). `sceGuTexSync` follows every transfer and precedes the final pass (texture-cache: a transfer runs alongside drawing).
- Perf log (every 300 presents): `ge: surfaces out= in= cleared=`.
- Still stubs: `gfxb_get`, `copy_masked`, `checker`, `box_xor`, `pixel`, `bits_put` (steps 6 to 8).
Not verified: everything. Least certain: whether a draw issued right after a transfer into the same surface is ordered by the GE (the docs only
say a transfer "runs alongside drawing" and name TEXSYNC for texturing from its destination; I add TEXSYNC after each transfer, not proven to cover draw
ordering); a transfer whose source was written by earlier draws in the same list; `sceGuCopyImage` with a RAM (cached 0x08...) pointer as destination.
Docs read for this step: the same set as step 4 (all of it was read in full earlier in this session), plus `sceGuCopyImage` / `sceGuTexSync` source.

## Step 6 as written (2026-11-28)

`psp/src/gfx_ge.c` (`gfxb_box_xor`, `gfxb_checker`, `gfxb_bits_put`; `fill_raw` became `fill_col`) and `psp/src/ge_texcache.c` (`ge_texcache_bitmap`).
- **XOR box**: `GU_COLOR_LOGIC_OP` + `GU_XOR`, colour A 0 / R = mask. On the 4444 target the index nibble flips and the stencil nibble (15) stays.
  `g_logic` is now 0 off / 1 OR / 2 XOR.
- **Checker**: a static 16 x 8 T8 texture of (x + y) & 1 (one swizzled block), GU_REPEAT, sprite UV = screen position in 64 px strips, a per-call
  one-block CLUT in the list's own memory (the GE reads a CLUT when it executes the load, so a CPU buffer rewritten for the next call would race).
  Samples sit at texel centres, so the 1:1 gradient cannot tip a pixel into its neighbour (raster-pipeline "Consequences").
- **Bits put**: `sceGuPixelMask`, whose mask is `0xAABBGGRR`, 1 = protected, and for a sub-8-bit format the used bits are the high ones of each
  channel (`pspgu.h`). So the R byte is `((~bitmask & 15) << 4) | 0x0F`, G, B and A fully protected. The strip's CLUT maps texel 0 to `off`, 1 to `on`;
  the source bytes become a one-shot swizzled strip in the arena (`ge_texcache_bitmap`). `src == NULL` is one filled rectangle in `off` under the mask.
  The mask is set around each strip's draw and cleared after it (also in `surface_state()`).
- Still stubs: `gfxb_get`, `gfxb_pixel` (step 7), `gfxb_copy_masked` (step 8).
Not verified: everything. Least certain: the pixel mask bit layout on a 4444 target (taken from the `pspgu.h` note, not tried: if bits come out wrong, try
the low nibble `~bitmask & 15` instead of the high one); XOR with a vertex colour whose alpha is 0; REPEAT with UV far above the texture size in through mode.
Docs: the full set read earlier this session; plus `sceGuPixelMask`, `sceGuLogicalOp` in `pspgu.h`.

## Step 7 as written (2026-11-28)

`psp/src/gfx_ge.c` (saved areas, `gfxb_get`, `gfxb_pixel`) and `src/girlwin.c` (the canvas no longer reads pixels).
- **`gfxb_get`** = `sceGuCopyImage` VRAM to RAM (block-transfers page: 16 bit, 16-byte aligned base, any RAM or VRAM address), in the frame list in
  order with the drawing, then `sceGuTexSync` (the existing `transfer()`). The area is RGBA4444 in main RAM (never VRAM), pitch = the Pat's width
  (a multiple of 8 pixels = 16 bytes). `Pat.pix` is the malloc block, so `pat_free()` / `free()` and the `pix != NULL` tests of the callers still work;
  a registry (192 entries) maps that pointer to the 16-byte aligned data. The part of the rectangle outside the surface is zero (as the CPU renderer did).
- **`gfxb_put` of a saved Pat** = the transfer RAM to VRAM of the visible part (clip honoured, mask ignored: saved areas are opaque). Never goes
  through the texture cache.
- **D-cache** (libgu-Overview 4 (2); texture-cache page: nothing is coherent): the block is written back and invalidated before the GE writes it, so a
  dirty CPU line cannot be evicted over the transferred data later.
- **Freeing**: `gfxb_pix_free()` syncs first when the block was used since the last GE sync (`g_sync_gen`, bumped by `gfxge_sync()` and
  `gfxge_swap()`), because the open list may still read or write it.
- **`gfxb_pixel`** = `gfxge_sync()` (finish list, wait), then one halfword read through the uncached mirror of VRAM (or of the RAM backing of a surface that is
  not resident). Index = R nibble. Only `namein.c` calls it (two reads when it opens).
- **`girlwin.c`**: the canvas (`gfx_get` copy, composed on the CPU, put back) cannot work on the PSP. It is now a rectangle: parts are drawn with
  `gfx_put_clip()` straight on the target. Same on SDL. Deviation: in `girl_dameg` the smooth-mode clean-up of the middle slab runs before the parts
  (it used to run after them and was covered by the canvas put-back inside the rectangle); pixels of the rectangle that the parts do not cover now show
  the cleaned slab instead of the old screen.
- Log (every 300 presents): `ge: saved areas live= gets= puts= free-syncs=`.
Not verified: everything. Least certain: `sceGuCopyImage` with a RAM (0x08...) destination and source (same as step 5 backing), that a transfer after
drawing into the same surface is ordered by the GE (TEXSYNC is not documented to cover it), and memory: a saved 640 x 400 area is 512000 bytes (the CPU
renderer used 256000), watch `ge: saved areas live=` and `heap_free` in the perf line.
Known leftover: `prims.c` `telop_put` (staff roll, `PTM` family) reads `pix` of a bank record on the CPU; if that record came from `PTGT` it is a saved
area and reads garbage. No script was found that does this; see `docs/TODO.md`.
Docs read in full for this step: WORKFLOW.md, this plan, TODO.md, all ten pages of `psp-hardware/gpu`, `PSP_DOCS` GE-Overview and libgu-Overview.

## Step 8 as written (2026-11-28)

`psp/src/gfx_ge.c` only (`gfxb_copy_masked`). Three passes on the destination, the alpha nibble of the 4444 target being the stencil (ge-overview "Pixel pipeline"):
A) the 8 x 8 pattern (rows `ror8(m4[y & 3], y & 7)` as in `gfx_cpu.c`, a one-block T8 texture in the list's memory, REPEAT, CLUT 0 to A 0 and 1 to A 15) drawn with
pixel mask `0x00FFFFFF` so only the stencil nibble changes; B) the source surface read as CLUT16 (as the final pass, identity CLUT, 64 px strips, base aligned to 8 px)
with stencil test EQUAL 0xFF, stencil ops KEEP; C) stencil nibble back to 15 over the rectangle. Source and destination surfaces must differ (self-texturing is
unspecified, texture-cache page); the same-surface case logs a stub (PIC 13 goes virtual rect to screen).
Not verified: everything. Least certain (as listed in "Not verified" above): that a 4444 stencil compares as 0xFF for 15 (if the dissolve shows nothing, try ref 0x0F or
mask 0x0F in `sceGuStencilFunc`), pixel mask polarity, and stencil test with a textured sprite on a non-display target.

## Step 9 as written (2026-11-28)

Audit: `gfx_fb` and the `present()` pixel scan were already gone from the PSP build (step 1 / 2); no PSP file includes `gfx_cpu.h`. `gfx_dirty` stays: it is the
"shown screen changed" flag that lets `platform_psp.c` skip presents, and it is target-independent. New: the perf line (`src/perf.c`, `#ifdef PSP` memory text) now ends with
`ge: tex hit= miss= kb= evict= syncs= | list_flush= surf out= in= | saved live= gets= puts=` from `psp_ge_stats()` in `gfx_ge.c` (+ `ge_texcache_stats()`), so every
once-a-second perf line carries the GE counters. All nine steps are now written; none is compiled or run.

## Saved areas fix (2026-11-28, replaces the test build)

Test build result (user): with the CPU copy the calendar and command menu stay. So the GE transfer path was the cause. Written fix, GE only, no CPU pixel
access: `gfxb_get` and the saved-area `gfxb_put` go through `transfer_barrier()` in `gfx_ge.c`: finish and sync the list, open a new one, issue the block
transfer, finish and sync again. The GE is idle around every saved-area transfer, so draws before a get have landed in VRAM, and draws after a put cannot
run alongside it or be overwritten by it (block-transfers page: a transfer runs alongside drawing; there is no in-list barrier, TEXSYNC only orders texture reads).
The block is written back and invalidated before the transfer (as before); `gen` is 0 afterwards (GE idle), so `gfxb_pix_free()` no longer syncs for it.
Cost: two syncs per window open and per window close. Surface swaps (`ensure`) and `gfxb_copy` still use in-list transfers with TEXSYNC; if scrolling or
PIC transitions show the same kind of loss, give them the same barrier. Not verified: everything (not compiled or run); the root cause (draw / transfer
ordering vs. pixel cache flush) is inferred from the test result, not proven.

## Final-scale filters (2026-11-28, not compiled)

`gfxge_present_commands` now has five modes (`gfxge_set_filter(mode, soften)`, Settings): nearest, bilinear (one pass, as before), `box`
(surface at exactly 1/2 into a 320 x 200 RGBA8888 buffer, then stretched bilinear: the 2 x 2 average removes the dither), `blend`
(bilinear picture with the box buffer over it, blend factors GU_FIX, weight soften / 100), `catmull` (separable Catmull-Rom stretched by
1 / 0.675: pass H surface -> 432 x 400 RGB565, pass V -> screen at 432 x 270, (24, 1); taps = bilinear sprites, weight = vertex alpha,
groups A overwrite / N reverse subtract / B add). Buffers sit in the memory of slot 2 (0x182000, 0x7D000 bytes): a surface resident there
is copied to its RAM backing in the list before the passes and back right after `sceGuSwapBuffers` (`trim_slot2` / `restore_slot2`);
free slot = no copy. Catmull-Rom: texture half 0 = surface x 0..511, half 1 = x 128..639 (the texture is at most 512 wide), a tap uses the
half that contains it; draw order A0 A1 N0 N1 B0 B1 per pass. Expect on the PSP: the picture in each mode; a wrong order or clamp shows as
dark / bright dither edges (Catmull-Rom), a half pixel shift as blur in `box`. Cost: one more full-surface pass (box, blend), about
5 taps per pixel over 432 x 400 + 432 x 270 (Catmull-Rom).
