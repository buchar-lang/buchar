<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-8 - the sponsor pages (IP-M6)

Specification of a completed phase. Log: `other-ip-8.md` beside this file.
Campaign: `docs/references/phases/other-ip.md`, milestone IP-M6.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: completed 2026-12-14**, by the maintainer's decision, before the
sync that publishes its two files. `OTHER/IP-6` closed that day, and the
profile `https://github.com/sponsors/pavelm75` has been live since then.
`DG-IP-8-A` was resolved on 2026-12-14 as F1, the file in this repository; the
record is in `docs/decisions/repository.md`, *Where the Sponsor button comes
from*. What waits on others - the winget line, the site's two pages resolving,
the post-sync check of the front page - is carried by `OTHER/IP-9`
(`docs/references/phases/other-ip-9.md`). No gate.

## What is asked

Point a reader who wants to support the project at the profile `OTHER/IP-6`
opened, from both places they land:

- **`buchar`**: the public repository's *Sponsor* button, and a short section
  of `README.md`;
- **`buchar-lang`**: the site's sponsors page, which already names GitHub
  Sponsors as the one channel to come and gives the contact address until then.
  The website repository links the profile in a phase of its own, which
  `DG-SPONSOR-1-A` queues once this repository is public.

Everything here describes what `DG-SPONSOR-1-A` and `DG-IP-6-A` decided, and
adds no channel.

## In this repository

- **`.github/FUNDING.yml`**, where `DG-IP-8-A` put it, naming
  `github: [pavelm75]` and nothing else.
- **`README.md` gains *Sponsoring***, after *Contributing*: sponsorship is
  welcome; the one channel and its link; the site's sponsors page; that no other
  channel is the project's; and what sponsorship does not buy, as `DG-IP-6-A`
  settled it. It agrees with the site's SP1-SP5 on every fact.

The sync after this phase's promotion publishes both.

## Carried from `OTHER/IP-7`

`OTHER/IP-7` closed on 2026-12-14 with three items that wait on others; its
log is `docs/references/development/logs/other-ip-7.md`. None of them waits on
the profile or on `DG-IP-8-A`, so each is done when its condition holds, and
one still unmet at this phase's close is carried on the same way.

- **The winget line in *Install*,** once `microsoft/winget-pkgs` has merged
  `PavelMokry.Buchar` (pull request 506224) and `winget install
  PavelMokry.Buchar` works from a non-administrator shell: the command, and
  that it installs for the current user. It names no version.
- **The site link resolves.** *Install* links
  `https://buchar-lang.org/download.html` ahead of the site's launch, by the
  maintainer's decision of 2026-12-13; check it signed out once the website's
  `SITE/DOWNLOAD-1` and `SITE/LAUNCH-1` are live. If the page lands at another
  address, *Install* follows it.
- **The public front page after the sync** shows *Install*, and its links
  resolve from there, checked signed out.

## For the website

A handout for its profile-link phase, never an edit:
- the profile's address and the date it went live;
- the sentences now untrue: the sponsors page's *which it is not yet* and the
  privacy page's *once it opens*;
- the claims to re-check, SP1-SP5, against the live profile and `DG-IP-6-A`.

## Validation

- `python tests/docs/check_license_headers.py` classifies the new file.
- `python tests/docs/validate_agent_docs.py`, `check_doc_closure.py` and
  `decision_routes.py --check`.
- After the sync: the public repository shows *Sponsor*, it opens the profile,
  and the README section's links resolve, checked signed out.
- The carried items, each as its bullet above states it.

## Remaining risk

- **The button points at a person.** That is `DG-SPONSOR-1-A`'s choice; a
  later move to an organisation profile changes this file and the README
  section, and the site's page with them.
