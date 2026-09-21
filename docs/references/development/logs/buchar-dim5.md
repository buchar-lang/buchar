<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-DIM5 — Robust rational detection for `^` in value expressions

**Commit:** 9edecba

Replaced the two-case rational extraction in `hook_buchar_quantity_binary_op`
with a recursive `tryExtractRational` helper that recognises five forms:
bare integer, `UnaryOp{"-", n}`, `BinaryOp{"/", p, q}`,
`BinaryOp{"/", UnaryOp{"-", p}, q}`, `UnaryOp{"-", BinaryOp{"/", p, q}}`.

Improved error messages: dimensional exponents now produce "exponent must be
dimensionless; quantity [...] is not allowed as an exponent" instead of the
confusing "integer literal or p/q rational" message.

**Files changed:**
- `languages/buchar/sem/src/json_hooks.cpp` — `tryExtractRational` helper +
  replacement of `^` extraction + error message fixes

**Generated files regenerated:** No.

Also refined the `^` dimensional guard: the original check rejected any
`PhysicalQuantity` exponent unconditionally, including dimensionless ones.
Reworked into three cases:
1. Exponent has actual dimensions → error (unchanged).
2. Dimensioned base ^ dimensionless runtime quantity → error (result dimension
   unknowable at compile time).
3. Dimensionless base ^ dimensionless runtime quantity (e.g. `e^(x/lambda)`)
   → allowed; result type propagated from the base operand.

**Validated:** Release build clean; 99/99 harness OK; playground lines 29 and
31 no longer produce errors; `e^(-2*pi() * x/lambda)` compiles correctly;
`float ^ meter` still correctly rejected.

---
