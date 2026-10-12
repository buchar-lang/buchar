<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-3 - benchmark pages: the pipeline, and the cross-language set

Specification. Queue entry: `docs/todo.md`. Benchmark rules:
`docs/references/phases/buchar-benchmark.md`, *What every benchmark keeps*.

## Why

Five cross-language benchmarks are delivered, and none of their results exists
as data. Each README carries a hand-written *First results* table for one
machine at one commit. `driver.py --json` writes a run's results, but nothing
keeps them, draws them, or turns them into a page. `buchar-lang.org` shows
benchmarks as graphical material, and only from pages this repository exports
(DG-WEB-1-I). The example pages are the precedent: a master, directives over
tracked results, `render_snippet_docs.py`, the HTML corpus, the export.

## What the phase builds

1. **Recording.**
   - `driver.py` gains `--record <machine>`, writing
     `benchmarks/<set>/<name>/results/<machine>.json` (tracked).
   - Each file carries the run's results and its provenance:
     - the commit and dirty state;
     - the build tree, and BUCHAR's and the C++ compiler's versions and
       flags;
     - Python's version, and NumPy's where a reference needs it;
     - the CPU and the OS, the date, the trials, the sizes.
   - Timing cannot be reproduced byte for byte, as the examples' results are,
     so the record is the reproducible artefact, not the run.
   - Each `run.py` passes the option through.
2. **`benchmarks/generate_content.py`.**
   - It reads the records and writes each benchmark's figures (SVG) and tables
     (Markdown fragments) to `benchmarks/<set>/<name>/content/` (tracked).
   - The output is byte-deterministic from the records.
   - `--check` regenerates and compares, as `render_snippet_docs.py --check`
     does.
   - The first figures, per benchmark:
     - time relative to C++ per lane and size, with the reference row drawn
       apart and never ranked;
     - seconds against size, on log-log axes;
     - for `heat2d`, the units lane beside the plain one - the cost of
       checked dimensions, which is none.
3. **Masters.**
   - They live at
     `docs/languages/buchar/authoring/benchmarks/<set>/<nn>_<name>_master.md`
     and generate `docs/languages/buchar/benchmarks/<set>/<name>.md`.
   - `render_snippet_docs.py` gains a benchmark source kind beside the example
     kind (DG-WEB-1-K): `benchmark-source {"lane": ...}`,
     `benchmark-table {"file": ...}`, `benchmark-figure {"file": ...,
     "caption": ...}` and `benchmark-provenance {}`.
   - `--self-test` runs the refusals: a missing record, stale content, an
     unknown lane.
4. **Pages.**
   - `render_html_docs.py` renders them, with a benchmarks index generated as
     the examples index is, and a sidebar group.
   - SVG is embedded as example figures are.
5. **The README tables** are replaced by a link to the page, so each number
   has one source.
6. **The export** carries the pages, per DG-WEB-3-A, and
   `check_release_current.py` compares records and content as it compares
   example bundles.

## Gate DG-WEB-3-A - where benchmark pages live

| Option | Shape | Trade-off |
| --- | --- | --- |
| A1 | Pages in the shipped corpus, figures embedded | Offline and on the site alike (DG-WEB-1-B, B1). Nothing new in the export, and nothing to change in the site's build. Class Q only if the install set lists pages one by one |
| A2 | A web-only export section, `benchmarks/` | The installer stays smaller. It breaks B1, and the site's build must publish a new section |
| A3 | Records and figures only, pages written by the site | The site would render facts about the compiler, which DG-WEB-1-I gives to this repository |

**Recommendation: A1.**

## Gate DG-WEB-3-B - what draws the figures

| Option | Tool | Trade-off |
| --- | --- | --- |
| F1 | A small standard-library SVG writer in `generate_content.py`, styled from `docs.css`'s palette, light and dark | Deterministic by construction and nothing to install; it draws only the few chart kinds needed |
| F2 | matplotlib, pinned in the documentation Python environment | Every chart kind. A heavy dependency, styling foreign to `docs.css`, and SVG output that must be made deterministic by hand |
| F3 | BUCHAR's own `io.plot` | Dogfooding, as the examples do. Bar charts are an unowned plotting follow-up, and a figure about the compiler would be drawn by the compiler under test |

**Recommendation: F1**, with F3 reconsidered when `io.plot` gains bar charts.

## Gate DG-WEB-3-C - whose machine, and when

| Option | Policy | Trade-off |
| --- | --- | --- |
| R1 | One reference machine; records re-made at each release as a step of the release routine; every page states machine, commit and date | One comparable series. The figures are a release old at most |
| R2 | Several machines side by side | Shows spread. More to record, and more to explain |
| R3 | Re-recorded whenever a benchmark changes | Always current. A recording per change, on the slow machine too |

**Recommendation: R1.** `check_release_current.py` refuses a release export
whose record is older than the last change to that benchmark's sources.

## Gate DG-WEB-3-D - where the method is stated

**Recommendation:** one generated *Method* page from
`benchmarks/cross_language/README.md`'s conventions - one program per lane,
the smallest of `--trials`, a reference row never ranked, `-ffp-contract=off`
- and per-benchmark notes in each master. The alternative, the method
repeated on every page, drifts.

## Constraints

- Work files under `local/tmp/benchmarks/`, as now.
- One export describes one tree.
- The benchmarks carry no exclusion class.
- Benchmarks specified but not yet built (`BENCHMARK-4` and after) join by
  adding a master once their records exist.

## Validation

`generate_content.py --check`, `render_snippet_docs.py --check --self-test`,
`render_html_docs.py --check`, the documentation validator,
`check_release_current.py`, and a fresh export imported by `buchar-lang`.
