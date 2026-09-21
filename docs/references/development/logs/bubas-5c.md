<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/5c - Unified expression grammar — complete

**Commit:** `2ab88e6d` (2026-05-23)

**What was built:**

Merged the separate `<numeric_expression>` / `<string_expression>` grammar branches into a
single unified `<expression>` hierarchy, eliminating all LL(1) string/numeric ambiguities.

Key design points:

- `<expression>` = `<or_expression>` (single path, no try-numeric-then-string dispatcher).
- `<numeric_expression>` and `<string_expression>` become one-line aliases for backward
  compatibility with all statement rules — zero changes in `bubas_statements.bgsyn`.
- `<numeric_primary>` renamed to `<primary>`. String literal `@` and `<string_function_call>`
  (CHR, STR) added as alternatives. All arms unified under one rule.
- `<subscript_or_slice_opt>` replaces the former split between `<subscript_continuation>`
  (numeric arrays) and `<string_postfix_opt>` (string slices). Supports both `(...)` and
  `[...]` bracket styles. Applied after `<identifier>`, `@`, and `'(' <expression> ')'`.
- `'(' <expression> ')'` replaces the old `'(' <numeric_expression> ')'` paren arm.
  Any expression — string literal, string concat, identifier, numeric — is now valid inside
  parentheses, and the optional postfix handles slicing.
- `bubas_strings.bgsyn` reduced to: `<string_function_call>` (CHR, STR) and the slice
  sub-rules (`<string_subscript_content>` and helpers). All expression-building rules removed.
- `BinaryOperatorASTNode` with `oper='+'` continues to represent both numeric add and string
  concatenation. `visit(BinaryOperatorASTNode)` for `+` now dispatches on `isStr` of the
  operands: if either is string → concat stub (BIR-6); else numeric add (existing).

One grammar fix discovered during validation: the `@` arm needed `<subscript_or_slice_opt>`
as a trailing postfix to allow `"literal"(1 to 3)` and `"literal"[1 to 3]`.

**Forms now parseable that previously failed:**
- `("abc")(1 to 3)` — string literal in parens + ZX-style slice
- `("abc" + "def")(1 to 3)` — string concat in parens + ZX-style slice
- `(s$)(1 to 2)` — string variable in parens + ZX-style slice
- `(CHR$(65))(1 to 1)` — string function in parens + ZX-style slice
- `("jkjshdkh")[2 to 5]` — string literal + bracket-style slice
- `(s$ + " world")[1 to 7]` — string concat in parens + bracket-style slice

**Files changed (canonical):**
- `languages/bubas/grammar/modules/bubas_arithmetics.bgsyn` — full rewrite
- `languages/bubas/grammar/modules/bubas_strings.bgsyn` — expression hierarchy removed
- `languages/bubas/lowering/src/bir_lowerer.cpp` — `visit(BinaryOperatorASTNode)` `+` dispatch

**Generated files regenerated:** parser, lexer (no AST change needed)

**Validated:**
- `bucle gen --language bubas` clean
- `cmake --build out\build\clang-release-win -- -j 1` clean
- `run_parse.py` 15/15 OK (goldens unchanged — AST node kinds identical)
- `run_compile.py` t01–t06/t10 OK; t07/t08 SKIP (no golden); t09/t11–t15 SKIP (.skip files)

**Remaining risk:**
- `+` for string concat emits a placeholder `const_cstr("")` stub — real concat in BIR-6.
- No type-error diagnostics yet for invalid ops (e.g. `2 * s$`) — lowering emits f64 with
  wrong semantics; caught when BIR-6 adds proper type checking.

---
