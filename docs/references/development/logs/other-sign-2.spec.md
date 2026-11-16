<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/SIGN-2 - the purchased identity, the signed release, and its channels

Closed specification, kept beside its log: `other-sign-2.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed 2026-11-16 after G2R and G3b.** G4 and G5, and the
validation items that need a published download, continue as `OTHER/SIGN-3`
(`docs/references/phases/other-sign-3.md`). Every signing decision is taken;
`OTHER/SIGN-1` resolved DG-SIGN-1-A through -E and its log records them.

**The purchase runbook is an internal document.** `signing_identity_purchase.md`
(the vendors, the documents and the steps) and `signing_toolchain_setup.md`
(reproducing the signing toolchain on a new machine) live in
`buchar-internal/docs/signing/`, beside the canonical checkout, since
2026-10-19. They are never tracked; ask the maintainer for them.

## What G2R produced (2026-11-16)

A standard code-signing certificate, ordered 2026-10-27 and installed on the
maintainer's token on 2026-11-16. Both values below are public; they are what
every signature carries.

| | |
| --- | --- |
| Subject | `CN=Pavel Mokry, O=Pavel Mokry, S=Liberecký kraj, C=CZ` |
| Thumbprint | `20B374FC5C590A577D9D9B9E8456700A69A19F99` |
| Issuer | Sectigo Public Code Signing CA E36, under Sectigo Public Code Signing Root E46 |
| Valid | 2026-10-27 to 2027-10-28 |
| Key | ECC P-384, on the token |

Measured on a smoke-test signature of `buchar.exe`, never distributed:

* **The CA issued the name in ASCII.** The request asked for `Pavel Mokrý`; the
  certificate says `Pavel Mokry`, which is therefore `--subject` and the winget
  `Publisher`. Only `S=` is non-ASCII.
* **The check passes on an ECDSA signature** at `--trust release`: signed,
  RFC 3161 timestamp, pinned thumbprint, subject, publicly trusted chain.
* **The check lost diacritics, and is fixed.** Windows PowerShell 5.1 wrote the
  subject in the console code page, so `S=Liberecký kraj` reached the
  comparison as `Liberecky kraj`. `check_signatures.py` now has PowerShell
  send the subject and the path as Base64 of their UTF-8 bytes. Setting
  `[Console]::OutputEncoding` was tried first and rejected: it changes the code
  page of the console the whole terminal shares. G3b is therefore
  configuration plus this one fix, not configuration alone.
* **The signed cut passes** (dry run in the phase worktree, 0.1.194, Stable
  configured with the thumbprint): `release.py --trust release --subject
  "Pavel Mokry"` verified every PE in both products' archives and installers -
  BUCHAR 4 and 5, bglab 1 and 2 - with no failure. The record is not
  publishable only because the worktree was dirty. The generated uninstallers
  are checked over an installed copy, as `release_constraints.md` records:
  BUCHAR's, installed in Windows Sandbox, is `Valid`, signed by the pinned
  thumbprint, and timestamped by DigiCert's RFC 3161 responder.
* **SmartScreen was not exercised by the Sandbox run.** Explorer named the
  publisher "Pavel Mokry", which is the signature, not a reputation verdict.
  The manual sandbox has networking disabled and its mapped files carry no
  Mark of the Web, so SmartScreen had nothing to consult and no reason to run.
  The before-and-after evidence the validation asks for needs a real download,
  and so moves to `OTHER/SIGN-3`.
* **All five negative controls fail as they should against the real
  certificate**, each with its own message: unsigned, modified after signing,
  wrong thumbprint, wrong subject, and signed without a timestamp (run by the
  maintainer, since it needs the token's PIN). In the last, the chain still
  verifies: the missing timestamp is the only defect, and the only failure.
* **The chain is not put on trust by the token.** The intermediate may sit on
  the token; the root does not, because Windows copies a root from a smart card
  into the user's trusted roots, and a release check must not pass on trust that
  holds on one machine only.

**Where the procedure lives (maintainer, 2026-11-16).** The signing commands -
toolchain, token, certificate, signed release, negative controls - are internal:
`tooling_14_code_signing.md` in `buchar-internal/docs/signing/`, beside the
canonical checkout. The tracked recipe (`installer_from_scratch.md` and tooling
sheet 11) shows only where each of its parts falls in the release order, and
names it without linking it. The timestamp authority stays the default.

## What OTHER/SIGN-1 left, and why

`OTHER/SIGN-1` took the decisions, verified the external terms, and built the
mechanism. It deferred two things on purpose, and both reasons still hold.

**The purchase waits for an installer worth signing.** A publicly trusted
code-signing certificate now lives at most 460 days - CA/Browser Forum ballot
CSC-31, effective 1 March 2026 - and SmartScreen reputation accrues from
downloads. A certificate bought before there is anything to download therefore
ages without earning, and arrives at its first release shorter than it needed
to be, at the same price. This is the whole of the reason, and it expires the
moment a beta-tested installer exists.

**The mechanism was proved without an identity**, because it does not depend on
one. `OTHER/SIGN-1B` built the signing step - `sign_image.ps1`,
`cpack_sign_payload.cmake`, and the CMake `SignTool` wiring behind
`BUCHAR_SIGN_THUMBPRINT` - and `tests/packaging/check_signatures.py`, into
which `DOCS/SIGN-2` merged the integrity and thumbprint assertions of
`OTHER/SIGN-1`'s own checker. `release.py` runs it with the thumbprint the
build signed with. G3b is configuration: that thumbprint, and the subject the
certificate carries.

Inherited, and read before acting:

* `other-sign-1-g1-findings.md` - the verified programme terms, dated
  2026-09-25. **Dated on purpose.** Re-run it before purchasing.
* `other-sign-1-g2-identity.md` - the procurement paths, the document set, and
  the custody procedure. G2R below is its execution.
* `docs/references/development/logs/other-sign-1.md` - the decisions and what
  the check asserts.
* `docs/references/development/logs/other-sign-1.spec.md` - the closed
  specification, for the reasoning behind a stage rather than its content.

## What is asked

Unchanged from its predecessor, and worth restating because it is the only
measure of this phase. A programmer-physicist downloads the installer on
Windows 11 and runs it without being told the file is dangerous and its
publisher unknown. `DG-INSTALL-1-G` chose option G2 for that outcome, and this
phase is the last of what G2 requires.

**What it cannot promise, and the release note must not.** SmartScreen is a
reputation filter. After `OTHER/SIGN-1`'s G1/F1 there is no certificate class
that buys immediate reputation, so early users of a new certificate will see a
warning whatever was bought. The deliverable is the best available reduction of
it, and "signed", "timestamped" and "reproducible" are the accurate words.
Nothing claims "certified", which in several markets is a term of art and in
some a regulated claim.

## Entry conditions

This phase cannot start on the first two and should not start on the third.
**All three hold on 2026-10-05**: `BUCHAR/INSTALL-4` delivered S7 on
2026-09-30, `BUCLE/REPRO-1` landed as `e049241a`, and the second is the
maintainer's own.

1. **A beta-tested installer exists.** `BUCLE/HELP-1`, `BUCHAR/INSTALL-2` and
   `-3` produce the image and the installer; `BUCHAR/INSTALL-4` S7 applies the
   signature to it. Without them there is nothing to sign and no reason to
   start the certificate's clock.
2. **The maintainer is ready to validate an identity**, in person, against
   documents only the maintainer holds. `other-sign-1-g2-identity.md` lists the
   set. Assembling it is the long pole and can be done at any time.
3. **`BUCLE/REPRO-1` has landed.** A binary carrying the absolute build path,
   signed, publishes the maintainer's directory layout under the publisher's
   own name - which is the one place an unreproducible build stops being an
   inconvenience and becomes a disclosure. This phase records the dependency
   rather than assuming the ordering.

## Constraints

Carried from `OTHER/SIGN-1` because they govern this phase's work rather than
its predecessor's, and each is still live.

* **A build must never require a key.** An ordinary `cmake --build` produces
  unsigned binaries and every test passes on them. Signing is a release step
  layered over a finished image, or no contributor and no clean-machine run can
  build the project.
* **No key, token PIN, or credential enters the repository**, the build tree, a
  script's default, or a log. The signing step reads its identity from the
  environment of whoever runs it.
* **The identity stays an input, never a mode.** `check_signatures.py` has one
  code path and `--trust` defaults to `release`, so forgetting to name a level
  demands public trust rather than a quieter check. G3b must not add a branch to it;
  if something cannot be expressed as a pinned value, that is a finding worth
  recording rather than a reason to special-case a release.
* **Signing is verified, not intended.** The same discipline
  `check_license_notices.py` applies to notices: verify the artefact.

## Stages

| Stage | Concept | Deliverable |
| --- | --- | --- |
| **G2R - The deferred purchase** | Re-run G1's verification, assemble the documents, choose a CA, read its subscriber agreement and certification practice statement, buy, validate, receive the token | A usable signing identity, and its subject and thumbprint recorded |
| **G3b - The same mechanism, real identity** | Configure the Stable preset with `BUCHAR_SIGN_THUMBPRINT`, run `release.py --build stable --trust release --subject <the certificate's subject>`, and re-run the check's negative controls against the real certificate | A signed image, checked, with no code change |
| **G4 - Publication** | The SHA-256 manifest, the download page, the winget manifest, and the release note that states what the signature does and does not promise | A downloadable release |
| **G5 - False positives** | Pre-release submission to Microsoft and to a multi-engine scan, and a documented route for a user who hits a detection | A response procedure, written before it is needed |

