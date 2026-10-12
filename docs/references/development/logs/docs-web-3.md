<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-3 - benchmark pages: the pipeline, and the cross-language set

**Commit:** `179a7d6a` (2026-10-12)

The five cross-language benchmarks had results only as hand-written *First
results* tables, one machine at one commit each, and `driver.py --json` wrote
a run nobody kept. They now have records, figures and pages: a run is kept as
a tracked record with its provenance, `benchmarks/generate_content.py` draws
each benchmark's figures and tables from its record, and six generated pages -
one per benchmark and a method page - ship in the documentation and reach the
web export. All four gates were resolved with the maintainer before anything
was built, each as its specification recommended, and are recorded in
`docs/visions.md`: `DG-WEB-3-A` **A1**, with the figures copied by the renderer;
`-B` **F1**; `-C` **R1**, with this phase's recording machine as the reference;
`-D` one generated method page. The specification is beside this log as
`docs-web-3.spec.md`.

## What changed

- **Recording.** `driver.py` gains `--record <machine>`, a `Sweep` result and a
  `source` on each `Lane`; it writes
  `benchmarks/cross_language/<name>/results/<machine>.json` with the commit,
  the dirty state (records and content excluded, so recording one benchmark
  does not dirty the next), the tree, `bucle version`'s release and LLVM, the
  C++ compiler's version and flags, Python and NumPy, the CPU's model name, the
  OS, the date, the trials and the sizes. A run with a failed or wrong lane is
  never recorded. Every path in a record is relative. Each `run.py` names its
  lanes' sources and passes the benchmark folder, and NumPy where its
  reference needs it.
- **`benchmarks/generate_content.py`**, new. From each record it writes
  `content/results.md`, `content/provenance.md`, `content/ratio.svg` and
  `content/seconds.svg`, and for `heat2d` `content/units.svg`; `--check`
  regenerates in memory and reports missing, stale and unexpected files. A
  benchmark with two records, a record of another format, and a lane with no
  colour are refused.
- **`tests/docs/render_snippet_docs.py`** gains the benchmark kind:
  `benchmark-source`, `-table`, `-figure` and `-provenance`, bound by a header
  `benchmark`, under the same rule as the example kind that a page renders
  below `benchmarks/` exactly when its master is under `authoring/benchmarks/`.
  The method master has no `benchmark` and may use none of them. `--self-test`
  gains twelve controls, among them the three the specification names - a
  missing record, stale content, an unknown lane.
- **Masters and pages.** Six masters under
  `docs/languages/buchar/authoring/benchmarks/cross_language/` generate
  `docs/languages/buchar/benchmarks/cross_language/{method,chudnovsky,heat2d,knucleotide,nbody,spectralnorm}.md`.
- **`tests/docs/shipped_docs.py`** lists the six pages with one reason, and
  holds `BENCHMARK_SETS` and `benchmark_figure_destination`, the one rule for
  where a figure lands in the rendered tree.
- **`tests/docs/render_html_docs.py`** copies each referenced figure beside its
  page, adds a *Benchmarks* sidebar group and a generated
  `languages/buchar/benchmarks/index.html`, and lists the set on the
  documentation index. `--self-test` gains three assertions.
- **`tests/packaging/check_release_current.py`** gains `check_benchmarks`: a
  record made from a dirty tree, one older than a change to its benchmark's
  sources or `driver.py`, or one whose content is stale fails, and so does an
  exported figure that differs from its content.
- **READMEs.** Each benchmark's *First results* table, and `spectralnorm`'s
  *After the shift* table, became a link to its page. Paragraphs that only
  described those runs went with them; `chudnovsky`'s gap analysis now says it
  was made at `a083665a` and that its three defects have landed.
  `cross_language/README.md` states the rules by linking the method page, and
  documents `--record` and the record-to-page workflow.
- **Documentation.** `DG-INSTALL-1-H` amended in `buchar-install.md`;
  `installer_from_scratch.md` records the benchmarks before step 1, gates on
  `generate_content.py --check` in step 4 and lists the new check in step 10;
  `buchar-benchmark.md` gains the record rule; `docs/languages/buchar/readme.md`
  lists the benchmarks; `image_baseline.txt` gains 24 paths by hand.
- **`docs-web-6.md`'s Commit line** was repaired from `pending` to `65e42353`
  by `sync_log_metadata.py`, which the validator required.

