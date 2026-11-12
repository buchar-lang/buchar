<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AI Agent Session Bootstrap Router

Select one route. Run its discovery command before opening source. Add a
downstream route only when evidence requires it. An
`overview/implementation_status.md` page is generated from its feature
catalogue and indexes the cases behind each claim; the harness, not the page,
decides whether those cases pass.

## Universal first step

```powershell
git status --short
rg -n -F -- '<prompt term>' docs/todo.md docs/decisions docs/languages --glob '*.md'
```

- Preserve unrelated dirty files. Before touching a dirty target:
  `git diff -- <path>` and `git diff --cached -- <path>`.
- Read `docs/todo.md` before changing code. It carries capped queue entries;
  open the linked `docs/references/phases/<part>-<code>.md` only for the phase
  you are working.
- Search `docs/references/development/logs/` only for a named historical phase.
  One file per phase, named `<part>-<code>.md`.
- Regenerate `out/docs/phase_index.md` with
  `python tests/docs/generate_phase_index.py`, then read it to choose a phase
  code or to find which commit carried one. It is generated and untracked —
  never edit it, and never expect it to be present unbuilt.
- Writing to `docs/todo.md` or a phase log is governed by
  [Work Tracking Contract](work_tracking_contract.md). Read it before adding a
  phase, closing one, or moving material between the two.
- Read `docs/design_principles.md` only for design intent. A resolved gate is
  found by its code in `out/docs/decision_index.md`, which the phase-index
  command also writes.
- Before changing code, read the standing-constraints section for the layer you
  touch: [Engineering Constraints](engineering_constraints.md) for core,
  runtime fragments, the harness and paths;
  [BUCHAR Implementation Constraints](../../languages/buchar/implementation_constraints.md)
  for BUCHAR semantics, lowering and runtime;
  [Release Constraints](release_constraints.md) for packaging and release.
  They hold the rules closed phases measured that the code does not show.
- A deferred phase is listed in one table in `docs/todo.md`; its full entry is
  in `docs/references/phases/deferred.md`.
- Never copy live counts or highest test numbers. Use
  [Live Repository Inventory](live_repository_inventory.md).

## Worktree roles and where products come from

Identify each worktree with `git worktree list`.

- **Agent worktrees** (`claude/...`, `codex/...`) are for development. They are
  often dirty, and their `out/` reflects work in flight.
- **The integration worktree** is the clean tree. It serves the install images
  and the rendered documentation, including what the website imports.
- **The canonical repository** is the backup of `main`. Nothing is compiled or
  generated there.

Before building an install image or rendering documentation for use outside
your worktree - for a downstream project, for the website - look for a fresh
one in the integration worktree's `out/install/` and `out/docs/`. Its
`buchar --version` must name the current `integration` commit without
`-dirty`. Build one in your own worktree only when none fits, and say why.

## Task routes

### Build, presets, source modes, or workflow

- Discover: `rg -n "BUCLE_(ENABLED_LANGS|LANG_.*_SOURCE)|llvm-mingw-release" CMakeLists.txt CMakePresets.json .vscode/launch.json src/scripts/windows`
- Inspect: the matching CMake selector/preset, launch entry, Windows script,
  and language harness script.

### CLI behavior

- Discover: `rg -n -F -- '<command-or-option>' src/tools/bucle src/tools/bglab src/cli docs/cli`
- Inspect: the command implementation, CLI documentation, and test.

### Generation or submit

- Discover: `rg -n -F -- '<artifact-or-option>' src/gen src/tools/bucle/commands languages/<lang>`
- Inspect: canonical grammar/JSON, emitter or template, manifest records, and
  `generated_files.json` as applicable.

### Grammar or source syntax

- Discover: `rg -n -F -- '<syntax>' languages/<lang>/grammar tests/<lang>`
- Inspect: the matching `.bg` rule and an active parser or compile case.

### AST

- Discover: `rg -n '"<NodeName>"|"<field>"' languages/<lang>/ast/<lang>_ast.json tests/<lang>`
- Inspect: canonical AST JSON. Stable/generated C++ is output evidence.

### Semantics

- Discover: `rg -n -F -- '<feature-or-error>' languages/<lang>/sem tests/<lang>`
- Inspect: semantic JSON, referenced hook/pass source, and active success or
  expected-error cases.

### Semantic pipeline or bridge pass

- Discover: `rg -n -F -- '<pass-or-phase>' src/compiler/sem languages/<lang>/sem languages/<lang>/interface/src`
- Inspect: semantic JSON order, language control-panel plan, pass source,
  `src/compiler/sem/execution.cpp`, `src/compiler/sem/interpreter.cpp`, and
  `include/bucle/compiler/sem/context.hpp` only as applicable.
