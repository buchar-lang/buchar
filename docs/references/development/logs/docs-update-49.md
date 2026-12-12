<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-49 - The route to the first publication planned, and the purge prepared

**Commit:** `c9b3f362` (2026-12-12)

**Date:** 2026-12-12

**Kind:** other-maintenance

**Features:** none

Planned the route from the rehearsed publication to a public repository with
a signed release and an open sponsorship channel, and did the agent's share of
`OTHER/IP-3` before R. The phase was opened on `OTHER/IP-3`'s branch and renamed
by the maintainer, because it plans the campaign rather than carrying out the
purge; it took no queue entry.

- **The campaign.** Six milestones the maintainer set, IP-M1 to IP-M6, mapped
  to phases in `docs/references/phases/other-ip.md`: the purge (`OTHER/IP-3`),
  the public repository (`OTHER/IP-4`), the release's shape (`OTHER/IP-5`) and
  the signed release (`OTHER/SIGN-3`), the Sponsors profile (`OTHER/IP-6`), and
  the download and sponsor pages (`OTHER/IP-7`, `OTHER/IP-8`). The website's
  pages stay its repository's; the phases here hand it what it imports.
- **The split.** `OTHER/IP-3` keeps steps 1-6 of the R sequence and gains a
  close-out; step 7 and the regime move to `OTHER/IP-4`, so the purged tree is
  validated before anything reaches a public host (maintainer, 2026-12-11).
  The milestone names are written `IP-M<n>`, because a bare M1 in the IP
  records is `DG-IP-J`'s publication model.
- **Five gates raised, none resolved:** `DG-IP-5-A..C` (the tag, the checksum
  files, the site's download URLs), `DG-IP-6-A` (what a sponsor receives) and
  `DG-IP-8-A` (where `FUNDING.yml` lives), each with a recommendation.
- **A finding for `DG-IP-5-B`.** A release's `SHA256SUMS.txt` names the editor
  downloads with their `editors/` folder; a GitHub release is flat, so
  `sha256sum -c` over a downloaded release reports six false failures.
- **The S1 re-run** over `main` at `525cd82d3`, with the sync's own scanners:
  the purge strips the same 6 blob ids as the rehearsal and keeps the same 76
  commit hashes; nothing that stays exceeds 5 MiB; 45 paths are withheld at the
  tip; no credential shape or new host path since `OTHER/IP-1`'s scope; two
  message keyword hits, both naming a mechanism and no value. Recorded in
  `other-ip-3.md`.
- **The kept branches.** `main` and `integration` only (maintainer,
  2026-12-12). The three unmerged remote branches were read and found stale:
  `1-20+21` holds a patch identical to merged work, `3-2R` the draft of its
  merged commit, and `1-89` an unmerged refresh of 18 `--deep` LLVM IR goldens
  that no longer applies. Its three causes of drift are carried into deferred
  `9-2`. No tracked file cites a commit only those branches hold.
- **Not taken:** renaming the `MSVSC` part to `EDITORS`. It was weighed and
  dropped by the maintainer on 2026-12-11, for its cost in history.

The maintainer's command sheet for steps 0-6 is untracked, kept with the
maintainer's internal notes.

## Files changed

- `docs/references/phases/other-ip.md`: new, the campaign specification.
- `docs/references/phases/other-ip-4.md` to `other-ip-8.md`: new, one
  specification per phase.
- `docs/references/phases/other-ip-3.md`: narrowed to IP-M1; *Before R* gains
  the kept branches; *The agent's share*, *S1 re-run (2026-12-11)* and stage
  S5C added; step 7 and S6 point at `OTHER/IP-4`.
- `docs/references/phases/other-sign-3.md`: entry conditions on `OTHER/IP-4`
  and `OTHER/IP-5`; G4 names the draft GitHub release, the web export for the
  site and the `winget-pkgs` submission, and no longer the download page.
- `docs/references/phases/deferred.md`: `9-2` gains the three causes of the
  `ll` drift.
- `docs/todo.md`: the worktree plan's packages R, P3-P6 and C replace the
  landed P2 and the closed `OTHER/SIGN-2` G3b; the publishing track's entries
  follow the route, with `OTHER/IP-4` to `OTHER/IP-8` new; five gates added.
- `docs/references/development/logs/docs-update-49.md`: this record.

## Generated files regenerated

`out/docs/phase_index.md` and `out/docs/decision_index.md`, untracked.

## Validated

- `python tests/docs/validate_agent_docs.py`, `decision_routes.py --check`
  (342 gate codes in 21 homes), `check_doc_closure.py` (267 shipped pages),
  `check_license_headers.py` and `git diff --check`: OK.
- The publication self-tests: 19 pass under the venv's Python, with
  `git-filter-repo` 2.47.0 as pinned.
- No build or language suite: the change is documentation only.

## Remaining risk

- **GitHub's Sponsors terms are not re-read here.** `OTHER/IP-6` re-reads them
  first, as `DG-SPONSOR-1-A` requires.
- **The S1 counts move by the commits this branch's merge adds**; the purge
  verifies its own counts, so the figures are the expected shape, not a gate.
