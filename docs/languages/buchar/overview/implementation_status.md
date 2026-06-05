# BUCHAR Implementation Status

This page summarizes the current state from the language tree and tests. Treat
`docs/done.md`, `docs/to-do.md`, and source files as the detailed history.

## Complete or Actively Validated

* Schema-v2 language manifest, generation, submit, and stable artifacts.
* Lexer/parser generation from `languages/buchar/grammar/buchar.bgsyn`.
* AST generation from `languages/buchar/ast/buchar_ast.json`.
* Semantic package generation from `languages/buchar/sem/buchar_sem.json`.
* Lowering package generation from `languages/buchar/lowering/buchar_lower.json`.
* Hardcoded and dynamic compile parity harness in `tests/buchar/harness/run_compile.py`.
* Primitive declarations, expressions, calls, control flow, tuples, grouped typed
  declarations, strings, selected math builtins, physical dimensions, and basic
  quantity handling.

## Partial or Draft

* Static dense arrays: grammar and AST are present; semantic/lowering completion
  is tracked separately.
* Dynamic arrays, lists, and sets: type nodes and constructor syntax exist, but
  runtime behavior is limited.
* Symbolic operations: AST and grammar nodes exist; full Symbolic VM elimination
  before lowering is not complete.
* Unit conversion/rebase syntax: declaration and semantic hooks exist; runtime
  lowering is intentionally narrow.

## Known Validation Shape

Regression cases live in `tests/buchar/sem/`. The compile harness compiles each
case in hardcoded and dynamic mode and compares executable output with goldens.
Cases containing `compile_only` validate compilation only. Cases containing
`harness.skip` are excluded by design.
