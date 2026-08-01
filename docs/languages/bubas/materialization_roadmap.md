# BUBAS Documentation Materialization Roadmap

This roadmap defines how to fill the BUBAS language documentation with
code-backed facts.

## Objective

Materialize BUBAS-specific references for:

* Tiny BASIC grammar and newline-sensitive parsing
* AST batches and grammar-to-AST mapping
* minimal semantic contract and language-specific semantic behavior
* state-machine AST-to-BIR lowering
* BUBAS lowering opcodes in dynamic and hardcoded paths
* numeric, string, array, control-flow, and runtime helper behavior
* parse and compile parity harness usage

## Mandatory Inputs

Use these sources before writing status or implementation claims:

* `docs/done.md`
* `docs/todo.md`
* `languages/bubas/manifest.json`
* `languages/bubas/readme.md`
* `languages/bubas/grammar/`
* `languages/bubas/ast/`
* `languages/bubas/sem/`
* `languages/bubas/lowering/`
* `languages/bubas/interface/`
* `languages/bubas/runtime/`
* `languages/bubas/tools/`
* `tests/bubas/`
* `tests/harness/python/`

## Phase 1: Status and Source Map

Fill:

* `overview/language_overview.md`
* `overview/implementation_status.md`
* `overview/pipeline_overview.md`
* `overview/source_map.md`
* `overview/generated_and_handmade_files.md`

The status page must reconcile `docs/done.md`, `docs/todo.md`, test coverage,
and the current language tree. BUBAS is not to be described as complete unless
the remaining BUBAS work in `docs/todo.md` is resolved.

## Phase 2: Grammar and AST

Fill:

* `grammar/grammar_overview.md`
* `grammar/grammar_reference.md`
* `grammar/includes_and_modules.md`
* `grammar/lexical_conventions.md`
* `grammar/syntax_to_ast_mapping.md`
* `ast/ast_overview.md`
* `ast/ast_node_reference.md`
* `ast/ast_construction_patterns.md`

Source files:

* `languages/bubas/grammar/bubas.bgsyn`
* `languages/bubas/grammar/modules/*.bgsyn`
* `languages/bubas/ast/bubas_ast.json`
* `languages/bubas/ast/include/`
* `languages/bubas/ast/src/`

## Phase 3: Semantics

Fill:

* `semantics/semantic_overview.md`
* `semantics/semantic_passes_reference.md`
* `semantics/semantic_context_usage.md`
* `semantics/semantic_rules_reference.md`
* `semantics/semantic_hooks_reference.md`
* `semantics/dynamic_vs_hardcoded_semantics.md`

Source files:

* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/sem/src/passes.cpp`
* `languages/bubas/sem/src/json_hooks.cpp`
* `languages/bubas/interface/src/bubas_control_panel.cpp`

The manifest currently marks `sem.enabled` as `false`; materialization must
explain how the stable semantic files are used and what is or is not generated
by default.

## Phase 4: Lowering

Fill:

* `lowering/lowering_overview.md`
* `lowering/ast_to_bir_rules_reference.md`
* `lowering/lowering_opcode_reference.md`
* `lowering/lowering_hooks_reference.md`
* `lowering/hardcoded_lowering_reference.md`
* `lowering/dynamic_lowering_reference.md`
* `lowering/dynamic_vs_hardcoded_lowering.md`
* `bubas_state_machine.md`

Source files:

* `languages/bubas/lowering/src/bubas_lower_ops.cpp`
* `languages/bubas/lowering/src/lowering_engine.cpp`
* `languages/bubas/lowering/src/dynamic_lowerer.cpp`
* `languages/bubas/lowering/src/lower_hooks.cpp`
* `languages/bubas/lowering/src/package.cpp`
* `languages/bubas/lowering/include/`

The BUBAS state-machine dispatch documentation already exists in
`bubas_state_machine.md` and should be cross-linked from lowering pages.

## Phase 5: Runtime and Tests

Fill:

* `runtime/runtime_helpers.md`
* `runtime/builtin_procedures_and_functions.md`
* `tests/validation_reference.md`
* `tests/golden_harness_reference.md`
* `tests/known_limitations.md`

Validation sources:

* `tests/bubas/harness/run_parse.py`
* `tests/bubas/harness/run_compile.py`
* `tests/bubas/cases/frontend/smoke/` (parse case inputs and AST/token goldens)
* `tests/bubas/cases/compile/` (compile case inputs and stdout goldens)

## Phase 6: Formatter Documentation

Fill:

* `fmt/` — language-specific formatter documentation (if created)

Source files:

* `languages/bubas/fmt/bubas_fmt.json`
* `languages/bubas/fmt/include/`, `languages/bubas/fmt/src/`
* `tests/bubas/fmt/`
* `docs/references/architecture/fmt_system_reference.md` (cross-language reference, already complete)

Note: The formatter system reference at `docs/references/architecture/fmt_system_reference.md`
already documents the opcode vocabulary, design rules, and defaults mechanism. Per-language
docs in `docs/languages/bubas/fmt/` are optional; create them only if language-specific
authoring guidance is needed beyond the cross-language reference.

## Completion Criteria

Each materialized page must:

* list canonical source files
* distinguish generated canonical files from handmade language-specific files
* identify dynamic and hardcoded behavior where both exist
* document the state-machine lowering model for control flow
* describe validation commands or harnesses
* avoid claims not supported by source, tests, `docs/done.md`, or `docs/todo.md`
