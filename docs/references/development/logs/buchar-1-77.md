<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-77 - a sparse value is constructed, owned and copied like a collection

**Commit:** `87181080` (2026-10-14)

`type holder = record: k: sparsearray[float, 3, 3]; ::` then
`var a: holder; print(a.k.nnz);` segfaulted, and so did a `sparsematrix` field.
Found by `BUCHAR/6-12`. The phase opened a debugging campaign on the sparse
kinds, and the queued defect was the first of five sites that each list the
ARC-owning kinds and each left the two sparse ones out. Every one fell to the
POD branch: a null handle on first use, one handle shared by two owners, or a
handle never released. The fourth defect is not sparse-specific.

## The defects

1. **Declaration.** `construct_arc_value_at` built every ARC leaf except a
   sparse one. Its comment said no null sparse handle could be reached, because
   semantics refuses to index one through a member, but `.nnz`, `.add` and
   every other member call reach it. Every declared position segfaulted: a
   record field (also through `holder()` and `holder(tag = 2)`), a nested
   record, a static array or `dynarray` of such a record (declared or grown),
   a tuple item, a module global, and a bare sparse element of a static array
   or `dynarray`.
2. **A container of sparse values.** `elem_arc_kind` knows `string` and the
   four collections, and a container installs a fixed witness only for those,
   else the aggregate's per-type witness. A `dynarray`, `list` or `assoc` of
   `sparsearray` or `sparsematrix` therefore had no witness. It never released
   an element: `dynarray[sparsearray[float, 2, 2], 2]` leaked 8 blocks on
   Stable too. It also never copied one in, so `l.append(k)` shared `k`, a
   copied `dynarray` shared its elements and over-released them, and resizing
   one segfaulted.
3. **A borrowed sparse value copied out.** `clone_own_collection` returned a
   sparse value unchanged. A list converted to `dynarray[sparsearray[...]]`
   shared its elements, and `return h.k` or `return l[0]` of a sparse field or
   element handed back a handle both owners released, which segfaulted on
   Stable.
4. **An assigned literal.** `d = [x, y]` over collection variables stored their
   handles: the array and the variables were one value, released twice.
   A declaration's literal has cloned a borrowed element since B3b-(2). The
   assignment path built its `DynArrayRuntimeFns` from the Tier-B table without
   the element clones, which affected `list`, `set` and `assoc` elements as
   well as sparse ones. `dynarray` elements were cloned already.
5. **An unnamed `sparsematrix`.** `sparsematrix[T, n, m](k)` and
   `sparsematrix[T, n, m]()` did not register their result on the statement
   frame, as a collection constructor does (1-11/R1). Every use that only
   read it leaked it: `.nnz` and a subscript on it, an operand of `*`, a `for`
   body (once per iteration). Once (2) gave the containers a witness,
   `list.append`, `assoc.insert` and `assoc.put` copied their argument in and
   leaked it too.

## The fix

- **`construct_arc_value_at`** constructs `SparseArray` and `SparseMatrix`
  through `emit_class1_default_value`, as it does the other leaves.
- **Core `impl_ensure_pointer_elem_witness`** emits, once per clone function,
  `__arc_ptr_elem_witness_<clone>`, with the fixed witnesses' op contract. Op 0
  clones the element in, and leaves a null slot alone because the sparse clones
  read their source unconditionally. Op 1 retains it and op 2 releases it. The
  logic is generic and the clone name is the language's (Tier B). BUCHAR's
  `ensure_buchar_elem_witness` returns it for a sparse element, else the
  aggregate witness. `mark_aggregate_elem_witness` (`dynarray` and `list`),
  `set_install_elem_witness` and `assoc_elem_desc` call it. Core's
  `emit_collection_elem_mark` installs it for the `dynarray` an assigned
  literal builds, from the `sparsearray` and `sparsematrix` keys of the table.
  The witness is emitted in lowering rather than added to the fixed set in
  `buchar_runtime.cpp`. A body filled after the fragment link names the
  sparse clone too late to select the sparse fragment, and a program that only
  declares an empty `list[sparsematrix[...]]` links that fragment for no other
  reason. In a unit module it is internal, like every non-exported function.
- **`clone_own_collection`** clones the two sparse kinds.
- **`DynArrayRuntimeFns`** gained `sparseArrayCloneFn` and
  `sparseMatrixCloneFn`. The literal path clones a borrowed sparse element.
  BUCHAR's `buchar_dynarray_fns` names both, and core's assignment path now
  reads `list`, `set`, `assoc`, `sparsearray` and `sparsematrix` from the
  table it already took.
