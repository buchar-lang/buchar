<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli AST Overview

Pascalli AST nodes are generated from `languages/pascalli/ast/pascalli_ast.json`.
The AST is source-oriented: it preserves Pascalli grammar concepts while
semantic passes attach binding and type facts through `sem::Context`.

## Source Files

* `languages/pascalli/ast/pascalli_ast.json`
* `languages/pascalli/ast/include/bucle/langs/pascalli/ast/`
* `languages/pascalli/ast/src/`
* `languages/pascalli/ast/src/registry.cpp`
* `languages/pascalli/interface/src/provider_adapter.cpp`

## Generation Settings

| Field | Value |
| --- | --- |
| language | `pascalli` |
| C++ namespace | `bucle::langs::pascalli::ast` |
| visitor namespace | `bucle::langs::pascalli::lowering` |
| visitor interface | `IPascalliVisitor` |
| accept macro | `PASCALLI_ACCEPT` |

## Batches

| Batch | Register Function | Role |
| --- | --- | --- |
| `pascalli_values` | `registerValuesNodes` | identifiers, literals, access nodes, pointer value forms |
| `pascalli_arithmetic` | `registerArithmeticNodes` | unary and binary operators |
| `pascalli_conditionals` | `registerConditionalNodes` | `if` and `case` |
| `pascalli_constants` | `registerConstantsNodes` | `const` declarations |
| `pascalli_declarations` | `registerDeclarationsNodes` | program/unit roots, sections, sequences, `uses` |
| `pascalli_labels` | `registerLabelNodes` | label declarations and label entry points |
| `pascalli_loops` | `registerLoopNodes` | loops and loop controls |
| `pascalli_parameters` | `registerParametersNodes` | parameter declarations and blocks |
| `pascalli_procedures` | `registerProceduresNodes` | routines and calls |
| `pascalli_statements` | `registerStatementsNodes` | blocks, assignment, goto, new, dispose |
| `pascalli_types` | `registerTypesNodes` | scalar, compound, pointer, set, enum, subrange, routine types |
| `pascalli_variables` | `registerVariablesNodes` | variable declarations |

## Registration Flow

`PascalliHardcodedProvider::register_ast_nodes` creates a `LangRegistrar` with
the `pascalli` key and calls `register_pascalli_nodes`. Nodes are registered
under language-scoped names such as:

```text
pascalli::IdentifierASTNode
pascalli::ProgramDeclarationASTNode
```

This registration is required before dynamic or hardcoded parsing creates AST
nodes.
