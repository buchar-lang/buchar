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
