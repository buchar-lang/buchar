<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-48 - A rank-only `sparsematrix`

**Commit:** `2a309b46` (2026-11-15)

**Kind:** feature-implementation

**Features:** buchar:data-types.rank-only-array-types

`sparsematrix` gains what DG-5-47-A gave `dynarray`: one whole-axis `..` per
axis, `sparsematrix[float, .., ..]`, with or without the storage format, and
the bare `sparsematrix[float]`, which is that type. In a parameter, a return
type and a record field it takes a sparse matrix of any extents; in a
declaration it is an empty one, 0 x 0. The sparse signatures of the standard
library, the examples and the BUCHAR benchmark then drop the placeholder
`sparsematrix[float, 1, 1]` for `sparsematrix[float]`, the spelling
`BUCHAR/5-47B` could not use. Every existing spelling keeps its meaning.

## What changed

- **Grammar.** `<sparsematrix_size_opt>` reads each item through
  `<dynarray_dim>`, so an item may be `..`. The storage format stays the
  third item. No terminal moved: the submitted lexer products are
  byte-identical, and one parser product changed.
- **Semantics.** `hook_buchar_resolve_sparsematrix_type` reads a `..` axis as
  `kDynExtentUnstated` and the bare form as two of them. `..` beside an extent
  is refused at the `..` (B0034), and the rank message names
  `sparsematrix[T]`. `hook_buchar_resolve_sparsematrix_constructor` refuses a
  rank-only target (B0034): finalisation takes its rows and columns from the
  type, so it would build 0 x 0 and refuse every coordinate. The maintainer
  chose this refusal, the rule `BUCHAR/5-47` set for `dynarray`, over taking
  the extents from the source.
- **Modules.** The `sparsematrix` arm of `materialize_type_spec` reads `..`
  and the bare form as the in-file resolver does.
- **Lowering (class L).** `emit_sparse_extent_value` skips the DIMS item of a
  `..` axis and starts it at 0. Core is unchanged:
  `ensureSparseMatrixType` interns by `arrayDims`, so a `..` type and a
  runtime-extent one are distinct objects, though both are named with `*`.
- **Respelling.** 71 placeholders become `sparsematrix[float]`: `math/sparse.bu`,
  `math/linalg.bu`, `pde/fdm.bu`, three examples, `linear_solve/bench.bu`, the
  style contract and `reference/linear_algebra.md`. No placeholder was a
  declaration, so none changes what a program builds. The prose 5-47B wrote
  about `sparsematrix` taking no `..` is gone from the style contract,
  `reference/linear_algebra.md`, `stdlib_module_tree.md`, `math/linalg.bu`,
  and the dense-solve example and its master.
- **Documentation.** The guide's *Sparse matrix - computation* section gains a
  bullet, the `ai286` and `ai287` snippets gain a sparse line each, and the
  essentials, the B0034 page, `language_contract.md` and the *Semantics* rule
  of `implementation_constraints.md` name `sparsematrix`.

## Coverage

- `t1459_rank_only_sparse_signature`: bare, `..` and tagged parameters beside a
  placeholder one; return types; a `ref` parameter replaced; a non-square
  matrix; `a * x`.
- `t1460_rank_only_sparse_declaration`: a global, a local, a record field
  default-constructed and constructed, a record copy, a tagged declaration.
- `t1461_rank_only_sparse_module_export`: an exported signature, `ref`
  parameter, record field and global across a module boundary.
- `t1462_rank_only_sparse_type_errors` (mixed axes in either position, one
  axis, `..` in the format slot, an unsupported format, a non-numeric element,
  a dense argument) and `t1463_rank_only_sparse_constructor_error`.
- `ai286` and `ai287` extended; the frontend case
  `smoke/rank_only_sparse_matrix` pins the AST of every form in both modes.

The three success cases and `ai286` carry `expect_heap_balance`.

## Files changed

- **Language:** `languages/buchar/grammar/modules/buchar_types.bg`;
  `languages/buchar/sem/src/json_hooks.cpp` and `module_resolution_pass.cpp`;
  `languages/buchar/lowering/src/lower_ops.cpp`; the submitted parser product
  `languages/buchar/parser/src/rules/buchar_types.cpp`.
