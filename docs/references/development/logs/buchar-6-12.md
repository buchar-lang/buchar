<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/6-12 - an assignment copies into a collection's own storage

**Commit:** `6f8010ca` (2026-10-14)

An assignment from a borrowed collection cloned the source, released the
target and stored the clone. `factors = a;` between two `matrix[float, n, n]`
values therefore allocated a store and freed one every time, where
`std::vector`'s assignment copies into the storage it already has. On Windows
a freed block of about 60-82 KB goes back to the system and faults in again,
which `BUCHAR/BENCHMARK-6` measured as `lu` at 1.8x C++ at `n = 100`. Now a
target that nothing else holds, and whose shape fits, is refilled in place.
This covers all six collection kinds an assignment reaches, and the collection
fields of a record, tuple or static array assigned whole.

## Decision gate

`DG-6-12-A`, resolved by the maintainer as (B): a runtime assign door per
kind, rather than a test emitted by lowering or a reference-count test in core
with a copy door. The options and reasoning are in
`docs/languages/buchar/design_visions_and_plans.md`, *Assigning into a
collection's own storage*. The maintainer also chose all six kinds over
`dynarray` and `list` alone.

`DG-6-12-B`, raised when the maintainer extended the phase to whole
aggregates, resolved as (A): a per-type assign function emitted by core
lowering, rather than a fourth op on the element witness or the same walk
inline at every site. The reasoning is in the same section.

## The change

**Runtime.** `buchar_<kind>_assign(target, source)` for `dynarray`, `list`,
`set` and `assoc` in `buchar_collections_rt.c`, and for `sparsearray` and
`sparsematrix` in `buchar_sparse_rt.c`. Each follows the contract of
`bucle_string_arc_append`: it consumes the caller's reference to the target and
returns the handle to store. If the source is the target, it returns the
target. If the target's reference count is 1 and its shape fits, it releases
the old elements, copies the source's bytes and copies the elements in. Any
other target is released and replaced by `buchar_<kind>_clone`, which is what
every assignment did before. What fits:

| Kind | Refilled when the target has |
| --- | --- |
| `dynarray` | the same rank, extents, element size and element descriptor |
| `list` | the same element size and descriptor, and a capacity that holds the source's length |
| `set` | the same capacity, element size, descriptor and key witness |
| `assoc` | the same capacity, key and value sizes, descriptors and key witness |
| `sparsearray` | the same rank and element size, and a capacity that holds the source's entries |
| `sparsematrix` | the same rows, columns, element size and nonzero count |

A refilled `dynarray` keeps its store, capacity and extents, so no fact
lowering hoisted from its header goes stale. A `set` or `assoc` takes a copy of
the source's table, tombstones included, so `used` stays exact. The six
symbols are described in `buchar_abi.json` and listed in the two fragments'
`provides` vectors in `buchar_runtime.cpp`.

**Lowering.** `impl_assign_value_at`, in core's `lower_ops.cpp`, gained
`assign_borrowed_collection`. The `dynarray` arm, the `list` arm and the
`set`/`assoc`/sparse arm call it first. When the source is a borrowed lvalue
(`impl_source_is_borrowed_lvalue`, the classifier the arms already used) and
the language names a `<kind>_assign` door in its Tier-B clone table, the
assignment becomes `store(addr, door(load(addr), source))`. Otherwise the arm
runs as before. An owned value is still moved in, and an array literal still
fills a new array. BUCHAR names the six doors in both `collectionCloneFns`
tables of `buchar_lower.json`. PASCALLI names none, so its output is unchanged.
Both pipelines carry the table as data and no op was added, so dynamic and
hardcoded agree by construction (no P3/LA5 site).

