/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_oom_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCLE/RUNTIME-8 - the two terminating reports an allocation can end in.
 *
 * WHAT IT IS FOR. DG-RT-L, resolved to option (a): an allocation failure a
 * caller has nowhere to put becomes a diagnostic, not an access violation.
 * Before this fragment a compiled program crashed on almost every allocation
 * failure it could have - measured with --fault-alloc, a four-line BUCHAR
 * string program on 5 of its 12 allocations and a nine-line collection program
 * on 6 of 7 - because forty-one call sites stored a null into a struct pointer
 * and dereferenced it on the next line.
 *
 * These are the reports; bucle_rt_alloc.h is the checked door that calls them.
 * The split is deliberate: the door is always_inline so the call site still
 * literally reads `malloc`, which is what --heaptrc and --fault-alloc key on,
 * and the report is out of line so a cold path costs one call rather than one
 * inlined copy of the message per site. That is the same trade RUNTIME-7E
 * weighed for the workspace doors and RUNTIME-7J for the divide-by-zero report.
 *
 * WHY IT IS BUCLE'S. The failure is the allocator's, and the allocator is
 * BUCLE's. All three languages reach these two symbols, core lowering emits one
 * of them for `Op::New`, and no language adapter owns them - so they register in
 * registerCoreRuntimeFragments beside the string, math, arith and io fragments
 * (LA1, and the same judgement RUNTIME-4 and 7-I made).
 *
 * WHY IT IS A FRAGMENT OF ITS OWN. A fragment cluster is linked whole
 * (RUNTIME-3A/3B), and DG-RT-B's granularity rule reads on closure. These two
 * symbols call two platform doors and nothing else; putting them in
 * bucle_arith_rt.c would tie every allocating program to the arithmetic
 * contract, and putting them in bucle_math_rt.c would put the whole libm
 * surface into the -O 0 declaration set of a program whose only sin is that it
 * concatenated two strings. Practically every program links this one, which is
 * an argument for keeping it as small as it is rather than for merging it.
 *
 * WHAT IT DELIBERATELY IS NOT. Not a recovery path. A kernel that HAS a status
 * channel must keep using it: bucle_rt_ws_take stays sticky-and-nullable,
 * bucle_arc_alloc keeps the null-returning contract arc.hpp documents, and
 * buchar_direct_rt.c keeps aborting its workspace and returning
 * ALLOCATION_FAILED. RUNTIME-7C's reporting policy is unchanged - the channel
 * belongs to the call site, and these two exist for the call sites that have
 * none.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_abi.h"

/* An allocation returned null and the caller has no channel to report it on.
 *
 * `site` is the caller's compile-time literal naming the operation the program
 * actually performed - `dynarray.resize`, `string.concat`, `sparsematrix` -
 * following DG-RT-M and the wording buchar_dynarray_oob and
 * buchar_linalg_status_error already set. It is not the allocating function's
 * own name: what a reader needs is which language-level operation ran out, not
 * which C helper held the pointer. */
void bucle_rt_out_of_memory(const char* site) {
  bucle_rt_print_cstr("runtime error: out of memory in '");
  bucle_rt_print_cstr(site);
  bucle_rt_print_cstr("'\n");
  bucle_rt_exit(1);
}

/* A request whose element count cannot be turned into a byte count at all:
 * negative, or large enough that count * size would wrap size_t.
 *
 * DG-RT-N folds both into the checked doors rather than leaving them to a
 * second mechanism, because they are the same defect wearing two hats. Before
 * this, `a.resize(2305843009213693952)` wrapped 2^61 * 8 to zero, reallocated
 * nothing, and then zero-filled 2^64 bytes; `a.resize(-3)` set an extent of -3
 * and left the next index to land on the out-of-range trap reading `[0, -3)`.
 * Neither needed an allocation failure to crash. bucle_rt_ws_take has performed
 * exactly these two tests since RUNTIME-7E - this is that check reaching the
 * thirty call sites that never adopted the workspace. */
void bucle_rt_extent_error(const char* site, int64_t count) {
  bucle_rt_print_cstr("runtime error: '");
  bucle_rt_print_cstr(site);
  bucle_rt_print_cstr("' cannot hold ");
  bucle_rt_print_i64(count);
  bucle_rt_print_cstr(" elements\n");
  bucle_rt_exit(1);
}
