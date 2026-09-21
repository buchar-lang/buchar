<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR — Procedural/function-type variable tests and void-type lowering fix (t136–t141)

**Commit:** (pending)

**Core fixes:**
- `src/compiler/lowering/ops/lower_ops.cpp` — Added `TypeKind::Void` case to `bir_type` switch so void sem types map to BIR `typeVoid()` instead of falling through to `typeI64()`. Added zero-param guard in Change 1 of `impl_load_symbol_value` (`if (fnTy->params.size() > 1) return;`) to prevent auto-calling parameterized function-pointer variables with zero arguments (PASCALLI's zero-param auto-call idiom is preserved; only variables with at least one declared parameter are suppressed).
- `languages/buchar/lowering/src/lower_ops.cpp` — Added explicit void check at the top of `sem_to_bir` so a sem type with `TypeKind::Void` or name `"void"` maps to `typeVoid()` before falling through any other branch. This fixes `def()->void` function pointer return types, which previously resolved to `typeI64()`.

**Test cases (analogs of PASCALLI `proc_*` / `func_*` procedural-type tests):**
- `t136_fn_var_void_basic` — void function variable declared, assigned, and called via pointer.
- `t137_fn_var_void_reassign` — void function variable reassigned to a second function target.
- `t138_fn_var_void_as_param` — void function variable passed as an argument and called inside the callee.
- `t139_fn_var_noarg` — zero-param float-returning function variable; called via explicit `f()` syntax.
- `t140_fn_as_direct_arg` — function name passed directly as a `def(float)->float` argument; output `12`.
- `t141_fn_var_as_arg` — parameterized function variable passed as argument; exercises the Change 1 guard; output `12`.

**Validated:** `python tests/buchar/harness/run_compile.py` — 128/128 pass, dynamic == hardcoded. `python tests/harness/python/run_sem.py` — OK (PASCALLI unaffected).

---
