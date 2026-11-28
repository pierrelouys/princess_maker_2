/* mem_psp.c - PSP heap monitor (PSP only). Ported from nh_psp/src/memory.c.
 *
 * sceKernelTotalFreeMemSize() / sceKernelMaxFreeMemSize() only see the user partition OUTSIDE the malloc heap: the SDK takes one
 * heap block from the partition at start-up (max free minus 512 KB unless PSP_HEAP_SIZE_KB says otherwise) and hands it to
 * newlib malloc through sbrk(). What the game allocates, and what is free inside that block, is invisible to them, so the old
 * "free" figure stayed almost constant. Free memory is known from malloc itself, without allocating anything:
 *
 *   total_free = mallinfo().fordblks        free bytes inside the arena
 *              + (heap_end - sbrk(0))       heap block not yet given to malloc
 *   top_block  = mallinfo().keepcost        free chunk at the top of the arena
 *              + (heap_end - sbrk(0))       lower bound of the largest block malloc can still carve
 *
 * heap_end is not exported, so psp_mem_start() measures it once, at start-up before anything big is allocated: malloc is asked for
 * 256 KB, 64 KB, 16 KB and 4 KB blocks until it refuses, sbrk(0) is read and everything is freed again (a few ms). A sample is then
 * mallinfo() plus sbrk(0): cheap, no allocation, any thread.
 * Limit: mallinfo() does not give the largest hole inside the arena, so top_block is a lower bound. Memory outside the heap block
 * (system reserve, thread stacks) is not counted. */
#ifndef _GNU_SOURCE
#define _GNU_SOURCE 1
#endif
#ifndef _DEFAULT_SOURCE
#define _DEFAULT_SOURCE 1
#endif
#include <malloc.h>
#include <stdint.h>
#include <stdlib.h>
#include <unistd.h>
#include <pspkernel.h>
#include "log.h"

static uintptr_t g_heap_end;
static int g_ready;

int psp_mem_start(void)
{
    static const size_t steps[] = { 256U * 1024U, 64U * 1024U, 16U * 1024U, 4U * 1024U };
    void *head = NULL, *brk;
    size_t i;
    unsigned int t0 = sceKernelGetSystemTimeLow(), us;
    g_ready = 0;
    /* blocks are chained through their own first word: nothing is allocated to track them */
    for (i = 0; i < sizeof(steps) / sizeof(steps[0]); i++) {
        void *block;
        while ((block = malloc(steps[i])) != NULL) {
            *(void **)block = head;
            head = block;
        }
    }
    brk = sbrk(0);
    while (head) {
        void *next = *(void **)head;
        free(head);
        head = next;
    }
    us = sceKernelGetSystemTimeLow() - t0;
    if (brk == (void *)-1) {
        plog("mem: sbrk(0) failed, heap end unknown (calibration %u us)", us);
        return 0;
    }
    g_heap_end = (uintptr_t)brk;
    g_ready = 1;
    plog("mem: mallinfo sampling, heap_end=0x%08x calibration=%u us", (unsigned)g_heap_end, us);
    return 1;
}

/* 1 = filled, 0 = psp_mem_start() has not succeeded (the caller falls back to the kernel figures) */
int psp_mem_sample(uint32_t *total_free, uint32_t *top_block, uint32_t *in_use, uint32_t *arena)
{
    struct mallinfo mi;
    void *brk;
    uint32_t room = 0;
    if (!g_ready) return 0;
    mi = mallinfo();
    brk = sbrk(0);
    if (brk != (void *)-1 && g_heap_end > (uintptr_t)brk) room = (uint32_t)(g_heap_end - (uintptr_t)brk);
    *total_free = (uint32_t)mi.fordblks + room;
    *top_block = (uint32_t)mi.keepcost + room;
    *in_use = (uint32_t)mi.uordblks;
    *arena = (uint32_t)mi.arena;
    return 1;
}
