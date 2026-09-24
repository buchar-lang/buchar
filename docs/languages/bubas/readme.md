<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Documentation

**BUBAS** - *BUBAS's Ultrasimple BUCLE Applied Syntax* - is a ZX
Spectrum-flavoured Tiny BASIC language implemented on BUCLE.

**What it is for.** Proving that the chassis is not shaped around one model of
control flow. Line numbers and `GOTO` do not fit structured, Pascal-like blocks,
so BUBAS is dispatched by a state machine instead - see
[State-Machine Dispatch](bubas_state_machine.md).

**Why it helps.** A second language that agrees with the first proves nothing.
BUBAS disagrees where it matters and still reaches native code through the same
frontend, semantic and lowering infrastructure, which is the evidence that the
infrastructure is general.

It has grammar, AST, provider, semantic filtering, lowering, runtime, parser
harness, and compile parity harness infrastructure. The current implementation
is substantial but still has remaining work tracked in `docs/todo.md`.

## Navigation

* [AI Guide](overview/language_ai_guide.md)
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
* [State-Machine Dispatch](bubas_state_machine.md)
* [Runtime Helpers](runtime/runtime_helpers.md)
* [Builtin Procedures and Functions](runtime/builtin_procedures_and_functions.md)
* [Formatter Architecture](../../references/architecture/fmt_system_reference.md)
* [Validation Reference](tests/validation_reference.md)
* [Golden Harness Reference](tests/golden_harness_reference.md)
* [Known Limitations](tests/known_limitations.md)

## Status Inputs

Implementation status must be derived from:

* `docs/references/development/logs/`
* `docs/todo.md`
* `languages/bubas/`
* `tests/bubas/`
* `tests/harness/python/`
