<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/SIGN-1B - the signing path, proved against a development identity

**Commit:** `f254eb48` (2026-09-30)

G3, the mechanical half. Every shipped PE is signed, RFC 3161 countersigned
and verified; the verification gate exists, has two trust levels, and its
negative controls are run rather than assumed. The identity those signatures
carry is deliberately worthless - a self-signed certificate this repository
issues itself - and that is the point of the phase rather than a shortcoming
of it.

## It is `1B` because there is another `SIGN-1`, and this phase did not know

`claude/OTHER/SIGN-1` (2026-09-25) exists on the remote, unmerged, and holds a
different half of the same subject: it resolved `DG-SIGN-1-A` through `-E` and
did **G1**, re-verifying the external programme terms against the issuers' own
current documents. It overturned three of them - extended validation no longer
carries immediate SmartScreen reputation, Azure Artifact Signing is not
available to this project under current eligibility, and certified hardware key
storage is mandatory for a publicly trusted code-signing certificate.

This phase was carried out without knowledge of that branch, from a worktree
whose `todo.md` still showed the gates open. The two are complementary rather
than redundant - that branch decided, this one built, and its own record
defers exactly this work downstream - but **the reasoning here rests in places
on terms that branch has already corrected**, and the two carry a duplicate
`check_signatures.py`: `tests/runtime/` there, `tests/packaging/` here.

So this record is the mechanical half alone. `DG-SIGN-1-A`'s interim
resolution below, and any statement here about certificate classes or managed
signing services, is superseded by that branch's G1 findings wherever the two
disagree. Reconciling the two checkers into one, and merging the two records,
is outstanding work belonging to whichever phase takes the subject next.

## Why the stages were reordered

`DG-SIGN-1-A` is a business decision with weeks of lead time, and the original
stage table put it in front of everything. The maintainer's decision of
2026-09-29 was to sign with a development identity until the installer
toolchain, `OTHER/IP-1` and `DOCS/WEB-1` are landed, and to buy an identity
once they are.

That defers the gate rather than answering it - A1, A2 and A3 are all still
open - and it reorders the stages to **G3, G1, G2, G4, G5**. G3 was the only
stage ever blocked on an *identity* rather than on calendar time, and what it
builds is identical whichever certificate it eventually uses. So the weeks of
validation are now spent in parallel with work instead of in front of it, and
the purchased certificate will arrive into a pipeline that has already been
proved against a real timestamp authority.

**What the interim identity does not buy** is stated plainly because it is
easy to misread as a smaller version of the real thing. It gives no
SmartScreen reputation and no third-party trust, and it is not merely neutral:
a signature whose chain does not validate can produce a **stronger** warning
than no signature, because unsigned reads as "unknown publisher" while a
broken chain reads as a failure. A development-signed artefact is therefore
worse to publish than an unsigned one. `DG-SIGN-1-F` exists to make that
impossible rather than merely inadvisable.

## What was built

- **`tests/packaging/check_signatures.py`** - the gate. Asserts, per PE: an
  Authenticode signature, an RFC 3161 countersignature, and the expected
  signer subject. At `--trust release` it additionally requires a publicly
  trusted chain; at `--trust development` it does not. It writes
  `signatures.json` recording which level was asserted.
- **`src/scripts/windows/packaging/new_dev_certificate.ps1`** - issues the
  development identity, non-exportable, in the maintainer's own store. There
  is no `.pfx`, so there is no password, so nothing this phase produces can
  put a credential in the repository, a build tree, a script default or a
  log. Signing names the certificate by thumbprint, which is public.
- **`src/scripts/windows/packaging/sign_image.ps1`** - signs every PE in a
  staged image, between `cmake --install` and `cpack`.
- **`CMakeLists.txt`** - the `SignTool` and `SignedUninstaller` directives,
  opt-in behind `BUCHAR_SIGN_THUMBPRINT`; and the installer compiler pinned.

**The installer compiler is now declared rather than inherited.** CPack
resolves `ISCC` through the registry, and the machine had acquired Inno Setup
6.7.3 *and* 7.1.0 - so the release compiler was whichever Windows answered
with, recorded nowhere. `BUCHAR_INNOSETUP_ISCC` pins 6.x, the line
`BUCHAR/INSTALL-3` validated. Moving to 7.x is its own work with the S6 gate
as acceptance, not a side effect of a phase about signatures.

