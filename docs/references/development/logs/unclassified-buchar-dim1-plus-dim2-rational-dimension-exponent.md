<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-DIM1 + DIM2 — Rational dimension exponent algebra

**Commit:** pending (2026-06-09)

Introduces `bucle::sem::Rational` (a reduced fraction `num/den`, den > 0) as the
exponent type for physical-dimension vectors. Both the BUCLE core type
representation and the BUCHAR dimension algebra now operate in rational arithmetic
instead of integers, enabling fractional-exponent operations such as `omega =
(k/m)^(1/2)` (resonant angular frequency of a harmonic oscillator).

**DIM1 — Rational exponent core (phases D1a, D1b, D1c):**

- New file `include/bucle/compiler/sem/rational.hpp`: `struct Rational { int num;
  int den; }` — always reduced (GCD, den > 0), full arithmetic operators,
  `to_double()`, `is_integer()`, `to_string()`. Explicit single-int constructor
  prevents silent implicit conversions. `Rational(n, 0)` saturates to `{n, 1}`.
- `Type::dimVec` (`include/bucle/compiler/sem/type.hpp`) and
  `Context::dimVectors` (`include/bucle/compiler/sem/context.hpp`) migrated from
  `std::map<std::string, int>` to `std::map<std::string, Rational>`.
- `DimVector` typedef in `languages/buchar/sem/src/json_hooks.cpp` migrated;
  `dimMul`, `dimDiv`, `dimPow`, `dimResultMul`, `dimResultDiv`, `dimResultPow`,
  `dimStr`, and the `^` sem handler in `hook_buchar_quantity_binary_op` all
  updated to use `Rational` arithmetic. The `^` sem handler now accepts a `(p/q)`
  integer-literal pair as exponent and computes `Rational(p, q)` for `dimPow`.
- BUCHAR lowering dimension-conversion code in
  `languages/buchar/lowering/src/lower_ops.cpp` updated at three sites to call
  `.to_double()`, `.is_zero()`, and `.to_string()` instead of comparing raw `int`
  values.

**DIM2 — Runtime `^(rational)` fix:**

The `^` operator in BUCHAR lowering had no implementation and silently returned
its left operand. With `1/2` evaluated as integer division (= 0), `x^(1/2)`
computed `x^0 = 1` instead of `sqrt(x)`.

Fix: new `^` case in `impl_emit_binary_op`
(`src/compiler/lowering/ops/lower_ops.cpp`):
- Detects `(p/q)` integer-literal pair as RHS at compile time via
  `C.S->constValue`; emits `pow(base_f64, p/q_as_double)` directly.
- Falls back to `pow(base_f64, R_f64)` if both operands are available at runtime.
- New `Builder::sitofp` helper (`include/bucle/compiler/bir/builder.hpp`,
  `src/compiler/bir/builder.cpp`) converts integer BIR values to f64 via
  `Op::Cast`; the BIR→LLVM layer already handled the float→float identity case
  correctly (lines 694–699 of `bir_to_llvm.cpp`).

**Key design note:** `sitofp` on an already-float BIR value becomes a LLVM
identity (line 699 `V = Src`) because the `Op::Cast` handler checks `isFloatingPointTy()` before emitting `CreateSIToFP`. This means calling `sitofp(L)` when `L` is already f64 is safe and produces no extra instruction in the final IR.

**Root-cause discovery note:** The two new test goldens (`t110`, `t111`) were
initially captured from a stale binary (source files modified 20:20–20:23,
binary built at 20:03). The `^` fix was not in the binary at golden-capture
time, so both goldens were wrong. The correct goldens were captured after
rebuilding `clang-release-win`.

**Tests:**
- `tests/buchar/sem/t110_dim_sqrt/` — `(k/m)^(1/2)` with SI units; `k=4 N/m,
  m=1 kg` → `omega = 2 [hertz]`.
- `tests/buchar/sem/t111_dim_fractional_chain/` — chained rational exponents:
  `omega2^(1/2) = 3 [hertz]`, `x^(1/2) = 4`, `x^(1/4) = 2`.

**Validated:** 112/112 BUCHAR compile harness tests pass; `run_sem.py` (all
languages) passes; playground harmonic oscillator `dimensions_mortale/main.bu`
produces `omega = 3` for floats and `omega ≈ 1.22474 [hertz]` for SI.

---
