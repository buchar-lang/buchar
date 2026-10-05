<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/SIGN-1 - signing decisions, verified terms, and the verification check

**Commit:** `46eec537` (2026-09-25)

Resolved all five signing decision gates, verified every external programme
term the phase had been written against, and built and proved the verification
check that refuses an improperly signed release image. The certificate purchase
and everything downstream of it moved to `OTHER/SIGN-2`.

## What the phase was for

`DG-INSTALL-1-G` chose an Authenticode-signed image and deliberately left the
certificate class open, because it is a business decision. This phase was the
whole of what that choice requires: an identity, a signature over every shipped
PE with an RFC 3161 countersignature, a verification check, a published SHA-256,
and a winget manifest.

It closes with the decisions taken, the terms verified, and the mechanism built
and tested. It does not close with a signed release, and that was the phase's
own conclusion rather than a shortfall against its plan - see *The two
deferrals*.

## G1 falsified three of the phase's own premises

The specification instructed G1 to verify every programme term before acting on
it, on the grounds that certificate-authority requirements, Microsoft's signing
service, and SmartScreen behaviour had each changed more than once. It expected
confirmation. It got three refutations, and two of the three options in the
phase's principal gate turned out not to exist as described.

**Extended validation no longer carries immediate SmartScreen reputation.**
Microsoft removed the behaviour in 2024; an EV-signed file now builds
reputation on the same terms as an OV-signed one. The specification had called
this "the single reason it is worth its price and its constraints", and
`DG-INSTALL-1-G` had reasoned from it too. Its removal did not weaken the case
for signing - reputation still attaches to the certificate rather than the file
hash, which is the whole mechanism - but it dissolved the case for paying the
EV premium, and with it the engineering argument for forming a company.

**The managed signing service is unavailable to this project.** Azure Trusted
Signing, now Azure Artifact Signing, admits individuals from the United States
and Canada only, and organisations only with three or more years of verifiable
operating history. Both of its doors are shut to an EU natural person, and a
company formed for this release would fail the history test by construction for
three years. The option was worth verifying precisely because its price was an
order of magnitude below a certificate.

**Hardware key storage is mandated rather than chosen.** Since June 2023 the
CA/Browser Forum requires the private key of every publicly trusted
code-signing certificate on certified hardware, so the custody gate was partly
settled before it was asked, and the custody model is a property of the
identity bought rather than a later deployment choice.

Two further findings moved risk rather than options. Ballot CSC-31 cut maximum
certificate validity to **460 days** from 1 March 2026, so renewal now recurs
inside the supported life of one release. And there is no self-service route to
reset publisher reputation and no known-list programme, so a late reaction to a
false positive appeals through the same portal an early submission uses, with
no faster lane.

The findings are dated and sourced in
`docs/references/phases/other-sign-1-g1-findings.md`, which `OTHER/SIGN-2`
inherits. **The lesson to carry is the stage, not the findings.** A phase that
must act on terms set by somebody else should verify them before acquisition,
because this one expected to confirm what it believed and instead changed two
decisions.

## The gates

All five resolved on 2026-09-25; the reasoning is in `docs/visions.md` per DT4,
under *A signature identifies the publisher; it does not buy silence*.

| Gate | Resolution |
| --- | --- |
| DG-SIGN-1-A | A standard certificate issued to Pavel Mokry as a natural person |
| DG-SIGN-1-B | The key on hardware the maintainer holds - a physical token or card, not a CA-operated HSM - and signing as a manual release step |
| DG-SIGN-1-C | Every shipped PE, not the installer alone |
| DG-SIGN-1-D | A direct download with a published SHA-256, plus a winget manifest |
| DG-SIGN-1-E | Submit each release to Microsoft and a multi-engine scan before announcing it |

G2's procurement research added a candidate the gate had not had and that is
worth recording for the reason it was rejected rather than for the rejection.
An **open-source code-signing certificate** is issued to a natural person at
roughly a fifth of a standard one's price and accrues reputation identically.
It names the publisher `Open Source Developer` rather than a personal name, and
it is revoked if the issuer determines it has signed commercially distributed
software. `DG-LICENCE-B` reserved named components for commercial terms and
`DG-LICENCE-H` chose a contribution regime to keep a commercial tree
sublicensable, so taking it would have settled, for about EUR 100 a year, a
question the project twice took care to leave open. Revocation also destroys
the accrued publisher identity, which is the asset signing exists to build. The
saving was small, recurring and reversible; the loss would have been sudden,
total and triggered by a determination this project does not make.

## The two deferrals, and why they are conclusions

**The certificate purchase is deferred behind a working installer.** G1/F4 is
the reason: a certificate lives 460 days, and reputation accrues from
downloads, so one bought before there is anything to download ages without
earning. Buying early would have produced a shorter useful certificate at the
same price. This inverted the specification's own sequencing note, which had
called DG-SIGN-1-A the item on the critical path that no engineering could
shorten - true of the *decision*, which was taken here, and false of the
*purchase*, which has no reason to precede the artefact.

**G3 split, and its first half proceeded without an identity.** The mechanism
does not depend on who signs, so G3a built and proved it against a self-signed
certificate. G3b is re-pinning two configured values.

## What G3a built

Two new files, and no build file touched - the phase's own constraint is that
a build must never require a key, so signing is a release step layered over a
finished image.

`tests/runtime/check_signatures.py` enumerates the PEs under a directory and
asserts five things of each: a signature is present and the file's hash still
matches it, the signer's thumbprint equals the pinned one, the subject names
the expected publisher, an RFC 3161 countersignature is present, and the chain
satisfies `--trust`. It takes `--build dev|stable` like every harness command,
or `--image <dir>` for a staged image, which is why it needs no change when the
installed image finally exists.

