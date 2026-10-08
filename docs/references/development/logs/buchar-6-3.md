<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-3 - `dynarray` header access hoisted out of loops, and one allocation per array

**Commit:** `c6e8b71f` (2026-10-08)

Inside a loop every `a[i]` re-read the store pointer, the extent and the element
size, multiplied by the loaded size, and kept its bounds check, because an
element store may alias the header. A `dynarray` was also three allocations -
header, shape, store. Both are fixed: a loop whose body cannot change a header
reads it once on entry, and an array is one allocation.

## The gate

DG-6-3, resolved by the maintainer before implementation. The option analysis
is in `docs/languages/buchar/design_visions_and_plans.md` as DG-6-3-A and
DG-6-3-B.

The evidence came from annotating the optimized IR of the benchmark's
`subtract` loop by hand and re-running `opt -O2`. Of 14 loads in the loop, 14
stayed with dereferenceability facts alone and 12 with element TBAA alone; 4
remained - the element loads and two extents in conditional blocks - only with
element TBAA disjoint from the header *and* a nonnull, aligned, dereferenceable
handle. The noreturn bounds-failure call was not the blocker. TBAA also has a
soundness problem for `int` elements: a C-compatible tag aliases the header's
`int64_t` fields, and a private one is wrong wherever an inlined C body reads
elements through a typed lvalue. So:

- **A - access: lowering hoists**, and the alias-fact route is kept as `6-5`.
- **B - layout: one allocation**, through a new language-neutral core door.
- The maintainer chose to proceed ahead of `6-4`, which the defect plan had
  ordered first; `6-4` now inherits the layout, recorded as a constraint on its
  entry.

## The layout

`struct BucharDynArray` keeps `data`, `rank`, `cap`, `elemSize` and `elemDesc`,
and ends in a flexible `shape[]`. An array created with its extents known keeps
its zeroed store in the same block after the extents, rounded to 16 bytes, and
`data` points there. `resize_nd` still builds a fresh out-of-line store; the
old one is freed by `dynarray_free_store`, which skips an inline store. The
destructor does the same. `clone` copies into one allocation whatever its
source's store was.

`bucle_arc_alloc_zeroed(type_id, payload_size)` is the new core door: an
IRBuilder body in `llvm_runtime.cpp` beside `bucle_arc_alloc`, with the same
null contract, `calloc` by name so `--heaptrc` and `--fault-alloc` see it, and
the descriptor's `payloadSize` unconsulted. `bucle_arc_alloc_zeroed_checked` in
`bucle_rt_alloc.h` reports a negative size as an extent error.

Creation needed the extents before the allocation, so core's Tier-B protocol
changed: `DynArrayRuntimeFns` has `newShapedFn (i64 rank, i64 elemSize, i8*
extents) -> i8*` where it had `newFn`, `setExtentFn` and `commitFn`.
`impl_dynarray_default_alloc` builds the extent run in a hoisted alloca, as
BUCHAR's `.resize` lowering already did. BUCHAR was the only language supplying
those names, so the protocol was replaced, not extended. The rank-only
`buchar_dynarray_new` stays for the reconstruction path, which resizes later.

## The access

`impl_buchar_lower_for_in` and a new Tier-C `impl_buchar_lower_while` - which
wraps core `impl_lower_while` and is wired through all four LA5 sites - open a
`LoopHoistFrame`. It walks the loop's AST and calls the loop stable only when
every node is of an allowlisted kind, every call is a builtin (or `range`)
whose arguments are header-inert, every method call is `.dimensions`, and every
assignment target is header-inert. A user call is never allowed: a by-value
dynarray argument shares the caller's handle and a callee reaches every global.

For each dynarray subscripted on a plain name, declared outside the loop and
holding a slot at loop entry, the frame emits `buchar_dynarray_data` and one
`buchar_dynarray_dimension_or` per axis where the loop statement starts. Both
are null-safe, because they run even when the body does not. The subscript arm
then calls `buchar_dynarray_atK(data, i..., n..., elem_size)` with the static
element size. `atK` keeps `addrK`'s check order and diagnostic and reads no
memory. Frames live in BUCHAR's `Context` (LA3), carry the owning function, and
an inner loop reuses an enclosing loop's values.

In the optimized `subtract` loop no header load is left. `a`'s bounds check
folds into the trip count, the stride is a shift, and the body is two element
loads and one store. A top-level variable that is a module global has no slot
and is not hoisted.

## Measured

Chudnovsky pi at 100 000 digits, `run.py --build dev`, smallest of three: BUCHAR
1.578 s against C++ 0.456 s, from 1.69 s recorded before this phase. That is
about 0.11 s of the 0.25 s the profile attributed here. Trimmed results still
go through `resize_nd`, which moves them out of line, and that is `6-4`'s.
Allocations at 10 000 digits (`--fault-alloc 0`): 218 272, from 312 748.

## Files changed