**Whole aggregates.** A record, tuple or static array was assigned in three
steps: the element witness released every ARC leaf of the target, one copy
moved the bytes, and the witness copied every leaf in. By then the target's
collections were gone, so no door could refill them. The aggregate arm of
`impl_assign_value_at` now calls `__arc_assign_<T>(dst, src)` instead, when
the source is borrowed and `aggregate_assign_walkable` finds a collection leaf
with a door and no `variant` leaf. `ensure_aggregate_assign_fn` emits it once
per type, named by `witness_type_key` as the witness is.
`emit_aggregate_assign_walk` pairs the two values field by field: a field that
owns nothing is copied as bytes, a `string` or resource is retained and the old
one released, a collection goes through its door (or its clone, where the table
names no door), and a nested record, tuple or static array recurses. A type with
a `variant` leaf, a string-only aggregate, PASCALLI's types and a moved value
keep the three steps.

The walk does not depend on the element witness being emitted, and the three
steps do. `states[1] = states[0]` between two elements of an
`array[inner, 2]`, with `inner` holding a `list`, used to leave both elements
sharing one list, because no witness for `inner` existed there to copy the
list in. It now copies. The same shape with a `variant` field still shares,
recorded as `1-79`.

## Measured

On the i7-10700. Stable, built from the base before the edit, against Dev,
both `-O 2`, smallest of 200 trials of `lu.exe`:

| n | before | after |
| ---: | ---: | ---: |
| 80 | 37.4 µs | 36.4 µs |
| 96 | 89.9 µs | 58.8 µs |
| 100 | 96.9 µs | 65.0 µs |
| 104 | 106.8 µs | 72.4 µs |
| 300 | 1.771 ms | 1.782 ms |

The record, `results/i7-10700.json`, puts BUCHAR at 1.12x C++ at `n = 100`,
0.89x at 300 and 1.00x at 1000. The i5-8350U record had 1.8x at `n = 100`.

## Decisions taken without a gate

- **The record moved to this machine.** The maintainer chose to re-record `lu`
  on the i7-10700. `results/i7-10700.json` replaces `results/i5-8350u.json`.
  The README's checked-C++ table remains the i5-8350U measurement and now says
  so.
- **The phase took in whole aggregates.** The maintainer asked for the
  aggregate case after the first report, so it is part of `6-12` rather than a
  phase of its own.
- **`list` keeps its capacity**, as the table in the gate's question stated:
  after `m = l`, `m.capacity` reports the buffer `m` already had, not an exact
  fit. `t1282` pins it.

## Files changed

- **Core:** `src/compiler/lowering/ops/lower_ops.cpp`.
- **Language:** `languages/buchar/runtime/buchar_collections_rt.c`,
  `buchar_sparse_rt.c`, `buchar_abi.json`;
  `languages/buchar/lowering/buchar_lower.json`, `src/buchar_runtime.cpp`, and
  the submitted `src/package.cpp` and `src/lowering_engine.cpp`.
- **Tests:** new `t1282_collection_assign_in_place` (all six kinds, ARC and
  collection elements, element, `ref` and global targets, a `for` and a
  parameter still holding the target, a shape that differs, self-assignment;
  heap-balanced), `t1283_collection_assign_door_bir` (deep: one door call
  per assignment, the owned move unchanged, one `__arc_assign_pair` call for a
  record), and `t1284_aggregate_assign_in_place` (nested records, a tuple, a
  static array of lists, a record element, self-assignment, a field shape that
  differs, a `for` still holding a field, a `variant` field on the old path;
  heap-balanced). `expected.ll` of `t1185`, `t1264`,
  `t1279`, `t1280`, `t1281`, `t929`, `t931`, `t932` and `t933`, which link the
  collections or sparse fragment. Each now carries the `bucle_arc_refcount` body
  the new doors call, and changed only in that body and in attribute numbering.
  `tests/runtime/runtime_abi_baseline.json` gained the six symbols.
- **Benchmark:** `benchmarks/cross_language/lu/results/i7-10700.json` (new;
  `i5-8350u.json` removed), its `content/`, and `README.md`.
