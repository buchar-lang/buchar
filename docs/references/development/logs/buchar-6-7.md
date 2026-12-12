<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-7 - a `dynarray` shape is refused when an extent is negative or the extents overflow

**Commit:** `2b1db36e` (2026-10-10)

`var g: dynarray[int, rows, cols];` with `rows = -2` and `cols = -3` was
created, and `g.dimensions(0)` answered -2. `buchar_dynarray_new_shaped`
checked only the product of its extents, 6, through the allocation, the way
`resize_nd` did before `6-4` refused each extent on its own. Creation now
refuses each extent the same way, before anything is allocated:
*'dynarray' cannot hold -2 elements*. The site name is creation's own, the one
a rank-1 negative extent always reported through the allocation check, so that
message is unchanged.

A rank-2 creation with one negative extent used to report the negative product
(`-6` for `-2` by `3`); it now reports the first negative extent. No golden
carried the old text.

## Overflowing extents

Added during the phase at the maintainer's request. Creation and `resize_nd`
both multiplied their extents as a signed 64-bit product, so 2^32 by 2^32
wrapped to a count of 0. The array was created, or resized, over an empty store
with both extents intact; every index passed its check against those extents,
and `g[1000, 7] = 42` wrote outside the store and crashed. Smaller offsets would
have corrupted the heap silently. A memory-safety defect, not a count.

Both entry points now share one helper, `dynarray_checked_count`, with the
caller's site name. It refuses a negative extent as before, and refuses extents
whose **non-zero** product passes `INT64_MAX` with *out of memory in
'dynarray'* (or *'dynarray.resize'*). Maintainer decisions:

- **The bound is the non-zero product, not the count.** A zero extent makes the
  count 0, but `dynarray_resize_general` still multiplies the other extents into
  its row count and strides. Bounding the non-zero product makes every partial
  product of a stored shape fit. A zero-element array whose other extents
  multiply past 2^63 is now refused; one whose product fits, such as
  `[2^31, 2^31, 0]`, is still created and resized.
- **The diagnostic is the existing out-of-memory door.** No memory holds 2^63
  elements, and the message names no misleading number. A new message would
  have widened the change into core `bucle_oom_rt.c`.

Every shape enters an array through `new_shaped` or `resize_nd`. The `.bud`
reshape thunk calls `resize_nd`, `clone` copies a shape that already passed, and
the rank-1 `append` has no caller. So every product the fragment later forms
from a stored shape - `len`, hashing, equality, resize's strides - fits.
Lowering's element addressing multiplies checked indices by extents, and stays
under the count.

## Two defects found on the way

Both predated the phase, were found while bounding the overflow, and were fixed
in it at the maintainer's request.

- **A resize to a zero last extent never finished.** `dynarray_resize_general`
  constructs new elements row by row, and walked every row even when the last
  extent was 0 and no row held one. A `string` array resized to
  `(2^31, 2^31, 0)` ran 2^62 empty iterations. The walk is now skipped when the
  last extent is 0; growing it again still constructs every new element.
- **A byte size past `INT64_MAX` printed a negative count.** 2^30 by 2^30
  eight-byte elements - a count that fits, 2^63 bytes that do not -
  passed `bucle_rt_bytes_checked`, whose bound is `SIZE_MAX`, and was cast to
  the object's signed size unchecked, so the refusal read *'dynarray' cannot hold
  -9223372036854775744 elements*. `new_shaped` now refuses a byte count that
  cannot sit beside the header, naming the element count, as `bytes_checked`
  names it past `SIZE_MAX`: *'dynarray' cannot hold 1152921504606846976
  elements*. Rank 1 had the same defect and takes the same fix. A resize to the
  same count reaches a store allocation that takes a `size_t`, so it reports
  *out of memory in 'dynarray.resize'*, as it did before.

With this, no `dynarray` extent is negative at any rank, from creation or from
`resize`. `6-6`'s `E + c` proof is held to rank 1 only by its wording and can
widen; that is lowering work in class L, outside this phase, and owned by no
phase yet. `todo.md` keeps it as a constraint beside `6-8`.

## Files changed

