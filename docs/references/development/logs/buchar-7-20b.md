<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-20B - licence notices in plot output, CC-BY-4.0 for example results

**Commit:** `b362098f` (2026-10-01)

Follows [BUCHAR/7-20](buchar-7-20.md). `check_license_headers.py` failed on
47 untagged files under `examples/buchar/**/results/`: 40 HTML pages and films,
1 PDF, 2 CSV and 4 `.bud`. The 236 SVGs there passed only because `.svg` was
exempt as binary, although an SVG is XML text. The figures are meant for the
project web, so each now states its terms inside the file.

## Resolved gates (maintainer, 2026-10-01)

- **A1, the mechanism**: `plot_options` gains `copyright` and `licence`, both
  empty by default. Rejected: a generic `notice` list, writer entry points
  that take a notice, a directory statement alone, and stamping the files in
  the checker after the run.
- **B2, the licence**: everything under `examples/**/results/` is CC-BY-4.0,
  recorded as `DG-LICENCE-I` in `docs/visions.md`. Rejected: the directory's
  existing Apache-2.0 WITH LLVM-exception.

## What was built

- `io.plot`: `svg_notice` writes the two SPDX tags as XML comments. It is
  called before the SVG root, and after the doctype in `plot_write_html*` and
  the film page. `pdf_document_with_notice` writes them as `%` lines after
  `%PDF-1.4`, and `pdf_document` delegates to it with empty values, so its
  signature is unchanged. An empty field writes nothing, so any program that
  sets neither field produces the same bytes as before. A value cannot end its
  own comment: `--` gets a space between the hyphens, and a line break becomes
  a space.
- 44 BUCHAR `main.bu` declare `figure_copyright` and `figure_licence` once and
  pass them at every `plot_options(...)`. All 277 SVG/HTML/PDF results were
  regenerated. Each differs from its 7-20 version only in the two tag lines,
  plus the PDF's xref offsets, which still resolve.
- Licence set: `LICENSES/CC-BY-4.0.txt` is Creative Commons' `legalcode.txt`,
  verbatim except for one trailing blank line. It is also in COPYRIGHT's map
  and its untagged-files paragraph, NOTICE, `_BUCLE_LICENCE_FILES`,
  `kStagedNotices`, the `bucle licence` summary, `install_set.py`,
  `image_baseline.txt`, and `check_license_notices.py`'s verbatim markers.
- `check_license_headers.py`: `examples/**/results/` takes CC-BY-4.0. CSV and
  `.bud` results are `example-data`. A `.svg` under `results/` is no longer
  exempt as binary.
- Docs: `reference/plotting.md` (the fields, the four comment syntaxes,
  `svg_notice`, `pdf_document_with_notice`), `examples/buchar/README.md`, and
  the licence-position constraint in `docs/references/phases/docs-web-1.md`.
- The 7-20 specification moved to [buchar-7-20.spec.md](buchar-7-20.spec.md).

## Validation

- Dev and Stable reconfigured and built with no warnings. Dev was rebuilt after
  `bucle gen` for all three languages.
- `check_examples.py --build dev` twice and `--build stable` once: 55 of 55
  each. The 277 changed results were byte-identical across the three runs, and
  the consoles and data files did not change.
- `check_license_notices.py --build dev` and `--build stable`: 94 checks OK.
  `bucle licence` reports `licenses/CC-BY-4.0.txt` as present.
- `check_license_headers.py` over the files on disk: 0 failures, 277 files
  under CC-BY-4.0.
- A probe under `local/playground/buchar/licence_probe/` covered the SVG, HTML,
  PDF and film writers, hostile values and an untagged plot. The SVGs parse as
  XML, and the PDF's xref offsets and `/Length` resolve.
- Harness, parity on Dev: the complete BUCHAR compile suite, 1234 passed and
  0 failed. Also `ai259`, `ai260` and `ai262`-`ai264` (frontend), all OK.
- `validate_agent_docs.py`, `check_stdlib_provenance.py`, `install_set.py`
  and `git diff --check`: clean.

## Remaining risk

- Until the move of `docs/references/phases/buchar-7-20.md` is staged,
  `check_license_headers.py` still lists that path, because it reads the index
  and the file is gone from disk.
- No harness case pins a non-empty notice. The examples and the probe exercise
  it, but no golden does.
- `io.plot.serve` writes no notice. A served page is not a file, and its
  `serve_options` carry no terms.
- The CC legal code keeps its typographic quotes, so `LICENSES/` now holds a
  third UTF-8 text beside `MIT.txt` and the marks.
