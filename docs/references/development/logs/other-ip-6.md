<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-6 - the GitHub Sponsors profile opened on the maintainer's account

**Commit:** `c9bbfb31` (2026-12-14)

**Date:** 2026-12-14

**Kind:** other-maintenance

**Features:** none

IP-M4 of the publication campaign. `DG-SPONSOR-1-A`'s one channel, GitHub
Sponsors on `pavelm75`, has been live since 2026-12-14 at
`https://github.com/sponsors/pavelm75`. The specification is
`other-ip-6.spec.md` beside this file; it holds the re-read, the drafts and
their checks.

- **`DG-IP-6-A` resolved as T1, thanks only**, by the maintainer on
  2026-12-14. A sponsor receives no reward, and the project keeps no list.
  The record is in `docs/decisions/repository.md`, *What a sponsor receives*.
- **GitHub's terms re-read on 2026-12-14.** The re-read was made through
  search results, and the maintainer confirmed the region and the review time
  on the live pages. Nothing `DG-SPONSOR-1-A` relied on has changed. New to
  the record: an organisation's sponsorship carries GitHub's fee, a published
  tier's price is fixed, and GitHub's approval puts the profile live without a
  further step.
- **The drafts**: the short bio, the introduction, five tiers (US$5, 15 and
  50 a month; US$25 and 100 once), custom amounts both monthly and one-time,
  and one welcome message on every tier. They were checked against
  `TRADEMARKS.md`, `CONTRIBUTING.md` and `DG-LICENCE-H`, `DG-AUDIENCE-1-A`, the
  site's SP1-SP5 and its privacy page, the release note's wording, and the
  460-day certificate limit. The maintainer pasted them as written, with no
  reward ticked on any tier.
- **GitHub published on approval, before the profile was filled in.** For a
  short time on 2026-12-14 the live page showed only the name and a custom
  amount; the drafts were pasted the same day.
- **The maintainer's acts** - the application, its payout and tax setup, and
  the three checks `DG-SPONSOR-1-A` names - are the maintainer's, and are
  kept outside this repository.

## For `OTHER/IP-8` and the website

- The profile's address, `https://github.com/sponsors/pavelm75`, live since
  2026-12-14.
- The site's sentences that are now untrue: the sponsors page's *which it is
  not yet* (SP3) and the privacy page's *once it opens*.
- SP1, SP2, SP4 and SP5 agree with the live profile: the one channel, GitHub
  taking the payment and giving the receipt, no other channel, and the site
  collecting nothing.

## Files changed

- `docs/decisions/repository.md`: *What a sponsor receives*, with
  `DG-IP-6-A`.
- `docs/references/development/logs/other-ip-6.spec.md`: the specification,
  moved from `docs/references/phases/`, with the re-read, the drafts, their
  checks and the checklist.
- `docs/references/phases/other-ip.md`: IP-M4 closed.
- `docs/references/phases/other-ip-8.md`: the profile is live.
- `docs/todo.md`: IP-6's entry and its gate row removed; IP-8's entry no
  longer waits.
- `docs/references/development/logs/other-ip-6.md`: this record.

## Generated files regenerated

`out/docs/phase_index.md` and `out/docs/decision_index.md`, untracked.

## Validated

- Signed out on 2026-12-14, the profile reads as the drafts word for word:
  the introduction, the five tiers and both custom amounts. The two links in
  the introduction open the public repository and its `TRADEMARKS.md`.
- In the dashboard, the welcome message is on all five tiers, and the short
  bio and the featured work are filled in. The last two were not seen signed
  out.
- `validate_agent_docs.py`, `decision_routes.py --check`,
  `check_doc_closure.py`, `check_license_headers.py` and `git diff --check`
  pass.

## Remaining risk

- **The profile is a personal page.** A sponsor sees the maintainer's
  account, not the project's organisation; `DG-SPONSOR-1-A` chose that.
- **A tier's price is fixed once published.** Changing an amount means
  retiring a tier and creating another, and existing sponsors stay on the
  retired one.
- **The site still says the channel is not open** until the website's
  profile-link phase lands; `OTHER/IP-8` hands it over.
- **Deviation:** the specification had this log record each check as done or
  not done. By the maintainer's decision it records nothing of them.