**A build still never requires a key.** With no thumbprint the image and
installer build unsigned and every check passes; that is the phase constraint,
not a convenience. A thumbprint with no `signtool` is a configure error naming
the remedy, rather than an ISCC failure naming a command it could not run.
Both paths were run.

## Why the gate reads the PE rather than asking Windows

Two reasons, and the second turned out to matter more than the first.

A self-signed certificate makes `signtool verify` fail with `0x800B0109`
before it reports anything else, so everything a development build wants to
assert would be unreachable behind one failure. The alternative - putting the
development certificate in the machine's trusted root store - was rejected
because it makes the gate green about a property that holds on exactly one
machine, and nothing in the check could tell the two situations apart.

And **neither `signtool verify` nor `Get-AuthenticodeSignature` reliably
distinguishes an RFC 3161 countersignature from the legacy PKCS#9 one**, which
is the whole of what `DG-INSTALL-1-G` asked for: a legacy countersignature
stops validating when the signing certificate expires. They are different
ASN.1 attributes, so the gate finds the OID in the PKCS#7 blob directly and
reports which form it found. `signtool` is used for the trusted-chain question
alone, and when it is absent that one check is a visible skip.

## Four defects, every one found by running it

**The gate looked for the wrong timestamp OID**, and this is the one that
would have shipped. It searched for PKCS#9 `id-aa-timeStampToken`
(`1.2.840.113549.1.9.16.2.14`) and reported Inno Setup's own correctly
timestamped `ISCC.exe` as carrying no timestamp at all. Authenticode's RFC
3161 countersignature is Microsoft's `szOID_RFC3161_counterSign`,
`1.3.6.1.4.1.311.3.3.1`, and that is what `signtool /tr` writes. Both forms
are accepted now, and the OIDs are **derived** from dotted notation rather
than hand-encoded - the transcription error was the cause, so the constants
were the fix. A known-good signed binary as a positive control is what caught
it; without one, a gate that passes an untimestamped release would have looked
exactly like a gate that works.

**The duplicate-certificate guard failed open.** Windows stores a CN
containing commas in quoted form - `CN="BUCHAR Development (self-signed, not
for distribution)"` - so an `-eq` against the unquoted parameter never matched
and every run silently issued another certificate. Two existed before it was
noticed, which is precisely the *"two certificates with one subject is how the
wrong one gets used"* the script's own comment warns about. Compared with
quotes stripped from both sides now; both branches tested.

**The `/S` argument was split by the shell.** CPack quotes the options it
generates but passes `CPACK_INNOSETUP_EXECUTABLE_ARGUMENTS` through raw, so
ISCC read `sign`, `/sha1` and the rest as further script filenames and failed
with `You may not specify more than one script filename` - which names neither
signing nor the argument. This is the escaping problem CPack's documentation
warns about, in its least legible form.

**The chain failure named the wrong line.** `signtool` leads with
`File: <path>` and puts the reason several lines down, so the gate reported
the path it had already printed instead of the defect.

## The release sequence, and the ordering trap in it

```
cmake --install → sign_image.ps1 → cpack → check_signatures.py
```

Inno signs the installer and the uninstaller it generates; it does **not**
sign the files the installer carries, because those are inside it by then.
Signing after `cpack` therefore yields an installer whose own signature is
valid over an unsigned payload - `DG-SIGN-1-C`'s rejected option C2, arrived
at by accident. The ordering is documented at the top of `sign_image.ps1`
where someone changing it will read it.

**The shipped set is six, not three**, which amends `DG-SIGN-1-C` by
measurement: that gate predates the provider adapters. `buchar.exe`, the two
adapters, `libsuperlu.dll`, the installer, and the `unins000.exe` Inno
generates - the last covered by `SignedUninstaller=yes`, which is the
requirement that decided `DG-INSTALL-1-D` in this generator's favour.

## A tracked directory that must not be published

`docs/remove_before_ip/` was created during this phase to hold two operational
runbooks - reproducing the signing toolchain, and enabling Windows Sandbox.
They are **tracked** because the development machine is being decommissioned
and `out/` cannot survive that, being ignored; they are **withheld** because
they describe a development environment rather than the product.

That combination is deliberate and awkward, and the directory is currently the
whole of the mechanism keeping the two facts together. `OTHER/IP-1`'s
`DG-IP-G` specifies a withhold-list checker that does not exist yet; this
directory is registered there as its first known member, with two constraints:
it is removed from **history** rather than from the tip, and nothing outside
it may link into it - a link from a surviving page becomes a dangling link in
the published tree, which is the worst place to find one.

## Files changed

