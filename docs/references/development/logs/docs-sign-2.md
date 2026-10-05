<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/SIGN-2 - one signing record after two parallel phases, and the purchase prepared

**Commit:** `a32b11ce` (2026-10-05)

`OTHER/SIGN-1` (2026-09-25) and `OTHER/SIGN-1B` (2026-09-30) took one subject
from opposite ends without knowing about each other. `SIGN-1` decided and
verified; `SIGN-1B` built. `SIGN-1` stayed unmerged until 2026-10-05
(`b97738c1`), and the merge left the tree saying two things at once. This
phase makes it say one, and prepares the purchase `OTHER/SIGN-2` begins with.

## What the merge left

The textual conflicts were four documentation files, resolved at the merge to
integration's side. What the merge could not see was semantic:

- **Two signature checkers.** `tests/runtime/check_signatures.py` (`SIGN-1`)
  and `tests/packaging/check_signatures.py` (`SIGN-1B`), with different
  assertions, different flags (`--trust public` against `--trust release`) and
  one caller between them - `release.py` calls the second.
- **Two development-identity scripts.** `tests/runtime/dev_signing_identity.ps1`
  and `src/scripts/windows/packaging/new_dev_certificate.ps1`.
- **Two `DG-SIGN-1-A` records in `docs/visions.md`**, merged without a conflict:
  `SIGN-1`'s resolution, and `SIGN-1B`'s "interim resolution" stating the gate
  was still open.
- **A queue that still described `SIGN-1` as open and gated**, with the
  `OTHER/SIGN-2` entry `SIGN-1` wrote lost at the merge, and the open-gates
  table still listing DG-SIGN-1-A..E.
- **`docs/references/phases/other-sign-1.md` kept alive** beside the closed
  copy `SIGN-1` had archived as `logs/other-sign-1.spec.md`.

## One checker, and the gap merging them closed

`tests/packaging/check_signatures.py` stays: `release.py` calls it, it reads the
RFC 3161 OID from the PKCS#7 blob rather than trusting a cmdlet that cannot tell
the two countersignature forms apart, and it records the trust level the
publication gate reads.

It lacked two assertions only `SIGN-1`'s checker made, and deleting that
checker without carrying them over would have weakened the gate:

- **Integrity.** It never asked whether the file still matched its signature.
  At `development` trust a binary modified after signing passed; at `release`
  only `signtool verify` would have caught it, and a missing `signtool` is a
  skip. It now fails on `Get-AuthenticodeSignature`'s `HashMismatch`, the one
  status that means the contents changed, at every trust level.
- **Identity.** It matched a subject substring, and a subject is text anyone may
  put in a certificate. `--thumbprint` now pins the certificate, the subject
  stays as the readable half, and the manifest records both. `release.py`
  passes the thumbprint the build was configured to sign with, so the pin
  needs no input from whoever cuts the release.

**The gap was real, not theoretical.** A copy of `bucle.exe` signed with the
development identity and a live timestamp, then altered by one byte, was
reported `OK: 3 checks` by the checker as it stood on `integration`.

`new_dev_certificate.ps1` stays for the same reason as the checker: it is what
`sign_image.ps1` and the toolchain runbook name.

## The records

- `docs/visions.md`: `DG-SIGN-1-A` appears once, as `SIGN-1` resolved it.
  `SIGN-1B`'s section becomes *Signing before the identity exists*, stating that
  it was written without knowledge of the resolution and agrees with it in
  effect. Its six-artefact amendment moves under `DG-SIGN-1-C`, whose own text
  still listed `bu_help.exe`. `DG-SIGN-1-F` names the two new assertions.
- `docs/todo.md`: `OTHER/SIGN-2` replaces `SIGN-1` in the sequencing table, the
  wave plan and the distribution section, with its entry conditions recorded as
  met; the open-gates table no longer lists resolved gates.
- `docs/references/phases/other-sign-2.md`: the checker path, `--trust release`,
  the configuration G3b actually is, the entry conditions as met, the S6 gate
  credited to `INSTALL-3`, and two risks the real certificate brings - its key
  is ECDSA where every verified signature so far is RSA, and its subject may not
  be ASCII.
- `docs/references/phases/other-sign-1.md`: deleted. References to it in closed
  logs are left as written; a log records what was true when it was written.

A withheld page under `docs/remove_before_ip/` carries what is personal to the
maintainer - the vendors and their contacts, the token, the custody routine -
and is referenced here by directory only, as that directory's rules require.

## Files changed

- `tests/packaging/check_signatures.py` - integrity and thumbprint assertions.
- `src/scripts/windows/packaging/release.py` - passes the configured thumbprint.
- `tests/runtime/check_signatures.py`, `tests/runtime/dev_signing_identity.ps1`
  - deleted.
- `docs/visions.md`, `docs/todo.md`, `docs/references/phases/other-sign-2.md`,
  `docs/references/development/python_tooling_reference.md` - as above.
- `docs/references/phases/other-sign-1.md` - deleted.
- `docs/remove_before_ip/` - one new page, the readme's table, and two stale
  statements in the toolchain runbook.

## Generated files regenerated

None. No canonical language input changed, so no language product was
regenerated or submitted.

## Validated

- **The checker's controls, run against a binary signed for the purpose** with
  the development identity (`B5EE1B67…166C`) and a live RFC 3161 authority, at
  `--trust development`:
  - signed and pinned - OK, 4 checks;
  - the same file with a wrong pinned thumbprint - FAIL, naming both;
  - the same file with one byte changed after signing - FAIL, "modified after it
    was signed";
  - an unsigned binary - FAIL;
  - no `--thumbprint`, the call shape every existing document uses - OK, so no
    documented command broke;
  - a lower-case thumbprint with a space - normalised and OK.
- **The premise**, run rather than assumed: the checker as it stood on
  `integration` passed the modified binary.
- `python -m py_compile` over both changed scripts.
- `python tests/docs/validate_agent_docs.py`,
  `python tests/docs/check_license_headers.py` and `git diff --check`.

**Not run:** a full `release.py` with signing. The installer in this worktree's
`out/package/` is unsigned, so a signed release would mean re-staging and
re-packaging; the changed lines in `release.py` are two arguments on a call
whose callee was tested directly.

## Remaining risk

- **The `release` trust level has not seen the new assertions.** At `release`
  the chain check also runs; the integrity and thumbprint checks are
  trust-independent code, but the combination is first exercised by
  `OTHER/SIGN-2` G3b with the real certificate.
- **The checker has never verified an ECDSA signature or a non-ASCII subject.**
  Both arrive with the purchased certificate, and both are recorded in
  `other-sign-2.md` as defects to fix if they fail, not to work around.
- **`DOCS/SIGN-2` and `OTHER/SIGN-2` share a code.** DT8 permits it, because a
  code is unique within its part, but the two are easy to confuse: this phase
  is the reconciliation, `OTHER/SIGN-2` is the purchase and the signed release.
