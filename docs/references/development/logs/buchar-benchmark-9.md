<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-9 - every benchmark re-recorded on a new reference machine

**Commit:** `0bf32550` (2026-10-21)

The maintainer moved the reference machine (DG-WEB-3-C, R1) to an Intel Core
Ultra 5 238V, record name `ultra5-238v`. Until now the twelve records came from
two machines, `i5-8350u` and `i7-10700`, every one of them made from a dirty
worktree, so `check_release_current.py` refused them all. Every benchmark is
recorded again here, from a clean tree at `fe780b94` with the Stable tree,
and the old records are removed, because `generate_content.py` refuses a
benchmark that holds two.

## Ten trials

The first pass used the default three trials. A second, unrecorded pass moved
several ratios to C++ by 13 to 37 percent: `heat2d` 300 (units) from 0.98x to
1.55x, `chudnovsky` 1 000 from 1.06x to 0.80x, `interpreter` 10 000 from 1.31x
to 1.03x. With `--trials 10`, two independent runs of `heat2d`, `chudnovsky`
and `dijkstra` agreed to within about 3 percent. The three-trial record had
also landed off the stable value at sizes the noise does not explain away:
`dijkstra` 500 at 1.02x against a steady 1.17x. The maintainer chose ten
trials for every cross-language record. The cross-language README, the release
recipes and the tooling sheets now pass `--trials 10` and name `ultra5-238v`.
`linear_solve` keeps its own recipe options and smallest of 7.

The method page needs no change: it says the computation is repeated several
times and the smallest is reported, and the generated table states the count.

## What the new machine changed in the prose

Every master's interpretive sentence was checked against the new tables.
Those the records contradict were rewritten; those that still hold, and the
explanations of where time goes, were left alone.

- **Pure Python is relatively faster here.** `nbody` about 80x C++ (was over
  100x), `interpreter` about 65x (over 100x), `dijkstra` about 20x (30 to
  40x), `symbolic_jacobian` 40 to 45x (70 to 75x). The record names Python's
  version.
- **`dijkstra`**: BUCHAR about 1.2x C++, where the caption said one and a
  quarter.
- **`lu`**: at `n = 100` BUCHAR is 1.16x C++ on a 36 µs trial, not a few
  percent behind; the sentence now names no figure.
- **`mandelbrot`**: BUCHAR and the unguarded C++ lane are 2 to 2.5 percent
  apart, so *within a percent* became *within a few percent*.
- **`matmul`**: at `n = 1000` the operator lane is 1.02x C++ and 5 percent
  behind the BUCHAR loop, so the caption and the operator sentence no longer
  say *as fast or faster at every n*.
- **`symbolic_jacobian`**: the derived lane takes about nine tenths of C++'s
  time and the hand-written lane about a twentieth less, where the page said
  C++'s time and a tenth.
- **`linear_solve`**: native LU at the largest size is about four times
  SuperLU's time (853 ms against 206 ms), not an order of magnitude. The
  Cholesky, accuracy and `cg` statements still hold.

## Files changed

- `benchmarks/*/*/results/`: twelve `ultra5-238v.json` added; the six
  `i5-8350u.json` and five `i7-10700.json` cross-language records and
  `linear_solve`'s `i5-8350u.json` removed.
- `benchmarks/*/*/content/`: drawn again from the new records.
- `docs/languages/buchar/authoring/benchmarks/`: the masters of `nbody`,
  `mandelbrot`, `interpreter`, `matmul`, `lu`, `dijkstra`,
  `symbolic_jacobian` and `linear_solve`, as above.
- `docs/languages/buchar/benchmarks/`: the twelve pages, regenerated.
- `benchmarks/cross_language/README.md`: records are made with ten trials,
  and why.
- `docs/references/development/installer_from_scratch.md`,
  `python_tooling_at_situations.md`, `python_tooling_reference.md`,
  `tooling/tooling_00_index.md`, `tooling_07_...`, `tooling_08_...`,
  `tooling_11_...`: `--trials 10` and `ultra5-238v`.
- This log.

## Generated files regenerated

`benchmarks/*/*/content/` by `generate_content.py`; the benchmark pages by
`render_snippet_docs.py`; `out/docs/phase_index.md`.

## Validated

- Every record: `dirty: false`, commit `fe780b94`, CPU `Intel(R) Core(TM)
  Ultra 5 238V`; the cross-language ones with 10 trials. `linear_solve` holds
  the same 28 lanes as before, oneMKL and SuperLU included. On AC power, in
  Windows' *Best performance* power mode (the overlay on the Balanced plan),
  Python 3.15 with NumPy 2.5.4.
- `generate_content.py --check`, `render_snippet_docs.py --check` and
  `render_html_docs.py --check` (521 pages): clean.
- `check_doc_closure.py`: every reference in 241 shipped pages resolves.
- `git diff --check`: clean. `validate_agent_docs.py` reports one stale
  phase-log hash, in `other-eol-1.md`, which arrived with `integration`; this
  phase does not touch that log.

## Remaining risk

- **Small sizes are still the noisiest.** At ten trials `interpreter` 10 000
  showed one 1.16x run among 1.02x ones, and `lu` 100 and `chudnovsky` 1 000
  are trials of tens to hundreds of microseconds. The large sizes are steady.
- **Measurements quoted outside the records are another machine's.**
  `dijkstra`'s *a quarter of C++'s time is bounds checking* comes from the C++
  variants in its README, timed on the i5-8350U and i7-10700; here BUCHAR is
  1.17x C++, below that variant's 1.25x. It was not measured again. The
  READMEs' historical figures name their machines and were left as they are.
- **The records are of `fe780b94`.** A benchmark source changed before the
  release commit makes its record stale for `check_release_current.py`.
- **No `docs/todo.md` entry.** Any edit outside `results/` and `content/`
  makes a record dirty, so the phase recorded first and wrote its tracking
  after.
