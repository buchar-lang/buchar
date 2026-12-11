<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-48 - Session-startup housekeeping and one copy of the agent policy

**Commit:** `a05c05a4` (2026-12-11)

**Date:** 2026-12-11

**Kind:** other-maintenance

**Features:** none

Cut what an agent reads at session start to what routes it, removed the
conflicts between the instruction files, and made `AGENTS.md` the only copy of
the agent policy. Eight instruction pages were removed: seven folded into the
revised session router, a contract or the tooling reference, and a
notes-memory page sorted into the constraint files by DT3. Validation commands
got one owner (`DG-UPDATE-48-A`) and the source maps one map
(`DG-UPDATE-48-B`). `CLAUDE.md` and `GEMINI.md` now only import
`AGENTS.md` (`DG-UPDATE-48-C`), and a prompt audit of `AGENTS.md` repaired two
stale instructions and two internal conflicts and moved its layer detail into
the contracts. The unscheduled phase was opened and removed from the work queue
on completion.

## Files changed

- `AGENTS.md`: header states it is the one copy; contract table and the LA
  section point LA1-LA6 at `lowering/lowering_dynamic_hardcoded_parity.md`,
  LA4 at `engineering_constraints.md` and LA7 at its authoring contract; Git
  safety rule 1 names the phase specification; the phase-log line names its
  kind and **Features**; the emitted-artifact line matches *Safety and scope*
  7; the "non-negotiable" booster is gone; the regeneration recipe, P5 and P6
  detail, the runtime-fragment paragraph and the template rules are reduced to
  their rules, with the detail in the contracts (484 to 448 lines).
- `CLAUDE.md`, `GEMINI.md`: the license header and `@AGENTS.md` /
  `@./AGENTS.md`, in place of byte-identical copies.
- `tests/docs/validate_agent_docs.py`: requires each tool file to hold exactly
  its import, in place of byte-identity.
- `docs/references/development/agent_session_bootstrap_router.md`: Git safety
  check at session start; `rg` as a prerequisite, with options placed before
  `--` (seven commands had `--glob` after it and searched unfiltered); new
  routes for the BUCHAR standard library and examples, packaging and release,
  editor integration, and the source formatter; the symbolic route brought up
  to the engine's units; per-layer `bucle` checks, including the `--syntax`
  that dynamic mode needs; the regeneration rule at the validation routes.
- Removed, their content folded into the router, a contract or the tooling
  reference: `session_bootstrap_reference.md`, `agent_prompt_route_validation.md`,
  `common_entry_points.md`, `validation_commands.md` (all under
  `docs/references/development/`), and `docs/languages/agent_session_quickstart.md`,
  `language_development_workflow.md` and `source_of_truth_hierarchy.md`.
- Removed after sorting by DT3: `agent_critical_implementation_notes_memory.md`;
  eleven live notes moved to `engineering_constraints.md` (a new *Semantic
  pipeline* section, the grammar `$` rule) and
  `docs/languages/buchar/implementation_constraints.md` (semantics, lowering
  and ARC); the rest were covered elsewhere or stale.
- `docs/references/architecture/language_generation_contract.md`: language
  table matched to the manifests (BUBAS semantics and BUCHAR formatter
  enabled); completion check through `test.py idempotence --build`; new
  sections *Before the First Dev Build of a Phase* and *Generator Templates
  and Emitters*.
- `docs/references/architecture/source_of_truth_map.md`: the merged map, one
  table separating canonical input, handwritten source and generated products.
- `docs/references/architecture/parity_and_validation.md`: commands moved out
  to the tooling reference; the deep-golden coverage sentence added.
- `docs/references/development/engineering_constraints.md`: the C++-fragment
  decision gate added beside the libm fragment rule.
- `python_tooling_reference.md`, now the owner of validation commands, and
  `debugging_pipeline_failures.md`, `decision_record_contract.md`, `git_pipeline.md`,
  `python_tooling_at_situations.md`, `regeneration_workflow.md`,
  `docs/development_model.md`: stale entry points, output folders and links
  repaired.
- `docs/decisions/process.md`: `DG-UPDATE-48-A` and `DG-UPDATE-48-C`; the
  validation-commands record marked superseded.
- `docs/decisions/documentation.md`: `DG-UPDATE-48-B`.
- Index pages `docs/languages/readme.md`, `docs/references/readme.md`,
  `docs/references/development/readme.md`: entries for removed pages dropped.
- `docs/todo.md`: the phase opened and removed.

## Generated files regenerated

- `out/docs/phase_index.md` and `out/docs/decision_index.md`, untracked, by
  `python tests/docs/generate_phase_index.py`.
- No language product: the phase changed documentation and one validator.

## Validated

- `python tests/docs/validate_agent_docs.py`: OK. A rule appended to
  `CLAUDE.md` or `GEMINI.md` fails the new import check.
- `python tests/docs/decision_routes.py --check`: 342 gate codes in 21 homes.
- `python tests/docs/check_doc_closure.py` and
  `check_shipped_commands.py`: OK over 267 shipped pages.
- `git diff --check`: clean.
- `python tests/docs/check_license_headers.py`: eight problems, one per
  removed page, because it lists files from the Git index; they clear once the
  removals are staged.
- Every router discovery command ran in PowerShell with `rg` 16.0.0 and exited
  0. Every path the router, the merged map and `AGENTS.md` name was checked to
  exist. The per-layer `bucle` checks ran on a passing BUCHAR case against the
  Dev build, dynamic mode with `--syntax`. `BUCLE_BUILD=dev python
  tests/buchar/fmt/run_fmt.py` passed 18 of 18.
- No compiler build or harness suite: no compiler source changed.

## Remaining risk

- Whether Claude Code and Gemini CLI load `AGENTS.md` through the imports was
  not observed in a fresh session; `/memory` and `/memory show` confirm it.
- The layer detail moved out of `AGENTS.md` now loads only when an agent reads
  the contract for that layer. `F.blocks.empty()` stays in the policy because
  the validator lists it as a critical rule marker.
- `AGENTS.md` remains above the roughly 200-line guidance; the rest is rules.
  The audit's flags were left for the maintainer: the category-scoped decision
  gate, the `--backup` remark, five near-duplicate "smallest change" lines,
  and the unnamed "project philosophy" pointer.
- The shipped drop-in under `docs/authoring/for-ai/` keeps generated mirrors by
  design (`DG-UPDATE-48-C`).
- Older logs name removed pages; DT5 keeps them as written.
