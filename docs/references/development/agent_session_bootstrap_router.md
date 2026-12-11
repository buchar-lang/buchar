<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AI Agent Session Bootstrap Router

Run the universal first step. Then select the one route that matches the task
and run its discovery commands before opening source. Add a second route only
when evidence requires it. Placeholders are defined under *Placeholders*.

Commands use ripgrep (`rg`), which must be on the path
(`winget install --id BurntSushi.ripgrep.MSVC -e`). Options, `--glob`
included, go before `--`: everything after it is a pattern or a path.

## Universal first step

```powershell
git status --short
git branch --show-current
git merge-base --is-ancestor integration HEAD; $LASTEXITCODE
rg -n -F --glob '*.md' -- '<prompt term>' docs/todo.md docs/decisions docs/languages
```

- **Tree and branch.** A phase starts clean, on its own branch
  `<agent>/<part>/<code>`, with `integration` as an ancestor (exit code `0`).
  If the tree is dirty, detached, or on `main` or `integration`, stop and
  report. After context compaction, the dirty files are the phase's own work.
  Preserve every other change, and before touching a dirty target read
  `git diff -- <path>` and `git diff --cached -- <path>`.
- **Queue.** Read `docs/todo.md` before changing code. Open the linked
  `docs/references/phases/<part>-<code>.md` only for the phase you are working.
  Before adding a phase, closing one, or moving material between `todo.md` and
  a log, read [Work Tracking Contract](work_tracking_contract.md).
- **Codes and gates.** `python tests/docs/generate_phase_index.py` writes
  `out/docs/phase_index.md` (which codes are taken, which commit carried one)
  and `out/docs/decision_index.md` (a resolved gate, found by its code). Both
  are generated and untracked: regenerate before reading, never edit.
- **History.** Search `docs/references/development/logs/` only for a named
  phase; one file per phase, named `<part>-<code>.md`. A deferred phase is
  listed in one `todo.md` table and kept in full in
  `docs/references/phases/deferred.md`.
- **Standing constraints.** Before changing code, read the section your route
  names in [Engineering Constraints](engineering_constraints.md),
  [BUCHAR Implementation Constraints](../../languages/buchar/implementation_constraints.md)
  ("the BUCHAR constraints"), or [Release Constraints](release_constraints.md).
  They hold what closed phases measured and the code does not show.
- **Design intent** only: `docs/design_principles.md`.
- **Counts.** Never copy live counts or highest test numbers; run the commands
  in [Live Repository Inventory](live_repository_inventory.md).

## Worktree roles and where products come from

`git worktree list` names each worktree. **Agent worktrees** (`claude/...`,
`codex/...`) develop; their `out/` reflects work in flight. **The integration
worktree** is the clean tree that serves install images and rendered
documentation, including what the website imports. **The canonical
repository** backs up `main`; nothing is compiled or generated there.

Before building an install image or rendering documentation for use outside
your worktree - for a downstream project, for the website - look for a fresh
one in the integration worktree's `out/install/` and `out/docs/`. Its
`buchar --version` must name the current `integration` commit without
`-dirty`. Build one in your own worktree only when none fits, and say why.

## Compiler pipeline routes

The pipeline is source text -> AST -> `sem::Context` -> BIR -> LLVM IR ->
object or executable. The routes follow it, after the build and tool routes.

### Build, presets, source modes, or workflow

- Discover: `rg -n "BUCLE_(ENABLED_LANGS|LANG_.*_SOURCE)|llvm-mingw-release" CMakeLists.txt CMakePresets.json .vscode/launch.json src/scripts/windows`
- Inspect: the matching CMake selector/preset, launch entry, Windows script,
  and language harness script.

### CLI behavior

- Discover: `rg -n -F -- '<command-or-option>' src/tools/bucle src/tools/bglab src/cli docs/cli`
- Inspect: the command implementation, CLI documentation, and test. For
  `compile`: `src/cli/cmd/compile_engine.cpp` and `docs/cli/compile.md`.

### Generation or submit

- Discover: `rg -n -F -- '<artifact-or-option>' src/gen src/tools/bucle/commands languages/<lang>`
- Inspect: canonical grammar/JSON, emitter or template, manifest records, and
  `generated_files.json` as applicable.
- Read before editing or submitting:
  [Language Generation and Submit Contract](../architecture/language_generation_contract.md)
  and [JSON Sources of Truth Reference](../language-integration/json_sources_of_truth_reference.md);
  the task sequence is [Regeneration Workflow](regeneration_workflow.md).
