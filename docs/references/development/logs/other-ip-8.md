<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-8 - the sponsor pages written against the live Sponsors profile

**Commit:** `c39e1538` (2026-12-14)

**Date:** 2026-12-14

**Kind:** other-maintenance

**Features:** none

IP-M6's share in this repository. The profile `OTHER/IP-6` opened,
`https://github.com/sponsors/pavelm75`, is now named in the two files the
public repository shows a reader who wants to support the project. The
specification is `other-ip-8.spec.md` beside this file.

- **`DG-IP-8-A` resolved as F1**, by the maintainer on 2026-12-14: the funding
  file lives in this repository and is published by the sync. The record is
  in `docs/decisions/repository.md`, *Where the Sponsor button comes from*.
- **`.github/FUNDING.yml`** names `github: [pavelm75]` and nothing else, so
  the public repository shows GitHub's *Sponsor* button.
- **`README.md` gains *Sponsoring***, after *Contributing*: sponsorship is
  welcome; the one channel and its link; the site's sponsors page; that no
  other channel is the project's, with the reporting address; and that a
  sponsorship is thanks, buying no licence, commercial terms, exemption from
  the contributor agreement, use of a mark, or support, as `DG-IP-6-A`
  settled it. Its facts are SP1, SP2 and SP4 in the site's own words, and the
  profile's: GitHub takes the payment and gives the receipt, the sponsor
  chooses visibility, and the project keeps no list.
- **The website's handout**, for its profile-link phase, written outside the
  tree: the profile's address and the date it went live; the two sentences now
  untrue, the sponsors page's *which it is not yet* (SP3) and the privacy
  page's *once it opens*; and SP1-SP5 set against the live profile.

## Carried to `OTHER/IP-9`

The phase closed on 2026-12-14, by the maintainer's decision, before the sync
that publishes its two files. `other-ip-9.md` carries what waits on others:
- the winget line in *Install*, carried from `OTHER/IP-7`: pull request
  506224 was still open on 2026-12-14;
- `download.html` and `sponsors.html` resolving once the site launches, and
  the sponsors page agreeing with *Sponsoring* once it links the profile;
- the public front page after the sync: *Install*, *Sponsoring* and the
  *Sponsor* button, their links checked signed out.

## Files changed

- `.github/FUNDING.yml`: new.
- `README.md`: *Sponsoring*.
- `docs/decisions/repository.md`: *Where the Sponsor button comes from*, with
  `DG-IP-8-A`.
- `docs/references/development/logs/other-ip-8.spec.md`: the specification,
  moved from `docs/references/phases/`, its gate removed on resolution.
- `docs/references/phases/other-ip-9.md`: new, the residue.
- `docs/references/phases/other-ip.md`: IP-M5's and IP-M6's residue in
  `OTHER/IP-9`.
- `docs/todo.md`: IP-8's entry and its gate row removed, the P5 package that
  held only the gate removed; `OTHER/IP-9`'s entry added, in P6.
- `docs/references/development/logs/other-ip-8.md`: this record.

## Generated files regenerated

`out/docs/phase_index.md` and `out/docs/decision_index.md`, untracked.

## Validated

- `check_license_headers.py` classifies `.github/FUNDING.yml` as a header
  file and passes.
- `validate_agent_docs.py`, `decision_routes.py --check`,
  `check_doc_closure.py` and `git diff --check` pass.
- *Sponsoring*'s two repository links, `CONTRIBUTING.md` and `TRADEMARKS.md`,
  name files at the root.
- Pull request 506224 read on 2026-12-14: open, not merged. No winget line was
  added.
- Not checked: the *Sponsor* button and the section's links on the public
  repository, which need the sync, and the site's two pages, which do not
  resolve before its launch. Both are carried.

## Remaining risk

- **The button points at a person.** That is `DG-SPONSOR-1-A`'s choice; a
  later move to an organisation profile changes `FUNDING.yml` and
  *Sponsoring*, and the site's page with them.
- **The site says the channel is not open** until its profile-link phase
  lands, while *Sponsoring* links it as the page that describes the channel.
- **Two texts state one channel's facts**, *Sponsoring* and the site's page,
  and nothing mechanical keeps them equal; they are checked by reading.
- **Deviation:** the phase closes before the post-sync check its
  specification names, which is carried to `OTHER/IP-9`.
