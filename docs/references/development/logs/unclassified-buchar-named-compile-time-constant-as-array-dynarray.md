<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR — named compile-time constant as array/dynarray dimension

**Commit:** (pending, 2026-07-14)

A named compile-time integer constant now works as a static-array or dynarray dimension:
`let n = 4; var a: array[int, n]` allocates `[4 x i64]` (verified in the emitted IR:
`alloca i64, i64 4`) and reads/writes all four elements correctly, both pipelines. Tests
`t337_let_dim_static_array` (1-D `array[int, n]` + 2-D `array[int, rows, cols]`, written by
nested range loops and read back → `0 1 4 9 0 1 2 3 4 5`) and `t338_array_dim_non_const_error`
(a mutable `var` dimension is rejected with a positioned SG1 diagnostic).

**Root cause (two parts).**
1. **Static-array resolver was naive.** `hook_buchar_resolve_static_array_type` read each
   dimension with `std::stoll(item->text)` — it understood only a bare `NumberLiteral`. A
   named-constant dimension threw (empty text) and was silently caught → dimension defaulted
   to `1` → the array was under-allocated (`alloca i64` for a 4-element array), so writing
   `a[2]`/`a[3]` corrupted the stack and segfaulted. This was an SG1 leak: a semantic error
   (non-foldable / mis-read dimension) reached codegen and crashed at runtime instead of being
   diagnosed. (The sibling `dynarray` resolver already used the shared
   `buchar_eval_integer_constant` helper — the static resolver was simply an older version.)
2. **`let` constant values were never propagated to the binding.** `buchar_eval_integer_constant`
   folds a named constant by reading `constValue[symbol->declNode]`, but BUCHAR only recorded
   `constValue` on the literal node itself, never on the `let` decl node. So even after (1) the
   fold would fail — the helper (designed to consume named constants) was never fed the data.

**Fix.**
- `hook_buchar_resolve_static_array_type` (`json_hooks.cpp`): resolve each dimension via
  `buchar_eval_integer_constant` (literal / named `let`-`const` / const-expression over them),
  mirroring the dynarray resolver. A non-constant or non-positive dimension is now a positioned
  SG1 diagnostic (`array dimension must be a compile-time integer constant` / `must be
  positive`) instead of a silent under-allocation.
- New hook `hook_buchar_propagate_let_const_value` copies a `let` initializer's `constValue`
  onto the binding's NAME (decl) node, wired into the `let_value_decl_type` rule
  (`resolve_types`, postorder — runs after the VALUE folds and before any later type-spec that
  references the binding). Only immutable `let` bindings are treated as constants (not `var` —
  hence t338 rejects a `var` dimension); the copy is naturally gated on the VALUE having
  folded. This also enables named-constant `dynarray` dimensions for free.

**Changes.**
- `languages/buchar/sem/src/json_hooks.cpp`: hardened static-array dim resolution + new
  `hook_buchar_propagate_let_const_value` + registration.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`: hook declaration.
- `languages/buchar/sem/buchar_sem.json`: `hook_call` step for the new hook on
  `let_value_decl_type`. Regenerated + submitted; only `passes.cpp` changed (new hook_call).
- Tests `t337_let_dim_static_array`, `t338_array_dim_non_const_error`.

**Validated.** dev build; `run_compile.py` full suite OK (321 OK / 0 FAIL) incl. both new cases
both pipelines and the original 2-D let-dim reproducer (`0 1 2 3 4 5`);
`check_regen_idempotence.py` OK (all three langs idempotent + dev==stable). Sem-only; no new
lowering op.

**Known limitation (separate, pre-existing, not addressed here).** A const *expression*
dimension (`array[int, n + 1]`) does not **parse** — the grammar's `<array_size_opt>` accepts
only a single primary (literal or identifier), so the expression form is rejected at parse time
(`buchar_eval_integer_constant` would fold it, but it never reaches sem). A grammar widening is
a separate follow-up if wanted.
