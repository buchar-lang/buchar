# BUBAS Language Overview

BUBAS is a ZX Spectrum-flavoured Tiny BASIC language implemented on BUCLE. It is
the repository's proving ground for newline-significant lexing, line-numbered
programs, BASIC-style control flow, and state-machine native-code lowering.

## Sources of Truth

* `languages/bubas/readme.md`
* `languages/bubas/manifest.json`
* `languages/bubas/grammar/`
* `languages/bubas/ast/bubas_ast.json`
* `languages/bubas/sem/bubas_sem.json`
* `languages/bubas/lowering/`
* `languages/bubas/runtime/`
* `docs/done.md`
* `docs/to-do.md`
* `tests/bubas/`

## Role in BUCLE

BUBAS demonstrates BUCLE support for a language that does not fit neatly into
structured Pascal-like control flow. Its central lowering model is a
state-machine dispatch loop:

```text
line-numbered AST
-> program counter slot
-> dispatch chain / switch-like control flow
-> one BIR block per BASIC line
```

The existing [State-Machine Dispatch](../bubas_state_machine.md) document is the
main design reference for this model.

## Implemented Feature Families

Completed work recorded in `docs/done.md` includes:

* BUBAS grammar, AST, and assembler snippets
* generated lexer, parser, AST, init wiring, and tool scaffold
* parse harness and AST goldens
* dynamic pipeline bootstrap for no-sem/minimal-sem lowering
* `LET`, `PRINT`, `STOP`
* numeric expressions, relational/logical operations, and power
* `IF THEN`
* `GOTO`, `GOSUB`, and `RETURN` through state-machine dispatch
* `FOR` / `NEXT` loops
* numeric arrays through `DIM` and subscript access
* ARC-managed string variables and string runtime functions

## Current Position

BUBAS is substantial but not complete. The user-facing project status is roughly
80 percent complete. `docs/to-do.md` still tracks:

* BIR-7 user-defined functions (`DEF FN`)
* BIR-8 `INPUT` and runtime polish
* runtime error handling for invalid `NEXT`, `RETURN`, and related cases

The test tree also shows skipped BUBAS cases for string arrays and string
slicing:

* `tests/bubas/compile/t13_string_array/harness.skip`
* `tests/bubas/compile/t14_string_slice/harness.skip`
* `tests/bubas/compile/t15_string_array_slice/harness.skip`
