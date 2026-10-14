<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-33 - Python tooling after the benchmark campaign, and by situation

**Commit:** `d5d6615f` (2026-10-14)

The Python Tooling Reference had a row for every benchmark's `run.py` but no
trace of what `DOCS/WEB-3`, `DOCS/WEB-4` and `BUCHAR/BENCHMARK-4` to `-8` built
around them: the `--record` switch, the tracked `results/<machine>.json`,
`benchmarks/generate_content.py` and its `content/`, the benchmark kind of
`render_snippet_docs.py`, and `check_release_current.py`'s benchmark check.
The maintainer also asked for one page giving the full command sequence for
each recurring process. Documentation only.

## What changed

- **`python_tooling_reference.md`.** A *Benchmark records and content*
  section: the record-to-export chain, a row for `generate_content.py`, and a
  row for the Python lanes and reference programs, which no row named. Every
  cross-language `run.py` row gains `--record`, and `linear_solve/run.py`'s its
  refusals and provider requirements; both are Mandatory before a release.
  The tracked-writes table gains the records and `content/`, and
  `render_snippet_docs.py` there and in the catalogue now covers user, example
  and benchmark pages, with `--self-test`. *When to run what* gains re-recording,
  a benchmark change, and a `render_snippet_docs.py` change, and the release
  row the records and `generate_content.py --check`. `check_rendered_image.py`
  gains `--preview`; `render_html_docs.py`, `shipped_docs.py`, `web_export.py`
  and `check_release_current.py` describe their benchmark duties. Library
  modules gain `editor_packages.py`, and the harness adapter row names every
  language file.
- **`python_tooling_at_situations.md`**, new: for each of ten situations -
  starting a phase, closing one, integrating it, and refreshing the examples,
  documentation, benchmarks, technology pages and remaining content of the
  installer image and the web export - the ordered commands, each marked
  Mandatory, Recommended or Optional, with the shared image and export tails
  and the release freshness gates stated once.
- **`docs/references/development/readme.md`** links the new page.
- **`installer_from_scratch.md`**, checked against the scripts it names. Step 4
  said three kinds of committed content and listed four gates; it now names the
  benchmark content as the fourth. Step 0 gains NumPy for the benchmark
  records. Step 1 states that the records need the Stable tree and the SuperLU
  pack, that `<machine>` must be the name the existing records carry, and that
  every record comes before any render; its command block records every
  benchmark with a `results/` folder instead of naming one, and draws and
  renders after. *When you change something* gains a benchmark row, and the
  editor row covers every adapter under `editors/`.
- **`docs/references/development/tooling/`**, new: twelve recall sheets - an
  index, one per situation of the new page, and one for the installer build -
  holding only the commands, each with a one-line comment and its obligation.
  A comment line above a command lists the values each of its placeholders
  takes there.
  They began as untracked notes under `local/` and were moved here at the
  maintainer's request, with every worktree path replaced by a placeholder the
  index resolves through `git worktree list`. The readme and the situations
  page link them.

## Decisions taken without a gate

- The *other* web-export content of situation 10 was read as everything the
  export carries outside situations 6 to 9: the remaining pages, the identity
  and licences, and the release section with the editor downloads.
- Integration validation (situation 3) recommends the validator,
  `test.py idempotence` and `generate_content.py --check` beside G3's
  harness runs; G3 itself names only the build and the harnesses.

## Files changed

- `docs/references/development/python_tooling_reference.md`
- `docs/references/development/python_tooling_at_situations.md` - new
- `docs/references/development/readme.md`
- `docs/references/development/installer_from_scratch.md`
- `docs/references/development/tooling/tooling_00_index.md` to
  `tooling_11_installer_build.md` - new
- `docs/references/development/logs/docs-update-33.md` - this log

## Generated files regenerated

`out/docs/phase_index.md` only.

## Validated

- Every command form on the new page was checked against the script's argument
  parser or the contract it cites.
- `validate_agent_docs.py`, `generate_phase_index.py`,
  `check_reproducible_paths.py --tracked`, `check_license_headers.py`,
  `git diff --check`.

No build or harness run is owed: no compiler, generator, language input or
script changed.

## Remaining risk

- The situations page restates sequences that `installer_from_scratch.md`,
  `git_pipeline.md` and the work-tracking contract own, and nothing checks the
  copies against each other. It says that its sources win.
- No command on the page was executed for this phase; the recording and
  publication sequences run for minutes to hours and belong to a release.