- **`impl_buchar_lower_sparsematrix_construct`** calls `noteArcTemp` on both
  results. Every site that takes ownership already withdraws a constructor's
  temporary, so a declaration, an assignment, a field, a `dynarray` element and
  a return keep it, with no change at those sites.

No op was added and no language JSON changed. Both pipelines reach the same
C++, and the table the assignment reads is the same data in both, so dynamic
and hardcoded agree by construction (no P3/LA5 site).

## Decisions taken without a gate

- **A new core function.** `impl_ensure_pointer_elem_witness` is a public core
  helper. It mirrors `impl_ensure_aggregate_elem_witness`: same op contract,
  same emit-once by name, a language-supplied clone. The alternative, two more
  fixed runtime witnesses, needs new ABI symbols and cannot select its fragment
  (see above). A third option was a BUCHAR-only emitter, but core's
  assigned-literal marker could not reach it.
- **Scope.** The maintainer asked for every unrecorded defect found on the way
  to be fixed in this phase. Defects 2 to 5 were unrecorded. `1-78` (a record's
  sparse field is retained by the aggregate witness's copy-in rather than
  cloned) and `1-79` were recorded and are left to their phases. Both still
  reproduce.

## Coverage

Four heap-balanced cases, each parity-gated before its golden was written:

- `t1287_sparse_leaf_declared_construction` - every position of defect 1.
- `t1288_sparse_element_value_semantics` - defects 2 and 3. Append, insert,
  extend, literal, constructor, whole and element assignment, `for ref`, pop,
  reverse, a parameter copied into a local, a `dynarray` literal, copy and
  conversion, an `assoc` insert, put, copy and remove, a `sparsematrix`
  element, and a field or element returned.
- `t1289_sparse_rvalue_temporaries` - defect 5, in every reading and every
  owning position.
- `t1290_assign_literal_borrowed_elements` - defect 4 for `list`, `set`,
  `assoc`, `dynarray` and `sparsearray` elements. The pre-fix Stable compiler
  prints `3 3 3` and reports six over-releases.

Before the cases, 67 probes under `local/playground/buchar/1-77/` ran under
`--heaptrc` at `-O 0` and `-O 2`. All end balanced, and the two optimisation
levels print the same output.

## Files changed

- **Core:** `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
  `src/compiler/lowering/ops/lower_ops.cpp`.
- **Language:** `languages/buchar/lowering/src/lower_ops.cpp`.
- **Tests:** `t1287` to `t1290`.
- **Documentation:** `docs/languages/buchar/implementation_constraints.md`
  (every site that lists ARC kinds lists all of them); `docs/todo.md`, which
  closes `1-77` and also drops two entries a merge had restored
  (`BUCLE/UNIT-FAIL-1` and the unit-system defects, landed by `bc689ae3` and
  by `2-3` to `2-6`) and the completed members of the worktree plan; this log.

## Generated files regenerated

`bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build. No
grammar, language JSON, template or emitter changed, so nothing was submitted.

## Validated

- Dev and Stable built with no warnings.
- Dev, `--strategy parity`, every suite because core lowering changed: BUCHAR
  compile 1383/1383, BUCHAR frontend 201/201, PASCALLI compile 271/271,
  PASCALLI frontend 79/79, BUBAS compile 145/145, BUBAS frontend 30/30.
- Stable, `--strategy hardcoded`: BUCHAR compile 1383/1383.
- Dev, `--strategy hardcoded --deep`: 1373/1383. The ten failures are the
  drift `6-12` recorded (`t1171`, `t1172`, `t1177`, `t1185`, `t583`, `t585`,
  `t761`, `t925`, `t951`, `t957`). A Dev build of the unchanged base sources
  fails the same ten, and all 19 failing artifacts are byte-identical between
  the two builds, so no deep golden moved.
- `harvest_runtime_abi.py --check-baseline` (556 symbols, unchanged: the new
  witnesses are program code), `check_runtime_abi.py`,
  `check_runtime_fragments.py`, `check_runtime_ownership.py` and
  `check_vocabulary_agreement.py` hold.
- `check_examples.py --build dev --filter buchar`: 46/46.
- `test.py idempotence --language buchar --build dev`: OK.
- `validate_agent_docs.py` and `git diff --check`: clean.
- `check_program_target.py` was not run; it fails on the queued `shlb` entry,
  which this phase does not touch.

## Remaining risk

- `1-78` and `1-79` are unchanged. A record with a sparse field appended to a
  list, or copied into a new binding, still shares that field.
- `own` parameters of a sparse type are refused by semantics, so the
  `own` clone path is unreachable for them and untested.
- `emit_collection_elem_mark` still passes no `variant` names to the aggregate
  witness, so an assigned literal of records with a `variant` leaf keeps the
  behaviour `1-79` describes.
