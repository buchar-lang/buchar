# BUCHAR Implementation Status

This page summarizes the current state from the language tree and tests. Treat
`docs/done.md`, `docs/todo.md`, and source files as the detailed history.

## Complete or Actively Validated

* Schema-v2 language manifest, generation, submit, and stable artifacts.
* Lexer/parser generation from `languages/buchar/grammar/buchar.bgsyn`.
* AST generation from `languages/buchar/ast/buchar_ast.json` with 10 batches and
  86 submitted stable AST nodes.
* Semantic package generation from `languages/buchar/sem/buchar_sem.json`; the
  current package has eight passes and generated hardcoded/dynamic outputs.
* Lowering package generation from `languages/buchar/lowering/buchar_lower.json`;
  the current package maps 51 AST nodes and declares 22 Tier C opcode entries
  representing 21 unique names (`buchar_lower_noop` is legal in both expression
  and statement mode).
* Hardcoded and dynamic compile parity harness in `tests/buchar/harness/run_compile.py`.
* Primitive declarations, expressions, calls, control flow, tuples, grouped
  declarations, strings, records and type aliases, function-typed values,
  selected math builtins, physical dimensions, unit declarations, imports,
  module initialization/finalization, rebasing/show scopes, dot specifiers,
  static arrays, dynamic arrays, lists, sets, and standard-library unit systems.
* Fixed strings through local, aggregate, collection, module-global, parameter,
  return, copy, mutation, runtime-overflow, and representation-neutral operation
  paths.
* Collection value semantics and ARC behavior for supported primitive, string,
  fixed-string, tuple, record, static-array, dynamic-array, list, and set
  combinations.
* Cross-module composite globals, signatures, parameters, and returns for the
  currently covered record, tuple, static-array, dynamic-array, string, and ARC
  cases.
* Runtime-sized dynamic-array extents, resize and shrink cleanup, rank checks,
  two-dimensional index iteration, and numeric-to-string concatenation.

## Partial or Draft

* Static and dynamic arrays have broad construction, indexing, assignment, copy,
  rank, resize, runtime-extent, aggregate, and module coverage. General slicing,
  non-owning views, and broader array-library behavior remain future work.
* Lists and sets have active runtime behavior, mutation, literals, copying, and
  supported aggregate/ARC element or key coverage. Slicing and untested API
  surface remain incomplete; sets of sets are rejected.
* Symbolic operations: AST and grammar nodes exist; full Symbolic VM elimination
  before lowering is not complete.
* Unit conversion support covers the current stdlib systems and tested
  `using`/`rebase`/`show` flows; the broader language-contract unit surface is
  still evolving.

## Known Validation Shape

Regression cases live in `tests/buchar/sem/`. The compile harness compiles each
case in hardcoded and dynamic mode and compares executable output with goldens.
The current tree has 335 case directories: 331 active and 4 excluded by
`harness.skip`. The active cases divide into 226 stdout-golden runtime cases, 96
expected compile-error cases, 4 expected runtime-error cases, and 5 compile-only
cases. Marker and golden counts must not be added independently because
`expect_error` and `expected.error.txt` may coexist in one case.

The BUCHAR harness proves hardcoded/dynamic parity for compilation success or
failure, normalized compile diagnostics, runtime exit/log behavior, and
executable stdout as applicable. It does not currently compare semantic dumps,
BIR, or LLVM IR goldens.
