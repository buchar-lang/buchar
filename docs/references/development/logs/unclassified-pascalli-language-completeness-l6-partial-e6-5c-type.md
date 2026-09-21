<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L6 partial: E6-5c (type-directed argument evaluation)

`src/compiler/lowering/ops/lower_ops.cpp` — two additions (canonical; no JSON/submit needed):

- **`is_fnptr_param` helper:** Returns true when the parameter at a given argument index
  expects a `Function` or `Procedure` type. Mirrors the existing `is_ref_param` pattern;
  uses the same sem convention (Procedure: `params[argIdx]`; Function: `params[argIdx+1]`
  because `params[0]` is the return type).

- **`collect_call_args` extended:** New `else if (is_fnptr_param(...))` branch, handling
  fnptr-typed parameter positions. The named-Function, Function-variable, named-Procedure,
  and Procedure-variable cases were initially handled with a partial C.val fallback;
  this was superseded by E6-6's full direct-sym-lookup approach.

- **`impl_lower_call_stmt` writeln dispatch extended:** When the argument's resolved
  sem type is `TypeKind::Function` (a function variable passed to `writeln`), fall back
  to the function's return type (`params[0]`) to select the write function and build
  the write function signature.

`src/compiler/sem/ops/sem_ops.cpp` — `impl_sem_validate_arg_types`: exemption added
for named `Function`/`Procedure` sym passed to a `Function`/`Procedure`-typed parameter.

Two new test cases bootstrapped under `tests/pascalli/sem/`:

- `func_arg_named` — named function `GetAnswer` passed as `f: function: integer` param,
  called through inside `Use`; expected stdout: `42`
- `func_arg_var` — function variable `f` passed as `vf: function: integer` param,
  called through inside `Use`; expected stdout: `42`

Release build clean; `run_sem.py` → OK (70 tests, no regressions).

---
