<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI Documentation

**PASCALLI** - *PASCALLI's Academic Study Chassis for an Applied
Learning-oriented Language Implementation* - is a Pascal-shaped language that
compiles and runs, and the most complete BUCLE proving-ground language.

**What it is for.** Learning how a language is built on BUCLE, and keeping the
shared infrastructure general: a facility that only ever served BUCHAR would not
be infrastructure.

**Why it helps.** It exercises the full frontend-to-backend pipeline - grammar,
AST, semantic passes, AST-to-BIR lowering, BIR-to-LLVM, runtime helpers, units,
and parity validation - while staying small enough to read end to end. If you
are adding a language, this is the worked reference to read first.

## Navigation

* [AI Guide](overview/pascalli_ai_guide.md)
* [Language Overview](overview/language_overview.md)
* [Design Rationale](design_visions_and_plans.md)
* [Implementation Status](overview/implementation_status.md)
* [Pipeline Overview](overview/pipeline_overview.md)
* [Source Map](overview/source_map.md)
* [Generated and Handmade Files](overview/generated_and_handmade_files.md)
* [Grammar Overview](grammar/grammar_overview.md)
* [Grammar Reference](grammar/grammar_reference.md)
* [Grammar Rules Reference](grammar/grammar_rules_reference.md)
* [Includes and Modules](grammar/includes_and_modules.md)
* [Lexical Conventions](grammar/lexical_conventions.md)
* [Syntax to AST Mapping](grammar/syntax_to_ast_mapping.md)
* [AST Overview](ast/ast_overview.md)
* [AST Node Reference](ast/ast_node_reference.md)
* [AST Construction Patterns](ast/ast_construction_patterns.md)
* [Semantic Overview](semantics/semantic_overview.md)
* [Semantic Passes Reference](semantics/semantic_passes_reference.md)
* [Semantic Context Usage](semantics/semantic_context_usage.md)
* [Semantic Rules Reference](semantics/semantic_rules_reference.md)
* [Semantic Hooks Reference](semantics/semantic_hooks_reference.md)
* [Dynamic vs Hardcoded Semantics](semantics/dynamic_vs_hardcoded_semantics.md)
* [Lowering Overview](lowering/lowering_overview.md)
* [AST to BIR Rules Reference](lowering/ast_to_bir_rules_reference.md)
* [Lowering Opcode Reference](lowering/lowering_opcode_reference.md)
* [Lowering Hooks Reference](lowering/lowering_hooks_reference.md)
* [Hardcoded Lowering Reference](lowering/hardcoded_lowering_reference.md)
* [Dynamic Lowering Reference](lowering/dynamic_lowering_reference.md)
* [Dynamic vs Hardcoded Lowering](lowering/dynamic_vs_hardcoded_lowering.md)
* [Runtime Helpers](runtime/runtime_helpers.md)
* [Builtin Procedures and Functions](runtime/builtin_procedures_and_functions.md)
* [Units and Linkage](runtime/units_and_linkage.md)
* [Formatter Architecture](../../references/architecture/fmt_system_reference.md)
* [Validation Reference](tests/validation_reference.md)
* [Golden Harness Reference](tests/golden_harness_reference.md)
* [Known Limitations](tests/known_limitations.md)

## Status Inputs

Implementation status must be derived from:

* `docs/references/development/logs/`
* `docs/todo.md`
* `languages/pascalli/`
* `tests/pascalli/`
* `tests/harness/python/`
