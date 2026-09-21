<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR 5-15 — for-loop iterator typing timing

**Commit:** (pending, 2026-07-14)

The for-loop iterator (`for i in range(...)`) now carries its `int` type early enough for
strict body consumers. Before: `hook_buchar_set_for_var_int_type` stamped the iterator
symbol's `declaredType = int` only in the `resolve_types` pass, where the `ForASTNode` rule
fires **post-order — after its BODY**. Body references to the iterator were therefore typed
while the symbol was still untyped; lenient consumers tolerated it, but the strict
subscript-index check (`hook_buchar_resolve_subscript_type`, which reads only
`resolvedType[idxItem]` with no symbol fallback) rejected every `tab[i, j]` with
`subscript index must be an integer`. Tests `t334_for_index_2d` (nested range loops writing
a 2-D array by `[i, j]`), `t335_for_index_subscript` (iterator directly as a 1-D subscript),
`t336_for_index_arith` (iterator inside an index arithmetic expression `data[i + 1]`), all
both pipelines.

**Root cause / fix.** Timing, not a missing consumer fallback. The iterator symbol already
exists after `collect_decls` (the `declare_for_var` rule declares it, preorder, with
`recordDeclIdentifier` so `resolvedSymbol[NAME]` is populated). New hook
`hook_buchar_declare_for_var_int_type` stamps `sym->declaredType = int` there — one pass
earlier — so `resolve_types` sees the type while walking the body. The existing
`resolve_types` `for_var_type` rule is left as-is (it keeps the `resolvedType`/value-category
stamp on the NAME node). `range` stays invisible to sem (lowering pseudo-call); only the NAME
symbol typing moved.

**Changes.**
- `languages/buchar/sem/src/json_hooks.cpp`: new `hook_buchar_declare_for_var_int_type`
  (declaredType-only) + its registration.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`: hook declaration
  (hand-sync — the generated `passes.cpp` calls it).
- `languages/buchar/sem/buchar_sem.json`: added a `hook_call` step for the new hook to the
  `declare_for_var` rule in the `collect_decls` pass. Regenerated (`bucle gen`) + submitted
  (`bucle submit --what all`); the only generated file that changed is `passes.cpp` (new
  hook_call). No new pass, no lowering op, no control-panel change.

**Validated.** dev build; `run_compile.py` full suite OK (319 OK / 0 FAIL) incl. the three new
cases both pipelines; `check_regen_idempotence.py` OK (all three langs idempotent + dev==stable).

**Remaining risk (separate defect, out of 5-15 scope) — now FIXED, see the entry above**
("BUCHAR — named compile-time constant as array/dynarray dimension"). A static array whose
dimension was a **named `let` constant** (`let n=4; var a: array[int, n]`) was under-allocated
(a single `alloca i64` instead of `[4 x i64]`), corrupting the stack — previously **masked**
because such programs failed the subscript type-check that 5-15 fixes.
