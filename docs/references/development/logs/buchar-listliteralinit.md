<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/LISTLITERALINIT - bracket-literal initialisation for `list[T]`

**Commit:** `fb3bbd3c` (2026-07-10)

Closes the last `list` ergonomics gap: `list` had a working call constructor
(`list[int]()`, `list[int](1,2,3)`) but no bracket-literal initializer, while `array` and
`dynarray` both accept `= [ … ]`. Now `[ … ]` (incl. the empty `[]`) is a peer literal for
`list`, driven by the declared type — the same declared-type dispatch that separates
`array` from `dynarray` (Option A, approved 2026-07-10). Scope included the empty literal
and whole-`list` assignment. No new lowering op — the change rides the existing Tier-C
`buchar_lower_list_construct` op + sem hooks (both generated into the dynamic and hardcoded
pipelines), so parity holds by construction (P6); one grammar rule + one core one-liner.

**L-1 — grammar/AST: empty `[]`.** `<expr_sequence>` requires ≥1 element and two `[`-led
alternatives break LL(1); left-factored the array-literal alt in
`languages/buchar/grammar/modules/buchar_expressions.bgsyn` into `'[' <array_literal_rest>`,
where `<array_literal_rest>` = `']'` (empty `ArrayLiteralASTNode`, `ELEMENTS` unset) |
`<expr_sequence> ']'` (unchanged action). Subscript and member-bracket `[ … ]` rules left
untouched (empty subscript stays illegal). Regenerated + submitted the parser.

**L-2 — sem: type `[ … ]` against a declared `list[T]`.** `ArrayLiteralASTNode` has no
self-typing hook (its `resolvedType` is null → the generic compat check is vacuously
permissive), so an ill-typed element (`list[int] = ["a"]`) would otherwise leak past sem
into LLVM (SG1 violation). Added file-local `buchar_propagate_list_literal_expected_type`
in `languages/buchar/sem/src/json_hooks.cpp` (mirrors the tuple helper): declared `List` +
array-literal RHS → validate each element against `T` via `buchar_list_elem_compatible`
(positioned SG1), rewrite the literal's type to the `List`, own the check. Wired into the
single-decl, grouped-decl, and assignment hooks. The now-parseable empty `[]` against a
non-`list` aggregate falls through to the existing generic path (a static array reports a
clean element-count error — no crash).

**L-3 — lowering: decl init + op remap.** Remapped `ArrayLiteralASTNode` in
`buchar_lower.json` from `buchar_lower_noop` to `buchar_lower_list_construct` (reading
`ELEMENTS`); the op already early-returns when the node's resolved type isn't `List`, so
static-array/dynarray literals are unaffected (they read the AST node directly and never
depend on the callback). A List-typed literal therefore builds an owned list in *any*
expression position, so declaration init works through the existing list branch's
callback+copyin exactly like a `list[T]( … )` constructor (single + grouped). Factored the
per-element by-value append loop out of `impl_buchar_lower_list_construct` into a shared
`append_list_elements` helper.

**L-4 — lowering: assignment.** `l = [ … ]`: the remap materialises the RHS to an owned
list (`rhsV`); one line in the shared core `impl_dynarray_value_from_init` returns
`preLowered` for a `List` + array-literal (owned move) instead of the dynarray-shaped
default-alloc that returns `kNoValue`, so the existing core `List` assign branch does
release-old + store. Assigning `[]` clears to a fresh empty list.

**Validation.** Full `run_compile.py` dynamic==hardcoded green (dev + stable builds);
`check_regen_idempotence.py` OK (regen idempotent + dev/stable equivalent, 59 buchar
files). New tests t297–t304: scalar/float/empty/string-element/record-element literal
init, grouped decl, assignment value-copy + `[]`-clear, and the SG1 type-mismatch error
(golden is positioned diagnostics only — no LLVM fragments). Empirically probed under
`local/playground/buchar/listlit/`.
