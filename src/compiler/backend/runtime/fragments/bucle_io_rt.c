/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_io_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * BUCHAR/1-18A - the low-level file handle, as a BUCLE-owned runtime fragment.
 *
 * WHY IT IS BUCLE'S (DG-1-18-I). Opening a file, moving bytes, and reporting
 * that the device is full contain no language policy whatsoever. The test is
 * LA1's own, and it is the one RUNTIME-4 applied to the string algorithms and
 * RUNTIME-7I applied to the elementary functions: a leaf with no language
 * decision in it, which every language would otherwise implement twice under
 * two names. So the runtime is here, its symbols are `bucle_*`, and PASCALLI or
 * BUBAS acquire files later by adding a surface and nothing else.
 *
 * What stays in the language tree is everything a language actually decides:
 * the spelling of `open`, the mode vocabulary, the name and ordinals of the
 * surface status enumeration, every diagnostic, which types may be transferred,
 * and the emission of any per-type witness. None of it appears below.
 *
 * WHAT IT DELIBERATELY IS NOT. It holds no process-wide mutable state
 * (DG-1-18-D): no open-file table, no buffer pool, no cached error slot, no
 * lazily initialised anything except the one ARC type-id cache, which is BUCLE's
 * and which RUNTIME-1 made a per-program singleton. Every byte of a handle's
 * state - its stream, its mode, its sticky status - lives in that handle's own
 * ARC payload and is reachable only through it. This is what makes the whole
 * campaign immune to the per-module runtime duplication the deployment concept's
 * section 9 describes, and what makes its Phase 2 a no-op for I/O.
 *
 * It also names no CRT function. DG-1-18-F puts every one of them behind a door
 * in bucle_rt_platform.h, which is where the W10 measurement and the
 * _fseeki64/_ftelli64 choice are recorded, and which is the single file a future
 * Linux or macOS backend rewrites.
 *
 * THE ERROR MODEL (DG-1-18-C). No failure here terminates a program. Every
 * operation records a category on the handle, where it *latches*: it survives
 * until bucle_file_clear_status and it survives close. That is the ferror model
 * with the global removed, and it is what lets a program write ten thousand
 * frames, check once, and still learn that the disk filled at frame three
 * thousand - with its results still in memory and a chance to do something
 * about them. The surface language's obligation, not this file's, is that an
 * ignored status is a compile error.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "bucle_rt_alloc.h"
#include "bucle_rt_abi.h"

/* ── the payload ────────────────────────────────────────────────────────────
 *
 * The generated header forward-declares BucleFile as incomplete, which is what
 * a handle should be to everything except its owner. This is the owner.
 *
 * `stream` is null exactly when there is nothing to close: before a successful
 * open, and after any close. Every operation below tests it first, so a closed
 * or failed handle answers BUCLE_IO_CLOSED and does nothing - which is
 * DG-1-18-C8, and which is also what makes the destructor safe on a handle
 * whose open never succeeded.
 *
 * `status` is the sticky category. `mode` is retained so a later slice can
 * reject a write to a read-only handle at run time; 1-18A stores it and does
 * not yet consult it, because BUCHAR's semantic layer has the handle's mode as
 * a literal and rejects the mismatch it can see at compile time.
 */
struct BucleFile {
  BucleRtFile* stream;
  int32_t      status;
  int32_t      mode;
};

static inline struct BucleFile* payload_of(BucleFile* f) {
  return (struct BucleFile*)f;
}

/* A NULL handle is a third state, below the two the struct above describes, and
 * every entry point below answers it rather than dereferencing it.
 *
 * It is what `var f: file;` holds: the surface language declares an ARC slot and
 * the slot is null until something assigns an open handle into it, so a program
 * can reach every one of these doors with nothing behind it. That is not the
 * same as a closed handle - a closed handle was opened and its stream is gone,
 * which is BUCLE_IO_CLOSED - so it reports BUCLE_IO_INVALID, and the two stay
 * distinguishable at the surface: io_closed means "I closed it", io_invalid
 * means "I never opened it".
 *
 * There is nowhere to latch it. `status` is a field of a payload that does not
 * exist, so a null handle answers from the return value alone and forgets the
 * call; a property answers the same neutral value its closed branch answers.
 *
 * bucle_text_rt.c and buchar_net_rt.c already did exactly this. This file and
 * bucle_bud_rt.c were the two that dereferenced instead. The guard goes BEFORE
 * the `!f->stream` test in each door, because that test is itself a
 * dereference.
 */

