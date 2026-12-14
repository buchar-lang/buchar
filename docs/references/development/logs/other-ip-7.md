<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-7 - the download pages written against the first published release

**Commit:** `204372cc` (2026-12-14)

**Date:** 2026-12-14

**Kind:** other-maintenance

**Features:** none

IP-M5's share in this repository. The first release, `v0.1.205`, was published
on 2026-12-14 on the public commit `6d99da5d`, and the front page now sends a
reader to it. The specification is `other-ip-7.spec.md` beside this file.

- **`README.md` gains *Install***, above *Building*: the latest release and the
  site's download page; the per-user installer that needs no administrator,
  and the zip; the checksum check as `DG-IP-5-B` set it; one sentence on the
  signature, linking the release note for what it promises; Getting started;
  and bglab's installer in the same release. It names no version, size or
  checksum.
- **`ROADMAP.md`, *Where the project is*,** moves from *Pre-release* to *First
  release*, naming no version. By the maintainer's decision of 2026-12-13 it
  names no next milestone for now.
- **The website's handout**, for `SITE/DOWNLOAD-1` and `CONTENT/DEVELOP-1`,
  written outside the tree: the export's version, commit and manifest hash; the
  `DG-IP-5-C` URL rule with the winget manifest's `InstallerUrl` it reproduces;
  the `DG-IP-5-B` checksum wording; the signature's meaning and the
  `DG-SIGN-1-E` detection route as the release note words them; the landing
  page's *Download* step; and the winget line held until acceptance. The
  maintainer imported `0.1.205` into the site worktree.
- **A correction to the specification:** `DG-WEB-1-F` was written as open, and
  the website repository had resolved it as F2, two texts sharing their facts.
  *Install* is written to F2.

## Carried to `OTHER/IP-8`

The phase closed on 2026-12-14, by the maintainer's decision, with three items
that wait on others; `other-ip-8.md` carries them:
- the winget line in *Install*, once `microsoft/winget-pkgs` merges
  `PavelMokry.Buchar` (pull request 506224: validation completed, awaiting a
  moderator);
- `https://buchar-lang.org/download.html` resolving, once the site launches
  (the domain had no address on 2026-12-14);
- the public front page showing *Install* after the sync, its links checked
  from there.

## Files changed

- `README.md`: *Install*.
- `ROADMAP.md`: *Where the project is*.
- `docs/references/phases/other-ip-8.md`: the three carried items.
- `docs/references/phases/other-ip.md`: IP-M5's carrier and the winget line.
- `docs/todo.md`: IP-7's entry removed; IP-8's entry carries the residue.
- `docs/references/development/logs/other-ip-7.spec.md`: the specification,
  moved from `docs/references/phases/`.
- `docs/references/development/logs/other-ip-7.md`: this record.

## Generated files regenerated

`out/docs/phase_index.md`, untracked.

## Validated

- Signed out on 2026-12-14: `releases/latest` redirects to `v0.1.205`; all 15
  files download from the `DG-IP-5-C` URLs; GitHub's SHA-256 of every file
  equals the cut's checksum files and records; the release note carries no
  unfilled placeholder.
- The rule's installer URL equals the winget manifest's `InstallerUrl`, and
  `winget validate` accepts the manifest. The winget-pkgs pipeline passed all
  ten checks, the sandboxed installation included.
- `validate_agent_docs.py`, `check_doc_closure.py`,
  `check_shipped_commands.py` and `git diff --check` pass.

## Remaining risk

- **`download.html` does not resolve yet.** *Install* links it ahead of the
  site's launch, by the maintainer's decision; until then the link fails.
- **`releases/latest` follows the newest release**, so a release published by
  mistake becomes the front page's download until it is removed.
- **Two pages describe one download** under F2, and nothing mechanical keeps
  their shared facts equal; they are checked by reading.
- **Deviation:** the phase closes before every link in *Install* resolves and
  before the post-sync check, both carried to `OTHER/IP-8`.
