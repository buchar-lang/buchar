<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS-6 BIR-4 — FOR / NEXT loops — complete

**What was built:**

2 new P3 ops (`lower_sm_for`, `lower_sm_next`) in all 5 canonical files.
New `ForLoopRecord` struct + `forLoops` map in `LoweringContext`.

Design: FOR/NEXT uses compile-time matching (pre-scan phase 3.5 in `lower_sm_program`
and `ProgramBlockASTNode::visit`). Each FOR-NEXT pair allocates `limitSlot` and
`stepSlot` f64 allocas in the entry block during the pre-scan. At runtime:

- `lower_sm_for`: initialises the loop variable, stores limit and step, then emits a
  vacuity check — if the loop would never execute (step>0 AND from>limit, or step<0
  AND from<limit), sets pc to postLine and dispatches; otherwise falls through to body.
- `lower_sm_next`: steps the variable, tests the limit with direction-aware comparison
  ((step≥0 AND new≤limit) OR (step<0 AND new≥limit)), loops back to bodyLine or falls
  through to the post-NEXT line.

Bug fixed: comparison values for vacuity/limit checks must be computed BEFORE
`createBlock` calls, because `createBlock` advances the builder position. Computing them
after caused the instructions to land in the wrong block, breaking SSA dominance.

- `BirLowererVisitor::visit(ForStatementASTNode)` and `visit(NextStatementASTNode)` new
- `package.cpp` updated with FOR/NEXT hook entries
- Goldens: `t04_for_next.txt`, `t05_for_step.txt`

**Validated:** build clean; `run_sem.py` OK; `run_parse.py` 10/10;
`run_compile.py` t01–t06/t10 [OK] both pipelines; t04/t05 produce correct output.

---
