<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-6 - the GitHub Sponsors profile (IP-M4)

Specification for one open phase. Queue entry: `docs/todo.md`. Campaign:
`docs/references/phases/other-ip.md`, milestone IP-M4.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed on 2026-12-14.** The profile has been live since that day.
The record is `docs/references/development/logs/other-ip-6.md`.
`DG-IP-6-A` was resolved on 2026-12-14 as T1. GitHub's terms were re-read the
same day, and the drafts were written, checked and pasted; all three are
below.

## What is decided

The website repository decided the channel, as `DG-SPONSOR-1-A`, on
2026-10-28 (its `docs/visions.md`, *Sponsorship comes through GitHub Sponsors
alone*), and this phase carries it out without reopening it:
- **one channel**: GitHub Sponsors on the maintainer's account, `pavelm75`;
  no bank details anywhere, and nothing else is the project's;
- **it opens when the source repository is public**, which is `OTHER/IP-4`;
- **the payouts reach the maintainer personally**, so the tax is the
  maintainer's; the tax, trade-licence and employment checks are done before
  the first contribution, and the same checks gate any service offer;
- **the site's sponsors page states five claims** about the channel
  (`landing_claims.md`, *Sponsors*, SP1-SP5), which the profile must not
  contradict.

That record also says GitHub's terms are re-read from its own documentation
when the channel opens. This phase does the re-read first: eligibility and
region, fees, the payout and tax setup, and how long GitHub's review of an
application takes.

## What is asked

A profile at `github.com/sponsors/pavelm75` that is live, says true things, and
promises nothing the project cannot keep.

- **The agent drafts**, for the maintainer to edit and paste:
  - the profile's introduction: what BUCHAR is, in the reader's words, and
    that the project is one person's voluntary work;
  - what the money pays for, stated as fact: the maintainer's time, the
    code-signing certificate, renewed at most every 460 days under CA/Browser
    Forum ballot CSC-31 (`docs/decisions/release.md`, *What these gates do not
    settle*), and the domains;
  - the tiers the gate below chooses, and the welcome message a new sponsor
    receives.
- **The agent checks the drafts** against `TRADEMARKS.md` (no tier grants use
  of a mark), `CONTRIBUTING.md` and `DG-LICENCE-H` (sponsorship buys no licence,
  no commercial terms, and no exemption from the agreement), the site's
  SP1-SP5 and its privacy page, and the release note's wording (nothing is
  "certified").
- **The maintainer** enables two-factor authentication if it is not on,
  applies, sets up the payout and the tax form GitHub asks for, records the
  three checks as done or not done, and publishes the profile once
  `buchar-lang/buchar` is public.

The application may be filed before `OTHER/IP-4` closes, to absorb GitHub's
review time, if the maintainer chooses: filing is not opening, and the profile
stays unpublished until the repository is public.

**Corrected on 2026-12-14** by the re-read: GitHub's approval puts the profile
live by itself, so *Request approval* is the act of publishing, and no
separate publish step follows it. The repository was already public when the
application was made, so the paragraph above no longer applies.

## Decision gate

### DG-IP-6-A - what a sponsor receives

| Option | Tiers | Trade-off |
| --- | --- | --- |
| T1 | Thanks only: a monthly and a one-time amount of the sponsor's choosing, and a few suggested amounts with no reward attached | Nothing to deliver and nothing to keep current. GitHub shows a sponsor publicly only if the sponsor chooses; the project keeps no list |
| T2 | Recognition: named tiers, and sponsors who opt in are listed in `README.md` and on the site | Visible thanks, which some companies sponsor for. A list in two repositories to keep current, and the site's privacy page then has a second kind of data to describe |
| T3 | Services: tiers with priority issue handling, consulting or support hours | The largest sums. It is a commercial offer, gated by the same checks as `DG-AUDIENCE-1-A`'s service offers, and a promise of one person's time |

**Recommendation: T1.** The project is pre-1.0 and one person's; a reward is a
recurring obligation, and a service is a contract. T2 can be added later
without breaking anything a sponsor was promised; T3 waits for the checks.
Route: `docs/decisions/repository.md`, because the answer binds what
`OTHER/IP-8` writes into `README.md` and `.github/`.

**Resolved on 2026-12-14 as T1, thanks only,** by the maintainer. The record
is in `docs/decisions/repository.md`, *What a sponsor receives*, governed by
`README.md`.

## The re-read of GitHub's terms, 2026-12-14

Read from GitHub's documentation as a web search returned it, because the
pages themselves could not be fetched in this session. The maintainer then
read the live pages on 2026-12-14, *About GitHub Sponsors* and *Setting up
GitHub Sponsors for your personal account*. That reading confirmed the region
and the review time, and added the last three rows.

