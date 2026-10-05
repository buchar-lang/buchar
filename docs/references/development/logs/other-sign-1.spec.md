<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/SIGN-1 - code signing, publisher reputation, and the download path

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: open. G0 and G1 are complete; G2 is specified and awaiting
purchase.** All five decision gates resolved on 2026-09-25 and their rationale
is in `docs/visions.md` per DT4, beside the `OTHER/LICENCE` records, because
this phase decides who the publisher *is* as much as how a file is signed.

**What was decided.** DG-SIGN-1-A: a standard certificate issued to Pavel Mokry
as a natural person. Then B1 with the key on a physical token or card, C1 over
every shipped PE, D1 for a direct download with a published SHA-256 plus a
winget manifest, and E1 for pre-announcement submission.

**G1's findings supersede this document's programme terms**, as this document
asked them to. They are in `other-sign-1-g1-findings.md`, dated, and they
refute three beliefs stated below: extended validation no longer carries
immediate SmartScreen reputation (F1), the managed service is very likely
unavailable to this project (F2), and hardware key storage is mandated rather
than chosen (F3). Each statement they overturn is marked where it appears, and
the option tables below are left as written so the record shows what was
decided against.

**G2's purchase is deferred behind a working installer** (2026-09-25).
`other-sign-1-g2-identity.md` carries the chosen path, the document set, and
the custody procedure; what is left is purchase, identity validation, and
receipt of the token, performed by the maintainer. The deferral is not
convenience: G1/F4 cut certificate validity to 460 days, and reputation accrues
from downloads, so a certificate bought before there is something to download
ages without earning. It is bought when the beta-tested installer exists.

**G3 is therefore split**, and G3a proceeds now. The mechanism does not depend
on who signs, so it is built and proved against a self-signed identity, and
G3b re-pins two configured values to the purchased certificate. The section
below states why that is configuration rather than fallback. The signing
invocation in the packaging step belongs to `BUCHAR/INSTALL-4` S7; this phase
owns the verification check, which `buchar-install.md` already assigns to it.

## What is asked

A programmer-physicist downloads the installer on Windows 11 and runs it
without being told by the operating system that the file is dangerous and its
publisher unknown. That outcome is what `DG-INSTALL-1-G` chose option G2 for,
and this phase is the whole of what G2 requires.

## What the mechanism actually is, and what it cannot promise

Microsoft Defender SmartScreen is a **reputation** filter, not a signature
check. Two facts follow and they decide everything below.

**Reputation attaches to an identity, and an unsigned file has none.** An
unsigned binary accrues reputation against its own hash, so every rebuilt
release starts from zero and warns every early user. A signed binary accrues
reputation against the signing certificate, so it carries across releases and
across files - the installer, the compiler, and the viewer all benefit from
what any of them earned.

**A signature is necessary and, on its own, may not be sufficient.** With a
standard (organisation-validated) certificate the publisher builds reputation
over downloads and time, so early users of a new certificate can still see a
warning. An extended-validation certificate has historically carried immediate
SmartScreen reputation, which is the single reason it is worth its price and
its constraints. Microsoft publishes no service level for either, so this
phase's deliverable is *the best available reduction of the warning*, and a
release note must not promise its absence.

> **Superseded by G1/F1.** Microsoft removed that behaviour in 2024 and its
> current guidance states no EV exemption. An EV-signed file now builds
> reputation on the same terms as an OV-signed one, so extended validation buys
> no reduction of the warning at all. The sentence that survives is the last
> one: the deliverable is the best available reduction, and the release note
> promises nothing.

**The certificate class question is not free, and it lands on a decision this
project already took.** Extended validation is issued to organisations.
`DG-LICENCE-A` resolved the copyright holder to Pavel Mokry, the natural
person, explicitly keeping the path to a company open because economic rights
move in one contract. Choosing EV means walking that path now; choosing a
standard individual certificate means accepting a reputation-building period on
the first release. That is a business decision with an engineering consequence,
not the other way round, and DG-SIGN-1-A is where it is taken.

> **Narrowed by G1/F1 and G1/F6.** Both classes now carry a
> reputation-building period, so the trade this paragraph describes is not
> reputation against entity formation - it is only the publisher name and the
> entity itself against their cost. G1/F6 also found an EV sole-proprietor tier
> that validates a natural person without a registered entity, which this
> paragraph's "EV is issued to organisations" does not anticipate. It remains
> true that the decision is the maintainer's and not an engineering one.

