<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-MB — Core math builtins + harness tests for dimension algebra and math builtins

**Commit:** (pending)

**Infrastructure (shared BUCLE core):**
- `include/bucle/compiler/sem/builtin.hpp` — Added `Pi`, `Euler`, `Sin`, `Cos`, `Tan`, `Exp`, `Ln`, `Log10`, `Min`, `Max` to `BuiltinKind` enum.
- `src/compiler/sem/helpers.cpp` — `builtinKindFromPackage`: wired 10 new name→kind mappings.
- `src/compiler/sem/ops/sem_ops.cpp` — `impl_sem_set_type_from_builtin_call_table`: 10 new switch cases; `impl_sem_bind_builtin_identifier`: added `Pi` and `Euler` kind-name mappings so value builtins bind correctly.
- `src/compiler/lowering/ops/lower_ops.cpp` — `emit_std_function`: Sin/Cos/Tan/Exp/Ln/Log10 (single-arg f64 math calls), Min/Max (two-arg fmin/fmax).
- `src/gen/emit_lower_package.cpp` — Added emitter case for `buchar_lower_identifier` (Tier C op, site 3/3).

**BUCHAR language sources:**
- `languages/buchar/sem/buchar_sem.json` — Removed `"pi":"Pi"` from `builtins` call table; added `"valueBuiltins": {"pi":"Pi","e":"Euler"}`; added `"Euler":"float"` to `builtinReturnTypes`; added `bind_value_builtin_identifier` rule to `resolve_builtins`; added `identifier_type_from_builtin` rule to `resolve_types`; guard against shadowing local variables named `e` via `if_bound resolvedSymbol` in `none` conditions.
- `languages/buchar/lowering/buchar_lower.json` — `IdentifierASTNode` hook op changed to `buchar_lower_identifier`; added `{"name":"buchar_lower_identifier","kind":"expr"}` to `tierCOpcodes`.
- `languages/buchar/lowering/src/dynamic_lowerer.cpp` — Dispatcher case for `buchar_lower_identifier` (site 2/3).
- `languages/buchar/lowering/include/.../lower_ops.hpp` — Declaration of `impl_buchar_lower_identifier`.
- `languages/buchar/lowering/src/lower_ops.cpp` — Implementation: checks `resolvedCall` for `Pi`/`Euler` and emits compile-time `const_f64`; delegates all others to `impl_load_symbol_value`.
- All generated files (`package.cpp`, `passes.cpp`, `lowering_registry.generated.cpp`, etc.) regenerated and submitted.

**Dimension algebra tests (t114–t118):**
- `tests/buchar/sem/t114_dim_mul_div_algebra/` — newton × meter → joule, joule / second → watt.
- `tests/buchar/sem/t115_dim_scalar_multiply/` — scalar × quantity, quantity add/sub.
- `tests/buchar/sem/t116_dim_float_dimensionless_add/` — float + dimensionless quantity.
- `tests/buchar/sem/t117_dim_add_different_dims/` (expected-error) — meter + second rejected.
- `tests/buchar/sem/t118_dim_float_plus_dimensioned/` (expected-error) — float + metered quantity rejected.

**Math builtin tests (t119–t124):**
- `tests/buchar/sem/t119_math_pi/` — `pi` constant and `cos(pi) = -1`.
- `tests/buchar/sem/t120_math_trig/` — `sin`, `cos`, `tan` at 0 and π/2.
- `tests/buchar/sem/t121_math_explog/` — `exp`, `ln`, `log10`.
- `tests/buchar/sem/t122_math_minmax/` — `min`, `max` with two floats.
- `tests/buchar/sem/t123_math_sin_dim_arg/` (expected-error) — `sin(meter_quantity)` rejected by DIM6.
- `tests/buchar/sem/t124_math_euler/` — `e` constant and `ln(e) = 1`.

**Validated:** `python tests/buchar/harness/run_compile.py` — all 124 cases pass (dynamic == hardcoded).

---
