<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-4 - mandelbrot, and a C++ lane held to BUCHAR's guarantees

**Commit:** `b6a71a7a` (2026-10-13)

The fourth phase of `benchmarks/cross_language/`. It adds `mandelbrot`, which
asks what BUCHAR's `complex` compiles to in a hot loop, records it on the
reference machine, and publishes its page through `DOCS/WEB-3`'s pipeline. The
probe found that C++ as written pays for two guarantees BUCHAR does not give,
so the benchmark carries a second C++ lane without them, and the shared driver
and the record learned to keep a lane's own compiler flags. No compiler
source, no canonical language input, no generated product. The specification
sits beside this log as `buchar-benchmark-4.spec.md`.

## The probe

Read from `-O 2` IR and disassembly, on the Dev tree rebuilt at `8bfcfede`:

- **BUCHAR**: `z * z + c` is three `fmul` and four `fadd`/`fsub` - the two
  equal cross products become one product added to itself - and `abs2` is
  inlined to two `fmul` and an `fadd`. No call, no NaN test; the 50-step loop is
  unrolled twice.
- **C++** (`std::complex<double>`, libc++): the same product, then `fcmp uno`
  on each component guarding a `__muldc3` call - C's Annex G recovery - and
  `std::norm` tests both components with `fabs(x) == inf` before squaring.
  `-fcx-limited-range` removes the recovery; no flag removes the `std::norm`
  tests short of `-ffinite-math-only`, which changes far more than BUCHAR's
  contract.
- **Vectorization**: neither IR has a vector type and neither binary a packed
  floating-point instruction. The recommendation's question whether clang or
  BUCHAR's SLP vectorizer packs the complex arithmetic is answered no for both.

Variants of the C++ lane at `n = 4000`, smallest of five: as written 1.58 s,
`-fcx-limited-range` 1.54 s, `std::norm` written out 1.45 s, both 1.39 s;
BUCHAR 1.38 s. Every variant gave the same counts. The guards are the whole
gap.

## The gates

Both resolved by the maintainer; the reasoning is in
`docs/languages/buchar/design_visions_and_plans.md`, *Cross-language
benchmarks*.

- **`DG-BENCHMARK-4-A`: two C++ lanes**, not the recommended flag on the one
  lane. `C++` is the program as written and the baseline; `C++ (unguarded)`
  is `mandelbrot_unguarded.cpp`, built with `-fcx-limited-range` and with the
  squared magnitude written out. The recommendation would have removed the
  smaller guard and left the larger one unexplained.
- **`DG-BENCHMARK-4-B`: two counts**, as recommended - the number of points
  that never escape and the sum of escape iterations, exact - not the
  published bit-packed bitmap.

## `mandelbrot`

An `n x n` grid over `[-1.5, 0.5] x [-1, 1]`, at most 50 iterations, escape at
`|z|^2 > 4` tested as the squared magnitude in every lane. Lanes in BUCHAR, C++
as written, C++ unguarded and Python; NumPy over complex arrays is the
reference row. All five agree exactly at every size: NumPy's complex multiply
fuses nothing. Recorded at 200, 1000 and 4000 on the i5-8350U: BUCHAR runs
0.87-0.88x C++ as written and within 0.4% of C++ unguarded; Python 62x; NumPy
1.8-2.9x.

The first NumPy reference, a temporary per operation over 2^18-point blocks,
ran 14.4 s at `n = 4000`; in-place operations over 2^14-point blocks, 256 KB
per array, run 3.3 s, and that is the recorded reference. A reference row is a
tuned library, so it is tuned as its users would tune it; this is now a
constraint in the campaign specification.

## The driver and the content generator

- `driver.Lane` gains `flags`, the compiler flags a lane was built with beyond
  its language's shared ones; `driver.build_cpp` takes them as
  `extra_flags`; a record keeps them on the lane, only where a lane has any,
  so the format stays 1 and the existing records stay valid unchanged; and
  `--json` lists them as `lane_flags`.
- `generate_content.py`'s provenance table names such a lane beside the shared
  C++ flags: `C++ (unguarded)` - as C++, and `-fcx-limited-range`. A variant
  lane already took its family's hue, dashed and hollow, from its name.
- The method page states the rule: a benchmark may add a C++ lane held to a
  BUCHAR rule, its page says what it changes, its record names the flag, and
  the C++ lane as written stays the baseline.

## Files changed

