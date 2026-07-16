# Documentation Materialization Roadmap

This roadmap defines the order and technology for filling the BUCLE reference
documentation with code-backed technical information.

Status: materialized. The phase lists below are retained as an audit checklist
for keeping the reference tree complete when new reference pages are added.

## Objective

Materialize preprocessed reference data for:

* compiler architecture
* BIR
* semantic pass interpretation
* AST -> BIR lowering interpretation
* BIR -> LLVM lowering
* dynamic and hardcoded parity
* language integration
* development-session bootstrap

The output should reduce session startup time and provide a human-readable map
of the infrastructure.

## Technology

Use the existing repository and Windows development workflow.

Preferred inspection tools:

* `rg` for source and symbol search
* `Get-Content` for focused file reads
* `git diff` and `git status` for change review
* existing CMake presets for validation when behavior claims need proof
* existing harness scripts under `tests/` and `languages/*/tests/`

Do not introduce a documentation generator in this phase. The documentation is
hand-authored Markdown backed by source inspection.

## Phase 0: Frontend Reference Relocation

Materialized references moved under `docs/references/frontend`:

* `docs/references/frontend/ast_assembler_instruction_set.md`
* `docs/references/frontend/ast_computer_api.md`
* `docs/references/frontend/ast_engine_overview.md`
* `docs/references/frontend/ast_generation_contract.md`
* `docs/references/frontend/ast_node_factory_api.md`
* `docs/references/frontend/bucle_grammar.md`
* `docs/references/frontend/lexer_engine_api.md`
* `docs/references/frontend/lexer_engine_config.md`
* `docs/references/frontend/token_printing_api.md`

## Phase 1: Architecture Foundation

Materialized references:

* `docs/references/architecture/compiler_pipeline_overview.md`
* `docs/references/architecture/source_of_truth_map.md`
* `docs/references/architecture/dynamic_vs_hardcoded_modes.md`
* `docs/references/architecture/generated_outputs_policy.md`
* `docs/references/architecture/parity_and_validation.md`

Materialize tables:

```text
Artifact / behavior | Canonical source | Generated output | Validation path
```

```text
Pipeline stage | Input | Output | Main source files | Dynamic path | Hardcoded path
```

Source areas:

* `CMakeLists.txt`
* `CMakePresets.json`
* `docs/cli/`
* `docs/concepts/`
* `src/tools/bucle/`
* `languages/*/manifest.json`

## Phase 2: BIR Reference

Materialized references:

* `docs/references/bir/bir_overview.md`
* `docs/references/bir/bir_module_model.md`
* `docs/references/bir/bir_type_system.md`
* `docs/references/bir/bir_values_and_instructions.md`
* `docs/references/bir/bir_builder_api.md`
* `docs/references/bir/bir_function_and_block_model.md`
* `docs/references/bir/bir_runtime_helpers.md`
* `docs/references/bir/bir_dump_format.md`

Materialize tables:

```text
BIR type | Meaning | LLVM mapping | Source files
```

```text
BIR instruction | Operands | Result | Builder API | LLVM lowering | Notes
```

Source areas:

* `include/`
* `src/compiler/bir/`
* `src/compiler/lowering/`
* `src/compiler/backend/`
* `languages/*/lowering/`
* relevant tests and BIR goldens

## Phase 3: Semantic Pass Interpreter

Materialized references:

* `docs/references/semantics/semantic_pipeline_overview.md`
* `docs/references/semantics/semantic_context_reference.md`
* `docs/references/semantics/semantic_package_reference.md`
* `docs/references/semantics/semantic_pass_interpreter.md`
* `docs/references/semantics/semantic_cpp_generation.md`
* `docs/references/semantics/semantic_hooks_reference.md`
* `docs/references/semantics/semantic_dynamic_hardcoded_parity.md`
* `docs/references/semantics/semantic_instruction_vocabulary.md`

Materialize flow:

```text
semantic JSON
-> SemanticPackage
-> validation
-> pass order resolution
-> AST traversal
-> rule matching
-> instruction execution
-> sem::Context
```

Source areas:

