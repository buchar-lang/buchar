<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/ARC-UPGRADE-1 - one-block ARC strings and a small-object allocator

Specification of a closed phase; its record is `bucle-arc-upgrade-1.md` beside it.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed 2026-11-09.** The second of two phases that remove every cost
the k-nucleotide analysis measured; it follows `BUCHAR/5-41`, whose
specification - `docs/references/development/logs/buchar-5-41.spec.md` -
carries the measurements, the reproduction and the counterfactual method. Gates
DG-ARC-UPGRADE-1-A and -B were resolved on 2026-11-08 to (A) and (A); their
resolution is in `docs/visions.md`, and the option analysis below is kept as it
was asked. Its exit criterion at 1 000 000 bases was not met, for a cause
outside its classes; `BUCHAR/5-42` owns it.

## What it removes

`BUCHAR/5-41` removes the allocations a lookup makes and the probes it repeats.
What remains is what every string and every small ARC object costs, in every
BUCHAR and PASCALLI program:

- **A string is two heap blocks.** `buchar_string_alloc` mallocs the ARC object
  and then a separate data buffer, and the destructor frees both. Putting the
  bytes in the ARC block (counterfactual v2) took knucleotide's per-k sums from
  629 to 448 ms at 1M and from 86 to 66 ms at 100k, and halves the frees under
  every table's destructor.
- **Each heap call is a CRT heap call.** `RtlAllocateHeap` and `RtlFreeHeap` were
  55% of the BUCHAR lane's samples. Renaming the program's allocation calls to
  a size-class free-list allocator (v6) took the sums to 407 and 49 ms - the
  largest single gain at 100k, where the run is insert-bound. The Python lane
  allocates a string per slice as BUCHAR does and still runs 560 ms at 1M
  against BUCHAR's 617, because CPython has its own small-object allocator.

All six counterfactuals together reach 119 ms at 1M and 28 ms at 100k, against
the C++ lane's 287-304 and 31.5. An inserted key then costs one allocation and
one free, as a C++ node does.

## Scope

1. **One-block strings** (DG-ARC-UPGRADE-1-A) for `BucleString`, whose layout
   `src/compiler/backend/runtime/fragments/bucle_rt_string.h` owns and which
   BUCHAR's `buchar_string_rt.c`, PASCALLI's `pascalli_string_rt.c` and core
   `bucle_string_rt.c` all build. Every constructor writes the bytes into the
   block; growth moves them to a separate buffer.
2. **A small-object allocator** (DG-ARC-UPGRADE-1-B) behind the allocation
   functions in `bucle_rt_platform.h`, `bucle_rt_alloc.h` and the ARC definers in
   `llvm_runtime.cpp`, serving the blocks a program allocates and frees by the
   million: string blocks, ARC objects, table and list storage below its size
   limit.
3. **The record.** Re-run every cross-language benchmark on the record machine,
   machine 1, and re-record knucleotide and every benchmark whose result moved
   beyond noise - asking the maintainer before each re-record, as every
   benchmark record requires. Rewrite knucleotide's *What the gap is made of*
   in the README and the master's paragraph on heap strings from the new
   profile.

## Open gates

- **DG-ARC-UPGRADE-1-A - where a string's bytes live.**
  - **(A) After the payload, with `data` pointing into the block -
    recommended.** Every reader of `data` - the runtimes, the witnesses, and
    the lowering, which reads it only through `bucle_string_arc_data` - is
    unchanged, and so is the `BucleString` struct type that
    `llvm_runtime_helpers.hpp` gives the backend. What changes is every
    writer: a `realloc` must never receive an inline pointer, so each growth
    site (`buchar_string_rt.c`, `pascalli_string_rt.c`'s reserve and insert,
    core append and reserve) moves the bytes to a fresh buffer the first time,
    and the destructor frees `data` only when it is not inline. This is
    counterfactual v2.
  - **(B) A true short-string form.** Bytes up to a length stored in the
    payload's own fields, with no `data` dereference. It saves a load as well
    as an allocation, but `bucle_string_arc_data` and every runtime reader of
    `data` in three runtimes must branch, and the `BucleString` struct type -
    and with it every LLVM golden that prints it - changes.
  - **(C) Slack policy, either way.** Whether a block is allocated to its exact
    length or rounded to the allocator's size class, so that a small append
    grows in place.
- **DG-ARC-UPGRADE-1-B - which allocator.**
  - **(A) A BUCLE-owned size-class pool in the runtime module -
    recommended.** Free lists for small classes carved from chunks the CRT
    provides, larger requests passed to the CRT; counterfactual v6 is a
    sixty-line version of it. Single-threaded is admissible: no runtime code
    starts a thread. Its price is the instruments: HEAPTRC's redirect and
    `--fault-alloc` see an allocation only where the call reads `malloc`,
    `calloc` or `realloc` (`bucle_rt_alloc.h`), so the pool either becomes
    what those passes key on, or stands aside under `--heaptrc` and
    `--fault-alloc` so that they keep seeing every logical allocation.
  - **(B) A vendored allocator** such as mimalloc. Faster to obtain, but the
    runtime is embedded in every compiled program and
    `NOTICE-COMPILED-PROGRAM.txt` promises its author no obligation; an
    attribution licence would add one (the DG-5-38-A constraint). It also
    reaches classes B and Q and does not remove the instrument question.
  - **(C) The operating system's segment heap**, selected through the program
    manifest or `HeapSetInformation`. No allocator code at all, and unmeasured:
    measure it against v6 first, and take it only if it closes the same gap.
  - **(D) Per-type free lists inside ARC.** Recycles ARC objects by type id;
    narrower, because table and list storage would still reach the CRT.

## Constraints

- `--heaptrc` still counts every logical allocation and reports a leak at its
  site, and `--fault-alloc` can still fail any one of them; prove both against
  a string-, list- and assoc-heavy case before and after.
- One runtime module per program (P5): the allocator's state is runtime state,
  defined once and only declared in units and in the inlinable copies.
- The fragment rules hold (LA4): a fragment restates nothing core owns, and an
  allocation result is never stored unchecked.
- PASCALLI and BUBAS meaning is unchanged; their goldens may move only where
  they print runtime bodies, and each moved golden is explained in the log.

## Exit criteria

- On the record machine, the knucleotide per-k sums are within 10% of the
  all-six counterfactual, 119 ms at 1M and 28 ms at 100k: BUCHAR at or below
  C++ at both lengths.
- No cross-language benchmark slows beyond noise; the log names each benchmark
  whose BUCHAR lane allocates inside its timed bracket and gives its before and
  after.
- Dev and Stable builds; complete `parity` of all three languages' compile and
  frontend suites; the runtime-fragment checks; heap balance under `--heaptrc`
  at `-O 0` and `-O 2`.

Classes: A, S; B if the allocator is a new fragment. Wide: shared runtime
infrastructure of all three languages.
