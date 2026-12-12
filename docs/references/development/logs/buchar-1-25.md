<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-25 - lower bracket list literals in record constructor fields

**Commit:** `76b2264f` (2026-09-02)

Record-constructor arguments now preserve the target type of a list-typed
field when the value is a bracket literal. The existing list-literal semantic
helper claims that value position before generic compatibility checking, so
lowering receives the resolved `list[T]` type and reuses the established
list-value materialization and ARC ownership path. The change is deliberately
list-specific; other bracket-constructible record fields retain their existing
lowering contracts.

**Files changed**

* `languages/buchar/sem/src/json_hooks.cpp` - target-typed bracket list
  literals in record-constructor fields through the existing semantic helper.
* `tests/buchar/cases/compile/t981_record_constructor_bracket_list_field/` -
  added named, positional, explicit-constructor control, and nested-constructor
  coverage with native output and heap-balance expectations.
* `docs/todo.md`, `docs/done.md`, and
  `docs/references/development/phase_index.md` - closed the tracked phase and
  regenerated its index.

**Generated files regenerated**

* Regenerated BUCHAR, PASCALLI, and BUBAS Dev products under
  `out/generated/languages/` before the first Dev build; these diagnostic
  products remain untracked and were not submitted.
* Regenerated `docs/references/development/phase_index.md` after recording the
  completed phase.

**Validated**

* `cmake --build --preset build-llvm-mingw-release-dev` - passed after fresh
  three-language generation; the corrected source-only rebuild also passed.
* Focused `t981_record_constructor_bracket_list_field` parity with `--deep` -
  hardcoded and dynamic native execution passed, including heap balance.
* An initial overly broad draft made `t974_bud_general_aggregate` leak four
  blocks in the hardcoded campaign (959 passed, 1 failed). Narrowing the change
  to the phase's list-only helper restored `t974`; a two-case parity rerun of
  `t974` and `t981` passed in both modes with heap balance.
* Corrected BUCHAR campaign - 960 passed, 0 failed; the complete hardcoded suite
  passed and `t981` repeated in hardcoded/dynamic parity with heap balance.
* `python tests/docs/validate_agent_docs.py` and `git diff --check` - passed.

**Remaining risk**

None. Named, positional, and nested record-constructor positions are covered,
and the full hardcoded regression suite remains green.