/* Latch a category. The first failure wins and is never overwritten by a later
 * one, which is the property that makes a check-once loop honest: the category
 * a program reads is the category of the failure that actually broke it, not of
 * whatever happened last. A success never clears a latched failure. */
static inline void latch(struct BucleFile* f, int category) {
  if (category != BUCLE_IO_OK && f->status == BUCLE_IO_OK)
    f->status = (int32_t)category;
}

/* ── ARC type registration ──────────────────────────────────────────────────
 *
 * The whole registration lives here, in C. That is a change from what
 * DG-1-18-A's era assumed: the type-id cache used to have to be an IRBuilder
 * global with LinkOnceODR linkage and a COMDAT, because each module
 * materialized its own copy and the COMDAT fold was what collapsed them onto
 * one registry slot. RUNTIME-1 gave the program one runtime module, so this
 * file is compiled into it once, there is one definition, and one slot.
 */

static const BucleArcTypeDesc kBucleFileDesc = {
  "file",
  sizeof(struct BucleFile),
  bucle_file_arc_destructor,
  0, 0, 0
};

static uint32_t kBucleFileTypeId = BUCLE_RT_ARC_UNREGISTERED;

void bucle_file_init(void) {
  if (kBucleFileTypeId != BUCLE_RT_ARC_UNREGISTERED) return;
  kBucleFileTypeId = bucle_arc_register_type((void*)&kBucleFileDesc);
}

/* The BucleArcTypeDesc::destructor slot, and the reason this design is built on
 * ARC at all: a handle the program never closed is closed here, when its last
 * reference goes away.
 *
 * It flushes by closing, and it discards what closing reported - there is
 * nobody left to tell. That asymmetry is the honest argument for calling close
 * explicitly, and it is the sentence the language guide should carry: the
 * destructor keeps your file from leaking, but only close() can tell you
 * whether your data arrived.
 */
void bucle_file_arc_destructor(void* payload) {
  struct BucleFile* f = payload_of(payload);
  if (f->stream) {
    (void)bucle_rt_file_close(f->stream);
    f->stream = 0;
  }
}

/* ── open and close ─────────────────────────────────────────────────────────
 *
 * A failed open is a value, not a termination. It returns a real handle in the
 * closed state carrying the reason, so the surface language can hand the
 * program something it can ask a question of. There is no null return and no
 * out-parameter anywhere in this file.
 */

BucleFile* bucle_file_open(const char* path, int64_t mode) {
  bucle_file_init();
  /* BUCLE/RUNTIME-8. DG-1-18-C says no I/O failure terminates a program, and
   * this does not contradict it: there is no handle yet to latch a status on,
   * so an exhausted heap has nowhere to become a value. The checked door keeps
   * this file's own promise instead - no null return, anywhere. */
  struct BucleFile* f = bucle_arc_alloc_checked(kBucleFileTypeId, "file.open");
  f->stream = 0;
  f->status = BUCLE_IO_OK;
  f->mode   = (int32_t)mode;

  if (!path) {
    f->status = BUCLE_IO_INVALID;
    return (BucleFile*)f;
  }
  f->stream = bucle_rt_file_open(path, (int)mode);
  if (!f->stream)
    f->status = (int32_t)bucle_rt_io_category();
  return (BucleFile*)f;
}

/* Idempotent, and the status survives it (DG-1-18-C7).
 *
 * `close` is the ONE operation that reports BUCLE_IO_CLOSED without latching it,
 * and the asymmetry is deliberate. Every other operation on a dead handle is a
 * program error and records itself as one (DG-1-18-C8); closing something
 * already closed is idempotence working, and latching it would overwrite - or
 * rather, since the latch keeps the FIRST failure, would fabricate - a fault
 * where none occurred, and would tell a program that closed twice that its data
 * had not arrived. */
int64_t bucle_file_close(BucleFile* handle) {
  struct BucleFile* f = payload_of(handle);
  if (!f) return BUCLE_IO_INVALID;
  if (!f->stream) return BUCLE_IO_CLOSED;

  const int failed = bucle_rt_file_close(f->stream);
  f->stream = 0;
  if (failed) {
    const int category = bucle_rt_io_category();
    latch(f, category);
    return category;
  }
  return BUCLE_IO_OK;
}

