<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-35 - the member-expression bracket path checks arity

**Commit:** `2243a797` (2026-09-09)

An index list is now checked against the indexed thing's own rank rather than
against how that thing was reached. The parser folds a trailing subscript on a
member into the MemberExpr as `BRACKET_ARGS`, and `5-29` read that list from the
only two arms declaring a fixed arity - `sparsematrix`, rank 2. Every other
element arm typed the access and validated nothing.

The consequences differed by kind and none of them was a diagnostic. A
static-array field folded a flat offset only when the index count equalled the
rank and otherwise dropped the extras; a dynarray field called the rank-3
address helper on a rank-1 array; a `list` field accepted any count; and an
`assoc` field reached LLVM and failed IR verification, which SG1 forbids -
semantics owns a semantic error. Field *writes* took the same path and were
equally unchecked, and the qualified module-export reach was unchecked too.

`buchar_check_bracket_indices` gained an optional `assocKeyTy`, which selects
the index-type question exactly as the bare path's `associative` flag does: an
`assoc` takes one key of its declared key type, everything else takes integers.
A new `buchar_subscript_rank` answers in lockstep with `buchar_subscript_elem_type`
- `arrayDims.size()`, `dynArrayRank`, the `5-23` view fallback, 1 for a `list`,
and 1 plus the key type for an `assoc` - so a kind that yields an element type
can no longer be typed and then left unchecked. Ranks match
`hook_buchar_resolve_subscript_type`'s, so a field and a bare variable of the
same type expect the same indices. Both element arms call it.

Two neighbouring defects were found and deliberately not fixed here, both in
lowering and so in the `todo.md` exclusion class this phase is not in. Reading
an `assoc` *field* at correct arity fails IR verification, which `t1029` already
records and which reproduces on the Stable tree. Subscripting an `array` or
`dynarray` module export through an alias at correct arity aborts the compiler
with no diagnostic; a method call on the same export is fine. The wrong-arity
spelling of the second is now refused at semantics before lowering is reached,
so this phase converts that crash into a located diagnostic without touching
the crash itself.

**Files changed** - `languages/buchar/sem/src/json_hooks.cpp`; new cases
`tests/buchar/cases/compile/t1041_member_bracket_index_errors/` and
`tests/buchar/cases/compile/t1042_member_bracket_rank_reads/`; phase tracking in
`docs/todo.md` and `docs/done.md`.

**Generated files regenerated** - the untracked Dev products for BUCHAR,
PASCALLI, and BUBAS were refreshed before the Dev rebuild, as required for a
phase's first validation against that tree. The changed file is handwritten and
carries no `generated_files.json` record, so no tracked generated product
changed and no `submit` was owed; generation idempotence and Dev/Stable
equivalence both confirmed this.

**Validated** - the `llvm-mingw-release-dev` preset rebuilt with no warnings.
BUCHAR compile parity 1025/1025 and frontend parity 2/2. PASCALLI compile
104/104 and frontend 36/36; BUBAS compile 18/18 and frontend 16/16. Generation
idempotence for BUCHAR reported cycle 2 == cycle 1 over 13 files, with 66
indexed files matching the stable tree. `git diff --check` clean and the file
remains uniformly CRLF. No test failed at any point in this phase.

The defect was reproduced before the change and re-checked after: all five
element arms, read and write, and all three reaches now produce located
diagnostics, and correct-arity access at rank 1 and rank 2 still compiles and
prints the expected values. `t1042` exists because the rank the new helper
computes must match the bare path's; it exercises rank 2 through a field, where
`t1029` exercises only rank 1, and it excludes `assoc` because of the
pre-existing lowering defect above. No golden held an accepted wrong-arity
access, so none was rewritten.

**Remaining risk** - the two lowering defects recorded above are unfixed and
belong to whichever phase takes class L next. A `view` is ranked by the helper
for lockstep with `buchar_subscript_elem_type`, but no case reaches a `view`
through a member bracket, so that arm is consistent by construction rather than
by test.