- Validate a generator or canonical-input change with
  `python tests/harness/test.py idempotence --language <lang> --build dev`. It
  runs two generate-and-submit cycles, so it writes the submitted tree under
  `languages/`, and checks that they agree byte for byte and that Dev matches
  Stable.

### Source formatter

- Discover: `rg -n -F -- '<node-or-option>' languages/<lang>/fmt src/gen docs/cli/fmt.md`
- Inspect: `languages/<lang>/fmt/<lang>_fmt.json` and
  [Source Formatter System Reference](../architecture/fmt_system_reference.md).
- After a `<lang>_fmt.json` change: `bucle gen --language <lang> --fmt on`,
  then `bucle submit --language <lang> --what fmt`.
- Validate: `$env:BUCLE_BUILD = 'dev'; python tests/<lang>/fmt/run_fmt.py`
  for the goldens, and
  `python tests/harness/check_fmt_roundtrip.py --build dev --language <lang>`
  for meaning preserved.

### Grammar or source syntax

- Discover: `rg -n -F -- '<syntax>' languages/<lang>/grammar tests/<lang>`
- Constraints: *Grammars and the program lexer* in `engineering_constraints.md`;
  *Grammar* in the BUCHAR constraints.
- Inspect: the matching `.bg` rule and an active parser or compile case.

### AST

- Discover: `rg -n '"<NodeName>"|"<field>"' languages/<lang>/ast/<lang>_ast.json tests/<lang>`
- Inspect: canonical AST JSON. Stable/generated C++ is output evidence.

### Semantics

- Discover: `rg -n -F -- '<feature-or-error>' languages/<lang>/sem tests/<lang>`
- Constraints: *Semantics* in the BUCHAR constraints; SG1 in `AGENTS.md`.
- Inspect: semantic JSON, referenced hook/pass source, and active success or
  expected-error cases.

### Semantic pipeline or bridge pass

- Discover: `rg -n -F -- '<pass-or-phase>' src/compiler/sem languages/<lang>/sem languages/<lang>/interface/src`
- Inspect: semantic JSON order, language control-panel plan, pass source,
  `src/compiler/sem/execution.cpp`, `src/compiler/sem/interpreter.cpp`, and
  `include/bucle/compiler/sem/context.hpp` only as applicable; for the dynamic
  package format, `include/bucle/compiler/sem/package.hpp` and
  `src/compiler/sem/validator.cpp`.
- Verify dynamic/hardcoded registration and interpreter reset preservation.
  Apply P1/P2 from `AGENTS.md`.

### Symbolic VM (BUCHAR `@` operators and `expr`)

For `@<name>[<params>](<operands>)`, symbolic `let` declarations, and `expr`
calls:

```powershell
rg -n -F --glob 'symbolic_*.cpp' -- '<op-or-hook>' languages/buchar/sem/src
rg -n -F -- '<op-or-hook>' languages/buchar/sem/buchar_sem.json `
  languages/buchar/interface/src tests/buchar/cases/compile
