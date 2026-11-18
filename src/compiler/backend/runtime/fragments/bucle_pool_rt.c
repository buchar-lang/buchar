/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_pool_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. A size-class page allocator designed for this runtime
 * from its own measurements (BUCLE/ARC-UPGRADE-1); no allocator's code was a
 * source.
 *
 * BUCLE/ARC-UPGRADE-1 - the program allocator (DG-ARC-UPGRADE-1-B, option A).
 *
 * WHAT IT IS FOR. A compiled program allocates small blocks by the million - an
 * ARC string per slice, a record per element, a node per insertion - and frees
 * most of them within a few statements. Every one of them used to be a C
 * runtime heap call: RtlAllocateHeap and RtlFreeHeap were 55% of knucleotide's
 * samples, and the analysis that priced it measured a sixty-line free-list
 * allocator in their place taking the lane's per-k sums from 629 to 407 ms. This
 * is that allocator's successor, owned by BUCLE and serving every language.
 *
 * THE SHAPE. A block of up to BUCLE_RT_ALLOC_SMALL_LIMIT bytes belongs to one of
 * sixteen size classes, sixteen bytes apart, and lives in a 64 KiB page that
 * serves that class alone; anything larger goes to the C runtime as before.
 * Every block carries a sixteen-byte header naming its page - null for a C
 * runtime block - so `free` and `realloc` need nothing but the pointer, and the
 * payload keeps the sixteen-byte alignment malloc promises on this target.
 *
 * A page hands out blocks from its own free list first and then by bumping a
 * cursor, and counts the blocks it has live. WHY PAGES rather than one free list
 * per class, which is what the analysis measured and what this file first was:
 * a structure freed wholesale and then rebuilt. knucleotide's k = 12 table dies
 * and k = 18's is built from the same size class; one list per class handed
 * k = 18's keys k = 12's blocks in k = 12's hash order, so the k = 18 lookups,
 * which walk the keys in insertion order, missed the cache on every compare -
 * 95 ms for that k against 53 ms with no reuse at all. A page whose last block
 * is freed is reset instead, and the next structure is laid out in it in
 * allocation order again. It also lets an empty page change class, and lets
 * every empty page beyond a small reserve go back to the C runtime, which one
 * list per class never could.
 *
 * WHAT IT DOES NOT DO, deliberately:
 *   - It is not thread-safe. No runtime code starts a thread, and the runtime
 *     module that owns this state is one per program (P5).
 *   - It reports no allocation failure. A null is returned exactly where malloc
 *     returns one, and the checked doors in bucle_rt_alloc.h decide what that
 *     means.
 *
 * WHAT IT REFUSES (BUCLE/RUNTIME-16). A block from another allocator - one the
 * C runtime handed out, through a module that escaped the bind or a foreign
 * object - has no header, and freeing it would read the sixteen bytes before it
 * as a page address and write through them. Every block this file hands out is
 * stamped with POOL_STAMP in its header's second word, which only kept the
 * payload aligned before, and `free` and `realloc` test the stamp before they
 * trust the page word. A block without it ends the program in a runtime
 * diagnostic rather than in silently corrupted memory. The test cannot prove a
 * block is live and this allocator's - a freed block keeps its stamp, so a
 * double free passes it - but a C runtime block reads its own heap's header
 * there, which is not the stamp.
 *
 * HOW A PROGRAM REACHES IT. Nothing calls these four by name. The runtime keeps
 * spelling malloc, calloc, realloc and free - which HEAPTRC and --fault-alloc
 * are keyed on - and bindProgramAllocator in llvm_runtime.cpp renames them after
 * both regimes have run, so a diagnostic run counts every logical allocation
 * and still exercises this allocator underneath. That is why this file must
 * keep every C runtime call inside the four functions below: the passes skip
 * those four by name, and a helper left out of line would have its page
 * allocations counted as the program's. Every helper is therefore
 * BUCLE_RT_INLINE.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_alloc.h"
#include "bucle_rt_abi.h"

#define POOL_HEADER        16u
#define POOL_CLASSES       (BUCLE_RT_ALLOC_SMALL_LIMIT / BUCLE_RT_ALLOC_GRAIN)
#define POOL_PAGE          (64u * 1024u)
#define POOL_PAGE_HEADER   64u     /* sizeof(PoolPage), rounded to a line */
#define POOL_EMPTY_RESERVE 16u     /* empty pages kept rather than returned */
/* Every block's header carries it; "BUCLPOOL" read as a little-endian word. */
#define POOL_STAMP         UINT64_C(0x4C4F4F504C435542)

