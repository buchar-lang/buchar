<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli lowering — Phase 7: test coverage and golden updates (commit c0b9aac)

* Golden updates for `comparison_assignment_boolean` and `integer_relations_boolean_output` performed in Phase 1.
* New sem harness test cases added across all 7 phases; total at completion: 23 tests.
* `break`/`continue` in a while loop: `break_continue` — skips `i=3` via `continue`, exits at `i=6` via `break`.
* `for`/`downto`: `for_downto` — counts 3, 2, 1.
* All 23 tests green on `run_sem.py` (dynamic + hardcoded modes).
