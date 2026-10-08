<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-4 - `dynarray.resize` keeps its store when only the leading axis changes

**Commit:** `cf4ad679` (2026-10-08)

`buchar_dynarray_resize_nd` allocated three scratch arrays and a fresh zeroed
store on every call, and moved each survivor through a div/mod multi-index
walk - for an unchanged shape, a rank-1 shrink and a POD element alike - so
growing an array by one copied all of it. A resize now keeps its store whenever
only the leading axis changes, and no resize allocates scratch.

## The two paths

`resize_nd` checks every extent, then chooses by which axes change.

- **Leading axis only** - every rank-1 resize, an unchanged shape, and adding or
  removing whole rows. The survivors are a flat prefix before and after, so the
  store stays where it is. A shrink releases the dropped tail in place and keeps
  the capacity. A growth within `cap` zeroes and constructs the new tail. Only a
  growth past `cap` moves the store, by `realloc`, to the larger of the request
  and 1.5 times the old capacity, so repeated growth by one takes amortised
  constant time. An inline store, which cannot be reallocated, moves out of line
  with the same bytes and is never freed on its own, as the entry required.
- **Any later axis** - rows move, so the store is rebuilt at exactly the new
  count. The walk is by row: each kept row is one copy of its overlapping run,
  and a row index is decoded once per row instead of once per element. The
  construct pass after publishing the fields keeps 1-33's order and is decoded
  by row too. The per-axis overlap lives in a stack buffer up to rank 9.

## The invariant that changed

`cap` may now exceed `product(shape)`. Slots past the live count are spare:
they own nothing and their bytes are unspecified. So the destructor and `clone`
now count `product(shape)`, as hash and equality already did. The destructor
used to release `cap` elements, which was correct only because `cap` always
equalled the live count. `clone` copies the live elements alone, without the
source's spare capacity. A growth into spare capacity zeroes each slot before
constructing it, so a slot a shrink dropped can never be read back.

## A negative extent

`resize` checked only the product of its extents, through the allocation, so
`g.resize(-2, -3)` on a rank-2 array made a count of 6 that passed. The copy
then walked a negative overlap, and the first read stopped with
`index 0 out of range [0, -2)`. Each extent is now refused on its own:
*'dynarray.resize' cannot hold -2 elements*. A rank-1 negative extent reports
the same message it always did.

## Measured

Chudnovsky pi at 100 000 digits, `run.py --build dev --trials 3`, smallest
trial: BUCHAR 0.614 s against C++ 0.445 s, from 1.518 s against 0.425 s on the
same tree before the change. Interleaved against the Stable tree, which still
embedded the old runtime, three alternations each: old 1.69, 1.64, 1.64 s; new
0.67, 0.65, 0.64 s. Digits are byte-identical. Allocations at 10 000 digits
(`--fault-alloc 0`): 51 267, from 218 272. C++ makes 44 180.

Per call, `local/playground/buchar/6-4/resize_micro.bu` at `-O 2`, three runs:
an unchanged shape 5 ns; a 64-to-32 shrink 21 ns, including two `now()` calls,
where the entry recorded 354 ns for a 32-element shrink; growth by one over a
million steps 11 ns; a 64 x 64 `int` array alternating 63 and 64 columns, the
general path, 2.4 us. No old-runtime build was kept to rerun these against, so
the shrink figure is compared with the entry's number, not measured beside it.

## Files changed

- `languages/buchar/runtime/buchar_collections_rt.c` - `resize_nd` split into
  the two paths, `dynarray_checked_count`, `dynarray_grow_store`,
  `dynarray_row_is_kept`; the destructor and `clone` count live elements; the
  layout comment states the spare-capacity rule.
- `languages/buchar/runtime/buchar_abi.json` - the `resize_nd` and destructor
  descriptions. No symbol was added or removed.
- `tests/buchar/cases/compile/t1186_dynarray_resize_in_place/` - new,
  heap-balanced. Covers: an unchanged shape; shrink then regrow within the kept
  capacity for `int`, `string`, `list[int]` and record elements; two hundred
  growths by one; the inline store kept through a shrink and moved by a growth
  past it; a copy after a shrink; and rank 2 crossing between the two paths
  both ways.
- `tests/buchar/cases/compile/t1187_dynarray_resize_negative_extents/` - new,
  runtime error.
- `tests/buchar/cases/compile/t1185_dynarray_loop_hoist_bir/` - `expected.ll`
  and `expected.bir` through `test.py update --deep --force`, parity-gated. The
  LLVM golden embeds the `resize_nd` body. The BIR golden is now byte-identical
  to the one `6-3` committed in `c6e8b71f`. The integration merge `fb00c3e2`
  had replaced it with output in which `copy_shifted`'s loop is not hoisted,
  which contradicts the case's own header. The Stable tree built from that merge
  failed the deep comparison before this phase touched anything.
- `docs/todo.md` - the two-worktree schedule and the class corrections made
  before the phase began; then the `6-4` entry and its class-R membership
  removed, `BUCLE/ABI-3` moved into its wave-1 slot, and the spare-capacity rule
  kept as a BUCHAR-6 constraint.
- `docs/references/development/logs/buchar-6-4.md` - this log.

## Generated files regenerated

`bucle gen` for all three languages before the first Dev build. Nothing was
submitted: the phase changes no generated product. `out/docs/phase_index.md`.

## Validated

- Dev and Stable built clean, with no warnings.
- BUCHAR compile parity: 1268/1268 on Dev and 1268/1268 on Stable.
- The 66 cases that resize, load into or reconstruct a `dynarray`, parity on
  Dev, before the full run.
- `t1185` with `--deep`, parity, after its golden update. It had failed the
  same comparison on the Stable tree built before this phase.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match.
- `check_runtime_fragments.py`, `check_runtime_ownership.py`,
  `check_vocabulary_agreement.py`: clean. `harvest_runtime_abi.py
  --check-baseline`: matches the baseline, 537 symbols. `check_runtime_abi.py`:
  542 described symbols agree with 1179 harvested modules.
- `check_reproducible_paths.py --build dev`: the build tree is clean. It fails
  on two files under `out/package/` - `ISScript.iss` and `buchar_sandbox.wsb`,
  written on 2026-10-06 by a packaging run - which this phase did not produce.
- Benchmark digits equal to the reference at 100 000.
- Not run: the BUCHAR frontend and the PASCALLI and BUBAS suites. The phase
  changes one BUCHAR runtime fragment, which neither sibling links, and no
  frontend source.

## Remaining risk

- Spare capacity is memory a shrunk array keeps until it is freed or copied,
  and a growth past `cap` can take up to half again what was asked. No program
  in the corpus measures either. An array that shrinks from a large size and
  stays small holds its peak store.
- `harvest_runtime_abi.py` again left `energy.buex` and `force.buex` in the
  repository root. They were deleted, and the tool defect stays `BUCLE/ABI-3`.
- The integration worktree may hold a stale build: the `t1185` golden it
  produced at the `6-3` merge predates `6-3`'s hoisting.
