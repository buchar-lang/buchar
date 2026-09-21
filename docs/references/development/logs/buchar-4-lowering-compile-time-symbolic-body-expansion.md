<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-SEX-4 — Lowering: compile-time symbolic body expansion

**Commit:** (pending)

**Summary:**

A symbolic-expression call (`f(a, b)` where `f` is a `let f(x, y) = body;`
declaration, `TypeKind::Expression`) used as a value-decl initializer is now
expanded inline at the call site. The symbolic declaration itself still lowers to
no storage (`buchar_lower_noop`); the call materialises the body's value.

- **SEX-4a** `lower_symbolic_body_with_subst` (static recursive helper in
  `lower_ops.cpp`) — lowers the body AST with a `formal-symbol → ValueId`
  substitution map. Design constraint: the body's own nodes carry `SymbolicExpr`
  resolvedType (SEX-2 contamination), so the generic emitters — which pick int
  vs. float ops from a node's resolvedType — cannot be reused for
  formal-containing nodes. The helper therefore: (1) returns the substituted
  value for a formal-resolving node; (2) delegates any subtree whose resolvedType
  is **not** `SymbolicExpr` (which, by the contamination rule, cannot contain a
  formal) to the generic `lowerExprCallback`, getting fully-typed IR for free;
  (3) structurally expands formal-containing `BinaryOpASTNode` / `UnaryOpASTNode`
  as f64 arithmetic (physical quantities lower to f64), with operand coercion via
  `coerce_to_f64` for integer-typed leaves. `^` with a constant non-negative
  integer exponent folds to repeated multiplication; other exponents call `pow`.

- **SEX-4b** `impl_buchar_lower_call` — added an arm: when the callee symbol's
  `declaredType->kind == TypeKind::Expression`, dispatch to `lower_symbolic_call`
  instead of the generic call path. `lower_symbolic_call` locates the
  `LetSymbolicDeclASTNode` (reverse `resolvedSymbol` scan), reads the already
  postorder-lowered actual-argument values, binds them to the formal symbols, and
  invokes the body expansion; the result is stored as the call node's value.

- **BUCHAR-3 gate** `body_has_symbolic_op` (visitor-based subtree scan) — a body
  containing a symbolic-operator node (`@diff`, `@simplify`, … = `Sym*ASTNode`)
  is lowered to a defined `const_f64(0.0)` stub; full expansion is deferred to the
  Symbolic VM (BUCHAR-3).

- **Supporting** `impl_buchar_lower_identifier` — early-return for any identifier
  resolving to an `Expression`-typed symbol, so the symbolic-expression name in
  callee position never falls through to a bogus generic slot-load.

**Changes:**

- `languages/buchar/lowering/src/lower_ops.cpp` — `lower_symbolic_body_with_subst`,
  `lower_symbolic_call`, `body_has_symbolic_op`, `coerce_to_f64` (new static
  helpers); `Expression` arm in `impl_buchar_lower_call`; `Expression` guard in
  `impl_buchar_lower_identifier`.

**Generated files regenerated:** None. `buchar_lower_call` and
`buchar_lower_identifier` are existing Tier C ops with a single C++ implementation
used by both the hardcoded and dynamic pipelines. No new op, no node→op mapping
change, no `buchar_lower.json` change → no gen/submit required. Parity is
structural (P3/LA5 do not apply — no op was introduced).

**Validated:** `python tests/buchar/harness/run_compile.py` — 171/171 OK
(dynamic == hardcoded for every case). Playground confirmation, identical output
in both modes:
- `prod(x, y) = x * y`, `let s: area = prod(a, b)` → `12 [area]`.
- `spring(d) = 0.5 * k * d * d` (captured `k`) → `80 [joule]`.
- `ke(mm, vv) = 0.5 * mm * vv^2` (`^` operator) → `9 [joule]`.
SEX-3 error cases still fail at semantics before lowering (dimension mismatch,
arity).

**Remaining risk:** Body expansion assumes f64 (physical-quantity / float)
arithmetic for formal-containing nodes — correct for the physical-quantity
symbolic-expression scope, but a symbolic body doing integer-only formal
arithmetic would be coerced to f64. Symbolic-operator bodies (`@diff`, etc.) are
stubbed pending BUCHAR-3. SEX-5 (test goldens for t189–t194 and the t20/t52
untyped-formal updates) is the next phase.

---