- `benchmarks/cross_language/mandelbrot/` - `mandelbrot.bu`, `mandelbrot.cpp`,
  `mandelbrot_unguarded.cpp`, `mandelbrot.py`, `mandelbrot_reference.py`,
  `run.py`, `README.md`, `results/i5-8350u.json`, and `content/` (two tables,
  two figures), new.
- `benchmarks/cross_language/driver.py` - a lane's own flags.
- `benchmarks/cross_language/README.md` - the benchmark and its command.
- `benchmarks/generate_content.py` - a lane's own flags in the provenance
  table.
- `docs/languages/buchar/authoring/benchmarks/cross_language/06_mandelbrot_master.md`,
  new, and `00_method_master.md` - the table row and the variant-lane rule;
  the generated `mandelbrot.md`, new, and `method.md`.
- `docs/languages/buchar/design_visions_and_plans.md` - `DG-BENCHMARK-4-A`
  and `DG-BENCHMARK-4-B`.
- `tests/docs/shipped_docs.py` - the page; `tests/docs/render_html_docs.py` -
  the cross-language set's summary names complex arithmetic;
  `tests/packaging/image_baseline.txt` - four paths, by hand as `DOCS/WEB-3`
  added its own.
- `docs/references/development/python_tooling_reference.md` - the driver row
  and a row for `mandelbrot/run.py`.
- `docs/references/phases/buchar-benchmark.md` - status, three constraints,
  the delivered table and the recommendation; the `mandelbrot` entry moved to
  `docs/references/development/logs/buchar-benchmark-4.spec.md`.
- `docs/todo.md` - the campaign's queue entry lists the four that remain.
- `docs/references/development/logs/buchar-benchmark-4.md` - this log.

## Generated files regenerated

`benchmarks/cross_language/mandelbrot/content/` by `generate_content.py`; the
two pages by `render_snippet_docs.py`; `out/docs/phase_index.md`. Untracked:
`out/generated/` for all three languages and the Dev tree, rebuilt first
because its binary predated four merged compiler phases; the Stable tree,
rebuilt for the Stable run; `out/docs/html`.

## Validated

- `mandelbrot/run.py --build dev --record i5-8350u` at 200, 1000 and 4000:
  every lane agreeing with NumPy, exit 0. A fake lane off by one in either
  count is `WRONG`, a crash `FAILED`, a capped lane `SKIPPED`.
- The same on `--build stable`, rebuilt at `8bfcfede`, at 200 and 1000:
  agreeing, exit 0, BUCHAR 0.87-0.88x C++ as written.
- `chudnovsky` (1000 digits), `heat2d` (100), `knucleotide` (100 000),
  `spectralnorm` (100) and `nbody` (1000 steps) on the changed driver, Dev:
  agreeing, exit 0, no record touched.
- Both C++ lanes under `-Wall -Wextra`: no warning.
- `generate_content.py --check`: seven benchmarks current; the other six
  `content/` folders byte-identical.
- `render_snippet_docs.py`, `--check` and `--self-test`;
  `test_render_snippet_docs.py` (4 tests); `render_html_docs.py --self-test`
  (35 assertions) and `--check` (178 pages); `shipped_docs.py`,
  `check_doc_closure.py` and `check_shipped_commands.py` (76 shipped pages),
  `scan_doc_constructs.py`, `check_license_headers.py`: pass.
- `check_rendered_image.py --stage` after a fresh render: 80 pages, every
  reference resolves.
- `web_export.py --build dev` into `local/tmp/benchmark4/web-export/`: 787
  files, the page, its two figures and its Markdown among them.
  `check_release_current.py` against it: 17 exported figures equal their
  content, and a one-byte edit to `mandelbrot/ratio.svg` is caught; every
  record fails as made from a dirty tree and the release-record checks fail
  because no release was cut, as in `DOCS/WEB-4`.
- Headless Edge screenshots of the rendered page at 1280 px, light and dark,
  under `local/tmp/benchmark4/shots/`: both figures legible, the unguarded
  lane drawn dashed and hollow in C++'s hue.
- `validate_agent_docs.py`, `generate_phase_index.py`, `git diff --check`.

No harness run is owed: no compiler, generator or language input changed.

## Remaining risk

- The record was made from a dirty tree, as every existing record was; all are
  re-made from a clean tree at the release (DG-WEB-3-C), and
  `check_release_current.py` refuses them until then.
- The variant timings above are from the probe, not from a record, so they
  stay in the README and this log and are not on the published page.
- Why `std::norm`'s tests cost about three times the recovery's is not
  established; both are branches that never go the other way.
- A phone-width capture clips the text, but headless Edge clips an existing
  page the same way, so it is the capture's minimum window width, not a
  layout regression.
