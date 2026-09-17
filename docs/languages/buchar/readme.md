# BUCHAR Documentation

BUCHAR is BUCLE's statically typed scientific-computing language. Its current
implementation covers the generated frontend, semantic package, language
provider, Tier C lowering layer, runtime helpers, physical-dimension semantics,
tuples, grouped declarations, and a compile parity harness.

## Navigation

* [AI Guide](overview/language_ai_guide.md)
* [Linear Algebra Reference](reference/linear_algebra.md)
* [Finite-Difference Reference](reference/finite_differences.md)
* [Standard-Library Module Tree](stdlib_module_tree.md)
* [Language Contract](language_contract.md)
* [BUCHAR Style Contract](buchar_style_contract.md)
* [Design Rationale](design_visions_and_plans.md)
* [Language Overview](overview/language_overview.md)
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
* [SuperLU Provider Packaging](runtime/superlu_provider_packaging.md)
* [Intel oneMKL PARDISO Provider Pack](runtime/onemkl_provider_pack.md)
* [Validation Reference](tests/validation_reference.md)
* [Golden Harness Reference](tests/golden_harness_reference.md)
* [Known Limitations](tests/known_limitations.md)

## Status Inputs

Implementation status must be derived from:

* `docs/references/development/logs/`
* `docs/todo.md`
* `languages/buchar/manifest.json`
* `languages/buchar/`
* `tests/buchar/`
* `tests/harness/python/`