**Every programme term in this document must be verified before it is acted
on.** Certificate-authority requirements, Microsoft's signing service
eligibility, and SmartScreen's behaviour have all changed more than once. The
statements here are what was believed when the phase was written; G1's first
task is to confirm each against the current terms and record what it found.

> **Done, 2026-09-25**, in `other-sign-1-g1-findings.md`. Three of the terms it
> asked about had changed. This instruction stays because the findings page
> inherits it: it is dated for the same reason, and it expires the same way.

## What the repository already settles

- **`DG-INSTALL-1-G` chose G2**: Authenticode-signed installer and
  executables, published SHA-256, and a winget manifest. Whichever certificate
  is used, the signature carries an RFC 3161 timestamp countersignature -
  without one, a signature stops validating when the certificate expires, which
  is a defect only a long-lived artefact exposes, and a supported build is
  exactly that. `OTHER/QUALIFY` names the same requirement from the support
  side.
- **The suite is small and entirely ours.** After `DG-INSTALL-1-A` and
  `BUCLE/HELP-1`, the shipped PE set is `buchar.exe`, `bu_help.exe`, the
  installer, and - depending on `DG-INSTALL-1-D` - an uninstaller the installer
  generates. Nothing third-party is redistributed as a binary.
- **`DG-INSTALL-1-D` recommends CPack's Inno Setup generator**, which signs the
  uninstaller as well as the installer through its `SignTool` directive. An
  uninstaller nobody signed is an unsigned executable the user runs later, on
  a machine where the publisher was already trusted.
- **Reproducibility is unfinished and it intersects here.** `BUCLE/REPRO-1`
  records 69 occurrences of the absolute build path inside `buchar.exe`. A
  signature over that binary publishes the maintainer's directory layout under
  the publisher's own name, which is the one place an unreproducible build
  becomes a disclosure rather than an inconvenience.
- **`OTHER/QUALIFY` Q5 wants a bill of materials** and notes the EU Cyber
  Resilience Act obligation. Signing and an SBOM are the two halves of
  "attested" in that campaign's ladder, and they are produced by the same
  release step.
- **The SBOM's inputs exist.**
  `tests/runtime/check_license_notices.py` already classifies every component
  that ships, verified against the staged artefacts.

## Constraints on this phase

- **A build must never require a key.** An ordinary `cmake --build` produces
  unsigned binaries and every test passes on them. Signing is a release step
  layered over a finished image, never a compile-time dependency, or no
  contributor and no clean-machine run can build the project.
- **No key, token PIN, or credential enters the repository**, the build tree,
  a script's default, or a log. The signing step reads its identity from the
  environment of whoever runs it.
- **Signing is verifiable and the verification is automated.** A release check
  enumerates every PE in the image and fails if any is unsigned, untimestamped,
  or signed by an unexpected subject. The same discipline
  `check_license_notices.py` applies to notices: verify the artefact, not the
  intent.
- **Nothing claims "certified".** `OTHER/QUALIFY` states why: in several
  markets it is a term of art and in some a regulated claim. "Signed",
  "timestamped" and "reproducible" are accurate and say what a reader needs.
- **The VSIX is not this phase's.** A Visual Studio Marketplace package is
  signed by the Marketplace, not by the publisher, so
  `DG-INSTALL-1-J`'s local-VSIX path carries no Authenticode question.

## The development identity, and why it is not a fallback

G3a signs with a self-signed certificate. The risk in that is specific and this
section exists to close it: a "self-signed mode" that relaxes what the check
asserts is exactly the fallback behaviour the change-discipline rules forbid,
and it would rot in the one way that matters - passing quietly on the day the
real certificate is misconfigured, which is the day the check exists for.

**The identity is an input, never a mode.** There is one code path. The check
always requires a signature, always requires the signer's thumbprint to equal a
value it was given, and always requires an RFC 3161 countersignature. What
changes between G3a and G3b is which thumbprint and which subject are pinned.

**Trust is named explicitly on every invocation, and has no default.** The one
property a self-signed certificate cannot have is a chain to a publicly trusted
root, so that property is a required argument rather than an inferred one:
`--trust public` demands a chain Windows validates, `--trust development`
accepts an untrusted chain and nothing else weaker. Omitting it is an error.
The failure mode of forgetting is therefore a refusal, not a weaker check,
which is the property that distinguishes configuration from fallback.

**What the development identity cannot prove**, stated so it is not discovered
later:

