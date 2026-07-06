# BUCHAR Implementation Status

This page summarizes the current state from the language tree and tests. Treat
`docs/done.md`, `docs/todo.md`, and source files as the detailed history.

## Complete or Actively Validated

* Schema-v2 language manifest, generation, submit, and stable artifacts.
* Lexer/parser generation from `languages/buchar/grammar/buchar.bgsyn`.
* AST generation from `languages/buchar/ast/buchar_ast.json` with 10 batches and
  85 submitted stable AST nodes.
* Semantic package generation from `languages/buchar/sem/buchar_sem.json`; the
  current package has eight passes and generated hardcoded/dynamic outputs.
* Lowering package generation from `languages/buchar/lowering/buchar_lower.json`;
  the current package maps 51 AST nodes and declares 20 Tier C opcode entries.
* Hardcoded and dynamic compile parity harness in `tests/buchar/harness/run_compile.py`.
* Primitive declarations, expressions, calls, control flow, tuples, grouped typed
  declarations, strings, records and type aliases, function-typed values,
  selected math builtins, physical dimensions, unit declarations, imports,
  module initialization/finalization, rebasing/show scopes, dot specifiers,
  static-array operations, and standard-library unit systems.
* `string[N]` parsing, fixed-string type aliases, semantic capacity validation,
  string-like compatibility, and compile-time-detectable overflow diagnostics.

## Partial or Draft

* Static dense arrays: one-dimensional and multidimensional declarations,
  literals, indexing, length/dimension inspection, and selected assignment paths
  are covered by the harness; broader slicing/view semantics remain future work.
* Dynamic arrays, lists, and sets: type nodes and constructor syntax exist, but
  runtime behavior is limited.
* Fixed strings: inline local storage, literal/default initialization, checked
  fixed/fixed and ARC/fixed conversion, assignment, immutable borrowed
  parameters, and representation-neutral string operations are implemented
  through FS-5. Aggregate/global coverage and return ABI work remain in FS-6
  and FS-7.
* Symbolic operations: AST and grammar nodes exist; full Symbolic VM elimination
  before lowering is not complete.
* Unit conversion support covers the current stdlib systems and tested
  `using`/`rebase`/`show` flows; the broader language-contract unit surface is
  still evolving.

## Known Validation Shape

Regression cases live in `tests/buchar/sem/`. The compile harness compiles each
case in hardcoded and dynamic mode and compares executable output with goldens.
As of the current tree there are 230 case directories: 4 skipped cases, 7
compile-only cases, 83 expected compile-error cases, and 4 expected
runtime-error cases. Cases containing `compile_only` validate compilation only.
Cases containing `harness.skip` are excluded by design.