- `languages/buchar/runtime/buchar_collections_rt.c` - `dynarray_checked_count`
  takes a site name, checks overflow of the non-zero product, and moves above
  `buchar_dynarray_new_shaped`, which now calls it; `resize_nd` passes
  `dynarray.resize`. `new_shaped` refuses a byte size that does not fit the
  object's signed size; `dynarray_resize_general` skips its construct walk when
  the last extent is 0.
- `tests/buchar/cases/compile/t1212_dynarray_create_negative_extents/` - new,
  runtime-error case: two negative extents whose product is positive.
- `tests/buchar/cases/compile/t1214_dynarray_resize_extent_overflow/` - new,
  runtime-error case: 2^32 by 2^32 through `resize`.
- `tests/buchar/cases/compile/t1215_dynarray_create_extent_overflow/` - new,
  runtime-error case: a legal `[2^31, 2^31, 0]`, then 2^32 by 2^32 at creation.
- `tests/buchar/cases/compile/t1216_dynarray_resize_zero_last_extent/` - new,
  heap-balanced case: a `string` array resized to `(2^31, 2^31, 0)`, then grown.
- `tests/buchar/cases/compile/t1217_dynarray_create_byte_size_overflow/` - new,
  runtime-error case: 2^30 by 2^30 eight-byte elements.
- `docs/todo.md` - the `6-7` entry, its class-R membership and its wave-2 slot
  removed; the "`6-7` precedes" bullet rewritten as the constraint it carried.
- `docs/references/development/logs/buchar-6-7.md` - this log.

## Generated files regenerated

`bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build, per
policy. The phase changes no canonical input and no generated product; the
fragment is compiled from `languages/buchar/runtime/` by both trees.

## Validated

- Dev and Stable built clean; the Stable build log carries no warning.
- The reproduction, rewritten as `local/playground/buchar/6-7/negext.bu`
  because the `6-6` copy is not in this worktree: the Stable tree built before
  the change prints -2; Dev stops with *'dynarray' cannot hold -2 elements*. A
  rank-1 negative extent prints *'dynarray' cannot hold -5 elements* on both.
- Overflow, `local/playground/buchar/6-7/overflow_*.bu`: the Stable tree built
  before the overflow change exits 139 on creation and on resize, and prints
  both extents of a 2^32 by 2^32 array; Dev stops with out of memory.
  `boundary.bu` - `[2^31, 2^31, 0]`, then resized - runs on Dev. `t1215` and
  `t1214` both exit 139 on that Stable tree.
- The two later defects: on the Stable tree built before them, `t1216` runs
  until a 20-second timeout and `t1217` prints the negative count. On Dev,
  `zero_spin.bu` finishes and `bytes_overflow.bu`, `bytes_overflow_rank1.bu`
  name the count; `bytes_overflow_resize.bu` reports out of memory.
- `t1212`, `t1214`, `t1215`, `t1216` and `t1217` goldens written by
  `test.py update --write-missing`, parity-gated.
- BUCHAR compile parity, after every change: 1298/1298 on Dev and 1298/1298
  on Stable. Before the two later fixes, 1296/1296 on both; before the overflow
  change, 1294/1294.
- `check_runtime_fragments.py`, `check_runtime_ownership.py`,
  `check_vocabulary_agreement.py`: clean. `harvest_runtime_abi.py
  --check-baseline`: matches the baseline, 540 symbols. `check_runtime_abi.py`:
  544 described symbols agree. No `.buex` was left in the repository root.
- `validate_agent_docs.py` and `git diff --check`: clean.
- Not run: the BUCHAR frontend and the PASCALLI and BUBAS suites. The phase
  changes one BUCHAR runtime fragment, which neither sibling links, and no
  frontend source.

## Remaining risk

- One request, two messages: 2^60 eight-byte elements is *cannot hold
  1152921504606846976 elements* at creation, whose store shares the object's
  signed size, and *out of memory* through `resize`, whose separate store takes
  a `size_t` the allocator then declines. Both are true; they are not the same.
- The sparse fragment writes a loaded shape without an extent check
  (`buchar_sparse_rt.c`, class F). It is not a `dynarray` creation and was not
  examined further.
