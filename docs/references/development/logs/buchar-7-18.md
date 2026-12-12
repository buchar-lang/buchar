<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-18 - presentable PDE examples: formatted console, symbolic narrative, figures

**Commit:** `b47ce7ec` (2026-09-30)

`examples/buchar/pde/01`-`09` are ready to be presented on the web. Every config
run prints the equation it solves and what the compiler derived from it, in an
aligned console, and leaves its figures under `results/` beside the console and
solution files it already kept. Specification:
[buchar-7-18.spec.md](buchar-7-18.spec.md).

## What each run now shows

- **The problem, as the compiler read it.** Each equation, boundary and initial
  condition and exact solution is `@text` of an `expr` in `config.bu`, rendered
  while compiling, with the placeholders printed as `u`, `ux`, `uxx`. Where an
  inlined helper made the text unreadable, `config.bu` was factored - an
  `operator` apart from its `source`, a source written as `source_of(U, ...)` -
  without changing the residual.
- **What the compiler derived.** The partial derivatives that build the matrix
  or the Newton Jacobian (`@d`, as 2x2 blocks for the coupled and interface
  systems), `R(exact) = 0` as the compile-time proof that the source
  manufactures the solution, and the stencil weights as exact fractions -
  `{-1 / 12, 4 / 3, -5 / 2, 4 / 3, -1 / 12}` and the one-sided windows. Rows
  `@text` renders badly (the Newmark and theta rows print `1 * ...` and
  `0 * ...` terms) are written by hand, and a comment says so.
- **Figures.** Numerical curves carry markers and a line, subsampled on dense
  grids with the stride named; exact solutions are dashed lines on a fine grid.
  Linear steady runs draw the solution and the error; Newton runs draw every
  iterate, a film of them, the error decrease, and the speed of convergence as
  `d_k+1` against `d_k` on decade axes with slope-1 and slope-2 guides; time
  runs draw a film, selected levels and a diagnostic over time (error, energy,
  midpoint); 07 adds the Newton iterations within representative steps, 09 the
  oscillation measure and the mu schedule. 162 files, 8.8 MB, the largest film
  407 KB.
- **The console** is 34-74 lines, ASCII, without trailing spaces, its tables
  aligned through the new `io.text.format`. A long Newton table keeps its first
  eight rows and last three.

## Infrastructure

- `languages/buchar/stdlib/io/text/format.bu` (new): `fmt_fixed`, `fmt_sci`,
  `fmt_right`, `fmt_left`, `fmt_repeat`. Digits come from `str` on integers,
  `nan`/`inf` are words, a value rounding to zero is unsigned. Cases `t1156`
  (finite spellings) and `t1157` (non-finite, subnormal); reference page
  `docs/languages/buchar/reference/text_formatting.md`; registered in
  `tests/packaging/install_set.py` and the stdlib module tree.
- `tests/examples/check_examples.py` passes a third argument, the prefix
  `results/<config>`, and counts every `results/<config>.*` file as that
  config's rather than as an orphan.
- `tests/packaging/image_baseline.txt` gains the module and the 162 figures.
- The queued "fill-reducing ordering" entry, which also said `7-18`, is `7-19`.

## Findings

- **A tick label carries at most six decimals**, so an axis spanning `1e-12`
  reads `0` at every tick. 01 and 04 plot errors in units of their own decade;
  recorded under the plotting follow-ups.
- **A subnormal float literal does not lex** (`1.e-310` is a syntax error);
  `t1157` reaches one by multiplication.
- **A config `expr` applying a transcendental to its formal cannot be called at
  run time**, so 05-08 evaluate one through `fdm_model` column 0 or restate it
  in a `def` - the limit the stdlib notes already record.
- **`t^3` for `t*t*t` is not always free**: in 09's rational model it moved the
  final error beyond rounding, so 09 keeps the product; in 02 and 07 it moved
  only the last printed digit of an error column.
- **Unary minus binds tighter than `^`**, so 08's drive is written
  `-(((t - t0)/dur)^2)`.
- `prefix`, `unit` and `show` are keywords.

## Validation

- `python tests/examples/check_examples.py --build dev`: 55 of 55 examples; the
  PDE subset on Stable: 11 of 11. Re-runs leave all 251 `results/` files
  byte-identical, on Dev, on a Dev rebuilt from HEAD, and on Stable.
- Solution files are byte-identical to the previous ones except for last-digit
  rounding in 02 (error column, `t^3`), 07 (`u^3`) and 08 (`dkap` from `@d`).
  No iteration count, energy, period or summary number changed.
- `python tests/harness/test.py run buchar compile --strategy parity --filter
  t115` on Dev and Stable: 9 of 9, `t1156`/`t1157` included.
- `python tests/docs/validate_agent_docs.py`, `check_stdlib_provenance.py`,
  `install_set.py`, `git diff --check`: clean.

## Remaining risk

- The full BUCHAR harness was not run: no compiler source changed, and the new
  module is imported only by the examples and its own two cases.
- The staged-image audit was not run; the baseline was extended by hand from
  `install_set.py --list`.
- SVG and HTML are `text=auto`, so a CRLF checkout holds different bytes from
  what a run writes; git sees no change, but a site copying files from a
  Windows checkout copies CRLF.
- 10 and 11 are unchanged: they carry no configs, and 11's console holds a
  per-run URL.
