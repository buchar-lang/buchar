<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/L9/L9-4 - Lowering: external symbol declaration

**Commit:** `fc74c117` (2026-05-18)
**Decision findings:**

- `bir_lowerer.cpp` is the old visitor-based path; the active stable-mode path goes through `lowering_engine.cpp` → `impl_lower_program` → `impl_lower_call_stmt` in `lower_ops.cpp`.
- Sub-task 2 (LLVM `declare`): already handled — `bir_to_llvm.cpp` step 1 creates every BIR function with `ExternalLinkage`; zero-block functions emit `declare`. No change needed.
- Sub-task 1 (BIR stub): `impl_lower_call_stmt` silently returned when `C.symToFn.find(sym) == end()`. Fix: predeclare stubs in `impl_lower_program` by iterating `C.S->unitScopes` before visiting DECLARATIONS. Uses `ensure_fn(C, fnName, retTy, {})` with `void()` / `i64()` placeholder types; the LLVM `Op::Call` handler fixes arity from actual call-site argument types.

**Files changed:**

- `src/compiler/lowering/ops/lower_ops.cpp` — `impl_lower_program`: iterate `C.S->unitScopes`, predeclare a `void()` / `i64()` BIR stub for each `isExternal` Procedure/Function symbol into `C.symToFn`.

**Generated files regenerated:** No.

**Validated:**

- Clean build.
- `pascalli compile --emit ll main.pas` (uses MyUnit) → `declare void @Greet()` + `call void @Greet()` in `main`. Both `.obj` files produced.
- `run_sem.py` → OK.

**Remaining risk:** Linking is not yet validated end-to-end via LLD — that is L9-5's responsibility. The `declare` is correct; actual linking depends on matching calling conventions between the compiled unit and the caller.

---