`tests/runtime/dev_signing_identity.ps1` creates the development certificate,
signs an image with it, and removes it again. It is a fixture; nothing in a
build calls it, and it is also what manufactures the negative controls.

**Verification reads signatures through `Get-AuthenticodeSignature`, not
`signtool.exe`.** The cmdlet ships with Windows; `signtool` ships with the
Windows SDK, which is not a dependency of this build - the toolchain is
llvm-mingw against a private sysroot - and a verification step harder to run
than the thing it verifies does not get run.

**The development identity is an input, never a mode**, and this is the design
point worth carrying. A self-signed *mode* that relaxed what the check asserts
would be exactly the fallback behaviour the change-discipline rules forbid, and
it would rot in the one way that matters: passing quietly on the day the real
certificate is misconfigured, which is the day the check exists for. So there
is one code path. The five assertions do not know which certificate they are
looking at. The single property a self-signed certificate cannot have - a chain
to a publicly trusted root - is a **required** argument with no default, so the
failure mode of forgetting it is a refusal rather than a weaker check. That is
the whole of the difference between configuration and fallback.

## Files changed

* `tests/runtime/check_signatures.py` - new.
* `tests/runtime/dev_signing_identity.ps1` - new.
* `docs/references/phases/other-sign-1-g1-findings.md` - new. G1's dated
  findings; inherited by `OTHER/SIGN-2`, so it stays in `phases/`.
* `docs/references/phases/other-sign-1-g2-identity.md` - new. The procurement
  paths, the document set, and the custody procedure; inherited by
  `OTHER/SIGN-2` for its deferred purchase, so it stays in `phases/`.
* `docs/references/phases/other-sign-2.md` - new. G3b, G4 and G5, plus the
  deferred purchase.
* `docs/visions.md` - the five resolved gates and their rejections.
* `docs/todo.md` - `OTHER/SIGN-1` removed, `OTHER/SIGN-2` added, the sequencing
  table and the `BUCHAR/INSTALL-4` dependency updated.
* `docs/references/phases/buchar-install.md` - the four references to this
  phase repointed at its successor.
* `docs/references/development/logs/other-sign-1.spec.md` - the phase
  specification, moved here per the work-tracking contract now that the phase
  is closed.

## Generated files regenerated

`out/docs/phase_index.md`, which is untracked and per-worktree. No canonical
language input, generator product, or build artefact was touched: this phase
wrote one Python checker, one PowerShell fixture, and documentation.

## Validated

* `python tests/docs/validate_agent_docs.py` - OK.
* `python tests/docs/check_license_headers.py` - the two new files carry their
  tags. It exits 1 on two **pre-existing** failures in
  `docs/references/development/logs/pascalli-test-3.md`, which carries neither
  SPDX tag. Committed at `1f2b53b5`, untouched here, and left alone under the
  no-opportunistic-cleanup rule. It is a real defect and wants its own DOCS
  phase.
* `git diff --check` - clean. Every file LF, per `.gitattributes`.
* **The negative controls were run rather than assumed**, which the phase's
  validation section required. Measured on the dev tree, 2026-09-25:

| Control | Result |
| --- | --- |
| Unsigned PE | fails, "carries no signature" |
| Signed, no countersignature | fails, naming the expiry consequence |
| Signed, then one byte changed | fails, "modified since it was signed" |
| Signed by an unexpected certificate | fails, printing both thumbprints |
| Self-signed under `--trust public` | fails, the chain does not validate |
| `--trust` omitted | refuses to run, exit 2 |
| Signed and timestamped, correct thumbprint | passes |
| Whole `bin/Release`, 7 PEs, unsigned | 7 of 7 fail |

The countersignature in the positive control is real rather than simulated: it
comes back from a public timestamping authority. That confirms G1/F5 from the
other direction - a TSA countersigns without validating the signing certificate
- and it means the timestamping half of G3 was fully proved without a purchased
certificate, which was not expected when G3 was split.

## Remaining risk

* **Public trust is configured, not demonstrated.** It is the one property a
  self-signed certificate cannot have, so `--trust public` is asserted by
  configuration until `OTHER/SIGN-2` pins a real root. The check refuses to run
  without being told which to demand, which converts the gap into an explicit
  argument rather than an assumption, but it does not close it.
* **Token friction is unexercised.** PIN prompts, smartcard drivers and
  timestamping-service rate limits appear only with the real certificate.
  A day of surprises at G3b is expected and is the cheapest place to pay it.
* **The check has never seen a real installer**, because none exists.
  `BUCLE/HELP-1` and `BUCHAR/INSTALL-2` and `-3` are open. It takes a directory
  so that pointing it at the staged image needs no change - but that is a claim
  about a code path, not a measurement.
* **A PE is identified by extension**, `.exe` and `.dll`. Adequate for an image
  that is entirely ours; it would miss an oddly-named PE.
* **G1's findings are dated and they expire.** Every term in them has changed at
  least once and three changed within twenty-four months. `OTHER/SIGN-2` must
  re-run G1 before purchasing rather than trusting the page.
* **Certificate renewal is an unowned calendar item.** At most 460 days, with
  credible reports of publisher reputation resetting on renewal and on CA
  intermediate migrations - undocumented behaviour this project cannot plan
  around. Nothing in this repository tracks the date.
* **`BUCLE/REPRO-1` should land before the first signed release**, so a
  signature does not publish the maintainer's directory layout under the
  publisher's own name.
* **A development certificate exists in the maintainer's user store**,
  `CN=BUCHAR Development Signing (NOT FOR RELEASE)`, expiring 2027-12-29. Its
  key is exportable, which a real signing key must never be, and that is why
  the subject says what it is. `dev_signing_identity.ps1 -Action Remove`
  deletes it.
