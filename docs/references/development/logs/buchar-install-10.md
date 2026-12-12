<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/INSTALL-10 - a re-cut of one commit packages its installer again

**Commit:** `37e95da7` (2026-11-23)

**Kind:** fix

`release.py --build stable --trust none --replace-image` failed both products
at commit `d1215d28`. One cause was in `release.py`; the other two were stale
release inputs, which the recipe already rebuilds.

## The installer freshness test

`release.py` refuses a package whose mtime predates the run, so a failed
`cpack` cannot pass off an earlier cut's file. ISCC's output is byte-identical
across cuts of one commit, and CPack copies a finished package into
`out/package/` only when it differs, so a second cut of the same commit left
the first cut's installer, with its old mtime, and the test refused it:
`bglab-0.1.198-win-x64-setup.exe was not produced by this run`, although
`cpack` had just produced it. The archive embeds timestamps, so it was always
copied and never tripped the test. `release.py` now removes the product's
archive and installer before `cpack`, so the test reads what this run wrote.

## The stale inputs

- BUCHAR's audit found 14 shipped Markdown pages differing from `docs/`: the
  documentation render predated `BUCHAR/2-8`'s unit-label change in the
  physics and PDE example pages. Re-rendered with
  `out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py`.
- With the audit passing, BUCHAR's `editors` step found the Pulsar package
  older than `editors/pulsar/language-buchar/package.json`, last changed by
  `OTHER/IP-1`. Rebuilt with `build_vsix.ps1` and `build_package.ps1`
  (`installer_from_scratch.md` step 5).

Neither needed a code change: the audit and the `editors` step reported them
as designed.

## Validation

- `release.py --build stable --trust none --replace-image`, three runs at
  version `0.1.198`. The first failed BUCHAR's audit (14 differing pages) and
  bglab's package step. The second, after the render and the `release.py`
  change, passed BUCHAR's audit (16 checks) and package step and all of bglab
  (11 checks, 0 failed), and failed BUCHAR's `editors` step on the Pulsar
  package. The third, after the editor rebuild, ended `OK: buchar, bglab`:
  BUCHAR 7 checks and bglab 11, 0 failed, 2 skipped each. Not publishable, as
  an unsigned cut from a dirty tree must be.
- `python tests/docs/validate_agent_docs.py`: OK.

## Remaining risk

- Nothing tells a cut that a release input is stale before staging; the
  audit and the `editors` step find it one at a time, after minutes of work.
  `BUCHAR/INSTALL-9`'s first cut failed on the same two inputs.
- The Sandbox gate was not run; the image and the installer are unchanged by
  this phase beyond their inputs being current.
