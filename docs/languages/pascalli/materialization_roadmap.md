# Pascalli Documentation Materialization Roadmap

This roadmap defines how to fill the Pascalli language documentation with
code-backed facts.

## Objective

Materialize Pascalli-specific references for:

* grammar and lexical conventions
* grammar rule to AST mapping
* semantic passes, rules, hooks, and context usage
* AST-to-BIR lowering rules
* dynamic and hardcoded lowering opcodes
* runtime helpers, builtins, units, and linkage
* validation and golden harness usage

## Mandatory Inputs

Use these sources before writing status or implementation claims:

* `docs/done.md`
* `docs/to-do.md`
* `languages/pascalli/manifest.json`
* `languages/pascalli/readme.md`
* `languages/pascalli/grammar/`
* `languages/pascalli/ast/`
* `languages/pascalli/sem/`
* `languages/pascalli/lowering/`
* `languages/pascalli/interface/`
* `languages/pascalli/tools/`
* `tests/pascalli/`
* `tests/harness/python/`

## Phase 1: Status and Source Map

Fill:

* `overview/language_overview.md`
* `overview/implementation_status.md`
* `overview/pipeline_overview.md`
* `overview/source_map.md`
* `overview/generated_and_handmade_files.md`

The status page must reconcile `docs/done.md`, `docs/to-do.md`, test coverage,
and the current language tree.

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

* `languages/pascalli/grammar/pascalli.bgsyn`
* `languages/pascalli/grammar/modules/*.bgsyn`
* `languages/pascalli/ast/pascalli_ast.json`
* `languages/pascalli/ast/include/`
* `languages/pascalli/ast/src/`

## Phase 3: Semantics

Fill:

* `semantics/semantic_overview.md`
* `semantics/semantic_passes_reference.md`
* `semantics/semantic_context_usage.md`
* `semantics/semantic_rules_reference.md`
* `semantics/semantic_hooks_reference.md`
* `semantics/dynamic_vs_hardcoded_semantics.md`

Source files:

* `languages/pascalli/sem/pascalli_sem.json`
* `languages/pascalli/sem/src/passes.cpp`
* `languages/pascalli/sem/src/json_hooks.cpp`
* `languages/pascalli/sem/src/module_resolution_pass.cpp`
* `languages/pascalli/interface/src/pascalli_control_panel.cpp`

## Phase 4: Lowering

Fill:

* `lowering/lowering_overview.md`
* `lowering/ast_to_bir_rules_reference.md`
* `lowering/lowering_opcode_reference.md`
* `lowering/lowering_hooks_reference.md`
* `lowering/hardcoded_lowering_reference.md`
* `lowering/dynamic_lowering_reference.md`
* `lowering/dynamic_vs_hardcoded_lowering.md`

Source files:

* `languages/pascalli/lowering/pascalli_lower.json`
* `languages/pascalli/lowering/src/bir_lowerer.cpp`
* `languages/pascalli/lowering/src/lowering_engine.cpp`
* `languages/pascalli/lowering/src/dynamic_lowerer.cpp`
* `languages/pascalli/lowering/src/lower_hooks.cpp`
* `languages/pascalli/lowering/src/package.cpp`

## Phase 5: Runtime and Tests

Fill:

* `runtime/runtime_helpers.md`
* `runtime/builtin_procedures_and_functions.md`
* `runtime/units_and_linkage.md`
* `tests/validation_reference.md`
* `tests/golden_harness_reference.md`
* `tests/known_limitations.md`

Validation sources:

* `tests/harness/python/run_sem.py`
* `tests/harness/python/update_golden_sem.py`
* `tests/pascalli/sem/`

## Phase 6: Formatter Documentation

Fill:

* `fmt/` — language-specific formatter documentation (if created)

Source files:

* `languages/pascalli/fmt/pascalli_fmt.json`
* `languages/pascalli/fmt/include/`, `languages/pascalli/fmt/src/`
* `tests/pascalli/fmt/`
* `docs/references/architecture/fmt_system_reference.md` (cross-language reference, already complete)

Note: The formatter system reference at `docs/references/architecture/fmt_system_reference.md`
already documents the opcode vocabulary, design rules, and defaults mechanism. Per-language
docs in `docs/languages/pascalli/fmt/` are optional; create them only if language-specific
authoring guidance is needed beyond the cross-language reference.

## Completion Criteria

Each materialized page must:

* list canonical source files
* distinguish generated canonical files from handmade language-specific files
* identify dynamic and hardcoded behavior where both exist
* describe validation commands or harnesses
* avoid claims not supported by source, tests, `docs/done.md`, or `docs/to-do.md`
