<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-78 - copying an aggregate clones its sparse leaf

**Commit:** `284d9201` (2026-10-14)

`var b: holder = a; a.k.add(1, 1, 2.);` changed `b.k` too, for a record
`holder` with a `sparsearray` field. Found by `BUCHAR/6-12`. Every copy of an
aggregate that goes through its element witness shared a sparse leaf with the
original. That covers a declaration from a variable, a container's copy-in
(`append`, `insert`, a list or `dynarray` or `assoc` copied whole), a parameter
copied into a local, a returned parameter or element, an `own` parameter, a
nested record, a static array of records, and a static array of bare sparse
values. A `sparsematrix` field behaved the same. The heap stayed balanced,
because a shared leaf is retained, not released twice, so each case was a wrong
answer rather than a crash. A whole-aggregate assignment `b = a` already
copied, through `BUCHAR/6-12`'s assign walk.

## The mechanism

`emit_aggregate_arc_walk`'s copy-in clones a leaf through the clone name its
caller supplies for that kind, and retains any other leaf, which is right only
for a `string`. The walk and `impl_ensure_aggregate_elem_witness` took names for
`dynarray`, `list`, `set` and `assoc` only, so a sparse leaf took the retain
branch.

## The fix

The walk and the witness take two more clone names, `sparseArrayCloneFn` and
`sparseMatrixCloneFn`, trailing and defaulted like the others. The copy-in arm
clones a sparse leaf through them, and the recursion passes them on. Retain and
destroy need no name. The witness is emitted once by name, so both of its
producers supply them. `ensure_buchar_aggregate_elem_witness` names
`buchar_sparsearray_clone` and `buchar_sparsematrix_clone`. Core's
`emit_collection_elem_mark`, which emits it for an assigned literal, reads the
`sparsearray` and `sparsematrix` keys of the Tier-B table it already reads, so
whichever runs first emits the same body. The names come from the table entries
`6-12` added, and no language JSON changed. PASCALLI supplies neither name, so
its witnesses are unchanged. No op was added, and both pipelines reach the same
C++.

## Coverage

`t1291_aggregate_copy_clones_sparse_leaf`, heap-balanced and parity-gated
before its golden was written. It covers every position above, both sparse
kinds, and a loop variable copied into a local. The pre-fix compiler prints a
shared value on 13 of its 14 lines. 22 probes under
`local/playground/buchar/1-78/` ran under `--heaptrc` at `-O 0` and `-O 2`.

## Files changed

- **Core:** `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
  `src/compiler/lowering/ops/lower_ops.cpp`.
- **Language:** `languages/buchar/lowering/src/lower_ops.cpp`.
- **Tests:** `t1291`.
- **Documentation:** `docs/languages/buchar/implementation_constraints.md`
  (the aggregate copy-in joins the sites that must list every ARC kind);
  `docs/todo.md`; this log.

## Generated files regenerated

None needed. `1-77`'s regeneration is current, and no grammar, language JSON,
template or emitter changed.

## Validated

- Dev and Stable built with no warnings.
- Dev, `--strategy parity`, every suite because core lowering changed: BUCHAR
  compile 1384/1384, BUCHAR frontend 201/201, PASCALLI compile 271/271,
  PASCALLI frontend 79/79, BUBAS compile 145/145, BUBAS frontend 30/30.
- Stable, `--strategy hardcoded`: BUCHAR compile 1384/1384.
- Dev, `--strategy hardcoded --deep`: 1374/1384. The ten failures are the
  drift `6-12` and `1-77` recorded. All 19 failing artifacts are
  byte-identical to a build of the sources before `1-77`, so no deep golden
  moved.
- `harvest_runtime_abi.py --check-baseline` (556 symbols, unchanged),
  `check_runtime_abi.py`, `check_runtime_fragments.py`,
  `check_runtime_ownership.py` and `check_vocabulary_agreement.py` hold.
- `check_examples.py --build dev --filter buchar`: 46/46.
- `test.py idempotence --language buchar --build dev`: OK.
- `git diff --check`: clean. `validate_agent_docs.py` reports one item only:
  `1-77`'s log still says **Commit:** `pending`, which `sync_log_metadata.py`
  resolves to `87181080` in the maintainer's closing pass.

## Remaining risk

- `emit_collection_elem_mark` still passes no `variant` names, so an assigned
  literal of a record with a `variant` leaf can emit that type's witness
  without them, before BUCHAR emits it with them. That is `1-79`'s neighbour,
  and is unchanged here.
- The branch is based on `1-77` (`87181080`), not yet on `integration`.
