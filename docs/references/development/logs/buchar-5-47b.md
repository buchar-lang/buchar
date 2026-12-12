<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-47B - the rank-only spellings become canonical outside the tests

**Commit:** `0e30f4f5` (2026-11-15)

**Kind:** refactor

`BUCHAR/5-47` added the rank-only spellings and left every existing placeholder
in place. This phase rewrites the placeholders outside the test suite:
`dynarray[T, 1]`, `dynarray[T, 1, 1]`, ... become `dynarray[T, ..]`,
`dynarray[T, .., ..]`, ..., and `vector[T, 1]` and `matrix[T, 1, 1]` become the
bare `vector[T]` and `matrix[T]`. The standard library, the examples, the
BUCHAR and cross-language benchmarks, the documentation masters and
hand-written pages that reach the install image and the web export, the
AI-guide and by-example snippet cases, and the editor snippet carry the new
spelling, and the style contract states it as the rule. No compiler source
changed, and the language offers nothing it did not.

## What was rewritten, and what was kept

- **Signatures and fields.** Every parameter, return type and record field
  written with placeholder extents. In these positions the two spellings mean
  the same type, which the benchmarks show: eight of the nine benchmark
  programs emit byte-identical `-O 2` LLVM IR before and after.
- **Declarations, with a check per site.** A declaration with no initializer
  goes from one element to none when its `1` becomes `..`, so each was read to
  its first use. Most are filled through `ref` by a load, a solver or a split,
  or assigned before they are read, and are rewritten. Three in
  `chudnovsky/pi.bu` hold a real one-element array - `from_int`'s `r` and
  `schedule`'s `steps` write `[0]` at once, and `part`'s `zero` returns a
  one-limb bignum zero - and keep `dynarray[int, 1]`. Rewriting them stopped
  the program with `dynarray index 0 out of range [0, 0)`.
- **Kept: a declaration initialized by a non-empty literal.** Its `1` is an
  extent, and a rank-only type refuses the literal (DG-5-47-B). Eleven such
  declarations in the examples stay, for example `var settings: vector[float, 1] = [5.0];`.
- **Kept: `sparsematrix[float, 1, 1]`.** `sparsematrix` takes no `..`, so the
  sparse solver signatures now write `sparsematrix[float, 1, 1]` beside
  `vector[float]`. The style contract, `reference/linear_algebra.md`,
  `stdlib_module_tree.md`, `math/linalg.bu` and the dense-solve example say so.
- **Record fields default to empty.** `sink.bytes` (`io/plot/canvas.bu`),
  `series.x`/`y` (`io/plot/listplot.bu`) and the four `fdm_history` vectors
  (`pde/fdm.bu`) are now constructed empty rather than with one element. The
  canvas grows from capacity 0, a `series` is always assigned its data, and
  `fdm_history` is resized by its initializer.
- **Prose.** The passages that explained `1` as a "rank marker" - the
  dense-solve example and its master, the `linalg.bu` header,
  `reference/linear_algebra.md`, `stdlib_module_tree.md` and the by-example
  dense-solve master - now describe a rank-only signature. Two printed labels
  change with the types they name, in `data/01_text_table` and
  `data/04_text_rows`, and so do their tracked console results.
- **Rule.** `buchar_style_contract.md` gains *Rank-only collection types* and a
  checklist line; the AI guide's *Rank-only array types* section gains one
  bullet; `docs/references/phases/buchar-benchmark.md` writes its rank-2
  parameter rule with `..`.

## Coverage

No case was added. The respelled snippet cases are
`rbe_13_dense_solve`, `rbe_14_boundary_value_problem`, `rbe_14_newton`,
`rbe_15_importing_modules` and `rbe_17_numbers_as_text`, each with its
`_activity` twin, and the guide cases `ai231`, `ai243`, `ai244`, `ai245` and
`ai270`. The guide cases are frontend-only; their commented results were run
once as a program and printed what the comments say.

## Files changed

- **Standard library:** `math/linalg.bu`, `math/sparse.bu`, `pde/fdm.bu`,
  `io/plot/canvas.bu`, `io/plot/listplot.bu`.
- **Examples:** 21 `.bu` files under `examples/buchar/`, and the tracked
  `results/main.console.txt` of `data/01_text_table` and `data/04_text_rows`.