rg --files languages/buchar/sem | rg 'symbolic'
```

- Constraints: *Symbolic VM* in the BUCHAR constraints.
- Inspect in order:
  1. `symbolic_ops.cpp`: signature, `ResultContract`, parameters, binders,
     ranges, repeatability, and operand arity.
  2. `symbolic_term.cpp`: VM terms, `VMResult`, and the structural rules.
  3. `symbolic_pass.cpp`: evaluator, `expr` expansion, and the pre-package
     `symbolic-eliminate` and post-package `symbolic-render` bridges.
  4. `symbolic_validate.cpp`: signature and result-contract diagnostics.
  5. The engine unit the operator calls, when it calls one: `symbolic_poly`
     decides equality, `symbolic_rewrite` chooses a spelling, `symbolic_match`
     matches patterns, `symbolic_integral` antidifferentiates, `symbolic_solve`
     solves equations, `symbolic_dim` is the dimension algebra. Each header
     under `languages/buchar/sem/include/bucle/langs/buchar/symbolic/` states
     its role and gate.
  6. `buchar_sem.json` and `buchar_control_panel.cpp`: dynamic/hardcoded pass
     ordering.
  7. Live cases, found by source spelling or diagnostic:

```powershell
rg -n -F --glob 'main.bu' -- '@<name>' tests/buchar/cases/compile
rg -n -F --glob 'expected*.txt' -- '<diagnostic>' tests/buchar/cases/compile
```

Contracts:

- `symbolic-eliminate` must remove expression-producing operators before
  ordinary semantics.
- Deferred typed results must retain enough metadata for semantic checking.
- `symbolic-render` must replace deferred results with source-compatible AST
  nodes before lowering.
- No symbolic or deferred node may reach BIR.
- Operator behavior belongs in the signature/evaluator/bridge path, not the
  generic frontend or lowering backstop.

### Lowering

- Discover: `rg -n -F -- '<node-or-op>' languages/<lang>/lowering src/compiler/dyn-lower src/gen tests/<lang>`
- Constraints: *Core types and lowering* in `engineering_constraints.md`;
  *Lowering and ARC* in the BUCHAR constraints.
- Inspect: lowering JSON; Tier-A/B core or Tier-C language implementation;
  validator, dynamic dispatcher, generated emitter; and an active case. The
  dynamic lowering package is `include/bucle/compiler/dyn-lower/package.hpp`,
  run by `src/compiler/dyn-lower/interpreter.cpp`.
- Apply P3/P6 and LA1-LA6 from `AGENTS.md`.

### Runtime

- Discover: `rg -n -F -- '<helper-or-feature>' languages/<lang>/lowering/src languages/<lang>/runtime src/compiler/backend/runtime tests/<lang>`
- Constraints: *Runtime fragments and the runtime ABI* in
  `engineering_constraints.md`; *Runtime* in the BUCHAR constraints.
- Inspect: language/core materializer or fragment, lowering caller, and active
  executable case. Apply P4/P5 and LA4 from `AGENTS.md` when units are
  involved.
- Validate a fragment with `python tests/runtime/check_runtime_fragments.py`.

### Modules, units, or providers

- Discover: `rg -n -F -- '<import-or-unit>' src/cli/cmd/compile_engine.cpp src/compiler/frontend/lang include/bucle/compiler/frontend/lang languages/<lang>/interface languages/<lang>/sem tests/<lang>`
- Inspect: module-resolution pass, provider interface
  (`include/bucle/compiler/frontend/lang/provider.hpp`), registry
  (`provider_registry.hpp`) and init callbacks (`language_init.hpp`) beside it,
  the language's `interface/src/provider_adapter.cpp`, compile engine, semantic
  scope injection, unit tests, and the P4/P5 contracts.

### BIR, LLVM, or backend

- Discover: `rg -n -F -- '<type-or-op>' include/bucle/compiler/bir src/compiler/bir src/compiler/lowering src/compiler/backend tests`
- Inspect: producer, verifier/emitter, and narrowest applicable harness case.
  BIR becomes LLVM IR in `src/compiler/lowering/bir_to_llvm.cpp`; the LLVM
  pass and object pipeline is `src/compiler/backend/llvm/pipeline.cpp`.

## Language and test routes

### Language experiment

- Read the one guide for the language:
  `docs/languages/buchar/overview/buchar_ai_guide.md`,
  `docs/languages/pascalli/overview/pascalli_ai_guide.md`, or
  `docs/languages/bubas/overview/language_ai_guide.md`.
- When writing or changing BUCHAR source, also read
  `docs/languages/buchar/buchar_style_contract.md`.
- Copy the nearest accepted snippet into `local/playground/<lang>/`. Put every
  emitted artifact under `local/tmp/<phase>/`; see
  [Worktree Folders Contract](worktree_folders_contract.md).

### BUCHAR standard library or examples

- Discover: `rg -n -F -- '<module-or-symbol>' languages/buchar/stdlib examples tests/buchar`
- Constraints: *Constraints on extending the library* in
  `docs/languages/buchar/stdlib_module_tree.md`; write the source to
  `docs/languages/buchar/buchar_style_contract.md`.
- Validate an example with
  `python tests/examples/check_examples.py --build dev --filter <example>`.
  Examples carry no goldens; a library module is proven by harness cases.

### Tests or current feature support

- Discover: `rg -n -F -- '<feature>' tests/<lang> languages/<lang>`.
- Run the live case, marker, feature, and high-water commands in
  [Live Repository Inventory](live_repository_inventory.md).
- Inspect harness discovery/marker logic and representative active cases.

### Feature status or a feature catalogue

- Contract: [Feature Catalogue Contract](feature_catalogue_contract.md).
- Edit `docs/languages/<lang>/authoring/<lang>_features.json`, never the
  generated `overview/implementation_status.md`. That page indexes the cases
  behind each claim; the harness, not the page, decides whether they pass.
- Render and check with `python tests/docs/render_snippet_docs.py --check`.

## Process and tooling routes

### Documentation or agent policy

- Discover: `rg -n -F -- '<doc-term>' AGENTS.md docs tests/docs`.
- Inspect: the nearest index, canonical policy/reference, inbound links, and
  documentation validator. A language AI guide is generated (LA7).
- Validate with `python tests/docs/validate_agent_docs.py` and
  `git diff --check`.

### Architecture or design

- Discover: `rg -n -F --glob '*.md' -- '<decision>' docs/decisions docs/concepts docs/languages docs/references docs/todo.md`.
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

### Packaging, install image, or release

- Discover: `rg -n -F -- '<file-or-option>' src/scripts/windows/packaging tests/packaging CMakeLists.txt`
- Constraints: [Release Constraints](release_constraints.md). Recipes:
  [How the Install Image Is Formed](install_image_pipeline.md) and
  [Building the Installer From Scratch](installer_from_scratch.md).
- Take an existing image first; see *Worktree roles*. Every publication step,
  push, and release tag is the maintainer's.

### Editor integration

- Discover: `rg -n -F -- '<term>' editors src/scripts/windows/editors tests/editors`
- Inspect: the editor package under `editors/`, its packaging script, and its
  checker under `tests/editors/`; setup is in
  [Editors Toolchain Setup](editors_toolchain_setup.md).

### Downstream defect report

A project that builds with BUCHAR files what it finds in the mailbox
`buchar-feedback/`, the sibling of the canonical checkout - the first row of
`git worktree list`. Its `README.md` holds the protocol and both templates.

- Discover: `rg -n -i -F -g report.md -- '<symptom>' <canonical-parent>/buchar-feedback/reports`.
  A report folder without a `triage.md` is untriaged.
- Reproduce with the compiler the report names, from a copy of its `repro/`
  under `local/playground/buchar/`, artifacts under `local/tmp/<phase>/`.
- Write only that report's `triage.md`, never its `report.md` or `repro/`,
  and fill its *Reporting fields review* every time.
- A confirmed defect becomes a `docs/todo.md` entry; the maintainer assigns
  its code.

## Placeholders

- `<lang>`: `buchar`, `pascalli`, or `bubas`.
- `<prompt term>`: the most distinctive exact phrase from the request.
- Every other `<...>` naming a spelling - an option, syntax, feature, error,
  pass, module, symbol, decision - is an exact source spelling or diagnostic
  fragment. `<NodeName>`, `<field>`, `<node-or-op>` and `<type-or-op>` are
  exact or suspected identifiers; `<op-or-hook>` is an operator name without
  `@`, a parameter or binder, or a hook ID.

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

Before the first Dev build of a phase, regenerate (`AGENTS.md`, *Safety and
scope* 6; the commands are in
[Language Generation and Submit Contract](../architecture/language_generation_contract.md),
*Before the First Dev Build of a Phase*). A stale `out/generated/` builds a
compiler older than the branch, and its failures look like regressions.

```powershell
python tests/harness/test.py run <lang> <frontend|compile> --strategy parity --filter <case> --build dev
```

`--filter` matches a case-path substring; `--case` names one case exactly.
Drop both for the full suite. Use `--strategy hardcoded` for a fast
backward-consistency pass, `--strategy campaign --parity-case <case>` during a
campaign, `--strategy dynamic` only for focused dynamic-pipeline diagnosis, and
`--deep` when semantic/BIR/LLVM observations are relevant. Dynamic/hardcoded
meaning must remain equivalent. Which check a situation requires, and every
switch: [Python Tooling Reference](python_tooling_reference.md).

Before a harness run, the narrowest check of one layer is a direct `bucle`
call with `--language <lang>`. Compare the modes through `bucle`, because a
language cut CLI is hardcoded-only: `--mode hardcoded` is the default, and
`--mode dynamic` also needs `--syntax languages/<lang>/grammar/<lang>.bg`.

| Layer | Command |
| --- | --- |
| Lexer, parser | `bucle lex --reference-output <file>`, `bucle parse --print-ast <file>` |
| Semantics | `bucle compile --print-sem <file>` |
| Lowering | `bucle compile --print-bir --emit bir -o <dir> <file>` |
| BIR to LLVM | `bucle compile --emit ll -o <dir> <file>` |
| Object, linking | `bucle compile --emit obj` or `--emit exe`, with `-o <dir>` |

Experimental inputs belong under `local/playground/`, emitted artifacts under
`local/tmp/`; see [Worktree Folders Contract](worktree_folders_contract.md).

## Router maintenance

Update this router when a canonical owner, pipeline boundary, registration
site, workflow entry point, or harness-discovery rule changes. Each route names
its discovery command, the constraints section for its layer, and what to
inspect. Put volatile inventory only in executable commands, never copied
numeric snapshots. `tests/docs/validate_agent_docs.py` requires several route
names to remain.
