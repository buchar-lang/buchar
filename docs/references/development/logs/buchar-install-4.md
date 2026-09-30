<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/INSTALL-4 - the payload signed where CPack packages it, checksums, and the winget manifest

**Commit:** `a6f89199` (2026-09-30)

S7 of the `BUCHAR/INSTALL` campaign, delivered at development trust. One
command now cuts a release: it stages and audits the image, packages it with
every shipped PE signed and RFC 3161 countersigned, verifies the signatures of
the files that actually shipped, and writes a SHA-256 manifest, a release
record and the winget manifest. A publicly trusted identity is still
`OTHER/SIGN-1`'s to obtain, and with it the publication; putting one in is a
configured thumbprint, not a code change.

## The queue entry was stale, and the gate said so

`OTHER/SIGN-1B` had already built what S7's entry listed first - the signing
step, Inno's `SignTool` and `SignedUninstaller` directives, and the
verification gate - so the "one directive this phase adds" was already in
`CMakeLists.txt`. What remained was the publication half, which is
identity-agnostic, so `DG-INSTALL-4-A` chose to build it now and prove it
against the development identity rather than wait on a certificate that is
deliberately bought late. `-B` made the winget manifest generated, never
tracked; `-C` made the source tree an argument and a recorded fact rather than
a prefix convention. All four gates are in `docs/visions.md`.

## The defect: a signed installer over an unsigned payload

The sequence `SIGN-1B` documented was `cmake --install → sign_image.ps1 →
cpack → check_signatures.py`, and it does not do what it says. CPack does not
package `out/install/<ver>`: it re-runs the install rules from the build tree
into `_CPack_Packages/<generator>/`, once per generator, and compresses that.
The image `sign_image.ps1` signed never reached either package.

Measured, not reasoned: the directory ISCC compiled from held a `buchar.exe`
of 92,977,152 bytes - the unsigned build-tree size; the signed image's is
92,985,064 - and `Get-AuthenticodeSignature` reported it and `libsuperlu.dll`
**NotSigned**, beneath an installer whose own signature was valid. That is
`DG-SIGN-1-C`'s rejected option C2, reached by exactly the route
`sign_image.ps1`'s header warned about while prescribing it.

It passed its gate because the gate was pointed at the file that was signed
rather than the file that shipped. Both halves are repaired
(`DG-INSTALL-4-D`): a `CPACK_PRE_BUILD_SCRIPTS` hook signs each generator's
staging directory after staging and before compression, and the driver checks
signatures over the extracted archive and over ISCC's staging directory.

## What was built

- **`src/scripts/windows/packaging/release.py`** - the release command.
  `--build` and `--trust` are mandatory; `--trust none` is the unsigned
  release and is refused on a build configured to sign, and the reverse. It
  refuses to stage over an existing image unless told to, and removes one
  only under `out/` or `local/`.
- **`<name>-SHA256SUMS.txt`**, in `sha256sum -c` form, and
  **`<name>-release.json`**: version, commit, whether the worktree was dirty,
  preset, trust level, the artefacts with size and hash, and a computed
  `publishable` with the reasons it is false. Publishable means `release`
  trust, every step passed, and a clean commit.
- **`src/scripts/windows/packaging/winget_manifest.py`** - winget-pkgs'
  three-file form for `PavelMokry.Buchar`: `inno`, `Scope: user`,
  `ProductCode` `<AppId>_is1`. The hash comes from the record and the AppId
  from `CPackConfig.cmake`; only the URL is an argument, and it must be
  `https://` and end in the file the record hashed. An unpublishable record is
  refused, or written under `winget-unpublishable/` on request, since a
  manifest has no field that could say what it is.
- **`src/scripts/windows/packaging/cpack_sign_payload.cmake`** - the hook, and
  the `CPACK_BUCHAR_SIGN_*` values that carry the signing configuration into
  `CPackConfig.cmake`, set only when `BUCHAR_SIGN_THUMBPRINT` is.

## Files changed

- `CMakeLists.txt` - the pre-build hook and its four `CPACK_BUCHAR_*` values,
  inside the existing `BUCHAR_SIGN_THUMBPRINT` branch.
