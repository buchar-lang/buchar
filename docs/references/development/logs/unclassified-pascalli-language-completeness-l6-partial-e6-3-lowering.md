<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L6 partial: E6-3 (lowering)

`src/compiler/lowering/ops/lower_ops.cpp` (canonical — no JSON changes, no submit
needed):

- `bir_type()`: new cases for `TypeKind::Procedure` → `typePtr(typeFnV(void,
  paramTypes))` and `TypeKind::Function` → `typePtr(typeFnV(retType, paramTypes))`.
  Both respect `paramModes`: var/out params are wrapped in `typePtr()`. Previously
  both fell to `default: typeI64()`.

- `impl_load_symbol_value()`: new `SymbolKind::Procedure` branch — when the identifier
  is used in non-callee role (proc-var assignment or argument), emit `Op::FnAddr` with
  the function's BIR pointer type. `SymbolKind::Function` in non-callee role keeps the
  old zero-arg-call idiom (`f` without parens calls f) — proc-var assignment from a
  Function sym is handled in `impl_lower_assign` instead (to avoid a spurious call).

- `impl_lower_assign()`: two fixes. (1) When the LHS is a proc-var (`Variable` with
  `Procedure`/`Function` declared type) and the RHS resolves to a `Function` sym,
  emit `Op::FnAddr` directly and skip the expression callback — prevents the
  zero-arg-call idiom from emitting an unnecessary call instruction. (2) When the LHS
  sym is `SymbolKind::Function` (the Pascal result-variable pattern `FuncName :=
  value` inside a function body), use `C.resultType` as the store type instead of
  `sym->declaredType`; after the `bir_type()` changes `TypeKind::Function` returns
  `typePtr(...)`, using it for a result-slot store would produce a type mismatch.

- `impl_lower_call_stmt()` + `impl_emit_call()`: detect `Variable` sym with
  `Procedure`/`Function` declared type; load the function pointer from the alloca'd
  slot, unwrap `Ptr{fnTy}` to get the bare function type, and emit `Op::CallIndirect`.
  Discrimination between direct and indirect calls is done at runtime — no new JSON
  node hooks needed.

Two pre-existing BIR goldens refreshed as a correctness improvement:
`func_noarg_returns_string` and `func_noarg_chained` — String-returning function
bodies previously emitted `store.i64` into a `alloca.ptr()` result slot (type
mismatch, worked only because LLVM treated both as pointer-sized); now correctly
`store.ptr`. LLVM IR and stdout output are unchanged.

Release build clean; `run_sem.py` → OK (60 tests, no regressions).

---