## Decisions taken without a gate

- **The lane palette** is BUCHAR orange, C++ blue and Python teal, which pass
  the dataviz palette validator's all-pairs colour-vision checks on both of
  `docs.css`'s grounds. No fourth hue passed beside them in dark mode, so a
  variant lane - `BUCHAR (units)` - takes its family's hue, dashed and hollow,
  and every bar carries its lane's name.
- **Bars grow from C++'s line** on the logarithmic axis, right when slower and
  left when faster, so a bar's length is the ratio's logarithm and no
  arbitrary baseline is drawn. The axis floor is padded so a left-hand label
  cannot reach the row labels.
- **`chudnovsky`'s page shows no source**: its BUCHAR lane is 456 lines of
  bignum whose comments cite internal phase codes. The other pages show their
  BUCHAR lane, banner removed.
- **Claims on the pages were checked against the compiler at this commit**,
  not copied from the READMEs: `heat2d`'s `step` and `simulate` compile to the
  same optimised IR in both BUCHAR lanes once value names are canonicalised
  (`initialise` and `main` do not, so the page names only the two); `nbody`'s
  `advance` calls nothing but `llvm.sqrt.f64` and holds 55 `<2 x double>`
  operations; `spectralnorm`'s `eval_a` is inlined into both products with an
  `ashr` and no `sdiv`. Profile shares and variant timings from the READMEs
  were not repeated.

## The recorded results

Recorded with the Dev tree on an Intel Core i5-8350U, Windows 10, smallest of
three trials, every lane agreeing. Relative to C++: `chudnovsky` 1.12-1.36x,
`heat2d` 1.04-1.26x (the units lane 1.02-1.06x), `knucleotide` 2.6-2.7x,
`nbody` 0.96-1.03x, `spectralnorm` 1.22-1.82x. Against the README tables
these replace, `chudnovsky` fell from about 7x, `heat2d` from 2-5x and `nbody`
from 1.2-1.3x, after `BUCHAR/6-2` to `6-8` and `BUCLE/OPT-2`; `knucleotide`
and `spectralnorm` moved little.

## Validated

- `generate_content.py` then `--check`: five benchmarks, 21 files, current.
- `render_snippet_docs.py --check` and `--self-test`: every control behaved;
  `test_render_snippet_docs` (4 tests) passes.
- `render_html_docs.py --self-test` (35 assertions) and `--check` (166 files)
  under `out/venv-docs`; a full render wrote 170 files.
- `shipped_docs.py` (73 pages), `check_doc_closure.py`,
  `check_shipped_commands.py`, `scan_doc_constructs.py`: pass.
- `check_rendered_image.py --stage`: 77 pages, every reference resolves.
- `web_export.py --build stable` into `local/tmp/benchmarks/web-export/`: 775
  files, the benchmark pages and 11 figures among them; `check_benchmarks`
  against it: the 11 figures equal their content, a one-byte edit is caught.
  Its record check fails all five records as made from a dirty tree, as R1
  intends; the source-change test was exercised against `nbody.bu`'s last
  change and an unknown commit.
- Headless Edge screenshots at 1280 px, light and dark, of the `heat2d` page
  and of the figures, under `local/tmp/benchmarks/shots/`.
- `validate_agent_docs.py` and `git diff --check`.

## Remaining risk

- **The records are dirty Dev-tree records** made in this uncommitted
  worktree, so `check_release_current.py` refuses every one until the release
  routine records again on the Stable tree from a clean commit. That is R1's
  design, and the first release pays it.
- **The site import was not made.** `buchar-lang` is another repository; its
  importer runs there, under its policy.
- **`check_license_headers.py` reports the moved specification** at its old
  path until the move is staged, because Git's index still lists it.
- **The figures are licensed by directory**, Apache-2.0 WITH LLVM-exception,
  where an example's results are CC-BY-4.0 by `DG-LICENCE-I`. Whether
  published benchmark figures should be CC-BY-4.0 too is a licence question
  this phase did not decide; an SVG outside `examples/` is exempt from the
  header check either way.
- **The image baseline was edited, not regenerated**, and no image was
  staged for `check_install_image.py`.
- **A figure is 720 px wide**, as an example figure is, and no narrow-width
  screenshot was taken.
- **The pages' verified claims will move** with the compiler, and nothing
  checks them; whoever changes the lowering of those loops owes the page an
  edit.