* `src/compiler/sem/`
* `src/gen/`
* `languages/*/sem/`
* `include/`
* `tests/harness/python/`

Parity-critical topic:

* context save and restore around `interpretSemanticPackage`

## Phase 4: AST to BIR Lowering

Materialized references:

* `docs/references/lowering/ast_to_bir_lowering_overview.md`
* `docs/references/lowering/lowering_package_reference.md`
* `docs/references/lowering/lowering_interpreter.md`
* `docs/references/lowering/lowering_instruction_vocabulary.md`
* `docs/references/lowering/lowering_hooks_reference.md`
* `docs/references/lowering/lowering_cpp_generation.md`
* `docs/references/lowering/lowering_dynamic_hardcoded_parity.md`

Materialize flow:

```text
AST + sem::Context
-> lowering package / hardcoded lowerer
-> node dispatch
-> expression or statement lowering
-> BIR builder calls
-> bir::Module
```

Source areas:

* `src/compiler/dyn-lower/`
* `src/gen/emit_lower_package.cpp`
* `languages/*/lowering/`
* `src/compiler/lowering/`

Atomic opcode definition rule:

```text
validator.cpp
interpreter.cpp
emit_lower_package.cpp
languages/<lang>/lowering/<lang>_lower.json
```

## Phase 5: BIR to LLVM

Materialized references:

* `docs/references/llvm/bir_to_llvm_overview.md`
* `docs/references/llvm/bir_to_llvm_lowering_reference.md`
* `docs/references/llvm/llvm_runtime_materialization.md`
* `docs/references/llvm/object_and_executable_emission.md`
* `docs/references/llvm/unit_module_linkage.md`

Materialize tables:

```text
BIR type | LLVM type | Notes
```

```text
BIR instruction | LLVM emission | Runtime dependency | Notes
```

Source areas:

* `src/compiler/backend/`
* `src/compiler/bir/`
* `src/tools/bucle/`
* `languages/*/lowering/`

Parity-critical topic:

* runtime helper linkage for unit modules

## Phase 6: Language Integration

Materialized references:

* `docs/references/language-integration/language_manifest_reference.md`
* `docs/references/language-integration/provider_registry_reference.md`
* `docs/references/language-integration/source_mode_reference.md`
* `docs/references/language-integration/pascalli_pipeline_reference.md`
* `docs/references/language-integration/buchar_pipeline_reference.md`

Source areas:

* `languages/*/manifest.json`
* `languages/*/`
* `src/compiler/frontend/lang/`
* `src/tools/bucle/`
* `CMakeLists.txt`
* `CMakePresets.json`

## Phase 7: Development References

Materialized references:

* `docs/references/development/ini_api.md`
* `docs/references/development/session_bootstrap_reference.md`
* `docs/references/development/reference_authoring_workflow.md`
* `docs/references/development/documentation_materialization_roadmap.md`
* `docs/references/development/common_entry_points.md`
* `docs/references/development/debugging_pipeline_failures.md`
* `docs/references/development/regeneration_workflow.md`
* `docs/references/development/validation_commands.md`

These pages should be optimized for fast task startup.

## Recommended Fill Order

1. `architecture/source_of_truth_map.md`
2. `architecture/dynamic_vs_hardcoded_modes.md`
3. `architecture/parity_and_validation.md`
4. `bir/bir_module_model.md`
5. `bir/bir_type_system.md`
6. `bir/bir_values_and_instructions.md`
7. `bir/bir_builder_api.md`
8. `semantics/semantic_context_reference.md`
9. `semantics/semantic_pass_interpreter.md`
10. `lowering/lowering_interpreter.md`
11. `llvm/bir_to_llvm_lowering_reference.md`
12. `development/common_entry_points.md`
13. `development/debugging_pipeline_failures.md`
14. `development/validation_commands.md`

## Completion Criteria

A reference page is complete when:

* it identifies canonical source files
* it describes its pipeline position
* it documents relevant core types and execution flow
* it states invariants and parity requirements
* it links related references
* it avoids unsupported claims
* local Markdown links resolve
