<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-4 - benchmark pages for BUCHAR's own benchmarks

**Commit:** `72c120c5` (2026-10-12)

`benchmarks/buchar/linear_solve/` measured BUCHAR's solvers against one
another, but had no record and no page; its README carried one run's numbers
as prose, and one of its explanations had gone stale. It is now the second set,
`buchar`, on `DOCS/WEB-3`'s pipeline: a record of all three modes, figures and
tables drawn from it, and two generated pages - the set's method page and the
benchmark's own. `DG-WEB-4-A` was resolved with the maintainer before anything
was built, as **K2**, and the page split as a method page plus one page with a
section per mode; both are recorded in `docs/visions.md`. The specification is
beside this log as `docs-web-4.spec.md`.

## What changed

- **`run.py --record <machine>`** runs speed, accuracy and quality in one
  invocation and writes `results/<machine>.json` in WEB-3's record format -
  `format` 1, `provenance`, `lanes`, `results` - with `results` keyed by mode.
  It borrows `driver.py`'s provenance helpers rather than restating them.
  Each external backend's provenance holds the name and version its own ABI
  table reports, read with `ctypes` from the library the run loaded - for
  oneMKL the staged Intel runtime, not the SDK - its licence, and `optional`,
  true where BUCHAR does not ship the library. A run with a failed lane is
  never recorded; `--record` refuses `--mode`, `--lanes` and `--repeats`.
- **`run.py --max-iterations`**: accuracy mode's iteration cap, separate from
  the pinned count, because one value cannot be both 50 pinned iterations and
  a cap `cg` reaches at k = 160. `seconds_per_unit` is now set in speed mode
  only; in accuracy mode it had been the whole solve divided by the cap.
- **`benchmarks/generate_content.py`** gains the solver kind, selected by
  `SOLVER_BENCHMARKS`: `speed.md`, `accuracy.md`, `quality.md`,
  `provenance.md`, and four figures - `iterative.svg` (small multiples, time
  per iteration against unknowns, a panel per method), `direct.svg`
  (factorisation and solve against unknowns, a line per backend), and
  `accuracy.svg` and `quality.svg` (dot plots at the largest size). Hue is the
  backend in every figure, from the three slots WEB-3 validated; the problem is
  the variant stroke. Dots, not bars, because a log axis of seconds or
  residual has no meaningful bar baseline. `svg()` takes the style, so the
  cross-language figures are byte-identical.
- **Masters and pages.** `docs/languages/buchar/authoring/benchmarks/buchar/`
  holds `00_method_master.md` and `01_linear_solve_master.md`, generating
  `docs/languages/buchar/benchmarks/buchar/{method,linear_solve}.md`. The page
  shows no source: the programs are harness drivers whose comments cite
  internal phase codes, `chudnovsky`'s precedent.
- **`render_snippet_docs.py`**: a `benchmark-source` naming a lane with no
  source is refused rather than raising `KeyError`. The self-test's *no
  record* control used `linear_solve`, which now has one; it makes a transient
  unrecorded benchmark instead, and a control accepts the recorded solver
  benchmark.
- **`shipped_docs.py`** lists the two pages with their own reason, and
  `BENCHMARK_SETS` gains `buchar`; **`render_html_docs.py`** gains its title.
  `check_release_current.py` needed no change: it walks every recorded
  benchmark, and its source rule names `benchmarks/buchar/driver.py`, which
  does not exist and which `git log` accepts.
- **Documentation.** The README's *Reading the results* became *Recorded
  results and their page*. That section quoted one run, and blamed the native
  LU's growth on a fill-reducing ordering the native solver "does not yet
  have"; the runtime's shared analysis now builds one, so the claim went with
  the numbers, and the page states measurements only. The README, the tooling
  reference and `installer_from_scratch.md` give the recording command;
  `buchar-install.md`'s DG-INSTALL-1-H amendment names the second set;
  `docs/languages/buchar/readme.md` lists it; `image_baseline.txt` gains eight
  paths by hand.

## The recorded results

