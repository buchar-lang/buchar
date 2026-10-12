<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Implementation Status

This page summarizes the current state from the language tree and tests. Treat
`docs/references/development/logs/`, `docs/todo.md`, and source files as the detailed history.

## Complete or Actively Validated

* Schema-v2 language manifest, generation, submit, and stable artifacts.
* Lexer/parser generation from `languages/buchar/grammar/buchar.bgsyn`.
* AST generation from `languages/buchar/ast/buchar_ast.json`.
* Semantic package generation from `languages/buchar/sem/buchar_sem.json` with
  generated hardcoded/dynamic outputs.
* Lowering package generation from `languages/buchar/lowering/buchar_lower.json`
  with shared and language-owned Tier-C operations.
* Generated source formatter available through `bucle fmt --language buchar`
  and the hardcoded `buchar fmt` cut command.
* Hardcoded and dynamic compile parity harness in `tests/harness/test.py`.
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
* Finalised CSR sparse matrices, failure-atomic value replacement, sparse
  transforms and incomplete factors, plus persistent direct LLT, LDLT, LU, and
  QR analysis/factor resources with multiple-right-hand-side solves and
  deterministic release.
* Complex dense and CSR linear algebra with tagged Integer/Real/Complex input
  widening, fixed joined-domain results, Hermitian `dot`/rank-1 contraction,
  plain `transpose`, and separate conjugate `adjoint`.

## Partial or Draft

* Static and dynamic arrays have broad construction, indexing, assignment, copy,
  rank, resize, runtime-extent, aggregate, and module coverage. General slicing,
  non-owning views, and broader array-library behavior remain future work.
* Lists and sets have active runtime behavior, mutation, literals, copying, and
  supported aggregate/ARC element or key coverage. Slicing and untested API
  surface remain incomplete; sets of sets are rejected.
* Symbolic operations execute through pre-semantic elimination and post-package
  typed rendering. Active coverage determines the supported operator surface.
* The symbolic layer is complex-aware: `I` is an exact constant, the complex
  built-ins carry algebraic rules, `@expand[form = complex]` and `@polar` invert
  each other, `@solve` returns complex roots, and a `complex` value crosses an
  `expr` in both directions. A free symbol is taken as complex, so a component
  operator declines on one; a domain-assumption operator is not implemented.
* Unit conversion support covers the current stdlib systems and tested
  `using`/`rebase`/`show` flows; the broader language-contract unit surface is
  still evolving.
* Direct factorisation ships a native sparse LU and a native sparse Cholesky
  (LLT and pivot-free LDLT), which the default `native` policy selects. QR is
  served only by the dense reference backend, which is never a fallback and runs
  only when selected explicitly. SuperLU and oneMKL PARDISO are optional
  external providers, reached only under the `auto` and `external_required`
  policies; see `docs/howto/enable_external_direct_solvers.md`.

## Known Validation Shape

Regression cases live in `tests/buchar/cases/compile/`. The compile harness compiles each
active case in hardcoded and dynamic mode and compares applicable goldens.
Query live totals, marker classes, skips, and highest test numbers with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md).
Raw marker files may overlap; use the live classifier.

The BUCHAR harness proves hardcoded/dynamic parity for compilation success or
failure, normalized compile diagnostics, runtime exit/log behavior, and
executable stdout as applicable. It does not currently compare semantic dumps,
BIR, or LLVM IR goldens.
