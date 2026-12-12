<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/INSTALL-5 - installer-from-scratch guide, and installed examples a user can find

**Commit:** `8a397eff` (2026-10-02)

The first end-to-end run of the release pipeline from a source checkout to a
hand install in Windows Sandbox. It produced a step-by-step guide to that path,
and it exposed four things wrong on the way: an image baseline that missed a
deliberate change, a checker that drops conditional paths when it writes, a
Sandbox lane that had been failing unobserved, and an installation whose
examples a user could not find. All but the second are fixed here; the second
is recorded below.

## The guides

- **`installer_from_scratch.md`** (new): prerequisites, the four release
  inputs plus the optional oneMKL adapter, the Stable build, the
  `install_set.py` missing-inputs check, `release.py --trust none`, and the
  Sandbox tests, each with what a run prints. It ends with which step to redo
  for each kind of change.
- **`windows_sandbox_setup.md`** gained *Installing by hand in Sandbox*. The
  missing fact was that launching Sandbox from the Start menu gives a machine
  with no host folder mapped, and none can be added once it runs. The section
  covers clipboard paste and a generated `.wsb` that maps `out\package\`
  read-only and an outbox writable, and then what to try inside.
- **Both moved** from `docs/remove_before_ip/` to
  `docs/references/development/` at the maintainer's direction, since neither
  carries anything withheld. They are listed in that directory's `readme.md`
  and removed from `remove_before_ip/readme.md`.

## The image baseline, re-recorded

`DOCS/WEB-1` shipped six example pages in the installer (`DG-WEB-1-M`) and did
not re-record `tests/packaging/image_baseline.txt`, so `release.py`'s audit
failed with 12 paths added: each page as HTML and as shipped Markdown. The
baseline gains exactly those 12 lines and loses none.

**`--write-baseline` drops conditional paths, and that cost two attempts.**
The baseline is meant to hold the maximal release, and the audit excuses a
conditional component the image lacks entirely. But the writer records only
what is present, so a re-record from an image staged without the oneMKL
adapter deleted `providers/onemkl/buchar_direct_onemkl_v1.dll`. Building the
adapter is not enough on its own: the image must be re-staged before it is
re-recorded, or the writer reads the old image again. The guide warns of
both. The writer is unchanged; preserving excused paths on write is a
packaging-tooling change for its own phase.

## Installed examples a user can find

A Sandbox install worked end to end, and the examples could not be found.
They were installed, under `%LOCALAPPDATA%\Programs\Buchar\examples\buchar\`
inside the hidden `AppData` tree, but the Start menu reached the documentation
only, the finish page offered nothing, and the getting-started page said "the
`examples/` folder beside the compiler" without saying where the compiler was.
`DG-INSTALL-5-A` in `docs/visions.md` records the choice; the CLI half is
queued as `BUCHAR/INSTALL-6`.

- **Getting-started page** (`getting_started_master.md`, regenerated): the
  default install directory, a table of what sits beside `buchar.exe`, the new
  Start-menu entries, and *Run an example*, which copies the examples to
  `Documents` before running one. The campaign plan already claimed the page
  said to copy first; until now it did not.
- **Start menu** (`buchar_setup.iss`, new `[Icons]`): *BUCHAR examples*,
  conditional on the `examples` component, and *BUCHAR installation folder*.
  They are authored in the `.iss` rather than in `CPACK_INNOSETUP_MENU_LINKS`,
  which names installed files and takes each link's component from its file;
  these name folders. The generated script shows CPack's own links carrying
  `Components: docs`, and Inno accepts the repeated `[Icons]` and `[Run]`
  headers the include produces.
- **Finish page** (`buchar_setup.iss`, `[Run]`): *Open the BUCHAR examples
  folder*, ticked by default, conditional on the component, and skipped in a
  silent install so the gate stays unattended.

**Why the gate passed while the product failed.** It knows the install path,
so it asserted that the examples exist, never that they can be found, and it
counted Start-menu links: two documentation links satisfied `-ge 2`. It now
names each entry and reads each folder link's target through `WScript.Shell`,
so a link that opens the wrong folder fails. It stays one check, so the gate's
count of 14 does not move.

## The Sandbox lane had been failing unobserved

The gate's example check looked for `365.257`. Since `BUCHAR/7-20` corrected the
planetary data, `05_orbital_period` has printed Earth's period as `365.258`
(computed) and `365.256` (published), and nobody had run the Sandbox lane
since. The expectation is now `365.258`, the computed value. It comes from the
closed-form law, so it is the same on every machine.

## Files changed

- `docs/references/development/installer_from_scratch.md` (new)
- `docs/references/development/windows_sandbox_setup.md` (moved from
  `docs/remove_before_ip/`, and extended)
- `docs/references/development/readme.md`, `docs/remove_before_ip/readme.md`
- `docs/references/development/install_image_pipeline.md` (`[Icons]` in the
  authored-files table)
- `tests/packaging/image_baseline.txt` (+12)
- `docs/languages/buchar/authoring/getting_started_master.md`
- `src/scripts/windows/packaging/buchar_setup.iss`
- `src/scripts/windows/packaging/sandbox_gate.ps1`
- `docs/visions.md` (`DG-INSTALL-5-A`)
- `docs/todo.md` (`BUCHAR/INSTALL-6` queued)

## Generated files regenerated

- `docs/languages/buchar/user/getting_started.md` through
  `render_snippet_docs.py`; the six example pages it also rewrote are
  byte-identical.
- `out/docs/html/` through `render_html_docs.py`, as the image's docs input.
- `tests/packaging/image_baseline.txt` through `check_install_image.py
  --write-baseline`, by the maintainer.

## Validated

- `release.py --build stable --trust none --replace-image`: stage, a 13-check
  image audit with the oneMKL adapter present and the path set equal to the
  baseline (707 files), package, record. Unsigned, so not publishable.
- The generated `ISScript.iss` carries both `[Icons]` entries and the `[Run]`
  entry from the include, and ISCC compiled it.
- `check_sandbox_install.py`, Sandbox lane: **OK, 14 checks**, among them
  `the Start-menu group carries 'BUCHAR documentation', 'Getting started with
  BUCHAR', 'BUCHAR installation folder', 'BUCHAR examples'` and the copied
  example compiling and printing its expected results. The first run failed on
  the stale `365.257` alone.