- **Benchmarks:** `buchar/linear_solve/bench.bu`; `chudnovsky/pi.bu`,
  `dijkstra/dijkstra.bu`, `heat2d/heat.bu` and `heat_units.bu`,
  `interpreter/interpreter.bu`, `lu/lu.bu`, `matmul/matmul.bu` and
  `matmul_operator.bu`, `spectralnorm/spectralnorm.bu`; the READMEs of
  `cross_language/`, `dijkstra/`, `interpreter/` and `spectralnorm/`.
- **Tests:** the fifteen snippet cases above, and the golden
  `t934_complex_linalg_errors/expected.error.txt` (two lines).
- **Documentation:** `buchar_style_contract.md`,
  `reference/linear_algebra.md`, `reference/finite_differences.md`,
  `stdlib_module_tree.md`; the masters `buchar_ai_guide_master.md`,
  `by_example/13_linear_systems/01_dense_solve`,
  `by_example/17_files_and_data/01_numbers_as_text`,
  `examples/data/01_text_table`, `examples/math/03_dense_solve`,
  `benchmarks/cross_language/00_method`, `05_spectralnorm`, `07_interpreter`
  and `10_dijkstra`; `docs/references/phases/buchar-benchmark.md`;
  `python_tooling_reference.md` (the dijkstra row); `docs/todo.md`.
- **Editor:** the VS Code snippet `buchar.json` (*Text row reader*).

## Generated files regenerated

`render_snippet_docs.py` rewrote the AI guide, five by-example pages, 20
example pages and seven benchmark pages. Stable was built, `bucle gen` ran for
the three languages with it, and Dev was built, before any test.

## Validated

- Dev and Stable builds: no warnings.
- Every BUCHAR example compiled and ran before and after, its stdout and
  every file it wrote captured: all 47 identical except the two respelled
  labels and `pde/11_fdm_evolution_served`'s server port and token, which
  change on every run. `check_examples.py --build dev`: all 57 examples
  passed; the only `results/` files it changed are the two labels' consoles.
- `-O 2` LLVM IR of the nine benchmark programs, before and after: eight
  byte-identical (two runs of the baseline were identical too);
  `chudnovsky/pi.bu` differs only in 17 starting extents, 1 to 0.
  `chudnovsky/run.py --build dev --digits 100,1000,10000`: the BUCHAR lane
  agrees with the reference. Before the three declarations were kept, it
  failed at every size.
- BUCHAR compile suite under `parity` on Dev, complete: 1894 passed, one
  failed - `t934_complex_linalg_errors`, whose B0002 golden quotes
  `residual`'s parameter type, now `vector[float, ..]` (the speller writes the
  bare `vector[float]` with its axis). That golden was rewritten by
  `update --force` for that case alone, its LF endings restored, and the case
  passes.
- BUCHAR frontend suite under `parity`, Dev and Stable: 209 passed each.
- The eleven changed compile cases under `parity` on Dev and Stable: 11
  passed each.
- `render_snippet_docs.py --check`, `render_html_docs.py --check --product
  buchar` (531 pages), `check_doc_closure.py`, `check_shipped_commands.py`,
  `check_license_headers.py`, `check_stdlib_provenance.py`,
  `decision_routes.py --check`, `git diff --check` and the backspace scan of
  every `.bu` file: clean.
- `validate_agent_docs.py` stops at DT5: `buchar-1-99.md` still reads
  `pending` though its commit `b8abb8651` exists, which predates this phase.
  Run with that one check stubbed in-process, it passes, the AI-guide prose
  ceiling included.
- `scan_doc_constructs.py` fails on `docs/howto/learn_grammars_with_bglab.md`,
  as it did before this phase.
- Not run: the PASCALLI and BUBAS suites, the runtime-fragment checks,
  idempotence. No compiler, generator or runtime file changed.

## Remaining risk

- **`sparsematrix` has no rank-only spelling**, so a solver signature mixes
  `sparsematrix[float, 1, 1]` with `vector[float]`. Recorded in `docs/todo.md`.
- **The tests keep the placeholder spelling**, as `BUCHAR/5-47` left them, so
  the suite still covers it; only the snippet cases that feed the guides and
  the by-example pages were respelled.
- **Compiler comments** in `lower_ops.cpp`, `buchar_collections_rt.c` and
  `buchar_rt.c` still name `vector[T, 1]` or `dynarray[string, 1]`; they are
  outside the phase's set.
- **`list[vector[float]]` refuses a run-time-extent vector** as an appended
  element (B0003), as `list[vector[float, 1]]` did; the comment in
  `math/05_direct_factor_reuse` that says so stays true.
- No benchmark was re-recorded: eight programs compile to identical IR, and
  `chudnovsky` differs only in the starting extent of declarations that are
  filled through `ref` before use.
