<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-87 - a negative run-time sparse extent is refused when built

**Commit:** `cf284462` (2026-10-21)

A `sparsearray` or `sparsematrix` whose run-time extent is negative is now
refused where it is created, as a `dynarray` already was:
`var m: int = 0 - 1; var k: sparsearray[float, m, 2];` stops with
`runtime error: 'sparsearray' cannot hold -1 elements` at the declaration,
instead of accepting `k.add(0, 0, 1.)` and stopping only at
`sparsematrix[float, m, 2](k)` with "sparse coordinate outside the declared
matrix shape". A compile-time negative extent was already refused by
semantics with B0033. No gate was needed.

## Cause and blast radius

`buchar_sparsearray_set_extent` stored whatever it was handed, and
`buchar_sparsematrix_new` saw its row count only through the `rows + 1` offsets
it allocates. Measured on the Dev build, hardcoded, before the fix:

| Construct, run-time extent | Before |
| --- | --- |
| `dynarray[float, m, 2]`, m = -1 | refused at creation |
| `sparsearray[float, m, 2]`, m = -1 | accepted; failed at conversion as a coordinate error |
| `sparsearray[float, 3, n]`, n = -4 | accepted |
| `sparsematrix[float, m, 2]`, m = -1 | accepted; `dimensions(0)` answered -1 |
| `sparsematrix[float, m, 2]`, m = -3 | refused, reporting -2 |
| `sparsematrix[float, 2, n]`, n = -2 | accepted |
| `sparsematrix[float, m, 2](k)`, m = -1 | accepted |
| `sparsematrix[float, m, 2]`, m = INT64_MAX | `rows + 1` overflowed |

The entry named only `sparsearray`; `sparsematrix` carried the same defect in
the same fragment and is fixed with it. `list`, `set` and `assoc` take no
extent, a static `array` extent is compile-time only, and the `.bud` loader
already refuses a negative shape before either reshape thunk runs.

## What changed

All in `languages/buchar/runtime/buchar_sparse_rt.c` (class F).

- `buchar_sparsearray_set_extent` refuses a negative extent through
  `bucle_rt_extent_error("sparsearray", extent)`, the refusal
  `buchar_dynarray_new_shaped` gives.
- `buchar_sparsematrix_new` refuses a negative row or column count, and a row
  count of INT64_MAX whose offsets cannot be counted, before allocating. A
  declaration and a conversion (`buchar_sparsematrix_finalize`) both build
  there, so one check covers both.

No symbol was added; the fragment already reached `bucle_rt_extent_error`
through the checked allocation doors. `languages/buchar/runtime/buchar_abi.json`
carries the two refusals in the functions' descriptions. Lowering, semantics and
core are unchanged.

## Cases

All four passed parity before their goldens were written.

- `t1348_sparsearray_create_negative_extent`: the entry's reproducer, refused at
  the declaration before `add` runs.
- `t1349_sparsematrix_create_negative_columns`: a negative column count, which
  nothing read before.
- `t1350_sparsematrix_convert_negative_rows`: a conversion with -1 rows from an
  empty source, which `rows + 1 = 0` let through.
- `t1351_sparse_create_zero_extents`: a run-time zero extent is still accepted
  by a declared `sparsearray`, a declared `sparsematrix` and a conversion.

## Documentation

- `docs/languages/buchar/implementation_constraints.md`, *Runtime*: no sparse
  extent is negative, and `buchar_sparsematrix_adopt` checks nothing.
- `docs/todo.md`: the entry removed, with the *Extent defects* heading it was
  the last member of.

## Validation

Dev regenerated for all three languages before the first build. Dev and
Stable builds warning-free. BUCHAR compile: 1773 passed, 0 failed under
`--strategy parity` on Dev, and 1773 passed, 0 failed hardcoded on Stable.
BUCHAR frontend parity: 201 passed. `check_runtime_abi.py`: the described
symbols agree with the baseline; `check_runtime_fragments.py` and
`bucle run --check-runtime-fragments`: every fragment external resolves.
`validate_agent_docs.py` and `git diff --check` clean. No existing golden
moved. No canonical JSON or generator input changed, so nothing was submitted.