int64_t bucle_file_flush(BucleFile* handle) {
  struct BucleFile* f = payload_of(handle);
  if (!f) return BUCLE_IO_INVALID;
  if (!f->stream) { latch(f, BUCLE_IO_CLOSED); return BUCLE_IO_CLOSED; }

  if (bucle_rt_file_flush(f->stream)) {
    const int category = bucle_rt_io_category();
    latch(f, category);
    return category;
  }
  return BUCLE_IO_OK;
}

/* ── the sticky status ──────────────────────────────────────────────────── */

int64_t bucle_file_status(BucleFile* handle) {
  struct BucleFile* f = payload_of(handle);
  return f ? f->status : BUCLE_IO_INVALID;
}

/* The only way to unlatch. Deliberately not folded into any other operation:
 * a status that a successful call could clear would make the check-once loop
 * unsound, which is the whole property the sticky model buys. */
void bucle_file_clear_status(BucleFile* handle) {
  struct BucleFile* f = payload_of(handle);
  if (f) f->status = BUCLE_IO_OK;
}

/* ── position, size, and end of file ────────────────────────────────────────
 *
 * These three are the surface's *properties*, so each returns its value rather
 * than a status and latches anything that went wrong. A property that could not
 * be read answers -1 for the two offsets, which no real offset can be.
 */

int64_t bucle_file_position(BucleFile* handle) {
  struct BucleFile* f = payload_of(handle);
  if (!f) return -1;
  if (!f->stream) { latch(f, BUCLE_IO_CLOSED); return -1; }

  const int64_t at = bucle_rt_file_tell(f->stream);
  if (at < 0) latch(f, bucle_rt_io_category());
  return at;
}

/* Seek to the end, read the offset, seek back. There is no portable stat behind
 * a door here and deliberately so: adding one would widen the CRT surface for a
 * question three existing doors already answer.
 *
 * The restore is what makes this safe to call from a property. A failure to
 * restore is latched and not merely reported, because a program whose file
 * position silently moved is in a worse state than one that saw an error. */
int64_t bucle_file_size(BucleFile* handle) {
  struct BucleFile* f = payload_of(handle);
  if (!f) return -1;
  if (!f->stream) { latch(f, BUCLE_IO_CLOSED); return -1; }

  const int64_t at = bucle_rt_file_tell(f->stream);
  if (at < 0) { latch(f, bucle_rt_io_category()); return -1; }
  if (bucle_rt_file_seek(f->stream, 0, BUCLE_RT_SEEK_END)) {
    latch(f, bucle_rt_io_category());
    return -1;
  }
  const int64_t end = bucle_rt_file_tell(f->stream);
  if (end < 0) { latch(f, bucle_rt_io_category()); return -1; }
  if (bucle_rt_file_seek(f->stream, at, BUCLE_RT_SEEK_SET)) {
    latch(f, bucle_rt_io_category());
    return -1;
  }
  return end;
}

/* True once the position has reached the end. Asked of the position rather than
 * of the CRT's end-of-file indicator, which only becomes true *after* a read has
 * already hit the end - so a program that seeks to the last byte and asks would
 * be told no, and a program that reads exactly to the end and asks would be told
 * no as well. Position against size answers the question a program means. */
int64_t bucle_file_eof(BucleFile* handle) {
  struct BucleFile* f = payload_of(handle);
  if (!f) return 1;
  if (!f->stream) { latch(f, BUCLE_IO_CLOSED); return 1; }

  const int64_t at = bucle_file_position(handle);
  if (at < 0) return 1;
  const int64_t end = bucle_file_size(handle);
  if (end < 0) return 1;
  return at >= end ? 1 : 0;
}

int64_t bucle_file_seek(BucleFile* handle, int64_t offset) {
  struct BucleFile* f = payload_of(handle);
  if (!f) return BUCLE_IO_INVALID;
  if (!f->stream) { latch(f, BUCLE_IO_CLOSED); return BUCLE_IO_CLOSED; }
  if (offset < 0) { latch(f, BUCLE_IO_INVALID); return BUCLE_IO_INVALID; }

  if (bucle_rt_file_seek(f->stream, offset, BUCLE_RT_SEEK_SET)) {
    const int category = bucle_rt_io_category();
    latch(f, category);
    return category;
  }
  return BUCLE_IO_OK;
}

/* ── byte transfer ──────────────────────────────────────────────────────────
 *
 * The counting half of DG-1-18-C1. A short read is an ordinary outcome and is
 * reported as a smaller count with no category latched; a short read caused by
 * a device error is distinguished from one caused by end of file by asking the
 * stream's error indicator, which is the only thing it is good for.
 */

