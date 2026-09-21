<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Session 2026-06-04/05 — Bugfixes, BUCHAR-5 roadmap, BUCHAR-5/2a partial work

**Commit:** pending (includes examples 05/06, all fixes below).

## PASCALLI: function-return assignment fix

**Bug:** `FuncName := expr` inside a PASCALLI function body failed with "assignment to immutable binding". The `Function` symbol is `mutable=false`; `impl_lower_assign` in `src/compiler/lowering/ops/lower_ops.cpp` was rejecting the assignment.

**Fix (two-part):**
1. Guard the immutability error so `SymbolKind::Function` is exempt.
2. Redirect the assignment address to `C.resultSlot` (the function's return alloca created at function entry) rather than `slot_for(functionSym)` which is always `kNoValue`.

**Tests restored:** 9 PASCALLI dynamic harness cases (`func_call_basic`, `func_noarg_returns_integer`, `func_noarg_returns_string`, `func_var_basic`, `func_arg_named`, `func_arg_var`, `func_noarg_chained`, `forward_func_basic`, `const_param_read`, `record_alias`). Both dynamic and hardcoded pipelines now pass.

**Files:** `src/compiler/lowering/ops/lower_ops.cpp` — `impl_lower_assign`.

---

## BUCHAR: `abs(float)` builtin fix

**Bug:** `abs(term)` in while conditions produced `icmp sge double` (integer compare) instead of `fcmp oge`. Two separate root causes:

1. `emit_std_function` uses key `"AbsReal"` for float arguments, but BUCHAR's `builtinFns` only had `"Abs"`. The early-break left `C.val[&node]` unset → while header had no terminator.
2. `set_type_from_builtin_call_table` with `"arg0"` called `collect_sequence_items` on BUCHAR's `ArgItemASTNode`, which stores arguments under `VALUE` not `ITEM` → empty items → call node had no resolved type → comparison used `icmp` (int) instead of `fcmp` (float).

**Fixes:**
- Added `"AbsReal": "fabs"` and changed `"Abs": "buchar_abs_i64"` in all four `builtinFns` maps (canonical JSON + 3 generated copies).
- Added `buchar_abs_i64` LLVM-materialized helper (i64 select-based abs) to `buchar_runtime.cpp`.
- `impl_sem_set_type_from_builtin_call_table` `"arg0"` case now falls back to the `VALUE` field when `collect_sequence_items` returns empty.

**Files:** `languages/buchar/lowering/buchar_lower.json`, `buchar_runtime.cpp`, `lowering_engine.cpp`, `package.cpp` (stable + generated), `src/compiler/sem/ops/sem_ops.cpp`.

**Example fixed:** `examples/buchar/05_compute_pi_with_accuracy/main.bu` compiles and produces correct output (Machin formula: 6 iterations vs 2,000,000 for naive).

---

## BUCHAR: `rebase` bidirectional fix (DG-2 revised)

**Bug:** Modifications made inside a `rebase DST:` block were discarded on exit. The shadow variable approach only stored converted values on entry but restored original (unchanged) values on exit.

**Fix:** `impl_buchar_lower_rebase` now stores `totalFactor` alongside each shadow entry. On exit, reads the (possibly modified) shadow value, multiplies by `1/totalFactor` (back-conversion), stores the result into the original slot — modifications persist back-converted.

**DG-2 revised:** `rebase` is now bidirectional. `docs/languages/buchar/physical_units_concept.md` updated; DG-2 entry in `docs/todo.md` updated.

**Example added:** `examples/buchar/06_unit_conversion/main.bu` demonstrates bidirectional rebase (mass 5 kg → CGS → ×1.5 → 7500 g → back to 7.5 kg on exit).

**Files:** `languages/buchar/lowering/src/lower_ops.cpp` — `impl_buchar_lower_rebase`.

---