- `CMakeLists.txt` - the pinned installer compiler, and the signing
  directives behind `BUCHAR_SIGN_THUMBPRINT`.
- `tests/packaging/check_signatures.py` - **new.** The gate.
- `src/scripts/windows/packaging/new_dev_certificate.ps1` - **new.**
- `src/scripts/windows/packaging/sign_image.ps1` - **new.**
- `docs/remove_before_ip/` - **new.** Two runbooks and a readme stating the
  directory's own rules.
- `docs/visions.md` - `DG-SIGN-1-A` interim, `DG-SIGN-1-F`, and the
  `DG-SIGN-1-C` amendment.
- `docs/references/phases/other-sign-1.md` - status, the reordering, the
  six-artefact set. Kept in place rather than archived: `OTHER/SIGN-1` is
  still open here, and the unmerged branch of the same name edits this file
  too, so a merge has to reconcile them.
- `docs/references/phases/other-ip-1.md` - `docs/remove_before_ip/`
  registered under `DG-IP-G`.
- `docs/todo.md` - `SIGN-1` left open, as `origin/main` has it, with a note
  that this phase built G3's mechanical half. Deliberately minimal, to keep
  the diff small against both `main` and the unmerged `SIGN-1` branch.

## Generated files regenerated

None. This phase changed no canonical language input, so no language product
was regenerated and no `bucle submit` was run. The install image was re-staged
and both packages rebuilt, which is release output rather than generated
source.

## Validated

- `python tests/packaging/check_signatures.py --image ... --installer ...
  --trust development --subject "BUCHAR Development"` - **11 checks, all
  pass** over five PEs, plus the generated `unins000.exe` checked separately
  after an install: six artefacts, each signed, RFC 3161 countersigned against
  a live timestamp authority, and carrying the expected subject.
- **The two trust levels proved against each other**, which is the only
  evidence `DG-SIGN-1-F` is a mechanism rather than a flag: the same artefacts
  pass `--trust development` and fail `--trust release` with `SignTool Error:
  A certificate chain processed, but terminated in a root certificate which is
  not trusted by the trust provider`.
- Negative controls run rather than assumed: the unsigned image and installer
  (all refused), a catalog-signed system binary with no embedded signature
  (refused), a wrong expected subject (refused), and a missing `signtool` at
  `--trust release` (a visible **skip**, never a pass).
- `python tests/packaging/check_install_image.py --image out/install/0.1.0` -
  **15 checks, all pass** over the *signed* image. Run rather than assumed:
  signing rewrote every binary, and `check_reproducible_paths.py` scans
  binaries.
- `python tests/packaging/check_sandbox_install.py --host-lane --onemkl` -
  both lanes against the **signed** installer: **14 checks** inside Windows
  Sandbox and the host lane green.
- An unsigned configure and build still succeed with `BUCHAR_SIGN_THUMBPRINT`
  cleared, and a thumbprint with no `signtool` is a configure error naming the
  remedy. Both run.
- `python tests/docs/validate_agent_docs.py`,
  `python tests/docs/check_license_headers.py`, `git diff --check` - clean.

## Remaining risk

- **Nothing here has been signed by a trusted identity**, by construction.
  Every signature this phase produced fails `--trust release`, and that is the
  expected state. What is proved is the path, not the publisher.
- **`DG-SIGN-1-B` is now the gate to settle before buying, not after.** The
  development machine is being decommissioned, which is the same event that
  destroys a non-exportable signing key and every accrued reputation with it.
  A local-store certificate is a two-line swap; a hardware token or a cloud
  signing service also changes the `signtool` invocation in `sign_image.ps1`
  and the CPack `/S` argument. The verification half is identity-agnostic and
  will not change either way.
- **The timestamp authority is a hard-coded default.** `BUCHAR_SIGN_TIMESTAMP_URL`
  defaults to one provider's RFC 3161 endpoint. A release signed while it is
  unreachable fails at signing time rather than silently, but nothing here
  chose that provider deliberately or records a fallback.
- **G4 overlaps `BUCHAR/INSTALL-4`'s S7.** Both specifications describe the
  SHA-256 manifest and the winget manifest. G3 has now delivered the first
  half of S7, so `INSTALL-4` is smaller than its queue entry claims, and
  whichever of the two runs first should build the publication half with the
  other inheriting it rather than repeating it.
- **The signing step is not exercised by any automated suite.** It is a
  release step run by hand, like the image staging it follows. The gate that
  checks its output is automated; the act is not.
