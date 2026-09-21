<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AST Assembler - Concepts & Design

The **AST assembler** is the instruction-oriented layer of the AST Engine.

It is the mechanism that lets syntax rules attach compact AST-building programs to parsing actions.

## Purpose

The AST assembler exists to keep parser-side AST construction:

* declarative
* compact
* language-specific where needed
* reusable across dynamic and generated parsers

## Current architecture

The current AST assembler is not a single runtime class.

It is split into:

* assembler source snippets in syntax descriptions
* `compileScript(...)` - source to IR compilation
* AST assembler IR
* `executeIR(...)` - IR execution against `ASTComputer`

The current VM exposes four registers: `RA`, `RB`, `RC`, and `RD`. Grammar
authors commonly use `RD` as the temporary new-tail register when appending
linked-list cells while preserving explicit `head` and `tail` handles.

## Responsibilities

The AST assembler layer is responsible for:

* expressing AST construction steps in a compact instruction form
* compiling those instructions into a normalized IR
* executing the instructions against the AST-building VM
* resolving parser-provided placeholder values during execution

## Non-responsibilities

The AST assembler layer is not responsible for:

* owning AST nodes directly
* semantic analysis
* BIR lowering
* backend code generation

Those belong to other layers.

## Current execution model

```text
inline assembler text
-> compileScript(...)
-> Program / Instr / Op / Value
-> executeIR(...)
-> ASTComputer operations
```

## Placeholders

The current assembler flow supports parser-supplied placeholder values such as:

* `$`
* `#`
* `@`

Their exact meaning is provided by the parser-side resolver callbacks used during execution.

## Why this matters for generated parsers

The same AST assembler IR and executor are used by:

* dynamic `CodeParser`
* generated hardcoded language parsers

That keeps AST-building behavior aligned across frontend modes.

## Related pages

* [`ast_engine.md`](./ast_engine.md)
* [`ast_computer.md`](./ast_computer.md)
* [`../references/frontend/ast_engine_overview.md`](../references/frontend/ast_engine_overview.md)
