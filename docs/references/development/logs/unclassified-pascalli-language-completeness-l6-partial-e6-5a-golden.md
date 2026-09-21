<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L6 partial: E6-5a (golden tests, procedure variables)

`src/compiler/lowering/ops/lower_ops.cpp` — two changes (canonical; no JSON/submit needed):

- **Change 1 — `impl_load_symbol_value()`:** New block for `Variable`/`Parameter` with
  `TypeKind::Function` declared type in value context (role is not addrRole / callee /
  array_base / record_base). Instead of loading the raw function pointer, the block loads
  the pointer from the alloca slot, unwraps `Ptr{fnTy}`, and emits `Op::CallIndirect`
  with zero args. This makes `r := f`, `writeln(f)`, arithmetic on `f`, and any other
  expression use of a function variable call through the stored pointer rather than
  passing the pointer value. Only `TypeKind::Function` is covered; `TypeKind::Procedure`
  variables are always used as pointers and are not affected.

- **Change 2 — `impl_lower_assign()`:** New `else if` branch in the `isProcVarLhs` block
  for the proc-var-copy case (`p := f` where both are proc-vars). When the RHS resolves
  to a `Variable`/`Parameter` with `Function`/`Procedure` declared type, the slot is
  loaded directly and `C.val[rhsNode]` is set without calling `lowerExprCallback` — this
  prevents Change 1 from firing and calling through the source variable when the intent
  is a pointer copy.

`src/compiler/sem/ops/sem_ops.cpp` — `validate_callee_is_procedure`: added acceptance of
`Variable` and `Parameter` symbols whose declared type is `Procedure` or `Function`, so
that `p()` and `p()` statement calls through proc-var variables pass semantic validation.

Four new test cases bootstrapped under `tests/pascalli/sem/`:

- `proc_var_basic` — assign procedure to proc-var, call through; expected stdout: `7`
- `proc_var_reassign` — assign twice, call both; expected stdout: `1\n2`
- `func_var_basic` — assign function to func-var, `r := f`, writeln result; expected: `42`
- `proc_var_param` — pass proc-var as value parameter, call through inside; expected: `3`

Release build clean; `run_sem.py` → OK (68 tests, no regressions).

---
