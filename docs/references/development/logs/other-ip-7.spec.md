<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-7 - the download pages (IP-M5)

Specification of a completed phase. Log: `other-ip-7.md` beside this file.
Campaign: `docs/references/phases/other-ip.md`, milestone IP-M5.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: completed 2026-12-14**, by the maintainer's decision, before the
site's download page went live. `OTHER/SIGN-3` G4, the published first
release, was met that day. What waits on others - the winget line, the site
link resolving, the post-sync check - is carried by `OTHER/IP-8`
(`docs/references/phases/other-ip-8.md`). No gate.

**Drafted on 2026-12-13** against the draft release `v0.1.205`: *Install* and
*Where the project is* are written, and the website handout is prepared. The
maintainer decided that day:
- **The site link stays.** *Install* links `https://buchar-lang.org/download.html`,
  the address the website's `SITE/NAV-1` fixed, and the phase closes once that
  page is live, so that every link in the section resolves.
- **`ROADMAP.md` names no next milestone for now.** *Where the project is*
  states the first release and nothing after it.

**Published on 2026-12-14** as `v0.1.205`, on the public commit `6d99da5d`.
Checked signed out that day: *Install*'s release links resolve, and GitHub's
SHA-256 of all 15 files equals the cut's. `buchar-lang.org` does not resolve
yet, so the download-page link waits on the site.

## What is asked

Send a reader who wants BUCHAR to the release, from both places they land:

- **`buchar`**, the public repository's front page;
- **`buchar-lang`**, the site's download page, which the website repository
  writes as `SITE/DOWNLOAD-1`.

Each describes a release that exists. Nothing is written ahead of the release,
and nothing restates what the release itself carries.

## In this repository

- **`README.md` gains *Install*,** above *Building*:
  - the latest release, `https://github.com/buchar-lang/buchar/releases/latest`,
    and the site's download page;
  - the installer, per-user and needing no administrator, or the zip;
  - how to check the SHA-256, as `DG-IP-5-B` settled it;
  - one sentence on what the signature means, linking the release note's
    wording rather than repeating it;
  - the getting-started page.

  It names no version, file size or checksum: each changes with every release,
  and the release carries them. *Building* stays, for a reader who wants the
  source.
- **`ROADMAP.md`, *Where the project is*,** moves from *Pre-release* to the
  first release, which is the milestone its rule waits for
  (`release_constraints.md`, *Legal and provenance*). It names no version
  either, and no next milestone until the maintainer sets one.
- **The winget line** joins *Install* only when `microsoft/winget-pkgs` has
  accepted the manifest. If it has not by this phase's close, the line is a
  follow-up, not a reason to hold the phase.

`DG-WEB-1-F`, the landing page against the front page, is resolved in the
website repository as F2: two texts, deliberately different, sharing their
factual claims. *Install* states only what the release and its note vouch for,
so that neither text can contradict the other on a fact.

The sync after this phase's promotion publishes the change.

## For the website

A handout for `SITE/DOWNLOAD-1` and `CONTENT/DEVELOP-1`, never an edit:
- the publishable export's version and its manifest's hash, from
  `OTHER/SIGN-3` G4;
- the URL rule `DG-IP-5-C` set, and the winget manifest's `InstallerUrl` it is
  checked against;
- the checksum wording `DG-IP-5-B` set;
- the landing page's *Download* step, which `DG-LANDING-1-B` replaces with the
  download page's link.

## Validation

- Every link in the new section resolves, checked signed out after the
  release is public.
- `python tests/docs/validate_agent_docs.py`, `check_doc_closure.py` and
  `git diff --check`.
- After the sync: the public front page shows the section, and its links
  resolve from there.

## Remaining risk

- **`releases/latest` follows the newest release.** That is the intent; a
  release published by mistake becomes the front page's download until it is
  removed.
- **Two pages describe one download.** `DG-WEB-1-F`'s F2 shares their facts
  and nothing mechanical keeps them equal, so the shared facts are checked by
  reading.
