<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AST Engine - Overview

In BUCLE documentation, **AST Engine** is the umbrella term for the AST-building subsystem used by dynamic and generated parsers.

It is not a single concrete class. In the current implementation, the AST Engine is composed of:

* `ASTComputer` - the small VM that owns AST-construction state
* AST assembler source snippets embedded in syntax descriptions
* `compileScript(...)` - assembler source to IR compilation
* AST assembler IR (`Program`, `Instr`, `Op`, `Value`)
* `executeIR(...)` - IR execution against an `ASTComputer`
* parser integration in `SyntaxParser`, `CodeParser`, and generated language parsers

## Current implementation shape

The live parsing path is:

```text
syntax code block
-> compileScript(...)
-> AST assembler IR
-> executeIR(...)
-> ASTComputer
-> AST nodes
```

This means:

* there is **no current `ASTEngine` or `ASTAssemblerEngine` class**
* the older name survives only as umbrella terminology and in some CLI/API names such as `--log-ast-engine`

## Main components

### `ASTComputer`

`ASTComputer` is the execution core of the AST Engine.

Responsibilities:

* node creation
* four-register (`RA`, `RB`, `RC`, `RD`) and stack manipulation
* token seeding
* field and child-node attachment
* logging of AST engine activity

See:

* [`ast_computer_api.md`](./ast_computer_api.md)
* [`../../concepts/ast_computer.md`](../../concepts/ast_computer.md)

### AST assembler compiler

The assembler compiler parses inline assembler snippets from syntax descriptions and turns them into AST assembler IR.

Main API:

* `compileScript(...)` in `ast_assembler_compiler.hpp`

### AST assembler IR

The IR is the normalized instruction representation used by the AST Engine executor.

Main types:

* `Program`
* `Instr`
* `Op`
* `Value`

### AST assembler executor

The executor runs AST assembler IR against an `ASTComputer`.

Main API:

* `executeIR(...)` in `ast_assembler_exec.hpp`

## Parser integration

The AST Engine is used in two main frontend paths:

* dynamic parsing through `CodeParser`
* generated / hardcoded parsing through emitted language parsers

In both cases, the parser executes compiled assembler IR against an `ASTComputer` instance.

## Terminology guidance

Use these terms consistently in the documentation:

* **AST Engine** - umbrella subsystem
* **ASTComputer** - the concrete VM
* **AST assembler** - the instruction language, compiler, IR, and executor around the VM

Avoid wording that implies there is still a concrete `ASTAssemblerEngine` class unless such a class is reintroduced in the code.
