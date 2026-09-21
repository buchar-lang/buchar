<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR AST Overview

BUCHAR AST nodes are generated from `languages/buchar/ast/buchar_ast.json`.
The schema defines batches for program structure, literals, expressions, types,
dimensions, unit declarations, declarations, symbolic operators, and statements.

Generated headers and sources are submitted under `languages/buchar/ast/`.
The visitor interface is generated for the BUCHAR lowering namespace as
`IBucharVisitor`.

## Development Contract

Grammar and AST schema must evolve together. If a grammar assembler snippet
writes a field, that field must exist in `buchar_ast.json`. If a field is renamed,
update semantic hooks, lowering JSON, handwritten lowering ops, and generated
stable files by regenerating and submitting.
