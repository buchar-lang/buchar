<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS AST Overview

BUBAS AST nodes are generated from `languages/bubas/ast/bubas_ast.json`. The
tree is optimized for line-numbered BASIC lowering: program lines, statement
sequences, expression nodes, type-suffix nodes, and line-number jump targets are
all explicit.

## Source Files

* `languages/bubas/ast/bubas_ast.json`
* `languages/bubas/ast/include/bucle/langs/bubas/ast/`
* `languages/bubas/ast/src/`
* `languages/bubas/ast/src/registry.cpp`
* `languages/bubas/interface/src/provider_adapter.cpp`

## Generation Settings

| Field | Value |
| --- | --- |
| language | `bubas` |
| C++ namespace | `bucle::langs::bubas::ast` |
| visitor namespace | `bucle::langs::bubas::lowering` |
| visitor interface | `IBubasVisitor` |
| accept macro | `BUBAS_ACCEPT` |

## Batches

| Batch | Register Function | Role |
| --- | --- | --- |
| `bubas_values` | `registerValuesNodes` | identifiers, literals, type suffix nodes, arrays, line numbers, sequences |
| `bubas_arithmetics` | `registerArithmeticsNodes` | unary/binary operators and function calls |
| `bubas_strings` | `registerStringsNodes` | string functions and slices |
| `bubas_statements` | `registerStatementsNodes` | program/line roots and BASIC statements |

## Registration Flow

`BubasHardcodedProvider::register_ast_nodes` creates a `LangRegistrar` with the
`bubas` key and calls `register_bubas_nodes`. Nodes are registered under
language-scoped names such as:

```text
bubas::ProgramBlockASTNode
bubas::LineNumberASTNode
```

## Design Notes

* `LineNumberASTNode` is dedicated to state-machine lowering.
* `IdentifierASTNode.TYPE` carries numeric/string type-suffix information.
* `SequenceItemASTNode` is used for program lines, statement sequences,
  argument lists, dimensions, and print sequences.
* `ProgramBlockASTNode` is the root lowered by the BUBAS state-machine
  lowering path.
