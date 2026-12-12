<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-8 - symbolic_jacobian, a derivative that costs nothing at run time

**Commit:** `ae08bb22` (2026-10-13)

The eighth phase of `benchmarks/cross_language/`, and the last of the set
offered when `BENCHMARK-2` was planned. It adds `symbolic_jacobian`: Newton's
method for Burden and Faires' three-unknown system from every point of a
`side^3` lattice, with two BUCHAR lanes - one whose residual and Jacobian come
from one `expr` and `@d`, one that writes both out - beside C++ and Python. It
records the benchmark on the reference machine and publishes its page through
`DOCS/WEB-3`'s pipeline. The maintainer resolved `DG-BENCHMARK-8-A` as
recommended, (a): the C++ lane as the oracle, held to the published root. No
compiler source, no canonical language input, no generated product, no change
to the driver. `generate_content.py` gained one `PAIRS` entry. The
specification sits beside this log as `buchar-benchmark-8.spec.md`.

## `symbolic_jacobian`

On the Dev tree at `115af783`, whose compiler sources are those of `6d711abd`.
Every lane runs one program: a residual, a Jacobian, Gaussian elimination with
partial pivoting into an `array[float, 3, 3]`, and Newton moving to `x - d`
where `J d = F` - the same arithmetic as the specification's `J d = -F`,
because elimination is exactly sign-symmetric in its right-hand side, without
negating `F`. A start diverges after leaving `[-10, 10]^3` or on an exactly
zero pivot, and converges when every `|d_i| < 10^-12`. Both BUCHAR lanes
compiled as written; the symbolic one, as the probe found, through
`@part(@part(J(x, y, z), r), c)`, and with its residual through
`@part(F(x, y, z), r)`, so the system is written once.

One addition to the specification: each program also prints the root it
reaches from the textbook's start `(0.1, 0.1, -0.1)`, outside the timed
trials. The lattice's count and sum have no published value, so without it
the oracle would have had nothing published to be held to; `run.py`'s
`validate_reference` requires `(1/2, 0, -pi/6)` to `2 x 10^-9`. The check is
the count exactly, the sum to a relative 1e-9, and each root component to one
unit of `10^-9`, a truncation's reach.

All four lanes agree exactly at every size, the count included, so the
specification's fallback to a count tolerance was not needed. The symbolic
lane's residual multiplies `81 * ((y + 0.1)^2)` where the others multiply
`(81 * (y + 0.1)) * (y + 0.1)`, and Newton absorbs the last-bit difference.
Converged: 10 573, 103 023 and 986 150 starts at 22, 47 and 100 (99.3%,
99.2%, 98.6%), each to the published root or to
`(0.498144685, -0.199605896, -0.528825978)` - at 100, 516 821 and 469 329.

Recorded at 22, 47 and 100 on the i5-8350U: the derived lane 1.11x, 1.07x and
1.16x C++, the hand-written lane 1.12x, 1.07x and 1.13x, Python 89x and 94x.

## The derived Jacobian against the hand-written one

The probe's prediction holds. In `-O 2` IR, `solve` and `lattice` are
identical in the two lanes; `residual` and `jacobian` differ only in negation -
`fneg` from `@d`, `fsub 0.0, x` from the hand-written `-x * y`
(`BUCLE/LOWER-3`) - and in the residual's association of the square above.
Each `jacobian` calls `sin`, `cos` and `exp` once; LLVM merges the derived
form's two `sin(y*z)`. Inlined into `newton`, both lanes call each of the
three twice per step, as C++ does: `exp` may set `errno`, so the residual's
`e^(-xy)` and the Jacobian's stay two calls in every compiled lane.

The pair's times are noise. Over six rounds at `side = 100`, smallest of three
trials, the derived lane ran 0.98x to 1.02x the hand-written one, plus one
round at 0.92x while the machine was loaded. The record's 1.026x at 100 is the
band's edge; the page and the README say so.

## The gap to C++

Both BUCHAR lanes take about 1.11x C++ at `side = 100`. Smallest of five
trials, three rounds each:

| Variant | seconds |
| --- | ---: |
| C++, the lane | 0.58-0.61 |
| BUCHAR, the lane (either) | 0.65-0.66 |
| BUCHAR's IR, codegen only by clang | 0.65-0.67 |
| BUCHAR's IR, user functions `internal`, rebuilt by clang | 0.61-0.64 |
| BUCHAR, `--lto=full` | 0.61-0.64 |