- **Public trust**, by construction. A release pins a real root with
  `--trust public`; until then that assertion is configured rather than
  demonstrated.
- **Token friction** - PIN prompts, smartcard drivers, timestamp-service rate
  limits - which appears only with the real token. A day of surprises at G3b is
  expected and is the cheapest place to pay it.
- **SmartScreen behaviour**, which is G4 and G5's evidence and is deferred with
  them.

Timestamping is not in that list. A timestamping authority countersigns without
validating the signing certificate, so the countersignature and its verification
are exercised fully at G3a.

**What G3a signs.** The installed image does not exist yet - `BUCLE/HELP-1` and
`BUCHAR/INSTALL-2` and `-3` are open. The check therefore takes a directory and
enumerates the PEs in it, which is what `check_license_notices.py` and
`check_reproducible_paths.py` already do. It runs against the build tree's
`bin/Release` now and against the staged image later, with no change.

## Stages

| Stage | Concept | Deliverable |
| --- | --- | --- |
| **G0 - Decisions** | Resolve DG-SIGN-1-A first and separately; then B..E | Gates recorded in `docs/visions.md` |
| **G1 - Verify the terms** *(delivered 2026-09-25)* | Confirm certificate-class requirements, hardware-key obligations, managed-service eligibility, and current SmartScreen behaviour against the issuers' own current documents; record what was found and when | `other-sign-1-g1-findings.md` |
| **G2 - Obtain the identity** *(prepared; blocked on -A)* | Whatever DG-SIGN-1-A chose: entity formation if any, identity validation, hardware token or cloud key, custody procedure | A usable signing identity. Paths, documents and custody procedure in `other-sign-1-g2-identity.md` |
| **G3a - The mechanical half, against a development identity** *(done 2026-09-25)* | The signing workflow and the verification check, exercised end to end with a self-signed certificate: RFC 3161 timestamping, and failure on an unsigned, untimestamped, or unexpectedly-signed PE | `tests/runtime/check_signatures.py` and `tests/runtime/dev_signing_identity.ps1`, six controls run |
| **G3b - The same mechanism, against the real identity** | Re-pin the expected subject and root to the purchased certificate and run G3a's check unchanged. `SignTool` in the packaging step is `BUCHAR/INSTALL-4` S7's, not this phase's | A signed image, checked |
| **G4 - Publication** | SHA-256 manifest, the download page, the winget manifest, and the release note that states what the signature does and does not promise | A downloadable release |
| **G5 - False positives** | Pre-release submission to Microsoft and a scan service; a documented route for a user who hits a detection | A response procedure, written before it is needed |

G1 precedes G2 because the wrong certificate class is discovered late and
cannot be exchanged, and G2 is calendar time rather than work. Everything from
G3 on is days.

**G3 is split because the mechanism does not depend on who signs, and waiting
for a certificate to find that out would be the wrong order.** G1/F4 settled
it: a certificate now lives 460 days, and one bought before there is anything
to download spends a large part of that life ageing while it accrues no
reputation, because reputation accrues from downloads. So G2's purchase moves
behind a working installer, and G3a builds and proves the mechanism now against
a self-signed identity. G3b is then a change of two configured values.

## Decision gates

### DG-SIGN-1-A - the signing identity

**Resolved 2026-09-25: A1**, a standard certificate to Pavel Mokry as a
natural person. Rationale, and the two candidates G1 and G2 added to this
table, in `docs/visions.md`.

This is a business decision. The engineering recommendation is only that it be
taken early, because every option below has a lead time measured in weeks and
nothing downstream can start without one.

| Option | Identity | Trade-off |
| --- | --- | --- |
| A1 | Standard (OV) certificate issued to Pavel Mokry as an individual | Cheapest, available to a natural person, and consistent with `DG-LICENCE-A`'s holder. Reputation must be built, so the first release still warns some users, and the publisher shown to them is a personal name |
| A2 | A legal entity, then an EV certificate | The outcome the request asks for most directly: immediate reputation, and a publisher name that reads as an organisation. It requires forming or using a company, entity validation, and it moves the release behind that. It also intersects the licensing position rather than contradicting it - `DG-LICENCE-A` kept this path open deliberately |
| A3 | A managed signing service | Materially cheaper than a certificate and removes key custody entirely, with eligibility rules that have changed repeatedly and may exclude a new individual or a new company. Verify eligibility in G1 before treating it as available |

The recommendation is deliberately withheld: A1 and A2 differ in what the
project *is*, not in what it does, and that is the maintainer's to decide. What
the phase does recommend is that A3's eligibility be established in G1 so the
choice is made between real options rather than assumed ones.