Recorded with the Dev tree on the WEB-3 reference machine, an Intel Core
i5-8350U under Windows 10, at k = 20, 40, 80, 160 (n = 400 to 25 600), the
smallest of seven trials, 50 pinned iterations, a cap of 2 000 to reach a
relative 1e-8, oneMKL staged: 540 rows, none failed. At n = 25 600 a native LU
factorisation and solve takes 2.25 s against SuperLU's 163 ms and oneMKL's
248 ms, while native Cholesky is ahead of oneMKL's up to n = 6 400 and
1.7-1.9x behind it at the largest size. To the tolerance, `cg` beats `iccg` at
every size although `iccg` needs 35-41 % of its iterations, and from n = 1 600
`cg` is the fastest solver on the Laplacian, direct ones included. `jacobi`,
`lsqr` and `lsmr` do not converge within the cap on the larger Laplacian
problems. Every direct residual is at most 1.1e-14. The page's prose was
checked against this record and is worded so that re-recording does not
falsify it by noise.

## Validated

- `run.py --record` refuses `--mode`, `--lanes` and `--repeats`; a smoke record
  at k = 20 read both providers' names and versions from their DLLs before the
  full record was made.
- `generate_content.py` then `--check`: six benchmarks, current; the five
  cross-language `content/` folders are byte-identical to `8705e1a1`'s.
- `render_snippet_docs.py`, `--check` and `--self-test`: every control
  behaved, the transient unrecorded benchmark among them, and it left nothing
  behind; `test_render_snippet_docs.py` (4 tests) passes.
- `shipped_docs.py` (75 pages), `check_doc_closure.py`,
  `check_shipped_commands.py`, `scan_doc_constructs.py`: pass.
- `render_html_docs.py --self-test` (35 assertions) and `--check` (174 pages)
  under `out/venv-docs`; a full render wrote 178 files, the set's two pages and
  four figures among them, and both indexes list *BUCHAR against itself*.
- `check_rendered_image.py --stage`: 79 pages, every reference resolves.
- `web_export.py --build stable` into `local/tmp/benchmarks/web-export4/`: 783
  files. `check_release_current.py` against it: 15 exported figures equal
  their content, and a one-byte edit to `quality.svg` is caught; every record,
  this one included, fails as made from a dirty tree, as R1 intends, and the
  release-record checks fail because no release was cut.
  `benchmark_sources_changed` names `1667ad14` for a record made before
  `run.py`'s last change and nothing for one at HEAD.
- The palette validator passes the three backend hues all-pairs on both of
  `docs.css`'s grounds. Headless Edge screenshots of the four figures, light
  and on the dark ground, and of the rendered page at 1280 px, are under
  `local/tmp/benchmarks/shots4/`; the clipped last tick label they showed in
  the rightmost panels was fixed.
- `validate_agent_docs.py` once `sync_log_metadata.py` had repaired
  `docs-web-3.md`'s Commit line from `pending` to `8705e1a1`;
  `generate_phase_index.py`; `git diff --check`. `check_license_headers.py`
  reports one problem, the moved specification at its old path, because Git's
  index still lists it there; it clears when the move is staged.

## Remaining risk

- **The record is a dirty Dev-tree record** made in this uncommitted worktree,
  so `check_release_current.py` refuses it until the release routine records
  again on the Stable tree from a clean commit, as it does WEB-3's five.
- **Recording needs oneMKL to stay K2.** A reference machine without Intel's
  SDK records without the oneMKL lane; the figures and tables then simply
  lack it, but the page's prose and the method page still name it.
- **The page's prose states comparisons, not numbers**, and nothing checks them
  against a new record. Whoever re-records owes the page a read: in this one,
  native Cholesky was overtaken by oneMKL only at the largest size.
- **`driver.py` changes do not invalidate this record.** `run.py` takes only
  provenance helpers from it, which do not change what is measured; the source
  rule names `benchmarks/buchar/driver.py`, which does not exist.
- **The rendered pages overflow a 390 px viewport**, but so does every page,
  one without figures included: the shared layout's, not this phase's, and not
  changed here.
- **`linear_solve/README.md` still has a broken sentence** in *Backends*
  ("chosen at run time by" runs into a bold heading); it predates this phase
  and was left alone.
