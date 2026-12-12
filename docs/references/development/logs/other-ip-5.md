<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-5 - the shape of the first GitHub release settled, and its command sheet written

**Commit:** `7e2b1323` (2026-12-12)

**Kind:** other-maintenance

**Features:** none

IP-M3's first half. Everything the first release needs settled before it is
cut is now settled, so `OTHER/SIGN-3` G4 is a run of commands. The
specification is `other-ip-5.spec.md` beside this file.

## Gates

The maintainer resolved all three at the start of the phase, each as
recommended:
- `DG-IP-5-A` - (A1) `v<version>`, one tag for both products, in
  `docs/decisions/release.md`.
- `DG-IP-5-B` - (B1) checksums by base name, and a flat release carrying both
  records, in `docs/decisions/release.md`.
- `DG-IP-5-C` - (C2) the download URL is a rule the export states, in
  `docs/decisions/website.md`.

A fourth gate opened late in the phase and was resolved the same day:
- `DG-IP-5-D` - tooling sheet 14's signing commands stay internal, and are not
  copied into the published recipe, in `docs/decisions/process.md`.

## What changed

- **`release.py`** writes each `<name>-SHA256SUMS.txt` through a new
  `checksums()`, which names every file by its base name. The record keeps each
  editor download's folder, since files are found beside the record by it.
  The skip message and `--installer-url`'s help no longer say that the
  download location is unknown.
- **`web_export.py`** states the URL rule in its docstring and as
  `DOWNLOAD_URL`, with `download_url()`. The export's format and layout are
  unchanged.
- **`check_release_current.py`** gains three checks:
  - each checksum file is its record's hashes by base name;
  - no two files of the two products share a name;
  - a winget manifest beside BUCHAR's record names this installer, at the
    rule's URL.
- **`winget_manifest.py`**: the docstring line saying no download host exists
  is replaced by the rule, and its example names the record by its real file
  name.
- **`installer_from_scratch.md`** gains *Publishing the GitHub release*:
  - what a release is;
  - the seven-step command sheet for `OTHER/SIGN-3` G4: the version and URL,
    the cut, the sync, the public commit found by its trailer in the sync's
    own filtered clone, the draft, publication after G5, and what follows;
  - the release note, between markers the sheet extracts it from.

  Step 10's list names the new checks.
- **`release_constraints.md`** gains *The GitHub release*, the three standing
  rules. `git_pipeline.md`'s *Publication* says that a release tag exists only
  on the public repository. `python_tooling_reference.md` describes the two
  changed tools.
- **Queue.** The phase left `docs/todo.md`, with its three gate rows and its
  package row; its two remaining gates moved to P5, which carries their phases.
  `OTHER/SIGN-3`'s entry and specification now point to the command sheet and
  no longer wait on this phase.

## The release note

The note is ASCII, and it names no checksum and no file size. In order, it
covers:
- what each file is;
- the winget package, once accepted;
- what the signature promises - signed and timestamped, not a certification -
  and that SmartScreen may still warn early downloads, with the publisher line
  to check;
- how to check the hashes in PowerShell or with `sha256sum`, and a signature
  with `Get-AuthenticodeSignature`;
- two routes for a reader. A hash or signature that fails is a security report,
  under `SECURITY.md`. A detection on a file whose hash matches is an issue,
  submitted to the vendor as a false positive (`DG-SIGN-1-E`);
- the development commit the binaries name, and how its public commit is found
  (`DG-IP-M`);
- the licence, and where its files are.

The specification allowed "reproducible" among the accurate words. The note
leaves it out: what the project has shown is that a binary carries no build
path (`DG-REPRO-A`), not that two builds of one commit are identical.

## Validated

- **The Stable preset was reconfigured and built at the phase's base.** First
  the SuperLU pack (recipe step 2), then the documentation environment and the
  three step 5 inputs. `install_set.py` then listed nothing missing.
- **An unsigned cut of both products, `0.1.205`.**
  `release.py --build stable --trust none --replace-image --installer-url
  <the rule's URL> --allow-unpublishable` exited 0. BUCHAR had 8 checks, 0
  failed, 1 skipped; bglab had 11 checks, 0 failed, 2 skipped. The winget
  manifest was written under `winget-unpublishable/`, and `winget validate`
  passed.
- **The flat release, as a reader gets it.** The 15 files, read from the two
  records as the sheet's step 5 reads them, were copied into one folder:
  - `sha256sum -c` over both checksum files: 11 of 11 `OK`.
  - The note's PowerShell check: 8 of 8 `OK`, and `FAILED` on a copy with one
    byte appended.
- **The export.** `web_export.py` with both records exited 0: 1,358 files,
  and both `release/` folders carry the base-name checksums.
- **`check_release_current.py --build stable`: 22 checks, 5 failed, 1
  skipped.** The four new checks passed. The failures:
  - four are the uncommitted phase worktree: the worktree, the two records and
    the export, each made dirty;
  - one is `benchmarks/buchar/linear_solve`'s record, made from a dirty tree at
    `79f16b7b`. It predates this phase, and the release routine re-records it
    before step 1.

  The skip is the site import, for want of `--site`.
- **Negative controls of the new checks**, on copies of the records:
  - each fails, with its own message, on: checksums in the old folder form, a
    missing checksum file, a file name shared across products, a manifest URL
    with the tag spelled without `v`, and a manifest hashing another installer;
  - a missing manifest is a visible skip.
- **The sheet's note extraction**, run from the page with the sheet's own
  lines: the whole template, 4,433 characters, ASCII, both values filled.
- **The release tooling's own tests.** `tests/packaging/test_editor_packages.py`
  passed 10 tests, and the four changed scripts compile.
- **Validators.** These passed:
  - `python tests/docs/validate_agent_docs.py`;
  - `check_doc_closure.py`, over 267 shipped pages;
  - `decision_routes.py --check`, with 345 gate codes in 21 homes;
  - `sync_log_metadata.py --check` and `git diff --check`.

  `check_license_headers.py` reported one problem in 6,195 files: the
  specification's old path, which Git still listed because the move was not yet
  staged.

## Deviations

- **No development-trust cut.** The specification asked for
  `--trust development`. Neither tree is configured to sign, and this machine
  holds no development certificate, so that cut needs
  `new_dev_certificate.ps1` to create one in the user's store and a signing
  reconfigure. The new code reads no trust level, so the unsigned cut
  exercises the same checksum, record, export and manifest paths. The signed
  path runs for real in `OTHER/SIGN-3`.
- **The command sheet's `gh` steps were not run.** They write to GitHub, and
  so are the maintainer's. Their flags were checked against `gh` 2.106.1's
  help: `--notes-file -` reads standard input, and a draft leaves the release
  unpublished.

## Remaining risk

- **The tag and the URL become public addresses** the day the release is
  published, and every link and winget manifest keeps them. Changing either is
  a new gate, and a change in both repositories.
- **The site's half of `DG-IP-5-C`**, checking its composed installer URL
  against the exported manifest, is `SITE/DOWNLOAD-1`'s, in the website
  repository. Until it lands, this repository's check is the only one.
- **A draft's tag is created at publication**, on the `--target` commit. The
  sheet checks it afterwards with `git ls-remote`; a repository with release
  immutability on cannot replace a published file, so the draft is checked
  before G5's submissions.
