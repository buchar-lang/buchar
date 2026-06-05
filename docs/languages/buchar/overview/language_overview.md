# BUCHAR Language Overview

BUCHAR is a Python-inspired, explicitly typed compiled language for scientific
and numerical workloads. The design contract emphasizes static type checking,
explicit mutability, physical-dimension analysis, symbolic-expression syntax,
and native-code generation through BUCLE's AST, semantic, BIR, and LLVM pipeline.

## Implemented Core

The current language tree implements:

* `let` and `var` value declarations with explicit types and type inference;
* grouped typed declarations such as `var a, b: int = 1, 2;`;
* tuple literals, tuple types, tuple unpacking declarations, and tuple returns;
* `def` functions, formal parameters, return statements, calls, and builtins;
* `if`, `while`, `for`, `break`, `continue`, and `match`;
* primitive numeric, boolean, string, tuple, dynamic-array, list, set, quantity,
  expression, and static-array type nodes;
* physical-dimension declarations and quantity type checking;
* language-specific lowering and runtime support for the compiled core.

## Parsed or Draft Surface

Some syntax is present before complete runtime semantics. Static dense-array
syntax currently parses and has partial semantic hooks, but full initializer
validation, storage layout, and lowering are still implementation work.
Symbolic-expression nodes parse and are checked in limited ways, but the
Symbolic VM stage described by the language contract is not complete.

## Source Boundaries

BUCHAR language policy belongs under `languages/buchar/`. Core BUCLE code may
provide generic generation, semantic, lowering, BIR, and LLVM infrastructure,
but BUCHAR-specific hooks, Tier C opcodes, runtime helpers, and provider wiring
remain in the BUCHAR language tree.