- `src/scripts/windows/packaging/cpack_sign_payload.cmake` - **new.**
- `src/scripts/windows/packaging/release.py` - **new.**
- `src/scripts/windows/packaging/winget_manifest.py` - **new.**
- `src/scripts/windows/packaging/sign_image.ps1` - the header's release
  sequence, which was the defect, and its closing hint.
- `docs/remove_before_ip/signing_toolchain_setup.md` - step 5 gave the same
  wrong sequence to whoever reproduces the toolchain.
- `docs/visions.md` - `DG-INSTALL-4-A` through `-D`.
- `docs/references/phases/buchar-install.md` - S7 delivered; the file stays in
  `phases/` because `OTHER/SIGN-1` G4 inherits the publication.
- `docs/todo.md` - the entry removed; its two carried constraints rewritten as
  standing ones, and `OTHER/SIGN-1`'s entry told that G4's generators exist.

## Generated files regenerated

No language product changed. The three languages were regenerated with
`bucle gen` before the phase's first Dev build, as policy requires, and
nothing was submitted. The install image and both packages were rebuilt, which
is release output rather than generated source.

## Validated

- `cmake --build` of both release presets - pass. Dev configures with the
  development thumbprint and carries the hook in `CPackConfig.cmake`; Stable
  configures unsigned and carries neither.
- `release.py --build dev --trust development --subject "BUCHAR Development"
  --replace-image --installer-url https://example.invalid/...` - **8 steps,
  0 failed**: stage; `check_install_image.py`, 15 checks; `cpack` with both
  payloads signed (4 PEs each); the archive payload verified, 9 checks; the
  installer and ISCC's payload verified, 11 checks; the record; the winget
  manifest; `winget validate` - "Manifest validation succeeded". The record
  reports itself unpublishable, for trust `development` and a dirty worktree.
- An installed copy (host lane, `--keep`) verifies **all six artefacts** -
  the four payload PEs, the installer, and the generated `unins000.exe` - and
  the uninstall key is exactly `{D9743237-8168-426D-98D8-D0109BDD4B2E}_is1`,
  the `ProductCode` the manifest states. The kept install was then removed
  with its own uninstaller: key, `PATH` entry and directory all gone.
- `sha256sum -c` over the written SHA256SUMS - both artefacts OK.
- The publishable branch, which no real identity can reach yet, on a copied
  record under `local/tmp/`: written to `winget/`, and `winget validate` passes.
- Refusals, each with its own message: `--trust none` on a signing build, an
  existing image without `--replace-image`, `--replace-image` outside
  `out/`/`local/`, an unpublishable record, an `http://` URL, and a URL naming
  another file.
- `python tests/packaging/check_sandbox_install.py --host-lane` against the
  payload-signed installer - **both lanes pass, 14 checks each**, inside
  Windows Sandbox and on the host; the oneMKL step was not requested.
- The unsigned path: `release.py --build stable --trust none` - 6 steps,
  0 failed, 2 visible skips (no signature to verify; the winget manifest
  refused for an unpublishable record). The hook never ran, and the audit
  passed 14 checks over 311 files: the Stable tree is configured without the
  optional oneMKL adapter, which the audit reports as a visible skip.
- `python tests/docs/validate_agent_docs.py`, `git diff --check`.

## Remaining risk

- **Nothing here is signed by a trusted identity**, by construction. The
  release path is proved; the publisher is not, and every record this phase
  wrote says `publishable: false`.
- **The uninstaller's signature is not checked by the release command.** It
  exists only after an install, so it was observed by hand over the host
  lane's kept copy. The S6 gate installs it on every run and asserts nothing
  about signatures.
- **The Inno payload is checked in ISCC's staging directory, not inside the
  installer.** That is the directory ISCC compiled from, and the installed
  copy agreed; the installer's LZMA stream is not opened.
- **`winget validate` answers for the schema, not for the listing.** The URL
  is a placeholder, and winget-pkgs' own review, which downloads the file and
  compares the hash, has never seen this package.
- **Two `check_signatures.py` still exist**, this tree's under
  `tests/packaging/` and the unmerged `claude/OTHER/SIGN-1` branch's under
  `tests/runtime/`. This phase used the first and reconciled neither.
