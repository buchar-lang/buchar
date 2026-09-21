<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1e - var in function bodies, := type inference, callee resolution (commit `12e9ee9`)

**Commit:** `259211d1` (2026-06-03)
Four bugs found while authoring `examples/buchar/04_compute_pi_nmax` and corrected
in their canonical source-of-truth locations. All changes verified stable under a full
`bucle gen + submit` regeneration cycle. 25/25 harness cases pass (dynamic == hardcoded).

**Bugs fixed:**

**1. `var` / `let` declarations illegal inside function bodies.**
The `<stmt>` rule in `buchar_statements.bgsyn` only contained control-flow and
expression-statement alternatives; `<var_decl>` and `<let_decl>` were absent.
Fix: added both alternatives to `<stmt>`. Drives parser regeneration on next `bucle gen`.

**2. Non-builtin function callee identifiers never had their symbol bound.**
The `resolve_names` pass excluded identifiers with role `func_callee` from
`bind_identifier`. This left `resolvedSymbol[callee]` null for user-defined function
calls. `set_type_from_callee_return_type` found no symbol → used `errorType` as the
call's return type → BIR emit used `typeI64()` for all user-defined function results,
silently corrupting float-returning calls at the IR level.
Fix: removed `func_callee` from the `none` exclusion list in `buchar_sem.json`.
Builtin callees are unaffected: `resolve_builtins` runs after `resolve_names` and
`onlyIfNoResolvedSymbol: true` prevents double-binding.

**3. `:=` type inference discarded the inferred type.**
`hook_buchar_propagate_name_type` returned early when the `TYPE` child was null
(the `:=` no-annotation form), so the symbol's `declaredType` was never set. In
the lowering, `sem_to_bir(null)` defaulted to `typeF64()` for the alloca, but the
same null reached `emit_call` and produced `typeI64()` for the return slot — causing
a type mismatch between storage and load.
Fix: when `TYPE` is null, fall through to read `resolvedType[VALUE]` and propagate
that as the declared type. Handwritten file `json_hooks.cpp`.

**4. `sem_to_bir` did not recognise the `"real"` type name.**
`infer_number_type_and_const` (core sem op) produces types with `kind = TypeKind::Real`
but `name = "real"`. BUCHAR's `sem_to_bir` checked only `name == "float"`, so float
literals in `:=` declarations received `typeI64()` alloca and were truncated to
integer on store.
Fix: added `|| t->kind == TypeKind::Real` alongside the name check. Also added
`TypeKind::Boolean` and `TypeKind::String` kind-checks for consistency.
Handwritten file `lower_ops.cpp`.

**Example fixed:**

`examples/buchar/04_compute_pi_nmax/main.bu` — ArcTan Taylor + Leibniz + Machin Pi:

- Added missing `k = k + 1;` in while loop body (infinite-loop bug).
- Changed `real` → `float` (BUCHAR type name).
- Split grouped declaration `var pi1, pi2 : real = ..., ...` into two separate
  `var` statements (grouped declarations are not in the grammar).

**Files changed:**

| File | Change |
| --- | --- |
| `languages/buchar/grammar/modules/buchar_statements.bgsyn` | Added `<var_decl>`, `<let_decl>` to `<stmt>` |
| `languages/buchar/sem/buchar_sem.json` | Removed `func_callee` from `resolve_names` none-exclusion |
| `languages/buchar/sem/src/json_hooks.cpp` | `:=` type inference via VALUE when TYPE is null |
| `languages/buchar/lowering/src/lower_ops.cpp` | `sem_to_bir`: kind-based fallback for Real/Boolean/String |
| `examples/buchar/04_compute_pi_nmax/main.bu` | Missing increment, wrong type name, split grouped var |
| `tests/buchar/sem/t25_infer_decl/` | New test: `var x := 3.14; var n := 42` |
| Generated stable tree (55 files) | Regenerated from grammar + JSON after each change |

---
