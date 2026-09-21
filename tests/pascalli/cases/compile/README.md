<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Semantic Validation Cases

This folder contains focused Pascalli inputs used to compare:

- hardcoded native semantic passes
- dynamic semantic JSON interpretation

The cases here are compile-oriented rather than parser-golden-oriented.
They are intended for side-by-side checks of:

- semantic table dumps
- BIR
- LLVM IR
- final executable console output

These cases are kept separate from `tests/cases/` because the current
Python harness is still centered on parse/token/AST goldens.

The current semantic suite focuses on the actively supported lowering
subset, especially:

- typed `write` / `writeln`
- integer arithmetic and integer bitwise operators
- relational expressions lowered to booleans
- scalar variable declarations and assignments
- identifier / constant resolution through semantic tables
