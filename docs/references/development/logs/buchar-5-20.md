<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-20 - expression extents and runtime-extent module globals

**Commit:** `bce5b40b` (2026-08-14)

The two deferred follow-ups from 5-19, plus the symmetry the first of them
exposed. Nothing here miscompiled before; all three were declines, one at the
parser and one at semantics.

**A dimension is now an expression, not a primary.** Every collection dim slot
took `<primary_expr>`, so an extent could only be a literal or a bare identifier.
`<array_size_opt>`, `<dynarray_size_opt>`, `<view_size_opt>`,
`<sparsearray_size_opt>` and `<sparsematrix_size_opt>` now take a full `<expr>`,
so `array[int, n + 1]`, `dynarray[int, n + 1]`, `sparsearray[float, n + 1, n]`
and the `vector`/`matrix` spellings parse in every slot of a multi-dimensional
shape. No semantic or lowering change was needed anywhere: the const-folder
(`evaluateIntegerConstant`), the 5-19 runtime path, and the sparse/view readers
(`buchar_sparse_extent`, `buchar_read_extent_list`, which already fold constants
and mark a non-constant axis `kDynExtentRuntime`) all accepted a full expression
tree already. Only the grammar had been holding it.

The widening is LL(1)-safe for the same reason `<expr_sequence>` is — no operator
in the `<expr>` chain can begin with `,` or `]`, so neither the dim-list loop exit
nor the closing fork becomes ambiguous — and it introduces no lexer terminal, so
the token table did not renumber and the error goldens embedding `id=NNNN` were
untouched. Regenerating moved `<expr>` earlier in rule order, renumbering its
callee tag 47 → 42; that is the whole of the generated parser diff.

**The `sparsematrix` storage tag cost nothing, for a precise reason.** Widening
the dim list widens the tag slot too, since the grammar never distinguished them
— `sparsematrix[T, n, m]` and `sparsematrix[T, n, m, csr]` are one extent list,
because a tag and an extent are both identifiers and no LL(1) fork separates
them. So `sparsematrix[float, n, m, a + b]` now parses, and is then rejected by
the resolver check that already rejected `sparsematrix[float, n, m, 3]`, with the
words it already used: *"the third 'sparsematrix' argument is a storage format,
not a dimension"*. A bare `csr` still arrives as an `IdentifierASTNode`, because
`<postfix_expr>` with no suffix and `<expr>`'s zero-iteration loops leave a
primary untouched. Verified in both directions rather than reasoned about (t663,
t664).

**Two dimension slots stay narrow, and should.** `quantity[D, n]` is a retired
form whose resolver reads the size node's `text` only to echo it back in
*"'quantity[D, n]' is retired - write 'vector[D, n]'"*; a compound expression has
no `text`, so widening it would blank the message it exists to produce.
`string[N]` needs nothing — it already has its own `<fixed_string_capacity_expr>`
sub-grammar and has always accepted expressions.

The view *constructor* (`view[int, 1..3](d)`) parses through a separate
`<slice_spec_list>` rule that already used `<expr>`; only the type annotation
went through `<view_size_opt>`, so the slice syntax is untouched (t437 unchanged).

A stale comment on `<array_size_opt>` claimed the dimension was "the maximum
zero-based index, not the element count". It is the element count:
`array[int, k * 2, k + 1]` with `k = 2` makes `s[3, 2]` the last valid cell.

**A runtime-extent module global is admitted at sem.** `var g: dynarray[int, n]`
in a module was rejected with *"has a parameter or return type that cannot yet
cross a module boundary"*. The decline came from `materialize_type_spec` in the
export path, not from `is_global_storable`, which already admitted `DynArray`.
The lowering was ready — 5-24 put the declaration's type node on
`DeferredGlobalInit`, and the class-1 construction arms lower its `DIMS` inside
`<module>_init`, where the named values are visible — so this half is the sem
admission and its test.

