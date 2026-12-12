<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-5 - the shape of the first GitHub release (IP-M3)

Specification of a completed phase. Log: `other-ip-5.md` beside this file.
Campaign: `docs/references/phases/other-ip.md`, milestone IP-M3, before
`OTHER/SIGN-3`'s cut.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: completed 2026-12-12.** The maintainer answered the three gates at
the start of the phase, each as recommended.

## What is asked

Everything the cut needs settled before it is made, so that `OTHER/SIGN-3` G4
is a run of commands and not a design session:
- the release tag, which fixes the download URL the winget manifest names when
  the release is cut;
- the files the release carries, and how a reader checks them;
- how a download URL reaches the site;
- the release note's text, reused at every release.

Inherited: `DG-SIGN-1-D` (a direct download with a published SHA-256, plus
winget), `DG-SIGN-1-E` (submissions before announcing), `DG-SIGN-1-F` (only a
publishable record is published), `DG-WEB-7-A` (the editor downloads sit with
the release record), `DG-IP-F` (the first tag on the public `main`), `DG-IP-M`
(a binary names its private commit), and the direction of 2026-11-18: GitHub
Releases on the public repository hosts the download, and the site links to
it.

## What was measured

From a cut of `0.1.203` in the integration worktree, on 2026-12-11:

- **Each record lists its artefacts.** BUCHAR's: the zip, the installer, five
  editor zips and the `.vsix`, the last six under `editors/`. bglab's: the zip,
  the installer, and its `.vsix` under `editors-bglab/`.
- **No two file names collide across the two products**, so both fit one flat
  release.
- **`<name>-SHA256SUMS.txt` names the editor downloads with their folder**,
  `editors/buchar-0.1.203-editor-emacs.zip`. A GitHub release is flat, so a
  reader who downloads the assets into one folder and runs `sha256sum -c` gets
  six failures for files that are correct.

## Decision gates

Resolved on 2026-12-12, each as recommended. The options and the reasoning are
in the records, not here:

- `DG-IP-5-A` - (A1) one tag, `v<version>`, for both products:
  `docs/decisions/release.md`.
- `DG-IP-5-B` - (B1) checksums by base name, and a flat release carrying both
  records: `docs/decisions/release.md`.
- `DG-IP-5-C` - (C2) the download URL is a rule stated by the export:
  `docs/decisions/website.md`.

## Scope once the gates are resolved

- **The chosen B and C**, in `release.py`, `check_release_current.py` and
  `web_export.py`, with their tests; then a development-trust cut
  (`--trust development`) shows the new checksum file and the export.
- **The release note.** A template beside the release command in
  `docs/references/development/installer_from_scratch.md`: what the release is
  and holds; what the signature promises - "signed", "timestamped",
  "reproducible", never "certified" - and that SmartScreen may still warn
  early users; how to check the SHA-256; the route for a user who meets a
  detection (`DG-SIGN-1-E`); that the binaries name a development commit, and
  how to find its public one (`DG-IP-M`); the licence files. It names no
  checksum and no file size, which the assets carry.
- **The command sheet for `OTHER/SIGN-3` G4**, in the same page: the version
  from `release.py --print-version`, the installer URL by the chosen rule, the
  sync before the tag (`DG-IP-G`), the public commit found by its trailer, and
  a draft release with its assets, published only after G5's submissions.

## Validation

- The release tooling's own tests, and `check_release_current.py` over the
  development-trust cut and its export.
- `python tests/docs/validate_agent_docs.py`, `check_doc_closure.py` and
  `decision_routes.py --check`.

## Remaining risk

- **The tag spelling becomes a public address** the day the release is
  published, and every link, winget manifest and assistant that learned it
  keeps it. Changing it later is a new gate.
- **A development-trust cut is not the publishable one.** The checksum and
  export changes are exercised here, and run for real only in `OTHER/SIGN-3`.
