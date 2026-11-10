<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE Reference Documentation

This directory contains lookup-oriented documentation for the BUCLE compiler
infrastructure. It is intended for both human readers and development sessions
that need a fast map of the codebase before making changes.

Use this tree for stable contracts, source-of-truth maps, pipeline references,
and vocabulary documents. Keep broader design rationale in `docs/concepts/` and
task recipes in `docs/howto/`.

## Architecture

* [`architecture/compiler_pipeline_overview.md`](./architecture/compiler_pipeline_overview.md)
* [`architecture/dynamic_vs_hardcoded_modes.md`](./architecture/dynamic_vs_hardcoded_modes.md)
* [`architecture/source_of_truth_map.md`](./architecture/source_of_truth_map.md)
* [`architecture/generated_outputs_policy.md`](./architecture/generated_outputs_policy.md)
* [`architecture/language_generation_contract.md`](./architecture/language_generation_contract.md)
* [`architecture/semantic_and_lowering_wiring.md`](./architecture/semantic_and_lowering_wiring.md)
* [`architecture/parity_and_validation.md`](./architecture/parity_and_validation.md)
* [`architecture/dynamic_and_hardcoded_parser_architecture.md`](./architecture/dynamic_and_hardcoded_parser_architecture.md)
* [`architecture/fmt_system_reference.md`](./architecture/fmt_system_reference.md)
* [`architecture/bud_format_reference.md`](./architecture/bud_format_reference.md)

## Frontend

* [`frontend/readme.md`](./frontend/readme.md)
* [`frontend/ast_engine_overview.md`](./frontend/ast_engine_overview.md)
* [`frontend/ast_generation_contract.md`](./frontend/ast_generation_contract.md)
* [`frontend/ast_computer_api.md`](./frontend/ast_computer_api.md)
* [`frontend/ast_assembler_instruction_set.md`](./frontend/ast_assembler_instruction_set.md)
* [`frontend/ast_node_factory_api.md`](./frontend/ast_node_factory_api.md)
* [`frontend/lexer_engine_api.md`](./frontend/lexer_engine_api.md)
* [`frontend/lexer_engine_config.md`](./frontend/lexer_engine_config.md)
* [`frontend/token_printing_api.md`](./frontend/token_printing_api.md)
* [`frontend/bucle_grammar.md`](./frontend/bucle_grammar.md)

## Semantics

* [`semantics/readme.md`](./semantics/readme.md)
* [`semantics/semantic_pipeline_overview.md`](./semantics/semantic_pipeline_overview.md)
* [`semantics/semantic_context_reference.md`](./semantics/semantic_context_reference.md)
* [`semantics/semantic_package_reference.md`](./semantics/semantic_package_reference.md)
* [`semantics/semantic_instruction_vocabulary.md`](./semantics/semantic_instruction_vocabulary.md)
* [`semantics/semantic_pass_interpreter.md`](./semantics/semantic_pass_interpreter.md)
* [`semantics/semantic_cpp_generation.md`](./semantics/semantic_cpp_generation.md)
* [`semantics/semantic_hooks_reference.md`](./semantics/semantic_hooks_reference.md)
* [`semantics/semantic_dynamic_hardcoded_parity.md`](./semantics/semantic_dynamic_hardcoded_parity.md)

## BIR

* [`bir/readme.md`](./bir/readme.md)
* [`bir/bir_overview.md`](./bir/bir_overview.md)
* [`bir/bir_module_model.md`](./bir/bir_module_model.md)
* [`bir/bir_type_system.md`](./bir/bir_type_system.md)
* [`bir/bir_values_and_instructions.md`](./bir/bir_values_and_instructions.md)
* [`bir/bir_builder_api.md`](./bir/bir_builder_api.md)
* [`bir/bir_function_and_block_model.md`](./bir/bir_function_and_block_model.md)
* [`bir/bir_runtime_helpers.md`](./bir/bir_runtime_helpers.md)
* [`bir/bir_dump_format.md`](./bir/bir_dump_format.md)

## Lowering

* [`lowering/readme.md`](./lowering/readme.md)
* [`lowering/ast_to_bir_lowering_overview.md`](./lowering/ast_to_bir_lowering_overview.md)
* [`lowering/lowering_package_reference.md`](./lowering/lowering_package_reference.md)
* [`lowering/lowering_instruction_vocabulary.md`](./lowering/lowering_instruction_vocabulary.md)
* [`lowering/lowering_interpreter.md`](./lowering/lowering_interpreter.md)
* [`lowering/lowering_hooks_reference.md`](./lowering/lowering_hooks_reference.md)
* [`lowering/lowering_cpp_generation.md`](./lowering/lowering_cpp_generation.md)
* [`lowering/lowering_dynamic_hardcoded_parity.md`](./lowering/lowering_dynamic_hardcoded_parity.md)

## LLVM

* [`llvm/readme.md`](./llvm/readme.md)
* [`llvm/bir_to_llvm_overview.md`](./llvm/bir_to_llvm_overview.md)
* [`llvm/bir_to_llvm_lowering_reference.md`](./llvm/bir_to_llvm_lowering_reference.md)
* [`llvm/llvm_runtime_materialization.md`](./llvm/llvm_runtime_materialization.md)
* [`llvm/object_and_executable_emission.md`](./llvm/object_and_executable_emission.md)
* [`llvm/unit_module_linkage.md`](./llvm/unit_module_linkage.md)

## Language Integration

* [`language-integration/readme.md`](./language-integration/readme.md)
* [`language-integration/language_manifest_reference.md`](./language-integration/language_manifest_reference.md)
* [`language-integration/json_sources_of_truth_reference.md`](./language-integration/json_sources_of_truth_reference.md)
* [`language-integration/provider_registry_reference.md`](./language-integration/provider_registry_reference.md)
* [`language-integration/source_mode_reference.md`](./language-integration/source_mode_reference.md)
* [`language-integration/pascalli_pipeline_reference.md`](./language-integration/pascalli_pipeline_reference.md)
* [`language-integration/buchar_pipeline_reference.md`](./language-integration/buchar_pipeline_reference.md)

## Development

* [`development/readme.md`](./development/readme.md)
* [`development/agent_session_bootstrap_router.md`](./development/agent_session_bootstrap_router.md)
* [`development/live_repository_inventory.md`](./development/live_repository_inventory.md)
* [`development/session_bootstrap_reference.md`](./development/session_bootstrap_reference.md)
* [`development/reference_authoring_workflow.md`](./development/reference_authoring_workflow.md)
* [`development/common_entry_points.md`](./development/common_entry_points.md)
* [`development/debugging_pipeline_failures.md`](./development/debugging_pipeline_failures.md)
* [`development/regeneration_workflow.md`](./development/regeneration_workflow.md)
* [`development/validation_commands.md`](./development/validation_commands.md)
* [`development/ini_api.md`](./development/ini_api.md)