- Verify dynamic/hardcoded registration and interpreter reset preservation.
  Apply P1/P2 from `AGENTS.md`.

### Symbolic VM (BUCHAR `@` operators)

For `@<name>[<params>](<operands>)` and symbolic `let` declarations:

```powershell
rg -n -F -- '<op-or-hook>' languages/buchar/sem/src --glob 'symbolic_*.cpp'
rg -n -F -- '<op-or-hook>' languages/buchar/sem/buchar_sem.json `
  languages/buchar/interface/src tests/buchar/cases/compile
rg --files languages/buchar/sem | rg 'symbolic'
```

Inspect in order:

1. `symbolic_ops.cpp`: signature, `ResultContract`, parameters, binders,
   ranges, repeatability, and operand arity.
2. `symbolic_term.cpp`: VM terms and `VMResult`.
3. `symbolic_pass.cpp`: evaluator plus pre-package `symbolic-eliminate` and
   post-package `symbolic-render` bridges.
4. `symbolic_validate.cpp`: signature and result-contract diagnostics.
5. `buchar_sem.json` and `buchar_control_panel.cpp`: dynamic/hardcoded pass
   ordering.
6. Live cases found by source spelling or diagnostic:

```powershell
rg -n -F -- '@<name>' tests/buchar/cases/compile --glob 'main.bu'
rg -n -F -- '<diagnostic>' tests/buchar/cases/compile --glob 'expected*.txt'
```

Contracts:

- `symbolic-eliminate` must remove expression-producing operators before
  ordinary semantics.
- Deferred typed results must retain enough metadata for semantic checking.
- `symbolic-render` must replace deferred results with source-compatible AST
  nodes before lowering.
- No symbolic or deferred node may reach BIR.
- Adding operator behavior belongs in the signature/evaluator/bridge path, not
  the generic frontend or lowering backstop.

Read `docs/languages/buchar/language_contract.md` only when design intent is
needed.

### Lowering

- Discover: `rg -n -F -- '<node-or-op>' languages/<lang>/lowering src/compiler/dyn-lower src/gen tests/<lang>`
- Constraints: *Core types and lowering* in `engineering_constraints.md`;
  *Lowering and ARC* in `docs/languages/buchar/implementation_constraints.md`.
- Inspect: lowering JSON; Tier-A/B core or Tier-C language implementation;
  validator, dynamic dispatcher, generated emitter; and an active case.
- Apply P3/P6 and LA1-LA6 from `AGENTS.md`.

### Runtime

- Discover: `rg -n -F -- '<helper-or-feature>' languages/<lang>/lowering/src src/compiler/backend/runtime tests/<lang>`
- Constraints: *Runtime fragments and the runtime ABI* in
  `engineering_constraints.md`; *Runtime* in
  `docs/languages/buchar/implementation_constraints.md`.
- Inspect: language/core materializer, lowering caller, and active executable
  case. Apply P4/P5 and LA4 from `AGENTS.md` when units are involved.

### Modules, units, or providers

- Discover: `rg -n -F -- '<import-or-unit>' src/cli/cmd/compile_engine.cpp src/compiler/frontend/lang include/bucle/compiler/frontend/lang languages/<lang>/interface languages/<lang>/sem tests/<lang>`
- Inspect: module-resolution pass, provider registry/adapter, compile engine,
  semantic scope injection, unit tests, and the P4/P5 contracts.

### BIR, LLVM, or backend

- Discover: `rg -n -F -- '<type-or-op>' src/compiler/bir src/compiler/lowering src/compiler/backend tests`
- Inspect: producer, verifier/emitter, and narrowest applicable harness case.

### Language experiment

- For BUCHAR, read: `docs/languages/buchar/overview/buchar_ai_guide.md`.
- For PASCALLI, read: `docs/languages/pascalli/overview/pascalli_ai_guide.md`.
- For BUBAS, read: `docs/languages/bubas/overview/language_ai_guide.md`.
- When writing or changing BUCHAR source, also read:
  `docs/languages/buchar/buchar_style_contract.md`.
- Copy the nearest accepted snippet into `local/playground/<lang>/`.
- Put every emitted artifact under `local/tmp/<phase>/`; see
  [Worktree Folders Contract](worktree_folders_contract.md).

### Tests or current feature support

- Discover: `rg -n -F -- '<feature>' tests/<lang> languages/<lang>`.
- Run the live case, marker, feature, and high-water commands in
  [Live Repository Inventory](live_repository_inventory.md).
- Inspect harness discovery/marker logic and representative active cases.

### Documentation or agent policy

- Discover: `rg -n -F -- '<doc-term>' AGENTS.md CLAUDE.md GEMINI.md docs tests/docs`.
- Inspect: the nearest index, canonical policy/reference, inbound links, and
  documentation validator.
- Validate with `python tests/docs/validate_agent_docs.py` and
  `git diff --check`.

### Architecture or design

- Discover: `rg -n -F -- '<decision>' docs/decisions docs/languages docs/references docs/todo.md --glob '*.md'`.
- Inspect only matching rationale and current source boundaries. Present a
  decision gate before implementation.

### Opening or resolving a decision gate

- Contract: [Decision Record Contract](decision_record_contract.md).
- Opening: name it `DG-<phasecode>-<letter>`, write it in the phase
  specification or a `todo.md` gate table, and forecast its route.
- Resolving: name the governing path where the answer lives (DR3), then
  `python tests/docs/decision_routes.py <governing-path>` prints the one home
  the record goes to.
- Validate with `python tests/docs/decision_routes.py --check`.

### Downstream defect report

A project that builds with BUCHAR files what it finds in the mailbox
`buchar-feedback/`, the sibling of the canonical checkout - the first row of
`git worktree list`. Its `README.md` holds the protocol and both templates.

- Discover: `rg -n -i -F -- '<symptom>' <canonical-parent>/buchar-feedback/reports -g report.md`.
  A report folder without a `triage.md` is untriaged.
- Reproduce with the compiler the report names, from a copy of its `repro/`
  under `local/playground/buchar/`, artifacts under `local/tmp/<phase>/`.
- Write only that report's `triage.md`, never its `report.md` or `repro/`,
  and fill its *Reporting fields review* every time.
- A confirmed defect becomes a `docs/todo.md` entry; the maintainer assigns
  its code.

### Feature status or a feature catalogue

- Contract: [Feature Catalogue Contract](feature_catalogue_contract.md).
- Edit `docs/languages/<lang>/authoring/<lang>_features.json`, never the
  generated `overview/implementation_status.md`.
- Render and check with `python tests/docs/render_snippet_docs.py --check`.

## Placeholder substitution

- `<lang>`: `pascalli`, `bubas`, or `buchar`.
- `<prompt term>`: the most distinctive exact phrase from the request.
- `<command-or-option>`, `<artifact-or-option>`, `<syntax>`, `<feature>`,
  `<feature-or-error>`, `<pass-or-phase>`, `<import-or-unit>`, `<doc-term>`,
  and `<decision>`: an exact spelling or diagnostic fragment.
- `<NodeName>`, `<field>`, `<node-or-op>`, and `<type-or-op>`: exact or
  suspected identifiers.
- `<op-or-hook>`: operator name without `@`, parameter/binder, or hook ID.

Use `rg --files` when the filename is unknown. Use `rg -F --` for literal
source syntax; use regex only when alternatives or structure are required.

## Current-state evidence order

1. Active harness cases and harness discovery/marker logic.
2. Canonical grammar and language JSON.
3. Handwritten semantic, lowering, runtime, CLI, generator, and core source.
4. Generated stable/development files as output evidence.
5. Documentation summaries.

File presence does not prove executable support. A passing active case proves
acceptance; an active expected-error case proves rejection behavior.

## Validation routes

```powershell
python tests/harness/test.py run pascalli compile --strategy parity --filter <case> --build dev
python tests/harness/test.py run bubas frontend --strategy parity --filter <case> --build dev
python tests/harness/test.py run bubas compile --strategy parity --filter <case> --build dev
python tests/harness/test.py run buchar compile --strategy parity --filter <case> --build dev
```

Remove the case filter for the full suite. Use `--strategy hardcoded` for a fast
backward-consistency pass, `--strategy campaign --parity-case <case>` during a
campaign, `--strategy dynamic` only for focused dynamic-pipeline diagnosis, and
`--deep` when semantic/BIR/LLVM observations are relevant.
Dynamic/hardcoded meaning must remain equivalent.

Only release presets are permitted. Experimental inputs belong under
`local/playground/`; emitted artifacts belong under `local/tmp/`. `out/` holds
only what a repository tool writes; see
[Worktree Folders Contract](worktree_folders_contract.md).

## Router maintenance

Update this router when a canonical owner, pipeline boundary, registration
site, workflow entry point, or harness-discovery rule changes. Put volatile
inventory only in executable commands, never copied numeric snapshots.