- A maintainer hand install in Sandbox before the examples change: install,
  Start-menu documentation, and `buchar version` from a fresh `cmd`.
- The page's copy-and-run commands, run against the staged image's
  `buchar.exe` from a copied examples folder whose path contains a space.
- `render_snippet_docs.py`, `check_doc_closure.py`,
  `check_shipped_commands.py`, `scan_doc_constructs.py`,
  `render_html_docs.py --check`, `validate_agent_docs.py`, `git diff --check`.
  `check_license_headers.py` and `check_reproducible_paths.py --tracked` fail
  only on the moved file's old path, which Git still indexes until the rename
  is staged; the new untracked files were searched by hand for private roots
  and carry none.

## Remaining risk

- **The finish-page checkbox has not been run by any test.** The gate
  installs silently, which skips it by design. It is proven by ISCC compiling
  it and by the generated script, not by a run.
- **The host lane was not run.** It writes `HKCU\Environment` and a Start-menu
  group on the real machine and is opt-in.
- **`--write-baseline` still drops conditional paths**, as above. A re-record
  from an image without oneMKL silently deletes the adapter's line.
- **The page names one default path.** A user who chose another directory, or
  extracted the zip, must translate it; `BUCHAR/INSTALL-6` removes that step.
- **The tested installer is one comment behind the script:** the
  `buchar_setup.iss` header comment was corrected after the installer was
  built, and the phase-code comments were renamed after the Sandbox run.
- **The phase is filed under `DOCS`** but changes installer wiring and a
  packaging gate. It was named by the branch.
