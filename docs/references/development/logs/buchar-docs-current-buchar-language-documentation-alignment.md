<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/DOCS — Current BUCHAR language documentation alignment

**Commit:** (pending)

**Summary:** Updated BUCHAR language documentation to reflect the current
implemented compiler and stdlib state instead of older physical-unit and
`quantity[...]`-first design plans.

**Changes:**

- `docs/languages/buchar/physical_units_concept.md` — Consolidated the old
  physical-units concept and `_revised` draft into one current concept file.
  Documented the implemented `basedim` / `dim` / `unit` split, stdlib module
  names, supported unit systems, bridge modules, `using`, `rebase`, `show`,
  `in UNIT`, and dot specifiers.

- `docs/languages/buchar/physical_units_concept_revised.md` — Removed after
  consolidation.

- `docs/languages/buchar/language_contract.md` — Reworked the physical
  dimension contract to describe the current grammar and semantics: preferred
  bare dimension-expression annotations, accepted `quantity[dim_expr]`
  compatibility form, draft `quantity[dim_expr, n]`, `in UNIT` restrictions,
  and clear separation between implemented behavior and future milestones.

- `docs/languages/buchar/grammar/grammar_reference.md` and related BUCHAR
  overview/semantic/lowering/runtime/test docs — Updated stale BUCHAR status,
  source maps, AST/grammar coverage, semantic pass count, Tier C lowering
  opcode coverage, stdlib names, and known limitations to match the current
  codebase.

- `docs/languages/source_of_truth_hierarchy.md`, `docs/todo.md`, and
  `docs/done.md` — Updated BUCHAR source-of-truth and roadmap references to
  point at the consolidated/current documentation.

**Generated files regenerated:** None — documentation-only change.

**Validated:** `git diff --check`; local Markdown link resolution for edited
BUCHAR docs; stale-reference scans for `physical_units_concept_revised.md` and
old BUCHAR stdlib names in active documentation.

**Remaining risk:** No compiler/runtime risk. Documentation now distinguishes
implemented behavior from future plans, but future BUCHAR feature work must keep
`language_contract.md` and `physical_units_concept.md` synchronized with grammar
and semantic changes.

---