`materialize_type_spec` read every extent through `read_int_literal` and returned
nullptr on anything else. Its `DynArrayTypeASTNode` and `StaticArrayTypeASTNode`
arms have been split, because the two kinds no longer share an extent rule. A
dynarray's extents are runtime state and never type identity (DG-5-P: rank-only
compatibility), so an unreadable extent is marked `kDynExtentRuntime` and the type
still materialises. A static array's extents *are* its identity and the imported
module is not sem-analysed here, so a non-literal extent still yields nullptr and
keeps the 5-11a diagnostic — verified, not assumed.

**One defect found while implementing it: the two dynarray builders disagreed on
the runtime-axis name.** BUCHAR's `ensureDynArrayType` renders a runtime axis
`*`; the core `sem::helpers::ensureDynArrayType`, which the export path called,
renders it `-1`. Both intern on (kind, element, rank, dims) and ignore the name,
so whichever ran first named the shared type — and module resolution runs before
the importer's own annotations resolve, so the core spelling would have won. An
importer diagnostic would have read `dynarray<int>[-1]`. The export path now goes
through the BUCHAR builder, exposed as `buchar_ensure_dynarray_type`, and the
sentinel moved to `json_hooks.hpp` so both sites name one constant. The
diagnostic reads `dynarray<int>[*]`, confirmed directly.

## Files changed

- `languages/buchar/grammar/modules/buchar_types.bgsyn` — `<array_size_opt>`,
  `<dynarray_size_opt>`, `<view_size_opt>`, `<sparsearray_size_opt>` and
  `<sparsematrix_size_opt>` take `<expr>`; comments corrected.
- `languages/buchar/sem/src/module_resolution_pass.cpp` — split array arms in
  `materialize_type_spec`; dynarray admits runtime extents.
- `languages/buchar/sem/src/json_hooks.cpp` and
  `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` —
  `kDynExtentRuntime` moved to the header; `buchar_ensure_dynarray_type` exposed.
- `docs/languages/buchar/overview/language_ai_guide.md` — expression extents in
  the static-array, runtime-dynarray, view and sparse-array sections.
- Tests: `t659_array_expr_dim`, `t660_dynarray_expr_dim`,
  `t661_dynarray_runtime_global`, `t662_view_expr_dim`, `t663_sparse_expr_dim`,
  `t664_sparsematrix_tag_expr_error` (new). No existing golden changed.
- `docs/todo.md`, `docs/languages/buchar/design_visions_and_plans.md`;
  `docs/references/phases/buchar-5-20.md` deleted.

## Generated files regenerated

- The BUCHAR parser (`bucle gen --language buchar` + `submit --what all`, 66
  indexed records promoted, 7 actually differing) — the callee-tag renumbering
  described above. The lexer token table did not change.
- `docs/references/development/phase_index.md`.
- The edited sem sources are handwritten, carry no `generated_files.json` record,
  and compile from `${BUCLE_LANG_DIR}` in both Dev and Stable, so no gen/submit
  cycle applies to them.

## Validated

- Dev and Stable release presets build clean, no warnings.
- `test.py run buchar compile --strategy parity` — **645 passed, 0 failed**,
  including the pre-existing view-slice (t437) and sparse (t622–t624) cases that
  exercise the constructor paths.
- `test.py run buchar frontend --strategy parity` — 2 passed, 0 failed.
- `test.py idempotence --language buchar` — idempotent across two cycles;
  Dev/Stable equivalence OK on all 66 indexed files.
- All six new goldens written through the parity-gated `update` path.
- `tests/docs/validate_agent_docs.py` OK; `git diff --check` clean.
- PASCALLI and BUBAS were not run: no file outside `languages/buchar/`, `docs/`
  and `tests/buchar/` changed, so no shared core is implicated.

## Remaining risk

- A static-array global with a named-constant extent (`array[int, k]`, `k` a
  `let`) still does not cross a module boundary. Pre-existing and unchanged —
  the imported module is not sem-analysed, so nothing folds `k` there. It now has
  a stated reason rather than being incidental to a shared arm.
- An importer still cannot assign to an imported collection global (the 5-11
  borrow rule); observed while testing, unchanged by this phase.