int64_t bucle_file_read_bytes(BucleFile* handle, int8_t* dst, int64_t n) {
  struct BucleFile* f = payload_of(handle);
  if (!f) return 0;
  if (!f->stream) { latch(f, BUCLE_IO_CLOSED); return 0; }
  if (!dst || n < 0) { latch(f, BUCLE_IO_INVALID); return 0; }
  if (n == 0) return 0;

  const size_t got = bucle_rt_file_read(f->stream, dst, (size_t)n);
  if (got < (size_t)n && bucle_rt_file_error(f->stream))
    latch(f, bucle_rt_io_category());
  return (int64_t)got;
}

/* A short write is never ordinary - there is no "end of file" for writing - so
 * any shortfall is a failure and the category is the device's. */
int64_t bucle_file_write_bytes(BucleFile* handle, const int8_t* src, int64_t n) {
  struct BucleFile* f = payload_of(handle);
  if (!f) return BUCLE_IO_INVALID;
  if (!f->stream) { latch(f, BUCLE_IO_CLOSED); return BUCLE_IO_CLOSED; }
  if (!src || n < 0) { latch(f, BUCLE_IO_INVALID); return BUCLE_IO_INVALID; }
  if (n == 0) return BUCLE_IO_OK;

  const size_t put = bucle_rt_file_write(f->stream, src, (size_t)n);
  if (put < (size_t)n) {
    const int reported = bucle_rt_io_category();
    const int category = reported == BUCLE_IO_OK ? BUCLE_IO_FULL : reported;
    latch(f, category);
    return category;
  }
  return BUCLE_IO_OK;
}

/* ── typed transfer ─────────────────────────────────────────────────────────
 *
 * The exact-fill half of DG-1-18-C1, and the reason it is a separate entry
 * point rather than a flag on the one above: a half-read double is not a value,
 * so a shortfall here is BUCLE_IO_INVALID rather than a smaller count. It still
 * returns the count, for symmetry at the surface and so a caller can see how
 * far it got.
 *
 * Every question about *what* may be transferred - element type, rank,
 * contiguity, whether the storage owns ARC references - is answered by the
 * language's semantic layer before this is ever called (SG1). By the time
 * control arrives here the request is a byte count over a contiguous run.
 */

int64_t bucle_file_read_raw(BucleFile* handle, int8_t* dst, int64_t n) {
  struct BucleFile* f = payload_of(handle);
  if (!f) return 0;
  if (!f->stream) { latch(f, BUCLE_IO_CLOSED); return 0; }
  if (!dst || n < 0) { latch(f, BUCLE_IO_INVALID); return 0; }
  if (n == 0) return 0;

  const size_t got = bucle_rt_file_read(f->stream, dst, (size_t)n);
  if (got < (size_t)n) {
    if (bucle_rt_file_error(f->stream)) latch(f, bucle_rt_io_category());
    else                                latch(f, BUCLE_IO_INVALID);
  }
  return (int64_t)got;
}

int64_t bucle_file_write_raw(BucleFile* handle, const int8_t* src, int64_t n) {
  return bucle_file_write_bytes(handle, src, n);
}

/* ── the filesystem, at its smallest ────────────────────────────────────────
 *
 * DG-1-18-C9 admits exactly two operations, and neither has a handle to latch
 * on - which is what makes them the calls the surface's unused-result rule
 * exists for.
 *
 * `exists` is spelled as an open and a close rather than over a stat door, for
 * the reason bucle_file_size is: three doors already answer the question, and a
 * fourth would widen the CRT surface the fragment audit guards. The cost is
 * that a file which exists but cannot be opened for reading answers false. That
 * is a real difference from a stat-based answer and it is stated here rather
 * than hidden: the honest reading of this predicate is "can be opened for
 * reading", which is what a program about to read it actually wants to know.
 */

int64_t bucle_file_exists(const char* path) {
  if (!path) return 0;
  BucleRtFile* probe = bucle_rt_file_open(path, BUCLE_RT_FILE_MODE_READ);
  if (!probe) return 0;
  (void)bucle_rt_file_close(probe);
  return 1;
}

int64_t bucle_file_remove(const char* path) {
  if (!path) return BUCLE_IO_INVALID;
  if (bucle_rt_file_remove(path)) return bucle_rt_io_category();
  return BUCLE_IO_OK;
}
