<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-DIM7 — General rational arithmetic in `dim` exponents (symbolic VM bootstrap)

**Commit:** 9edecba

Replaced the three-scalar exponent encoding (`exponent_num/den/sign`) in
`DimPowerASTNode` with a single `EXPONENT: child` holding a full rational
arithmetic expression tree. This is the first piece of the symbolic VM
canonicalization layer.

**AST changes — `buchar_ast.json`:**
- `DimPowerASTNode`: removed `exponent_num`, `exponent_den`, `exponent_sign`;
  added `EXPONENT: child` and kept `BASE: child`.
- New `DimUnaryOpASTNode { op: scalar, OPERAND: child }`.
- `DimBinaryOpASTNode` extended to hold `+` and `-` ops in addition to the
  existing `*` and `/` (no schema change, new ops accepted by `evalDimRational`).

**Grammar changes — `buchar_dimensions.bgsyn`:**
- Removed `dim_pow_paren_body`.
- Added `dim_rat_atom`, `dim_rat_unary`, `dim_rat_add_op`, `dim_rat_term`,
  `dim_rat_expr`: full rational arithmetic expression hierarchy.
- `dim_rat_term` reuses `dim_mul_op`; `dim_rat_expr` uses new `dim_rat_add_op`.
- `dim_pow_neg_rhs`: handles `^-n` and `^-(expr)` using RD register.
- `dim_pow_rhs` rewritten: three alternatives — bare integer, `-`-prefixed,
  and parenthesised rational expression.
- Covers all six DIM4 forms plus `^-(n)` (previously commented out in playground)
  and compound forms `^(1+2/3)`, `^((3-1/5)/9)`.

**Semantic changes — `json_hooks.cpp`:**
- New `evalDimRational(node, s) → Rational`: recursive evaluator for the
  exponent arithmetic subtree.
- `evalDimResult` `DimPowerASTNode` branch: replaced three-scalar read with
  `evalDimRational(EXPONENT)`.

**Generated files regenerated:** Yes (`bucle gen + submit --what all`).

**Validated:**
- Release build clean.
- 99/99 harness OK.
- `meter^(1+2/3)` → `meter^(5/3)`, `meter^((3-1/5)/9)` → `meter^(14/45)`,
  `meter^-(2)` → `meter^-2`: all correct via `--print-sem`.
- Playground `main.bu`: same single error (line 35, dimensioned exponent).

---
