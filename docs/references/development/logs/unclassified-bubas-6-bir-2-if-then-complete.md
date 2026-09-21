<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS-6 BIR-2 — IF/THEN — complete

**What was built:**

- `lower_basic_if` — new P3 op: evaluates CONDITION as f64, converts to i1 via `fcmp(NE, 0.0)`, conditional branch to then-block then fall-through to merge-block. No ELSE (BUBAS line-IF).
- Bug fix: `f64_from_bool` / `f64FromBool` — missing `positionAtEnd(preBB)` before `cond_br` caused the branch to land in the newly-created block instead of the pre-expression block. Fix applied to both `lower_ops.cpp` (dynamic path) and `bir_lowerer.cpp` (hardcoded path).
- `BirLowererVisitor::visit(IfStatementASTNode)` — hardcoded path
- `package.cpp` — `IfStatementASTNode → lower_basic_if` entry
- Goldens: `t06_if_then.txt`, `t10_expressions.txt`

**Validated:** build clean; `run_sem.py` OK; `run_parse.py` 10/10; `run_compile.py` t01/t06/t10 [OK] both pipelines.

---
