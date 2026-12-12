<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/ARC-FIX-1 - `new` starts an ARC pointee null and `dispose` releases it

**Commit:** `34d2a824` (2026-11-08)

`new(p)` of a pointer whose pointee owns strings now nulls every string leaf
of the fresh block, and `dispose(p)` releases them before freeing it. Before,
`new` left the leaves as whatever the heap held, so the first `p^ := 'abc'`
released a garbage pointer as the old value - an over-release under
`--heaptrc` at `-O 0`, and a crash at `-O 2` on some runs - and `dispose`
freed the block without the strings it held. On the unchanged compiler a
`^string` leaked 2 blocks with 1 over-release, a pointer to
`array[1..3] of string` leaked 4, and each of the three new cases ended in a
segmentation fault.

## Lowering

Both sites are core Tier-A ops in `src/compiler/lowering/ops/lower_ops.cpp`,
which only PASCALLI maps, so the hardcoded engine and the dynamic interpreter
reach the same code and no lowering JSON or generated product changed.

- `impl_lower_new_stmt` stores null into a direct ARC pointee and zeroes the
  inline footprint of one that owns ARC transitively, after the
  out-of-memory guard. It is the initialisation `ensure_slot` gives a slot of
  the same type, with the same `inline_storage_type` size.
- `impl_lower_dispose_stmt` releases the pointee as `release_scope_slots`
  releases a slot at scope exit: a direct ARC pointee is loaded and released,
  an aggregate goes through its per-type witness when the module defines one
  and through `emit_aggregate_arc_walk`'s destroy walk otherwise. The release
  sits in its own block behind a null test, so `dispose` of nil stays the
  no-op it was rather than reading address zero.

A pointee that owns no ARC - an integer, a set, a record or array of scalars -
emits exactly what it did, so no existing golden moved.

## Files changed

- `src/compiler/lowering/ops/lower_ops.cpp`: `impl_lower_new_stmt` and
  `impl_lower_dispose_stmt`.
- New PASCALLI compile cases, each heap-balanced:
  `ptr_string_new_dispose_balanced` (`^string` assigned, reassigned, disposed
  unassigned, and sharing its string with a variable),
  `ptr_string_array_new_dispose_balanced` (a pointer to a one- and a
  two-dimensional array of strings, with elements never assigned) and
  `ptr_string_record_new_dispose_balanced` (a pointer to a record holding a
  string and an array of strings, filled by `p^ := r` and read back by
  `r := p^`, and a pointer to an array of such records written field by
  field).
- `docs/todo.md`.

## Generated files regenerated

- `bucle gen` for all three languages with the rebuilt Stable compiler before
  the first Dev build; nothing was submitted.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Every defect named by the entry reproduced on the unchanged Stable
  compiler under `--heaptrc`; the three new cases segfault there (exit 139)
  at `-O 0`.
- Dev and Stable builds: passed, warning-free. Both build trees predated the
  last integration merge, so Stable was built first and generated from.
- The three new cases and the reductions from the entry, by hand under the
  JIT, hardcoded and dynamic, at `-O 0` and `-O 2`, under `--heaptrc`: exit 0,
  balanced (18, 28 and 30 allocations), no over-release, the expected output.
- `--strategy parity --deep` on Dev and on Stable: PASCALLI compile 338
  passed, PASCALLI frontend 86 passed. No existing golden changed.
  `test.py idempotence --language pascalli`: OK on both trees.
- `test.py diagnose --build dev`: all six suites, regeneration idempotence and
  Dev/Stable equivalence passed.
- `check_examples.py --build dev --filter pascalli`: 5 examples compiled and
  ran.

## Remaining risk

- **A field of a dereferenced record pointer does not parse.** `p^.name`
  fails in statement and expression position, so the record case reaches its
  fields through `p^ := r`, `r := p^` and a pointer to an array of records.
  Recorded in `todo.md` (`PASCALLI/LOWER-FIX-1`).
- **`dispose` of nil is accepted.** Standard Pascal makes it an error; this
  phase kept the existing no-op and only skips the release for it.
