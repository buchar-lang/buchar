<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR / BUCLE Documentation

This `docs/` tree collects the working documentation for the BUCLE compiler-building infrastructure and the languages built on it, especially BUCHAR and PASCALLI.

## What BUCLE is

BUCLE is the shared compiler chassis:

* grammar-driven frontend construction
* AST Engine based AST building
* shared semantic-pass infrastructure
* BIR - BUCLE's Internal Representation
* LLVM-based backend and executable emission

The current intended conceptual pipeline is:

```text
source text
-> AST
-> semantic analysis context
-> BIR
-> LLVM IR
-> object / executable
```

## What BUCHAR, PASCALLI, and BUBAS are

* `BUCHAR` is the long-term target language for scientific, modeling, symbolic, and physics-oriented programming. [`languages/buchar/readme.md`](./languages/buchar/readme.md)
* `PASCALLI` is the simpler proving ground used to develop and stabilize reusable BUCLE infrastructure without losing sight of future BUCHAR needs. [`languages/pascalli/readme.md`](./languages/pascalli/readme.md)
* `BUBAS` is a ZX Spectrum-flavoured Tiny BASIC language, which demonstrates BUCLE support for a language that does not fit neatly into
structured Pascal-like control flow. [`languages/bubas/readme.md`](./languages/bubas/readme.md)

## Documentation map

### CLI

* [`cli/readme.md`](./cli/readme.md)
* [`cli/lex.md`](./cli/lex.md)
* [`cli/parse.md`](./cli/parse.md)
* [`cli/compile.md`](./cli/compile.md)
* [`cli/gen.md`](./cli/gen.md)
* [`cli/submit.md`](./cli/submit.md)
* [`cli/licence.md`](./cli/licence.md)

### Concepts

* [`concepts/ast_engine.md`](./concepts/ast_engine.md)
* [`concepts/ast_computer.md`](./concepts/ast_computer.md)
* [`concepts/ast_assembler.md`](./concepts/ast_assembler.md)
* [`concepts/ast_node_definitions.md`](./concepts/ast_node_definitions.md)
* [`concepts/ast_node_generation.md`](./concepts/ast_node_generation.md)
* [`concepts/lowering_contract.md`](./concepts/lowering_contract.md)
* [`concepts/semantic_json_passes.md`](./concepts/semantic_json_passes.md)
* [`references/architecture/language_generation_contract.md`](./references/architecture/language_generation_contract.md)

### References

* [`references/readme.md`](./references/readme.md)
* [`references/development/agent_session_bootstrap_router.md`](./references/development/agent_session_bootstrap_router.md)
* [`references/development/live_repository_inventory.md`](./references/development/live_repository_inventory.md)
* [`references/architecture/compiler_pipeline_overview.md`](./references/architecture/compiler_pipeline_overview.md)
* [`references/frontend/ast_engine_overview.md`](./references/frontend/ast_engine_overview.md)
* [`references/frontend/ast_generation_contract.md`](./references/frontend/ast_generation_contract.md)
* [`references/frontend/ast_computer_api.md`](./references/frontend/ast_computer_api.md)
* [`references/frontend/ast_assembler_instruction_set.md`](./references/frontend/ast_assembler_instruction_set.md)
* [`references/frontend/bucle_grammar.md`](./references/frontend/bucle_grammar.md)
* [`references/semantics/semantic_instruction_vocabulary.md`](./references/semantics/semantic_instruction_vocabulary.md)
* [`references/bir/bir_overview.md`](./references/bir/bir_overview.md)
* [`references/lowering/lowering_instruction_vocabulary.md`](./references/lowering/lowering_instruction_vocabulary.md)

### Editors

* [`editors/buchar.md`](./editors/buchar.md) — BUCHAR support for eight open-source editors
* [`editors/vscode.md`](./editors/vscode.md) — VS Code/VSCodium packaging details

### Legal

* [`legal/compiler-output.md`](./legal/compiler-output.md) — what a compiled program contains, and the one obligation it carries

### Graphics

* [`graphics.md`](./graphics.md)

### How-to guides

* [`howto/build_buchar.md`](./howto/build_buchar.md)
* [`howto/enable_external_direct_solvers.md`](./howto/enable_external_direct_solvers.md)
* [`howto/write_a_language_grammar.md`](./howto/write_a_language_grammar.md)
* [`howto/use_ast_assembler_in_syntax_description_files.md`](./howto/use_ast_assembler_in_syntax_description_files.md)

## Tracking active work

For current planned, ongoing, and completed work, see:

* [`todo.md`](./todo.md)