| Subject | What GitHub says now | Against 2026-10-28 |
| --- | --- | --- |
| Eligibility | An individual who contributes to open source and resides in a supported region; the bank account's region must match the residence. Two-factor authentication is required | Unchanged |
| Region | The Czech Republic is on the list of supported regions (confirmed on the live page, 2026-12-14; first added in April 2020, GitHub changelog, 2020-04-27) | Unchanged |
| Fees | None on a sponsorship from a personal account. From an organisation, up to 6%: 3% card processing and 3% GitHub service, and only the latter if it pays by invoice, minimum US$5,000 | Unchanged for the personal case `DG-SPONSOR-1-A` relied on; the organisation fee is new to the record, and the drafts make no claim about fees |
| Receipt | The sponsorship shares the sponsor's billing date, payment method and receipt (SP2) | Unchanged |
| Tax | A non-US taxpayer submits form W-8BEN (an individual) before the profile can be published; GitHub may report the date, amount, country and whether the payer was a business | Not in the earlier record |
| Tiers | At most 10 monthly and 10 one-time tiers, in US dollars, each with an optional welcome message shown after payment and in the welcome e-mail. Custom amounts take a recommended or a minimum amount. **A published tier's price cannot be edited**: the tier is retired and a new one created, and existing sponsors stay on the retired one | Not in the earlier record |
| Review | "It may take a few days for GitHub to review your application" (confirmed on the live page, 2026-12-14). GitHub's community FAQ says usually 6-8 working days, longer in busy periods, and that support cannot expedite it; some reports are of weeks or months | Not in the earlier record |
| Publication | "After we approve your application, your profile will automatically be live on GitHub Sponsors." *Request approval*, the last step, is therefore the act of publishing | Not in the earlier record |
| Order | *Get sponsored* first, which GitHub reviews. Only then can the profile, the tiers, the Stripe Connect account and the tax form be filled in. *Request approval* comes last | Not in the earlier record |
| Payout route | Chosen when joining: a bank account through Stripe Connect, or a fiscal host. A fiscal host can be set only at sign-up. Name and date of birth are hard to change once the Stripe Connect application is submitted | Not in the earlier record |

Two changes bear on the drafts. The fixed tier price is why the suggested
amounts below are few, and why the maintainer settles them before requesting
approval. The payout route must be chosen when joining. The profile also offers an optional *Opt-in to get featured on
github.com/sponsors*. It promises a sponsor nothing, so it is the
maintainer's choice and does not touch T1.

## The drafts

For the maintainer to edit and paste. Each field is named as GitHub's
profile editor names it. The setup page shows no length limits; the editor
enforces any it has. The drafts name no website page: `buchar-lang.org`
does not resolve yet (`OTHER/IP-8` carries that).

### Short bio

> I build BUCHAR, a compiled language for science and engineering with
> physical units in its type system, and BUCLE, the compiler chassis it stands
> on. One person's voluntary, open-source work.

### Introduction