typedef struct PoolFree {
  struct PoolFree* next;
} PoolFree;

/* The descriptor at the start of every page. A page is in at most one list: the
 * partial list of its class while it has free blocks and is not the class's
 * current page, or the empty list while it holds nothing. A full page, and a
 * current one, are in neither. */
typedef struct PoolPage {
  struct PoolPage* next;
  struct PoolPage* prev;
  PoolFree*        free;
  char*            cursor;
  char*            limit;
  uint32_t         used;         /* blocks handed out and not yet freed */
  uint32_t         size_class;   /* 1..POOL_CLASSES */
  uint32_t         listed;       /* on its class's partial list */
} PoolPage;

/* A freed small block reuses `page` as its free-list link; `stamp` survives. */
typedef struct PoolHeader {
  PoolPage* page;          /* the page the block lives in, or null */
  uint64_t  stamp;         /* POOL_STAMP; also keeps the payload aligned */
} PoolHeader;

_Static_assert(sizeof(PoolPage) <= POOL_PAGE_HEADER, "page descriptor");
_Static_assert(sizeof(PoolHeader) == POOL_HEADER, "block header");

/* Runtime state, defined once in the program's runtime module (P5). Named
 * unprefixed, as a fragment's private names are, and distinctively, because the
 * program runtime module binds state by name. */
static PoolPage* pool_current_page[POOL_CLASSES + 1];
static PoolPage* pool_partial_pages[POOL_CLASSES + 1];
static PoolPage* pool_empty_pages;
static uint32_t  pool_empty_count;

/* The class a request of `size` bytes is served from; a zero-byte request is a
 * one-grain block, so it stays a distinct freeable pointer. */
BUCLE_RT_INLINE uint64_t pool_class_of(uint64_t size) {
  const uint64_t cls = (size + BUCLE_RT_ALLOC_GRAIN - 1) / BUCLE_RT_ALLOC_GRAIN;
  return cls == 0 ? 1 : cls;
}

BUCLE_RT_INLINE uint64_t pool_block_bytes(uint64_t cls) {
  return POOL_HEADER + cls * BUCLE_RT_ALLOC_GRAIN;
}

/* `entry` was handed a block it did not allocate. Out of line and cold, as the
 * reports in bucle_oom_rt.c are, so the stamp test inlines into every free and
 * the message does not. It calls no allocator, so the passes that skip the four
 * entry points by name have nothing here to skip. */
static _Noreturn void pool_foreign_block(const char* entry)
    __attribute__((noinline, cold));

static _Noreturn void pool_foreign_block(const char* entry) {
  bucle_rt_print_cstr("runtime error: '");
  bucle_rt_print_cstr(entry);
  bucle_rt_print_cstr("' of a block the program allocator did not allocate\n");
  bucle_rt_exit(1);
}

/* The header of `block`, once its stamp says this allocator wrote it. */
BUCLE_RT_INLINE PoolHeader* pool_header_checked(void* block, const char* entry) {
  PoolHeader* header = (PoolHeader*)block - 1;
  if (__builtin_expect(header->stamp != POOL_STAMP, 0)) pool_foreign_block(entry);
  return header;
}

/* Lay the page out empty: its blocks are bumped from the start again. */
BUCLE_RT_INLINE void pool_page_reset(PoolPage* page) {
  page->free   = 0;
  page->cursor = (char*)page + POOL_PAGE_HEADER;
  page->used   = 0;
}

BUCLE_RT_INLINE void pool_partial_unlink(PoolPage* page) {
  if (page->prev) page->prev->next = page->next;
  else pool_partial_pages[page->size_class] = page->next;
  if (page->next) page->next->prev = page->prev;
  page->next = page->prev = 0;
  page->listed = 0;
}

BUCLE_RT_INLINE void pool_partial_push(PoolPage* page) {
  PoolPage* head = pool_partial_pages[page->size_class];
  page->prev = 0;
  page->next = head;
  if (head) head->prev = page;
  pool_partial_pages[page->size_class] = page;
  page->listed = 1;
}

/* A page for class `cls` once its current page is exhausted: one of the class's
 * partial pages, else an empty page, else a new one from the C runtime. The
 * exhausted page is full, so it joins no list until one of its blocks is
 * freed. */
