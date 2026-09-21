<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Array type — Phase E-1t: AST parsing test harness

Three smoke tests under `tests/pascalli/cases/smoke/`:

- `array_declaration` — `var a: array[1..10] of integer;` parses to `ArrayTypeSpecificationASTNode`
- `array_access_read` — `x := a[3]` parses to `AssignmentStatementASTNode` with RHS=`ArrayAccessASTNode(role=array_element_rhs)`
- `array_access_write` — `a[2] := 42` parses to `AssignmentStatementASTNode` with LHS=`ArrayAccessASTNode(role=array_assignment_lhs)`

Also required a lexer fix: `src/core/lexer/lexer_engine.cpp` — number scanner was consuming `.` as a decimal separator even when followed by another `.` (the range operator), producing `1.` and `.10` instead of `1`, `..`, `10`. Fixed by adding a `peekInline(1) != '.'` guard before consuming the decimal point in a numeric literal.

Validated: zero-warning release build; `run_sem.py` → OK (28 tests); all three test files produce correct AST via `bucle parse --print-ast`.

---