- `src/compiler/backend/runtime/llvm_runtime.cpp` - `bucle_arc_alloc_zeroed`.
- `src/compiler/backend/runtime/bucle_abi.json`, `include/bucle/runtime/arc.hpp`,
  `src/compiler/backend/runtime/fragments/bucle_rt_alloc.h` - its record,
  declaration and checked door.
- `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
  `src/compiler/lowering/ops/lower_ops.cpp` - `newShapedFn` replaces the
  three-call creation protocol.
- `src/gen/emit_lower_package.cpp` - the `buchar_lower_while` supplement.
- `languages/buchar/runtime/buchar_collections_rt.c` - the layout, `new_shaped`,
  `data`, `at1`..`at4`; `set_extent` and `commit` removed.
- `languages/buchar/runtime/buchar_abi.json`,
  `languages/buchar/lowering/src/buchar_runtime.cpp` - the symbol records and the
  fragment's provided list.
- `languages/buchar/lowering/include/bucle/langs/buchar/lowering/context.hpp` -
  the hoist frames.
- `languages/buchar/lowering/include/bucle/langs/buchar/lowering/lower_ops.hpp`,
  `languages/buchar/lowering/src/lower_ops.cpp`,
  `languages/buchar/lowering/src/dynamic_lowerer.cpp`,
  `languages/buchar/lowering/buchar_lower.json` - the analysis, the frames, the
  subscript arm, `buchar_lower_while`, `new_shaped` at the linear-algebra result.
- `languages/buchar/lowering/src/lowering_engine.cpp`, `package.cpp`,
  `lowering_registry.generated.cpp` - submitted; the only three of 66 promoted
  files that differ.
- `tests/buchar/cases/compile/t1182_dynarray_loop_hoist/` - new, heap-balanced:
  `for` and `while`, ranks 1 and 2, a `ref` parameter, nested loops, a foreach
  that subscripts, string elements.
- `tests/buchar/cases/compile/t1183_dynarray_loop_header_changes/` - new,
  heap-balanced: resize in the loop, whole-array assignment, a `ref` callee, a
  callee growing a global the loop reads through a parameter, an outer resize
  around an inner loop. Every loop indexes past its entry extent, so a wrong
  hoist traps.
- `tests/buchar/cases/compile/t1184_dynarray_loop_hoist_out_of_range/` - new,
  runtime error from a hoisted access.
- `tests/buchar/cases/compile/t1185_dynarray_loop_hoist_bir/` - new, with deep
  goldens pinning `data` + `at1` in a stable loop and `addr1` in a resizing one.
- Goldens of `t244`, `t932` (allocation-fault counts), `t585`, `t929`, `t931`,
  `t932`, `t933`, `t951`, `t957` (BIR/LLVM: the creation call and the new door),
  each through `test.py update`, parity-gated.
- `tests/runtime/runtime_abi_baseline.json` - rewritten; the diff is exactly the
  seven added and two removed symbols.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-6-3-A and DG-6-3-B.
- `docs/todo.md` - the `6-3` entry, its gate row and class memberships removed;
  the defect plan reduced to `6-4`; `6-4` carries the inline-store constraint;
  `6-5`, `1-53` and `BUCLE/ABI-3` added; `9-2` re-measured.
- `docs/references/development/logs/buchar-6-3.md` - this log.

## Generated files regenerated

`bucle gen` for all three languages before the first Dev build, and BUCHAR again
after the emitter change; `bucle submit --language buchar --what all`;
`out/docs/phase_index.md`.

## Validated

- Dev and Stable built clean.
- BUCHAR compile parity: 1266/1266 on Dev and on Stable. With `--deep`, 1263 on
  each; the three failures - `t1171`, `t1172`, `t925` - fail identically on the
  Stable tree built before this phase, and are recorded under `9-2`.
- BUCHAR frontend 201/201; PASCALLI compile 264/264 and frontend 79/79; BUBAS
  compile 145/145 and frontend 30/30 - all parity, Dev.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match.
- `check_runtime_fragments.py`, `check_runtime_abi.py` (542 described against
  537 harvested), `check_vocabulary_agreement.py`: clean.
- Benchmark: every digit equal to the reference at 10 000 and 100 000.
- `validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- Hoisting is only as sound as the allowlist. A future node kind, builtin or
  method that can change a header must not be added to it without that
  question; `t1183` traps if one of today's mutation paths is hoisted.
- A null array read inside a hoisted loop now stops with
  `index i out of range [0, 0)` rather than an access violation.
- After a `resize` the inline store stays allocated and unused until the array
  is freed; `6-4`'s in-place shrink is what returns that space to use.
- `harvest_runtime_abi.py --write-baseline` left `energy.buex` and `force.buex`
  in the repository root; they were deleted, and the tool defect is
  `BUCLE/ABI-3`.
- `1-53` - plain parameters are mutable despite the guide - was found while
  writing the tests. The hoisting does not depend on it being fixed, and the
  cases mutate only through `ref` and globals.