G2R keeps its name from `OTHER/SIGN-1`'s G2 rather than being renumbered,
because it is the same stage deferred and its specification is the inherited
page. It is a stage rather than an entry condition because work with no stage
has no owner, which is the failure the work-tracking contract exists to
prevent.

**G2R is calendar time; everything after it is days.** On the chosen path -
a standard certificate to a natural person - issuance is a few business days
once documents are accepted, so the long pole is the documents and, where the
CA requires one, reaching a notary.

## What each stage must not skip

**G2R.** Re-run G1 first. Every term in the inherited findings has changed at
least once, and three changed within twenty-four months of being written; the
page is evidence of what was true in September 2026 and is not authority
afterwards. Read the CA's own subscriber agreement and certification practice
statement, not a reseller's summary, and record what they say about revocation,
renewal and reissue - `OTHER/SIGN-1` rejected the cheap open-source
certificate on a revocation condition, and a condition of that kind is found
only by reading the contract.

**G3b.** Re-run the negative controls against the real certificate rather than
trusting that they passed against the development one. They exercise different
code only in what `--trust release` accepts, which is precisely the assertion
the development identity could never test.

**G4.** The published SHA-256 is checked from a second machine after download,
not from the build tree. A hash computed where the file was built proves that
the build was consistent with itself.