- **Linkage, about half**: `solve` stays a call from `newton`, so the matrix
  and vectors stay in memory across it; C++ inlines all of it. This is
  `BUCLE/OPT-6`'s finding, which `dijkstra` measured; its `docs/todo.md`
  entry now cites this benchmark too, and names both to re-record. No new
  phase.
- **The rest, about 5%, unattributed.** Codegen alone reproduces the lane's
  time. Inlined, BUCHAR's `solve` is fully unrolled where clang keeps the
  elimination's outer loop rolled, but the C++ lane with its `solve` loops
  forced to `unroll(full)` ran faster than the lane (0.58-0.60 against
  0.63-0.64 in the same, busier, rounds), so the shape is not the cost.

## Delivered

- `benchmarks/cross_language/symbolic_jacobian/`: `jacobian.py`,
  `jacobian_symbolic.bu`, `jacobian_hand.bu`, `jacobian.cpp`, `run.py`,
  `README.md`, `results/i5-8350u.json`, `content/` (five files, `symbolic.svg`
  the pair).
- `benchmarks/generate_content.py`: the `PAIRS` entry, and its docstring.
- The page: `11_symbolic_jacobian_master.md`, rendered to
  `docs/languages/buchar/benchmarks/cross_language/symbolic_jacobian.md`.
- Registration: the method table, the directory README's table and commands,
  `shipped_docs.py`, five `image_baseline.txt` paths, a
  `python_tooling_reference.md` row, and "derivatives taken while compiling"
  in `render_html_docs.py`'s set summary.
- Records: `DG-BENCHMARK-8-A` in `design_visions_and_plans.md`; the campaign
  file's status, three constraints, delivered row and recommendation, its
  `Specified` section moved here as the spec; `docs/todo.md`'s campaign entry
  and its gate-table row removed, no benchmark phase being open, and the
  evidence added to `BUCLE/OPT-6`. `sync_log_metadata.py` set `BENCHMARK-7`'s
  log to `115af783`.

## Validation

- `run.py --build dev --record i5-8350u` at 22, 47, 100: every lane equal to
  the C++ oracle, the oracle's textbook root the published one, exit 0.
- `--build stable --sides 22,47`: agreeing, exit 0. Its hand-written lane read
  1.41x at 47 while the documentation checks ran beside it; both trees emit
  byte-identical IR for both BUCHAR lanes, and re-timed alone it read
  1.03-1.16x.
- `jacobian.cpp` under `-Wall -Wextra`: no warning.
- `run.py`'s check rejects a count off by one and a root off by two units, and
  accepts one unit; `validate_reference` rejects a root off by `5 x 10^-9`.
- `generate_content.py --check` (every other benchmark's content
  byte-identical); `render_snippet_docs.py`, `--check`, `--self-test`;
  `test_render_snippet_docs.py` (4 tests); `render_html_docs.py --self-test`
  (35 assertions), a render (203 files) and `--check` (199 pages);
  `shipped_docs.py` (81 pages), `scan_doc_constructs.py`,
  `check_doc_closure.py`, `check_shipped_commands.py`,
  `check_license_headers.py`: pass.
- `check_rendered_image.py --stage` after the fresh render: 85 pages, every
  reference resolves.
- `web_export.py --build dev` into `local/tmp/benchmark8/web-export/`: 808
  files. `check_release_current.py`: the export matches its manifest, 28
  exported figures equal their content, and a one-byte edit to
  `symbolic_jacobian/ratio.svg` is caught by both; the record, release and
  editor-download checks fail as in `BENCHMARK-7`, for a dirty tree and no
  release.
- Headless Edge screenshots at 1280 px, light and dark, under
  `local/tmp/benchmark8/shots/`: tables and figures legible.
- `validate_agent_docs.py`, `generate_phase_index.py`, `git diff --check`.

No harness run is owed: no compiler, generator or language input changed.

## Remaining risk

- The pair figure's 1.03x at `side = 100` is one draw from a 0.98-1.02x band,
  stated on the page rather than re-recorded.
- The linkage attribution comes from editing the lane's IR and from
  `--lto=full`, not from a fixed compiler; the remaining 5% is unexplained.
- The textbook-root tokens are an addition to the specification's answer.
- The two BUCHAR lanes still differ by `BUCLE/LOWER-3`'s negation; once it
  lands, they differ only in the residual's association.
- Probe sources are untracked under `local/playground/buchar/bench8/` and
  `local/tmp/benchmarks/symbolic_jacobian/`.
