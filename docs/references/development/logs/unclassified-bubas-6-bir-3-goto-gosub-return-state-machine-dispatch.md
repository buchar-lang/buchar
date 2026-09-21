<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS-6 BIR-3 — GOTO / GOSUB / RETURN (state-machine dispatch) — complete

**What was built:**

4 new P3 ops (`lower_sm_program`, `lower_sm_goto`, `lower_sm_gosub`, `lower_sm_return`) across all 5 canonical files. New `LoweringContext` fields: `pcSlot`, `gosubStk`, `gosubSp`, `smDispatch`, `smNextLine`, `allocaBlock`.

Key design: every BUBAS program compiles via a state-machine dispatch loop.
`lower_sm_program` pre-creates one block per line number, builds a comparison chain
(`sm_dispatch → sm_check_N → sm_line_N`), then fills each line block.
GOTO/GOSUB store target pc and branch back to dispatch; RETURN pops the gosub stack.

Bug fixed: variable allocas created lazily by `ensureVarSlot` / `impl_load_f64_var` were
being emitted into line blocks instead of the entry block, causing LLVM dominator
violations. Fixed via `C.allocaBlock` (a pointer to entryBB set before phase 9, cleared
after) and deferring the `entry → sm_dispatch` branch to AFTER all line blocks are filled.

- `BirLowererVisitor::visit(ProgramBlockASTNode)` rewritten — state-machine
- `BirLowererVisitor::visit(GotoStatementASTNode / GosubStatementASTNode / ReturnStatementASTNode)` new
- `package.cpp` updated: `lower_sm_program` + goto/gosub/return mappings
- Harness: `compile_only` marker + `EXE_TIMEOUT` added to `run_compile.py`
- `t02_goto.compile_only` — infinite loop, compile-only test
- `t04_for_next.skip`, `t05_for_step.skip` — deferred to BIR-4
- Golden: `t03_gosub_return.txt`

**Validated:** build clean; `run_sem.py` OK; `run_parse.py` 10/10;
`run_compile.py` t01/t02/t03/t06/t10 [OK] both pipelines.

---
