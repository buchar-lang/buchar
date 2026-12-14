<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Repository-wide decisions

Resolved decision gates whose answer lives in any path no other home claims. A
record is appended and never rewritten; only its **Status** changes. How a
record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## The publication tooling is private machinery

**Governs:** `src/scripts/windows/publish/` · **Status:** in force

The public repository is derived from the private one (`DG-IP-J` in
`legal.md`), and the scripts that derive it rewrite history. They are kept
where every other tool is kept, but the copy they produce never contains
them.

### DG-IP-O - where the publication tooling lives, what drives it, and who runs it

**Governs:** `src/scripts/windows/publish/` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: three answers.

**(O1) The tooling lives in `src/scripts/windows/publish/`, tracked in the
private tree and withheld from the public copy by its own filter
specification.** It holds:
- the one-time purge;
- the hash fix-up;
- the M1 sync, with its filter specification, refusals and publication report.

The filter specification is versioned with the history it filters and reviewed
like any other change, so two syncs of the same private `main` agree because
both read the same committed specification. It is withheld because it names
withheld files and holds the commit-message replacement map (`DG-IP-E`).

**The engine is `git-filter-repo`,** pinned in `out/venv-publish`, as Pillow is
pinned in `out/venv-graphics`. It is driven as a library, so the identity map,
the message replacements and the `Private-Commit:` trailer are each one
callback.

**(H-a) The maintainer runs every rewrite**: the private purge, every rehearsal
and every sync. The repository's hook refuses `git filter-repo` to an agent in
any clone, including a throwaway one, and the decision leaves it so. An agent
writes the scripts and one command per rehearsal, and verifies the result
read-only. `DG-IP-G`'s agent dry run therefore means an agent prepares the run
and reads its report; the maintainer starts it.

Rejected: **(O2) publishing the tooling.** It is transparent, but every future
withholding would be announced by name. Rejected: **(O3) keeping it untracked
in `buchar-internal/`.** A sync's determinism would then rest on an unversioned
file. Rejected: **a hand-written `fast-export`/`fast-import` pipeline**, which
is more code to own for the same result. Rejected: **(H-b) a hook exception for
rehearsal clones.** It would let an agent rehearse unattended, but at the price
of changing safety configuration for a handful of commands.

## What a sponsor receives

**Governs:** `README.md` · **Status:** in force

The one sponsorship channel is GitHub Sponsors on the maintainer's account
(`DG-SPONSOR-1-A`, in the website repository). What a sponsorship there
carries is stated on the profile and, after `OTHER/IP-8`, in `README.md`'s
*Sponsoring*, which is the tracked text a reversal would edit.

### DG-IP-6-A - a sponsor receives thanks, and nothing else

**Governs:** `README.md` · **Phase:** `OTHER/IP-6` · **Resolved:** 2026-12-14 · **Status:** in force

Resolved: **(T1) thanks only.** The profile offers a monthly and a one-time
amount of the sponsor's choosing, and a few suggested amounts, each with no
reward attached. GitHub shows a sponsor publicly only if the sponsor chooses,
and the project keeps no list of sponsors. The project is pre-1.0 and one
person's work: a reward is an obligation that recurs for as long as the
sponsorship does, and a service is a contract. T1 promises nothing that has to
be delivered or kept current, so nothing can lapse. A later move to T2 adds
a reward to what T1 offered without withdrawing anything, so no sponsor's
terms are broken by it. Sponsorship therefore buys no licence, no commercial
terms, no exemption from the contributor agreement (`DG-LICENCE-H`), no use of
a mark beyond what `TRADEMARKS.md` already allows everyone, and no support or
priority.

Rejected: **(T2) recognition**, named tiers whose sponsors are listed, on
opting in, in `README.md` and on the site. It is visible thanks, which some
companies sponsor for, but two lists in two repositories would have to be kept
current, and the site's privacy page would gain a second kind of sponsor data
to describe. It can be added later without breaking anything T1 promised.

Rejected: **(T3) services**: priority issue handling, consulting, or support
hours. These would bring the largest sums, but they are a commercial offer of
one person's time. That offer is gated by the same tax, trade-licence and
employment checks as `DG-AUDIENCE-1-A`'s service offers, so it waits for
them.

## Where the Sponsor button comes from

**Governs:** `.github/FUNDING.yml` · **Status:** in force

GitHub shows a repository's *Sponsor* button from a `FUNDING.yml`, read either
from the repository's own `.github/` or from an organisation-wide `.github`
repository. The file names the one channel `DG-SPONSOR-1-A` chose, and nothing
else.

### DG-IP-8-A - the funding file lives in this repository, published by the sync

**Governs:** `.github/FUNDING.yml` · **Phase:** `OTHER/IP-8` · **Resolved:** 2026-12-14 · **Status:** in force

Resolved: **(F1) `.github/FUNDING.yml` in this repository**, naming
`github: [pavelm75]` and nothing else, and published by the sync. It is
reviewed and published like every other tracked file, under the regime
`DG-IP-G` set, and needs no repository beyond the two that exist. The button
shows on `buchar-lang/buchar` only; the website repository carries a file of
its own if its front page should show the button too.

Rejected: **(F2) an organisation-wide default in a new `buchar-lang/.github`
repository**, because it adds a third repository outside the sync regime,
created and kept by the maintainer alone, to cover repositories that can each
carry the one line themselves.

Rejected: **(F3) both F1 and F2**, because two files would name one channel and
would have to be kept in agreement by hand.