> **G1 read this table and found two rows wrong.** A2's "immediate reputation"
> no longer exists (F1), so its remaining trade is the publisher name and the
> entity against their cost and their lead time. A3's eligibility was
> established as asked and it excludes this project on both of its doors unless
> an entity of three years' standing already exists (F2) - the row's own
> suspicion, confirmed. G1 also found a fourth option the table does not have:
> an EV sole-proprietor certificate validating a natural person with no entity
> (F6), which after F1 differs from A1 in label rather than in effect.
>
> The withheld recommendation stands, and F1 is the reason it now matters less
> which way it goes: the release warns early users under every option, so the
> gate is about the publisher's identity alone. The missing input was supplied
> on 2026-09-25 - an EU natural person with no entity - which closes A3 and
> leaves A1, A2, and the EV sole-proprietor tier.
>
> **G2 adds a fifth candidate and it is the one that needs a judgement here.**
> An open-source code-signing certificate is issued to a natural person at
> roughly a fifth of A1's price and builds reputation like any other. It names
> the publisher `Open Source Developer` rather than a personal name alone, and
> it is revoked if the CA determines it has signed commercially distributed
> software. `DG-LICENCE-B` reserved named components for exactly that, so this
> option trades a live commercial reservation for a lower price and a different
> publisher string. `other-sign-1-g2-identity.md` costs it against the others;
> choosing it is -A's work.

### DG-SIGN-1-B - key custody and who can sign

**Resolved 2026-09-25: B1**, with the key on a physical token or card rather
than in a CA-operated HSM. Rationale in `docs/visions.md`.

| Option | Custody | Trade-off |
| --- | --- | --- |
| **B1 (recommended)** | The key lives on hardware held by the maintainer; signing is a manual release step on the maintainer's machine | Matches the pipeline this repository already has, where every ref-writing and publishing act is the maintainer's. A key that no automation can reach cannot be used by a compromised automation |
| B2 | Cloud key with a CI identity permitted to sign | Releases become a pipeline rather than a session. A CI that can sign can sign anything it builds, including a change nobody reviewed, which is a materially larger surface than this project currently has |

> **G1/F3 makes this gate partly a consequence of -A.** Hardware key storage is
> mandated by the CA/Browser Forum for every publicly trusted code-signing
> certificate, not chosen, so a certificate bought under A1 or A2 arrives as a
> token or as a key in a CA-operated HSM. B2 is reachable only by selecting a
> cloud-signing product at purchase time, or through A3. **Take -A knowing
> which custody model it forecloses.** B1's recommendation is unaffected and
> the CA/Browser Forum's mandate rests on the same argument B1 already made.

### DG-SIGN-1-C - what is signed

**Resolved 2026-09-25: C1.** Rationale in `docs/visions.md`.

| Option | Scope | Trade-off |
| --- | --- | --- |
| **C1 (recommended)** | Every shipped PE: `buchar.exe`, `bu_help.exe`, the installer, and the generated uninstaller | A user who inspects any file sees one publisher, and reputation accrues across all of them. Costs one signing invocation per artefact |
| C2 | The installer only | Cheaper, and leaves the two executables unsigned on disk after installation - where a security tool and a curious user both look |

### DG-SIGN-1-D - the download path

**Resolved 2026-09-25: D1.** Rationale in `docs/visions.md`.

| Option | Channel | Trade-off |
| --- | --- | --- |
| **D1 (recommended)** | A direct download with a published SHA-256, plus a winget manifest | Covers both populations: the reader who clicks a link and the one who types an install command. winget is also the path that avoids the browser download warning entirely |
| D2 | D1 plus Scoop or Chocolatey | More reach, more manifests to keep current at each release, and two more places a stale version can persist |
| D3 | Direct download only | One artefact to publish, and nothing for a user who prefers a package manager |

> **G1/F7 confirms D1 and makes it independent of -A.** A `winget-pkgs`
> installer manifest requires `InstallerSha256` and imposes no signing
> requirement on an `exe` installer, so D1's two halves are the one piece of
> work G4 already produces and neither waits on the certificate. **This gate
> can be resolved now**, ahead of the others.

### DG-SIGN-1-E - anti-malware false positives

**Resolved 2026-09-25: E1.** Rationale in `docs/visions.md`.

