<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-2 - the installer routine also produces, imports and proves the website export

**Commit:** `2161d7fb` (2026-10-05)

## What went wrong

The maintainer followed `installer_from_scratch.md` after `DOCS/EXAMPLES-2`
added `physics/09_mars_climate_orbiter`. The image and installer carried the
example; the website did not. The image's release record named the integration
`HEAD` (`5457b7ef`), while `out/web-export/0.1.0/manifest.json` and both
`buchar-lang` imports still named `2d574011` - an export written on 2026-10-02,
before the example existed.

The routine never ran `web_export.py`, and nothing else does: `release.py`
does not write the export, and the importer does not compare an export with a
`buchar` tree. So the routine could not have refreshed the website, and nothing
in it would have shown that it had not.

## Flaws found and how the routine now answers each

- **No export or import step.** Steps 8 and 9 run `web_export.py --build stable
  --release-record <record> --replace` and the `buchar-lang` import with
  `--replace`, `--verify`, and an unpinned site build. `--release-record` makes
  `web_export.py` refuse a record from another commit, which binds the export
  to the image mechanically.
- **No proof that the outputs are current.** Step 10 prints the commit and
  dirty state of the release record, the export manifest and the import
  manifest beside `HEAD`. Run read-only against the integration worktree's
  current outputs, it shows the defect above: release at `HEAD`, export and
  import at `2d574011`.
- **The commit being released was never named.** Step 1 requires a clean
  worktree whose branch carries the merge, and shows the latest content
  commits. Only committed, merged changes reach any of the outputs.
- **Recorded example results and generated pages were trusted.** Step 4 runs
  `check_examples.py --build stable` and `render_snippet_docs.py --check`, with
  `git status --short` empty afterwards, after the build and before the
  documentation render.
- **Inputs were checked for absence only.** `install_set.py` reports missing
  inputs, never stale ones. The page now says so, and step 5 regenerates every
  input on every run.
- **The documentation render ran before the build and the gates.** It now
  follows step 4. The SuperLU and oneMKL packs moved to their own step 2 because
  they reconfigure the preset before the full build.
- **`release.py` ran twice.** The old *Step 3.2* staged the image before the
  missing-inputs check and repeated step 5. It is removed.
- **A stale baseline instruction sat on the main path.** The optional *Step 3.5*
  said to expect "exactly those 12 lines", a count from `BUCHAR/INSTALL-5`'s own
  change, and it contradicted the page's rule against re-recording a baseline
  to make an audit pass. Re-recording now appears only under *If the audit fails
  on `image_baseline.txt`*: review the diff, commit it in a phase, and restart.
  The rule against re-recording from an image without oneMKL stays.
- **The redo table ended at the installer.** Every row now starts at step 1
  and runs through step 10. An editor-only change also re-exports, because a
  new installer changes the checksums the export carries.
- **A machine-specific note was out of date.** The sentence that said `ISCC.exe`
  was absent "on this machine" when the page was written is replaced by what
  its absence breaks.

## The two risks the first draft left, closed

**Step 10 was a reading exercise.** It printed four commits for a person to
compare. `tests/packaging/check_release_current.py` (new) replaces it. It reads
files only, reuses `release.py`'s report and helpers as `web_export.py` does,
and fails when:

- the worktree is dirty now;
- the release record names another commit, a dirty tree or another preset, or
  a package differs from its recorded hash;
- the export names another commit or a dirty tree, departs from its manifest,
  carries another release record, or holds example bundles that differ from
  `examples/` now;
- the import's `manifest.json` is not the export's, byte for byte, or the
  import departs from it.

A missing `--site` reports `[skip]`, never a pass (the test verdict contract).
Example differences list files the export lacks first, because a missing
example is what this phase was opened for.

**Unsubmitted canonical input went undetected.** No new tool was needed.
`test.py idempotence --build stable` runs `bucle gen` and `bucle submit` for
every language. On a current tree the submit rewrites `languages/<lang>/` byte
for byte, so step 4's existing `git status --short` gate exposes a merged phase
that never submitted. The command prints `OK` either way, because it checks
that generation is repeatable. The page says the diff is the verdict.

## Files changed

- `docs/references/development/installer_from_scratch.md`
- `docs/references/development/python_tooling_reference.md`
- `docs/references/development/readme.md`
- `docs/references/development/logs/docs-web-2.md` (new)
- `tests/packaging/check_release_current.py` (new)

## Validation

- `validate_agent_docs.py`, `check_reproducible_paths.py --tracked`,
  `check_license_headers.py` and `git diff --check` pass.
  `render_snippet_docs.py --check` exits 0.
- `test.py idempotence --build stable` passes in 6.5 s and leaves the tree
  clean. As a negative control, an unsubmitted `maxLineWidth` change in
  `languages/bubas/manifest.json` left
  `languages/bubas/fmt/src/bubas_fmt_defaults.cpp` changed after the run, while
  the command still printed `OK`. The tree was restored byte for byte from a
  copy. The first control, in `bubas_fmt.json`, changed nothing, because the
  formatter's defaults are read from the manifest.
- `check_release_current.py` was run against the integration worktree's real
  release (same commit, `5457b7ef`), copied into this worktree's `out/package/`
  with an export cut from it:
  - with an import copied from that export, every check passed except
    worktree-clean, which failed correctly on this phase's uncommitted edits;
  - against `buchar-lang-integration`'s real import: `site import is another
    export (commit 2d574011...)`;
  - against the integration worktree's real export: the wrong commit, no
    release record, and `not exported physics/09_mars_climate_orbiter/...` as
    the first differences;
  - against a copy with one appended line in an example: the manifest and the
    example comparison both fail, naming the file;
  - without `--site`: `[skip]`.
- The whole routine was not run end to end, because a release cut is the
  maintainer's.

## Remaining risk

- The checker compares the export's documentation with `HEAD` only through
  the commit and dirty fields. The examples are compared file by file because
  they are copied; the rendered pages are not, because comparing them means
  rendering again. A renderer whose output depends on more than the tree would
  pass unnoticed.
- `test.py idempotence` writes the release worktree's `languages/` tree when it
  finds drift. That diff is the verdict, and it stays in the release worktree
  until the maintainer carries it into the phase that commits it.