- **Standard library:** `math/sparse.bu`, `math/linalg.bu`, `pde/fdm.bu`.
- **Examples:** `math/03_dense_solve`, `math/04_sparse_laplacian_cg`,
  `math/05_direct_factor_reuse`.
- **Benchmarks:** `buchar/linear_solve/bench.bu`.
- **Tests:** the five compile cases and the frontend case above; `ai286` and
  `ai287` (sources and goldens); the golden of `t625_sparse_type_errors`, whose
  B0034 rank message now names `sparsematrix[T]`.
- **Documentation:** `buchar_style_contract.md`, `reference/linear_algebra.md`,
  `stdlib_module_tree.md`, `language_contract.md`,
  `implementation_constraints.md`; the masters `buchar_ai_guide_master.md`,
  `buchar_ai_essentials_master.md`, `errors/B0034_master.md`,
  `examples/math/03_dense_solve_master.md`; the feature catalogue (t1459 to
  t1461 added to `data-types.rank-only-array-types`); `docs/todo.md`.

## Generated files regenerated

Stable was built first and `bucle gen` ran for the three languages with it,
then Dev was built. After the grammar change BUCHAR was regenerated with the
Dev `bucle`, Dev rebuilt, and `bucle submit --language buchar --what all`
promoted one parser product; the lexer products were byte-identical before and
after. `render_snippet_docs.py` rewrote the AI guide, the essentials,
`errors/B0034.md`, three example pages and `overview/implementation_status.md`.
`out/docs/phase_index.md` was regenerated.

## Validated

- Dev and Stable builds: no warnings.
- BUCHAR compile suite under `parity` on Dev, complete: 1899 passed, one
  failed - `t934_complex_linalg_errors`, whose B0002 golden quotes the
  parameter types of `to_dense` and `residual`, now
  `sparsematrix[float, .., ..]`. That golden was rewritten by `update --force`
  for that case alone, its LF endings restored, and it passes.
- The five new cases, `ai286`, `ai287`, `t625` and `t934` under `parity`:
  Stable 9 passed; Dev with `--deep` 9 passed. Every new golden was written by
  the parity-gated `update --write-missing`, the moved ones by `--force` for
  those cases only.
- BUCHAR frontend suite under `parity`, Dev and Stable: 210 passed each.
- `test.py idempotence --build dev` for BUCHAR, PASCALLI and BUBAS: passed.
- Every BUCHAR example compiled and ran before and after the respelling, with
  the new compiler: stdout and every written file identical in all 47, but for
  `pde/11_fdm_evolution_served`'s server port and token, which change on every
  run. `check_examples.py --build dev`: all 57 passed, no `results/` file
  changed.
- `-O 2` LLVM IR of the nine benchmark programs before and after the
  respelling: byte-identical, `linear_solve/bench.bu` included.
- `render_snippet_docs.py --check`, `render_html_docs.py --check --product
  buchar` (531 pages), `check_doc_closure.py`, `check_shipped_commands.py`,
  `check_license_headers.py`, `check_stdlib_provenance.py`,
  `check_diagnostic_codes.py`, `decision_routes.py --check`,
  `git diff --check` and the backspace scan of every `.bu` file: clean.
- `validate_agent_docs.py` stops at DT5 on the `pending` commit lines of
  `buchar-1-99.md` and `buchar-5-47b.md`, both committed before this phase;
  with that check stubbed in-process it passes.
- Not run: the PASCALLI and BUBAS suites (no file of either changed), and
  `check_runtime_fragments.py`, which needs `llvm-nm` on PATH; no runtime
  fragment changed.

## Remaining risk

- **`sparsearray` has no rank-only spelling.** No source writes a placeholder
  for one; a phase that wants one extends `<sparsearray_size_opt>` the same way.
- **A runtime-extent `sparsematrix` record field is not refused**, where a
  `dynarray` one is (B0041). The phase did not change it; a `..` field is
  constructed 0 x 0, which is what it means.
- **A diagnostic writes the bare `sparsematrix[float]` as
  `sparsematrix[float, .., ..]`**, as it writes `vector[float]` with its axis.
- Compiler comments in `lower_ops.cpp` still name `sparsematrix[T, 1, 1]`.