| Option | Handling | Trade-off |
| --- | --- | --- |
| **E1 (recommended)** | Submit each release to Microsoft and to a multi-engine scan before announcing it, and publish a route for a user who hits a detection | A statically linked 89 MB compiler that writes object files and links executables is a plausible heuristic match, and a detection found after announcement is found by a user. Costs an hour per release |
| E2 | React when reported | Nothing to do until something happens, and the first thing that happens is a user losing confidence in the tool |

> **G1/F8 confirms E1's route and removes E2's fallback.** The documented
> channel is the Microsoft Security Intelligence portal, submitting as a
> software developer; there is no self-service reputation reset and Microsoft
> states it operates no known-list programme. So E2 appeals through the same
> portal E1 uses, with no published turnaround and no faster lane - submitting
> late moves the wait to after users have met the detection rather than
> shortening it.

## What G3a built and proved

Two files, both new, and no build file touched.

`tests/runtime/check_signatures.py` enumerates the PEs under a directory and
asserts five things of each: a signature is present and the file's hash still
matches it, the signer's thumbprint equals the pinned one, the subject names
the expected publisher, an RFC 3161 countersignature is present, and the chain
satisfies `--trust`. It takes `--build dev|stable` like every harness command,
or `--image <dir>` for a staged image.

`tests/runtime/dev_signing_identity.ps1` is the fixture: it creates the
self-signed certificate, signs an image with it, and removes it again. Nothing
in a build calls it. It is also what produces the negative controls, since a
control has to be manufactured.

**Verification reads signatures through `Get-AuthenticodeSignature`, not
`signtool.exe`.** The cmdlet ships with Windows; `signtool` ships with the
Windows SDK, which is not a dependency of this build - the toolchain is
llvm-mingw against a private sysroot - and a verification step that is harder to
run than the thing it verifies does not get run.

**The controls were run rather than assumed**, which the validation section
below requires. Measured 2026-09-25 on the dev tree:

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

The countersignature is real rather than simulated: the positive control's
timestamp comes back from a public timestamping authority, which confirms G1/F5
from the other direction - a TSA countersigns without validating the signing
certificate, so this half needs no real certificate to be proved.

**What G3b must do** is re-pin `--expect-thumbprint` and `--expect-subject` to
the purchased certificate and pass `--trust public`. No code changes.

## Validation

- Every PE in the installed image and the installer itself verify with a
  publicly trusted chain and carry an RFC 3161 countersignature, asserted by
  the G3 check rather than inspected by hand.
- The check's negative controls are run rather than assumed: an unsigned
  binary, a signed binary with no timestamp, and a binary signed by an
  unexpected subject each fail with their own message.
- A build with no signing identity present produces the complete unsigned image
  and passes every other check, so nothing in the ordinary path acquired a key
  dependency.
- The published SHA-256 matches the published file, checked from a second
  machine after download rather than from the build tree.
- A download-and-install run on a clean Windows 11 image records what
  SmartScreen actually did, with a screenshot, before and after the signature.
  This is the only evidence the phase's objective was met, and it is evidence
  about one moment rather than a guarantee.
- `BUCHAR/INSTALL-1`'s S6 Sandbox script passes against the signed installer.

## Remaining risk

- **The outcome is not fully in the project's control.** SmartScreen's
  behaviour is Microsoft's, undocumented in its thresholds, and subject to
  change. The phase can make the publisher identifiable and the artefact
  verifiable; it cannot promise a silent first run.
- **Certificate custody is a long-lived obligation.** A lost key is a lost
  publisher identity and every accrued reputation with it; an exposed key is
  worse. B1 makes that one person's responsibility, permanently.
- **Expiry is a scheduled failure, and G1/F4 moved the schedule in.** The
  certificate expires, the timestamp keeps old artefacts valid, and a new
  release after expiry needs a renewed identity - which is a calendar item
  nothing in this repository currently tracks. Ballot CSC-31 cut the maximum
  validity to 460 days for certificates issued from 1 March 2026, so that item
  recurs inside the supported life of one release rather than once across
  several, and G1/F1 records reports of renewal resetting publisher reputation.
  The untracked calendar item is therefore both more frequent and less
  routine than this paragraph assumed.
- **Signing a binary that carries build-machine paths publishes them.**
  `BUCLE/REPRO-1` should land before the first signed release, and this
  specification records the dependency rather than assuming the ordering.
- **Nothing here is legal advice**, and the entity question in DG-SIGN-1-A is
  the kind that benefits from the same qualified review `OTHER/LICENCE` already
  owes for its own documents.