- **Documentation:** `docs/languages/buchar/authoring/benchmarks/cross_language/09_lu_master.md`
  and the rendered `docs/languages/buchar/benchmarks/cross_language/lu.md`;
  `docs/languages/buchar/design_visions_and_plans.md` (DG-6-12-A and
  DG-6-12-B);
  `docs/languages/buchar/implementation_constraints.md` (the refill relies on
  the reference count); `docs/references/phases/buchar-benchmark.md` (the
  defect's bullet rewritten as the page-fault measurement rule, and `6-12`
  removed from the re-record list); `docs/todo.md` (`6-12` and its gate row
  closed, and three defects found on the way recorded as `1-77`, `1-78` and
  `1-79`); this log.

## Generated files regenerated

`bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build, then
`bucle gen` and `bucle submit --what all` for BUCHAR. Of the submitted
products, only `package.cpp` and `lowering_engine.cpp` changed. Benchmark
content was regenerated with `benchmarks/generate_content.py`, and the pages
with `render_snippet_docs.py`. That script rewrites every other benchmark's
SVGs with LF endings, so those were returned to CRLF and show no change.

## Validated

- Dev and Stable built with no warnings.
- Dev, `--strategy parity`: BUCHAR compile 1377/1377, BUCHAR frontend 201/201,
  PASCALLI compile 271/271, PASCALLI frontend 79/79, BUBAS compile 145/145,
  BUBAS frontend 30/30. All three languages were run because core lowering
  changed.
- Stable, `--strategy hardcoded`: BUCHAR compile 1377/1377.
- Dev, `--strategy hardcoded --deep`: 18 failures before the golden refresh.
  Ten were deferred `9-2`'s cases, failing on the artifacts `9-2` records. The
  other eight, plus `t1185`'s `.ll`, failed on `.ll` alone. Each case's BIR was
  identical to the pre-change Stable tree's, and its `.ll` differed only by the
  `bucle_arc_refcount` body and attribute renumbering. Those nine `.ll` goldens
  were refreshed with `test.py update --deep --force --case <case>` under
  parity, and every other golden that update wrote was restored. After the
  refresh, and again after the aggregate walk, 1367/1377: the same ten `9-2`
  cases, `t1185` again on sem alone. `t585`, `t951` and `t957` take the same
  `.ll` churn inside drifted goldens that `9-2` owns. The aggregate walk left
  the BIR and `.ll` of all ten byte-identical.
- `harvest_runtime_abi.py --check-baseline`: exactly the six new symbols,
  then re-recorded; unchanged by the aggregate walk, whose functions are
  program code. `check_runtime_abi.py`, `check_runtime_fragments.py`,
  `check_runtime_ownership.py` and `check_vocabulary_agreement.py` all hold.
- `check_examples.py --build dev --filter buchar`: 46/46.
- `test.py idempotence --language buchar --build dev`: OK.

## Remaining risk

- `lu`, `matmul` and `interpreter` are now recorded on the i7-10700, and every
  other page on the i5-8350U.
- `set` and `assoc` targets refilled in place iterate in the source's slot
  order, where a clone re-adds the keys and can order them differently. No
  golden moved, and hash iteration order is not specified.
- A record, tuple or static array with a `variant` leaf is still assigned in
  three steps, so its collection fields are cloned anew; with no witness
  emitted, they are shared (`1-79`).
- `__arc_assign_<T>` unrolls a static array per element, as the element
  witness does, so a large static array of collections emits a large function.
- Copying a record into a new binding shares a sparse field (`1-78`), and a
  declared record leaves a sparse field null (`1-77`). Both predate the phase;
  only assignment of a whole record now copies a sparse field.
- Every standalone module that links the collections or sparse fragment now
  carries `bucle_arc_refcount`, so the deep `.ll` goldens of such cases moved
  once more.
- The branch is based on `6-11` (`d0d51451`), not on `integration`, which does
  not yet hold `6-10` or `6-11`.
