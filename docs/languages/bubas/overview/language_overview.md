<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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
* `docs/references/development/logs/`
* `docs/todo.md`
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

Completed work recorded in the phase logs includes:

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
80 percent complete. `docs/todo.md` still tracks:

* BIR-7 user-defined functions (`DEF FN`)
* BIR-8 `INPUT` and runtime polish
* runtime error handling for invalid `NEXT`, `RETURN`, and related cases

The test tree also shows skipped BUBAS cases for string arrays and string
slicing:

* `tests/bubas/cases/compile/t13_string_array/harness.skip`
* `tests/bubas/cases/compile/t14_string_slice/harness.skip`
* `tests/bubas/cases/compile/t15_string_array_slice/harness.skip`

## Known risk: name-policy parity (`sem.enabled: false`)

`sem.enabled` is `false` in `languages/bubas/manifest.json`, so `bucle gen`
never produces a compiled-in `SemanticPackage`/`get_bubas_semantic_package()`
for BUBAS — unlike BUCHAR and PASCALLI, which always have a generated,
single-source-of-truth package to read `namePolicy` from at hardcoded-compile
time. As a stopgap, BUBAS's identifier case-sensitivity registration
(`registerLanguageNamePolicy("bubas", ...)` in
`languages/bubas/sem/src/json_hooks.cpp`) is a **hand-maintained literal**,
deliberately UNLINKED from `languages/bubas/sem/bubas_sem.json`'s
`namePolicy.caseSensitive`. The two must be kept equal by hand; letting them
drift silently breaks dynamic == hardcoded parity (P6). See the
"Case Sensitivity — name-policy parity risk" section in
[Lexical Conventions](../grammar/lexical_conventions.md) and the comment block
in `json_hooks.cpp` for the full rationale, and the "Pascalli L10" follow-up
entry in the phase logs for how the same gap was closed properly for
BUCHAR/PASCALLI. The durable fix is enabling BUBAS sem generation
(`sem.enabled: true`) so the registration can be sourced from a real
compiled-in package.