BUCLE_RT_INLINE PoolPage* pool_page_refill(uint64_t cls) {
  PoolPage* page = pool_partial_pages[cls];
  if (page) {
    pool_partial_unlink(page);
  } else {
    page = pool_empty_pages;
    if (page) {
      pool_empty_pages = page->next;
      --pool_empty_count;
    } else {
      page = (PoolPage*)bucle_rt_alloc(POOL_PAGE);
      if (!page) return 0;
      page->limit = (char*)page + POOL_PAGE;
    }
    page->next = page->prev = 0;
    page->listed = 0;
    page->size_class = (uint32_t)cls;
    pool_page_reset(page);
  }
  pool_current_page[cls] = page;
  return page;
}

void* bucle_pool_malloc(uint64_t size) {
  if (size <= BUCLE_RT_ALLOC_SMALL_LIMIT) {
    const uint64_t cls = pool_class_of(size);
    const uint64_t bytes = pool_block_bytes(cls);
    PoolPage* page = pool_current_page[cls];
    if (!page || (!page->free && (uint64_t)(page->limit - page->cursor) < bytes)) {
      page = pool_page_refill(cls);
      if (!page) return 0;
    }
    PoolHeader* header;
    if (page->free) {
      header = (PoolHeader*)page->free;
      page->free = page->free->next;
    } else {
      header = (PoolHeader*)page->cursor;
      page->cursor += bytes;
    }
    ++page->used;
    header->page = page;
    header->stamp = POOL_STAMP;
    return header + 1;
  }
  if (size > SIZE_MAX - POOL_HEADER) return 0;
  PoolHeader* header = (PoolHeader*)bucle_rt_alloc(POOL_HEADER + size);
  if (!header) return 0;
  header->page = 0;
  header->stamp = POOL_STAMP;
  return header + 1;
}

void bucle_pool_free(void* block) {
  if (!block) return;
  PoolHeader* header = pool_header_checked(block, "free");
  PoolPage* page = header->page;
  if (!page) {
    bucle_rt_free(header);
    return;
  }
  PoolFree* node = (PoolFree*)header;
  node->next = page->free;
  page->free = node;
  const uint32_t live = --page->used;

  if (page == pool_current_page[page->size_class]) {
    if (live == 0) pool_page_reset(page);
    return;
  }
  if (live == 0) {
    if (page->listed) pool_partial_unlink(page);
    if (pool_empty_count >= POOL_EMPTY_RESERVE) {
      bucle_rt_free(page);
      return;
    }
    page->next = pool_empty_pages;
    pool_empty_pages = page;
    ++pool_empty_count;
    return;
  }
  if (!page->listed) pool_partial_push(page);
}

/* A large zeroed block still comes from the C runtime's calloc, so it can be
 * freshly mapped pages nothing has to touch - the reason bucle_rt_platform.h
 * gives its zeroed door. */
void* bucle_pool_calloc(uint64_t count, uint64_t size) {
  if (size != 0 && count > SIZE_MAX / size) return 0;
  const uint64_t bytes = count * size;
  if (bytes <= BUCLE_RT_ALLOC_SMALL_LIMIT) {
    void* block = bucle_pool_malloc(bytes);
    if (block) bucle_rt_zero(block, (size_t)bytes);
    return block;
  }
  if (bytes > SIZE_MAX - POOL_HEADER) return 0;
  PoolHeader* header = (PoolHeader*)bucle_rt_alloc_zeroed(1, POOL_HEADER + bytes);
  if (!header) return 0;
  header->page = 0;
  header->stamp = POOL_STAMP;
  return header + 1;
}

/* realloc's own contract: a null block allocates, a zero size frees and answers
 * null, as the C runtime's does, and a failure leaves the block as it was. The
 * stamp is tested before either, so a foreign block is reported as the
 * `realloc` it was handed to. A moved large block carries its stamp along. A
 * small block that still fits its class is kept where it is, which is what
 * makes a string's slack (DG-ARC-UPGRADE-1-A) an in-place growth. */
void* bucle_pool_realloc(void* block, uint64_t size) {
  if (!block) return bucle_pool_malloc(size);
  PoolHeader* header = pool_header_checked(block, "realloc");
  if (size == 0) {
    bucle_pool_free(block);
    return 0;
  }
  PoolPage* page = header->page;
  if (!page) {
    if (size > SIZE_MAX - POOL_HEADER) return 0;
    PoolHeader* moved = (PoolHeader*)bucle_rt_realloc(header, POOL_HEADER + size);
    if (!moved) return 0;
    return moved + 1;
  }
  const uint64_t usable = (uint64_t)page->size_class * BUCLE_RT_ALLOC_GRAIN;
  if (size <= usable) return block;
  void* grown = bucle_pool_malloc(size);
  if (!grown) return 0;
  bucle_rt_copy(grown, block, (size_t)usable);
  bucle_pool_free(block);
  return grown;
}
