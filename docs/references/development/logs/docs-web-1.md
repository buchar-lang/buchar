<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-1 - split the website from the compiler, ship example pages, and export the site's inputs

**Commit:** `904eccb3` (2026-10-01)

Specification: `docs/references/development/logs/docs-web-1.spec.md`.

## What this phase became

It was specified as the whole public website - presentation, discovery,
documentation, download and news - and gated eight ways before any of it could
start. Its most consequential outcome was decided first and is recorded first:
**the website is not developed in this repository** (`DG-WEB-1-I`).

The deciding requirement was the maintainer's: the compiler's development record
must not carry the site's development. The evidence then removed the case for
the alternative. Every artefact the site would show about the compiler already
exists here as derived, checked output - the rendered corpus with its shell
injection points, the release record, the example results - while the purpose
and audience pages have no source here at all. The built site has to leave this
repository anyway, because rendered HTML is never committed, and free static
hosting needs a public repository this one will not be before `OTHER/IP-1`.

So this repository kept everything that states a fact about the compiler or
changes with a release, and hands it over through one folder
(`DG-WEB-1-J`). The authored pages, the shell, news and deployment went to a
separate repository, `buchar-lang`, for the domain `buchar-lang.org`, with its
own agent policy mirroring this one's Git and work-tracking discipline.

## Decisions

All recorded in `docs/visions.md`, *The website publishes what the compiler
produces and owns only its own words*.

| Gate | Outcome |
| --- | --- |
| `DG-WEB-1-I` | (C) split: content here, the site in its own repository |
| `DG-WEB-1-J` | An export folder, written by `web_export.py` beside `release.py`; rejected a tagged checkout read by the site |
| `DG-WEB-1-A` | A free static host behind a project domain; host open, domain `buchar-lang.org` chosen |
| `DG-WEB-1-K` | Extend `render_snippet_docs.py`; the master's header binds one example |
| `DG-WEB-1-L` | Masters in the documentation tree, mirroring the AI guide |
| `DG-WEB-1-M` | Example pages ship in the installer as well as on the site |
| `DG-WEB-1-N` | Six first, one per bundle, chosen to prove the format |
| `DG-WEB-1-B`..`-H` | Open; handed to `buchar-lang` |

## What was built

- **E1 - the example source kind.** `render_snippet_docs.py` accepts masters
  under `authoring/examples/<bundle>/`; the header names an example folder, and
  `example-source` (with `file` for an imported module), `example-console` and
  `example-figure` draw on that folder alone. An SVG figure is embedded and
  numbered; a film or a PDF is linked. `--self-test` runs eleven negative
  controls. The harness-case contract is untouched: `snippet` still refuses any
  source outside `tests/`.
- **E2 - six example pages**, written as brief papers and approved by the
  maintainer: `basic/03_machin_pi`, `physics/04_projectile`,
  `math/01_newton_raphson`, `symbolic/01_differentiate`,
  `data/05_plot_a_solution`, `pde/05_fdm_parabolic_evolution`. Every number in
  them comes from the example's own comments and recorded results.
- **E3 - shipping them.** `DG-INSTALL-1-H` amended, then `shipped_docs.py`; 23
  pages now ship. The HTML renderer and the closure check accepted links into
  `examples/` only for `.bu` sources, so a page embedding a result failed the
  render; both now read `shipped_docs.example_files()`, every file the examples
  component installs. The pages form an *Examples* sidebar group.
  `validate_agent_docs.py` applies AG3 to their prose.
- **E4 - the export.** `src/scripts/windows/packaging/web_export.py --build
  <dev|stable> [--release-record <path>]` writes `out/web-export/<version>/`:
  `docs/` rendered by the command itself, `examples/buchar/`, `release/` when a
  record is named, `identity/` with the staged licence set, and a format-1
  `manifest.json` of every file's SHA-256 and size. It refuses a record from
  another commit, carries `publishable` rather than deciding it, and exports
  before any release with `publishable: false`.

## A defect found on the way

**Every rendered page said "for BUCHAR development".** `render_html_docs.py`'s
`version_string()` matched `project(... VERSION ...)` one line at a time, and
`CMakeLists.txt` spreads that call over four lines, so the installed corpus had
always carried the fallback. The export made it visible - a manifest saying
`0.1.0` beside pages that did not - and the match now spans lines.

## Files changed

- **Tooling:** `tests/docs/render_snippet_docs.py`, `render_html_docs.py`,
  `check_doc_closure.py`, `shipped_docs.py`, `validate_agent_docs.py`; new
  `src/scripts/windows/packaging/web_export.py`.
- **Documentation:** six masters under
  `docs/languages/buchar/authoring/examples/` and the six pages they generate
  under `docs/languages/buchar/examples/`; `docs/visions.md`,
  `docs/references/phases/buchar-install.md` (`DG-INSTALL-1-H` amended),
  `docs/references/development/shipped_documentation_pipeline.md`,
  `docs/todo.md`.
- **Generated, untracked:** `out/docs/html/`, `out/web-export/0.1.0/`.

## Validated

`render_snippet_docs.py --self-test` and `--check`; `check_doc_closure.py` and
its `--self-test`; `check_shipped_commands.py`; `scan_doc_constructs.py`; the
render and `render_html_docs.py --self-test`; `check_rendered_image.py --stage`;
`validate_agent_docs.py`; `check_license_headers.py`; `git diff --check` - all
pass. The export's `docs/` is byte-identical to the render, every file matches
its manifest hash with none unlisted, two consecutive exports produce identical
manifests, and every figure link resolves inside the export. A rendered page
was inspected in a browser over the image layout. No compiler build and no
`check_examples.py` run: no example source changed.

## Remaining risk

- **The export's licence set is the build tree's**, and both build trees here
  predate `LICENSES/CC-BY-4.0.txt`, so an export from them lacks the text the
  example figures are licensed under until the preset is rebuilt.
- **`python_tooling_reference.md`** (`DOCS/UPDATE-28`, landed on `integration`
  after this branch started) catalogues every tracked Python script and does not
  list `web_export.py`.
- **Six pages of 45.** The rest is `DOCS/EXAMPLES-1`; the flat sidebar group
  stops serving before the set is complete.