> I'm Pavel Mokrý, and I build **BUCHAR** and **BUCLE**.
>
> BUCHAR is a statically typed, compiled language for scientific and
> engineering computation. Physical dimensions are part of its type system, so
> adding a joule to a watt is a compile error rather than a plausible wrong
> number. A symbolic engine runs while the compiler runs: it differentiates,
> simplifies and solves, and folds the answer into the program as an ordinary
> value. It produces native Windows executables through LLVM.
>
> BUCLE is the chassis underneath: a language is described in a grammar and a
> few JSON files, and its frontend, semantic passes and lowering are generated
> from that description.
>
> All of it is open source, under Apache-2.0 with the LLVM Exception, at
> [buchar-lang/buchar](https://github.com/buchar-lang/buchar). It is one
> person's voluntary work.
>
> **What sponsorship pays for**
>
> - My time on the compiler, the language and their documentation.
> - The code-signing certificate that signs the Windows installers. A
>   certificate now lasts at most 460 days, so it is renewed at least that
>   often.
> - The project's domains.
>
> **What sponsorship is**
>
> It is thanks, and it carries no reward. It buys no licence and no commercial
> terms: the source is already yours under its open licence, and a code
> contribution needs the contributor agreement whoever sends it. It grants no
> use of the BUCHAR or BUCLE names or marks beyond what
> [TRADEMARKS.md](https://github.com/buchar-lang/buchar/blob/main/TRADEMARKS.md)
> allows everyone, and no support or priority for an issue.
>
> GitHub takes the payment, under its own terms, gives you the receipt, and
> pays it out to me personally. This profile is the project's only sponsorship
> channel. The project never asks for a bank transfer or for a payment in a
> message, and a request for money in its name made any other way is not from
> it; please report one to contact@buchar-lang.org.
>
> You choose on GitHub whether others can see your sponsorship. I see, on
> GitHub, the sponsorships my account receives, and the project keeps no list
> of sponsors.

### Tiers

T1's tiers differ only in amount. Proposed, for the maintainer to change
before publishing, since a published price is fixed:

| Kind | Amounts | Name |
| --- | --- | --- |
| Custom amounts | enabled, monthly and one-time; GitHub's minimum, no recommended amount | - |
| Monthly | US$5, US$15, US$50 | none beyond the amount |
| One-time | US$25, US$100 | none beyond the amount |

Every tier's description, with its amount and kind filled in:

> <amount> <a month | once> towards the maintainer's time, the signing
> certificate and the domains. Thank you. This tier carries no reward: every
> tier is the same thanks, at a different amount.

**Featured work:** `buchar-lang/buchar`. **Sponsorship goal:** none, because a
goal is a figure to keep current.

### Welcome message

The same on every tier:

> Thank you for sponsoring BUCHAR. Your sponsorship goes to the project's
> running costs and my time on it, and that is all it does: it carries no
> reward, no support or priority, no licence or commercial terms, and no use of
> the project's names or marks. GitHub sends you the receipt. You choose on
> GitHub whether others can see your sponsorship; the project keeps no list.
> To reach me about the project, open an issue at
> https://github.com/buchar-lang/buchar or write to contact@buchar-lang.org.
>
> Pavel Mokrý

## The checks, 2026-12-14

Every sentence in the drafts above, against the source that bounds it.

| Source | What it requires | Where the drafts meet it |
| --- | --- | --- |
| `TRADEMARKS.md` | No tier grants use of a mark | *What sponsorship is*, and the welcome message, say sponsorship grants no use beyond what the policy allows everyone; no tier names a mark use |
| `CONTRIBUTING.md`, `DG-LICENCE-H` | Sponsorship buys no licence, no commercial terms, no exemption from the agreement | The same two places say so in those words. The commercial licences `CONTRIBUTING.md` mentions are not offered on the profile |
| `DG-IP-6-A` T1 | No reward, no list | Every tier description and the welcome message; no tier is named for a reward |
| `DG-AUDIENCE-1-A` | No service offered before the checks | "no support or priority for an issue" |
| SP1 | One channel, GitHub Sponsors on the maintainer's account | "This profile is the project's only sponsorship channel" |
| SP2 | GitHub takes the payment under its terms and gives the receipt | Stated in the introduction and in the welcome message |
| SP3 | The channel opens when the source is public | Agrees: the profile is published only after the repository is public, which it has been since IP-M2 closed on 2026-12-12. The site's "which it is not yet" is now untrue; `OTHER/IP-8` hands that to the website |
| SP4 | No bank transfer, no account number, no payment in a message; anything unnamed is not the project's | The introduction's channel paragraph, with the same reporting address as the site |
| SP5, the privacy page | The site collects nothing; the sponsor chooses visibility on GitHub; the maintainer sees the sponsorships on GitHub | The drafts name no site page and promise no data the privacy page does not describe; the visibility and what the maintainer sees are stated as the privacy page states them |
| The release note | Nothing is "certified" | The certificate is named only as what signs the installers and how often it is renewed. No draft says *certified*, *verified* or *safe* |
| `docs/decisions/release.md` | The 460-day limit, CA/Browser Forum ballot CSC-31 | "lasts at most 460 days, so it is renewed at least that often" |
| GitHub's fees | The drafts claim no fee | No draft says the whole amount reaches the maintainer, because an organisation's sponsorship carries GitHub's fee |

## The maintainer's checklist

In order; the phase closes after the last one.

1. Two-factor authentication on `pavelm75`.
2. Confirm the region and the review time on the live pages.
3. Join through *Get sponsored*, as an individual, choosing the payout route.
   Wait for GitHub's first review.
4. Fill in the profile: the short bio, the introduction and the featured work.
   Then the tiers and the custom amounts, each tier with the welcome message,
   as edited. Settle the amounts first, because a published price is fixed.
5. The payout and the tax form GitHub asks for.
6. The three checks: tax, trade licence and employment. They are the
   maintainer's, and are kept outside this repository.
7. *Request approval*. GitHub's approval puts the profile live.
8. Read `github.com/sponsors/pavelm75` signed out, against the drafts as
   pasted. Record the date the profile went live, for `OTHER/IP-8` and the
   website's handout.

## Validation

- The re-read of GitHub's terms, dated, with what changed since 2026-10-28.
- The profile, read on GitHub while signed out, against the drafts and the
  checks above.
- `python tests/docs/validate_agent_docs.py` and `decision_routes.py --check`.

## Remaining risk

- **GitHub's review is outside the plan.** It may take longer than the rest of
  the route; IP-M6 waits for it, and nothing else does.
- **Tax and trade-licence questions are the maintainer's**, and nothing here is
  advice about them.
- **A personal profile is a personal page.** The sponsor sees the maintainer's
  account, not the project's organisation; `DG-SPONSOR-1-A` chose that.