**G5.** Submit before announcing. `OTHER/SIGN-1`'s G1/F8 found no self-service
reputation reset and no known-list programme, so a detection found after
announcement is appealed through the same portal a pre-submission uses, with no
published turnaround. Late submission does not buy a faster answer; it moves
the wait to after users have met the detection.

## Decision gates

**None open.** DG-SIGN-1-A through -E are resolved and recorded in
`docs/decisions/release.md` under *A signature identifies the publisher; it does not buy
silence*. This phase executes them.

A gate would open if G2R's reading of a CA's contract contradicts what
DG-SIGN-1-A assumed - a use restriction, a publisher-name constraint, or a
revocation condition on the standard certificate. That is the one thing in this
phase that could reopen a decision rather than carry it out, and the
instruction is to stop and raise it rather than to buy around it.

## Validation

* Every PE in the installed image and the installer itself verify with a
  publicly trusted chain and carry an RFC 3161 countersignature, asserted by
  `tests/packaging/check_signatures.py --trust release`, run by `release.py`,
  rather than inspected by hand.
* The check's negative controls are run against the real certificate rather
  than assumed: an unsigned binary, a signed binary with no timestamp, a
  modified binary, and a binary signed by an unexpected subject each fail with
  their own message.
* A build with no signing identity present produces the complete unsigned image
  and passes every other check, so nothing in the ordinary path acquired a key
  dependency.
* The published SHA-256 matches the published file, checked from a second
  machine after download.
* A download-and-install run on a clean Windows 11 image records what
  SmartScreen actually did, with a screenshot, before and after the signature.
  This is the only evidence the objective was met, and it is evidence about one
  moment rather than a guarantee.
* `BUCHAR/INSTALL-3`'s S6 gate, `tests/packaging/check_sandbox_install.py`,
  passes against the signed installer.
* `python tests/docs/validate_agent_docs.py` and `git diff --check`.

## Remaining risk

* **The outcome is not fully in the project's control.** SmartScreen's
  behaviour is Microsoft's, undocumented in its thresholds, and subject to
  change. This phase can make the publisher identifiable and the artefact
  verifiable; it cannot promise a silent first run, and after G1/F1 no
  certificate class can.
* **Reputation is less durable than the model assumes.** There are credible
  reports of publisher reputation resetting on certificate renewal and after a
  CA migrated subscribers to a new intermediate. Neither is documented and
  neither can be planned around.
* **Renewal is an unowned calendar item**, now at most 460 days and therefore
  recurring inside one release's supported life. Nothing in this repository
  tracks it, and this phase should decide where it lives rather than leave it
  to be discovered by an expired certificate.
* **The first real signature is the first ECDSA one.** Retired 2026-11-16: the
  check passes on ECDSA P-384 signatures at `--trust release`, on a single file
  and on both products signed inside `cpack`.
* **The subject may not be ASCII.** Retired 2026-11-16: the common name is
  ASCII, and the one non-ASCII field, `S=`, exposed the diacritics defect fixed
  in `check_signatures.py`.
* **Certificate custody is a long-lived obligation.** A lost token ends that
  certificate and every reputation accrued against it; there is no backup,
  because a backup is a second copy of the publisher's identity. That is
  accepted rather than mitigated, and it is permanently one person's.
* **Nothing here is legal advice.** A CA's subscriber agreement is a contract,
  and the kind of review `OTHER/LICENCE` already owes its own documents applies
  to reading one.
