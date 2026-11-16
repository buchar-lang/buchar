<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/SIGN-2 - the purchased identity on its token, and the first signed release cut

**Commit:** `b446b797` (2026-11-16)

**Kind:** other-maintenance

Stages G2R and G3b of the specification, now `other-sign-2.spec.md` beside this
log. G4 and G5 need a publishable release, which waits for `OTHER/IP-1`'s
history rewrite, so they moved to `OTHER/SIGN-3` with the validation items that
need a published download.

## G2R - the identity

A standard Sectigo code-signing certificate for a natural person, bought
through SSLS.cz, its ECC P-384 key generated on the maintainer's YubiKey 5 FIPS
and attested at activation. Issued 2026-10-27, installed on the token
2026-11-16.

| | |
| --- | --- |
| Subject | `CN=Pavel Mokry, O=Pavel Mokry, S=Liberecký kraj, C=CZ` |
| Thumbprint | `20B374FC5C590A577D9D9B9E8456700A69A19F99` |
| Issuer | Sectigo Public Code Signing CA E36, under Sectigo Public Code Signing Root E46 |
| Valid | 2026-10-27 to 2027-10-28 |

- **The CA issued the name in ASCII.** The request said `Pavel Mokrý`; the
  certificate says `Pavel Mokry`, so that is `--subject` and the winget
  `Publisher`. Only `S=` is non-ASCII.
- **The certificate went into the slot holding the key**, with `ykman piv
  certificates import --verify`, which refuses a certificate that does not match
  it. The reseller's guide uses a different slot as its example.
- **The intermediate may travel on the token; the root does not.** Windows
  copies a smart card's root into the user's trusted roots, which would let a
  chain check pass on trust held by one machine. The chain validated against
  the root Windows already trusts.
- **The timestamp authority stays the default**, DigiCert's.

## G3b - the same mechanism, the real identity

- **`check_signatures.py` lost diacritics.** Windows PowerShell 5.1 writes a
  pipe in the console's code page, so `S=Liberecký kraj` reached the comparison
  as `Liberecky kraj`, and a path with diacritics would not have matched the row
  it keys. Both fields now cross as Base64 of their UTF-8 bytes. The first fix,
  setting `[Console]::OutputEncoding`, was measured and withdrawn: it changes
  the code page of the console the whole terminal shares, and later output from
  other programs in the release run came out garbled. G3b was therefore
  configuration plus this fix, not configuration alone as specified.
- **The first ECDSA signature verifies.** A smoke-test signature of
  `buchar.exe`, never distributed, passed all five checks at `--trust release`:
  RFC 3161 timestamp, pinned thumbprint, subject, publicly trusted chain.
- **All five negative controls fail against the real certificate**, each with
  its own message: unsigned; modified after signing; wrong thumbprint; wrong
  subject; signed without a timestamp, where the chain still verifies and the
  missing timestamp is the only failure.
- **The signed cut passes.** Stable configured with the thumbprint, then
  `release.py --build stable --trust release --subject "Pavel Mokry"` on
  0.1.194: BUCHAR's archive payload 4 PEs (13 checks), installer and payload 5
  PEs (16 checks); bglab's 1 PE (5) and 2 PEs (8); no failure. The record is not
  publishable only because the phase worktree was dirty. That is 14 signatures,
  so at most 14 PIN prompts, because the key's slot asks at every signature.
- **The uninstaller is signed.** Inno builds it inside the installer, so it is
  checked over an installed copy: BUCHAR's `unins000.exe`, installed in Windows
  Sandbox, is `Valid` under the pinned thumbprint and timestamped by DigiCert.

## Where the procedure lives

The maintainer chose to keep every signing command internal: tooling sheet 14,
`tooling_14_code_signing.md` in `buchar-internal/docs/signing/` beside the
canonical checkout, written in this phase - toolchain, certificate, signed
configure and cut, negative controls, the clean-machine check, the return to
unsigned, renewal. The tracked recipe and sheet 11 show only where each of its
parts falls in the release order, and name it without linking it.

## Files changed

- `tests/packaging/check_signatures.py` - the subject and path cross the
  PowerShell pipe as Base64 of UTF-8.
- `docs/references/development/installer_from_scratch.md` - *A signed release*:
  where sheet 14's parts fall, and that the thumbprint stays in the CMake cache
  until it is cleared; step 7 notes that a tree configured to sign refuses
  `--trust none`.
- `docs/references/development/tooling/tooling_11_installer_build.md` - the
  signed order, and `[M if signed]` lines at steps 0, 3, 7 and 11.
- `docs/references/development/tooling/tooling_00_index.md` - sheet 14, marked
  internal and not linked.
- `docs/references/phases/other-sign-2.md` moved to
  `docs/references/development/logs/other-sign-2.spec.md`, with G2R's and G3b's
  findings.
- `docs/references/phases/other-sign-3.md` - new: G4, G4E, G5 and G6.
- `docs/todo.md` - `OTHER/SIGN-2` replaced by `OTHER/SIGN-3`; the package rows
  point at it.

Generated files regenerated: none tracked; `out/docs/phase_index.md`
regenerated.

## Validated

- `check_signatures.py` against the smoke-test signature, the four token-free
  negative controls, the release payload of both products, a signed copy in a
  folder named with diacritics checked with `--subject "Liberecký kraj"`, and an
  installer with a wrong subject (fails, and spells the subject correctly).
- The signed `release.py` cut and the Sandbox uninstaller check above, run by
  the maintainer.
- `python tests/docs/validate_agent_docs.py`, `python tests/docs/check_doc_closure.py`,
  `python tests/runtime/check_reproducible_paths.py --tracked`,
  `python tests/docs/check_license_headers.py`, `git diff --check`.
- Not run: the compiler suites, which nothing here touches.

## Remaining risk

- **SmartScreen was never exercised.** The Sandbox has networking disabled and
  its mapped files carry no download mark. On the signing machine the signed
  installer ran with no warning while an unsigned one named an unknown
  publisher, but whether the signed file carried the download mark was not
  established, so that run shows the signature rather than reputation.
  `OTHER/SIGN-3` G4E owns the real test.
- **G2R's contract reading is not recorded here.** The CA's subscriber agreement
  and CPS are in the maintainer's internal folder; what they say about
  revocation, renewal and reissue is `OTHER/SIGN-3` G6's to record.
- **The internal purchase notes predate the token.** `signing_identity_purchase.md`
  still predicts a subject with diacritics and keeps scratch files under a
  `local/` folder the worktree contract does not allow, and
  `signing_toolchain_setup.md` describes the development identity only. Sheet 14
  supersedes both for the procedure; they are the maintainer's to amend.
- **`signtool`'s own failure text loses diacritics** in the check's report
  (`Digitalni podpis...`). It is wording only; no comparison reads it.
- **bglab's installed uninstaller was not checked**, only BUCHAR's.
- `other-sign-1-g1-findings.md` and `other-sign-1-g2-identity.md` stay in
  `docs/references/phases/`, because `docs/decisions/release.md` cites them there,
  though no open phase inherits them now.
