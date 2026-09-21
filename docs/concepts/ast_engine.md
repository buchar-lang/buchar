<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AST Engine - Concepts & Design

The **AST Engine** is the umbrella subsystem in BUCLE responsible for building AST structures during parsing.

It is a documentation and architecture term, not a single class.

## Purpose

The AST Engine gives grammar-driven and generated parsers a shared way to:

* create AST nodes
* wire tree structure incrementally during parsing
* seed nodes with token/source information
* keep parser-side AST assembly logic compact and declarative

## Main pieces

The current AST Engine consists of:

* `ASTComputer`
* AST assembler source snippets
* AST assembler compiler
* AST assembler IR
* AST assembler executor

## Conceptual flow

```text
syntax rule
-> optional AST assembler code
-> compileScript(...)
-> AST assembler IR
-> executeIR(...)
-> ASTComputer
-> AST nodes
```

## Why the umbrella term matters

Historically, older documentation used names such as `AST Engine` or `AST Assembler Engine` as if they referred to one interpreter class.

In the current codebase, that role is split more cleanly:

* the VM is `ASTComputer`
* script parsing is handled by the assembler compiler
* normalized instructions live in assembler IR
* execution is handled by `executeIR(...)`

So the term **AST Engine** is still useful, but as a subsystem label.

## Relation to the rest of BUCLE

The AST Engine sits in the frontend part of the compilation pipeline:

```text
source text
-> lexer
-> syntax / parser
-> AST Engine
-> AST
-> semantic passes
-> BIR
-> LLVM IR
```

For dynamic parsing, `CodeParser` uses the AST Engine directly.

For generated / hardcoded parsers, emitted parser code also uses the same AST Engine building blocks.

## Logging

CLI flags such as `--log-ast-engine` should be understood as:

* log AST engine activity during parsing and AST construction

In the current implementation, that mostly means `ASTComputer` logging while assembler IR is being executed.

## Related pages

* [`ast_computer.md`](./ast_computer.md)
* [`ast_assembler.md`](./ast_assembler.md)
* [`../references/frontend/ast_engine_overview.md`](../references/frontend/ast_engine_overview.md)
