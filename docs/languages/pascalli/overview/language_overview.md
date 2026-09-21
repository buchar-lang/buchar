<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Language Overview

Pascalli is the primary Pascal-inspired proving-ground language for BUCLE. It is
implemented as an instructional but functional procedural language that exercises
the full compiler pipeline: grammar, generated AST, semantic context, AST-to-BIR
lowering, BIR-to-LLVM lowering, runtime helper materialization, object emission,
executable linking, and dynamic/hardcoded parity validation.

## Sources of Truth

* `languages/pascalli/readme.md`
* `languages/pascalli/manifest.json`
* `languages/pascalli/grammar/`
* `languages/pascalli/ast/pascalli_ast.json`
* `languages/pascalli/sem/pascalli_sem.json`
* `languages/pascalli/lowering/pascalli_lower.json`
* `languages/pascalli/interface/src/pascalli_control_panel.cpp`
* `docs/references/development/logs/`
* `docs/todo.md`
* `tests/pascalli/`
* `tests/harness/python/`

## Role in BUCLE

Pascalli is the most complete language integration in the repository. It is the
reference language for:

* semantic package interpretation and generated semantic C++ parity
* AST-to-BIR lowering package interpretation and generated lowering C++ parity
* semantic fact production through `sem::Context`
* shared lowering op evolution
* built-in runtime helper materialization
* multi-file unit compilation and linkage
* golden-based semantic, BIR, LLVM IR, and executable stdout validation
* per-language identifier name-policy flexibility: Pascalli is
  case-insensitive (traditional Pascal), deliberately contrasting with
  case-sensitive BUCHAR — a worked example of how a language's compiled-in
  `SemanticPackage.namePolicy` drives both lexing and symbol-table folding
  identically across the dynamic and hardcoded pipelines

Work done for Pascalli should remain reusable where the abstraction is real.
Language-specific Pascal policy belongs in `languages/pascalli/`; reusable
semantic, lowering, BIR, or runtime infrastructure belongs under BUCLE core
`include/` and `src/`.

## Implemented Feature Families

Current completed feature families, based on `docs/references/development/logs/` and test coverage,
include:

* variable, constant, type, procedure, and function declarations
* scalar built-in types and typed `write` / `writeln`
* procedure and function calls, no-argument calls, `var` and `out` parameters
* value-parameter isolation and mutable assignment checks
* integer, real, boolean, relational, and selected bitwise operations
* `if`, `case`, `while`, `repeat`, `for`, `break`, `continue`, labels, and `goto`
* arrays, multidimensional arrays, aliases, and nested declarations
* strings, string functions, insertion/deletion, mutation chains, and aliasing
* sets and set membership/operations
* records, nested records, record aliases, and record parameters
* pointer types, `new`, `dispose`, dereference, address-of, and `nil`
* enum types, char, ordinal sub-integer types, and subrange types
* units, `uses`, interface/implementation sections, initialization/finalization,
  multi-file object emission, and linkage

## Current Position

Pascalli is nearly finished as a BUCLE proving-ground language. The active
remaining work in `docs/todo.md` lists nested procedures/static links as
optional and last, plus broader BUCLE runtime ownership and BUCHAR-preparation
questions.

For day-to-day compiler development, Pascalli is the safest reference language
for validating shared infrastructure changes with `tests/harness/test.py`.
