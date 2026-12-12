<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-47 - A rank-only `dynarray`, `vector` and `matrix`

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Kind:** feature-implementation. Owed: the BUCHAR feature-catalogue entries
`data-types.dynamic-array`, `data-types.runtime-sized-dynamic-array-and-resize`
and `data-types.vector-and-matrix`, or a new `data-types` entry for the
rank-only spelling beside them.

**Origin.** Split out of `BUCHAR/1-96` (its former U4 second item), from the
downstream report `2026-11-13-pump-probe-usability-observations`. A collection's
arguments after the element type are its initial extents, and their count is
its rank. Where no extent is meant - a parameter, a return type, a record field
holding a runtime-sized table - the rank has to be written as placeholder
extents: a rank-3 parameter is `ref f: dynarray[float, 1, 1, 1]`, and
`dynarray[float, 3]` is rank 1. At `91d4711e0`, 144 signature sites in the
tracked `.bu` sources write such all-ones placeholders.

**Gate DG-5-47-A - resolved 2026-11-15.** Options A (a whole-axis marker per
axis) and D (bare `vector[T]` and `matrix[T]`). Record:
`docs/languages/buchar/decisions.md`. Option B, a named rank
(`dynarray[T, rank = 3]`), is the deferred `BUCHAR/5-46`.

## The spelling

```buchar
def smooth(ref field: dynarray[float, .., .., ..]) -> int:   # rank 3
    return 0;
::

def norm(v: vector[float]) -> float:                          # = vector[float, ..]
    return 0.0;
::

type Table = record:
    cells: matrix[float];                                     # = matrix[float, .., ..]
::

var grid: dynarray[float, .., ..];      # empty, rank 2; sized by .resize(n, m)
grid.resize(4, 5);
```

- **`..` is one axis of any extent.** `dynarray[T, ..]` has rank 1,
  `dynarray[T, .., ..]` rank 2, and so on. It is BUCHAR's existing whole-axis
  spelling: `v[.., j]` in a view slice (`BUCHAR/5-23`). `'..'` is already a
  terminal and is not in FIRST(`<expr>`) - the `<slice_spec>` fork proves both -
  so `<dynarray_size_opt>` gains one LL(1) alternative per axis and no terminal
  is renumbered.
- **In a parameter, a return type and a record field** it states the rank only,
  which is all an extent states there today (rank-only compatibility). The
  existing `1, 1, 1` placeholders keep compiling and keep their meaning.
- **In a declaration** it makes an empty array of that rank, every extent 0,
  filled by `.resize(...)`, by assignment or by a load. A declaration that
  writes extents keeps its meaning exactly.
- **`vector[T]` is `vector[T, ..]`, and `matrix[T]` is `matrix[T, .., ..]`**
  (option D). `vector[T, .., ..]` and `matrix[T, ..]` are the existing B0034
  rank refusal.
- **Bare `dynarray[T]` stays refused** (B0034): it states no rank. Its message
  names `dynarray[T, .., ..]` beside `dynarray[T, d1, ...]` and `list[T]`, and
  the `vector` and `matrix` messages name their bare forms.
- **All axes are `..` or none is.** `dynarray[float, n, ..]` is refused with a
  positioned diagnostic. This is the conservative reading of DG-5-47-A, and
  lifting it is a later gate.
- **The constructor form is not reached.** `dynarray[T, .., ..](src)` parses,
  because the constructor reuses `<dynarray_size_opt>`, and is refused by
  semantics with a positioned diagnostic until a phase gives it a meaning.
- **A diagnostic naming such a type writes `..`** for each placeholder axis, so
  a refusal quotes the type as it was written.
- `view`, `array`, `sparsearray` and `sparsematrix` are untouched.

## Sites

- Grammar, class G: `<dynarray_size_opt>` in
  `languages/buchar/grammar/modules/buchar_types.bg`; regenerate all three
  languages and submit the indexed BUCHAR records.
- Semantics, class H: the dynarray type hook in
  `languages/buchar/sem/src/json_hooks.cpp` (the `spelling` rank check and the
  bare-type B0034, about line 5595), and wherever the type printer writes an
  extent. A `..` axis needs a representation the printer can tell from a
  runtime extent (`kDynExtentRuntime`); whether that is a new sentinel is the
  implementer's, provided P1/P2 parity holds.
- Lowering: none expected. An empty declaration is the existing extent-0 path
  (`dynarray[int, 0]` is used today). If the lowering of a declaration must
  change, the phase also takes class L and says so in its log.

## Documentation owed

The guide master (`Data types/Dynamic array`, `Runtime-sized dynamic array and
resize`, `Vector and matrix`, and the function-parameter section that shows
`dynarray[float, 1, 1]`), regenerated with
`python tests/docs/render_snippet_docs.py`; the B0034 master and page;
`docs/languages/buchar/user/current_limits.md` and
`diagnostics_and_pitfalls.md` where they describe the placeholder extents; the
feature catalogue.

**Not in this phase:** rewriting the existing `1, 1, ...` placeholders in
tests, examples, the standard library and the benchmarks. They keep their
meaning; a codemod is a phase of its own if wanted.

## Validation owed

Success cases: a `..` parameter, return and record field of rank 1, 2 and 3
receiving arrays of different extents; an empty `..` declaration resized and
indexed; bare `vector[T]` and `matrix[T]` as a parameter and a field; and a
`1, 1` placeholder signature unchanged beside a `..` one. Refusal cases: bare
`dynarray[T]`, mixed `n, ..`, `vector[T, .., ..]`, `matrix[T, ..]`, the
constructor form, and an index count that disagrees with a `..` rank (B0067).
All under `parity`, at `-O 0` and `-O 2`, heap-balanced where they allocate,
plus the BUCHAR frontend and compile suites complete, because the grammar
changes.
