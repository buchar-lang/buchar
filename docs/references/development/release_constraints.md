<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Release Constraints

What the installer, signing, licence and publication campaigns left behind as
standing rules. Each binds whoever next changes the image, the installer, the
legal set or the release routine. The open release work - its phases and gates -
is in `docs/todo.md`, under *Publishing, distribution and licensing*.

How an image is formed is in [How the Install Image Is Formed](install_image_pipeline.md);
the build-to-installer walk-through is [installer_from_scratch.md](installer_from_scratch.md).
Path and prefix-map rules shared with ordinary development are in
[Standing Engineering Constraints](engineering_constraints.md#paths-and-reproducibility).

## The release command and its record

**A release is cut by one command, and its record is the publication gate.**
`python src/scripts/windows/packaging/release.py --build <dev|stable> --trust
<release|development|none>` stages, audits, packages, verifies what shipped,
and writes `<name>-SHA256SUMS.txt`, `<name>-release.json` and, given
`--installer-url`, the winget manifest. It cuts two products from one build,
BUCHAR and then bglab, each with its own image, packages, checksums and record
(`CLI/BUCLE-LAB-5`, DG-BUCLE-LAB-5-A); `--product` cuts one, and the winget
manifest is BUCHAR's alone. Each record lists its editor downloads: BUCHAR's
in `editors/`, bglab's `.bg` extension in `editors-bglab/` (DG-BGLAB-1-C),
a folder of its own because BUCHAR's step replaces `editors/` whole. Whatever publishes a
release reads each record's `publishable` field and refuses `false`; the record
names the preset,
because both presets install to one default prefix and the image cannot. Two
things it does not answer: the generated uninstaller's signature is observed
only over an installed copy, and the read-only image check reports a visible
skip rather than a pass on an account whose deny ACE does not bind.

**A release build re-configures first.** The version and commit a binary
reports are fixed when its build tree is configured, so a release build re-runs
`cmake --preset ...` before building.

## The GitHub release

**A release is one GitHub release of the public repository, tagged
`v<version>` for both products** (DG-IP-5-A). The tag is created by publishing
the release, on the public commit whose `Private-Commit:` trailer names the
commit the release was cut from; the private repository carries no tag
(DG-IP-F).

**It carries its files flat** (DG-IP-5-B): each product's record, its
`<name>-SHA256SUMS.txt`, and every file the record lists. So each checksum file
names files by base name, and no two files of the two products may share a
name. `check_release_current.py` fails on either.

**A download's URL is a rule** (DG-IP-5-C):
`https://github.com/buchar-lang/buchar/releases/download/v<version>/<file>`,
stated as `DOWNLOAD_URL` in `web_export.py`. The winget manifest's
`--installer-url` is that URL for the installer, `check_release_current.py`
refuses another, and the site checks its links against it. A change to the tag
spelling or to the rule changes both repositories, and every link already
published, so it is a new gate.

The command sheet and the release note are in
[installer_from_scratch.md](installer_from_scratch.md#publishing-the-github-release).

## Signatures

**A signature check must read the file that ships.** CPack packages its own
re-install of the build tree, never `out/install/<ver>-buchar`, so the payload is
signed inside `cpack` (`cpack_sign_payload.cmake`) and verified from the
extracted archive and ISCC's staging directory. A check pointed at the staged
image passes over an installer whose payload is unsigned; that is how one did.

**A signed binary must not state the maintainer's directory layout.** Every
signed release inherits the prefix-map rule absolutely, because a signature
turns an inconvenience into a disclosure. The Inno Setup installer is the one
artefact the path scan cannot read - its payload is LZMA, so the scan names it
instead of passing it - and the evidence for it remains the image audit run
before packaging.

## Clean-machine evidence

**The installer's clean-machine gate is two lanes, and both pass**
(DG-INSTALL-3-B): sixteen checks on the host, fourteen inside Windows Sandbox on
a machine with no redistributable, no LLVM, no Python and no BUCHAR.
`python tests/packaging/check_sandbox_install.py` is the command; re-run it
after any change to the image or the installer. It answers for one Windows
image, the host's own, so a different host is a different measurement. The
bglab installer has its own gate, `bglab_sandbox_gate.ps1`, which the same
command runs after BUCHAR's in the same session (`--product bglab` runs it
alone): twelve checks in each lane, among them that no part of the BUCHAR
image is installed and that the uninstall leaves no `BUCLE` folder behind.

**Neither image carries the other product.** The bglab components install
`EXCLUDE_FROM_ALL`, so a plain `cmake --install` stages BUCHAR alone; a change
that drops the flag puts bglab back in the BUCHAR image, and the BUCHAR
baseline audit is what reports it. A bglab archive installs its components by
name (`CPACK_ARCHIVE_COMPONENT_INSTALL`), because the archive generator
otherwise ignores the component list and zips the plain install.

**`tests/runtime/check_clean_machine.py` proves less outside a sandbox.** Its
host-tool check runs with `PATH` cut to the system directories, which proves
the compiler reaches no host tool *by name* and cannot prove it reaches none by
absolute path while Visual Studio and LLVM exist on the disk, so on a
development machine it reports a SKIP. Inside Windows Sandbox,
`--clean-machine` turns that SKIP into an assertion; its docstring carries the
procedure, and [windows_sandbox_setup.md](windows_sandbox_setup.md) the setup.

## Distribution layout

The resolved install gates (`docs/references/phases/buchar-install.md`) leave
these constraints on any change to the image:

- **The layout is flat**, so `install()` rules place everything beside the
  executables and no lookup changes.
- **The scope is per-user**, so nothing may require elevation.
- **Non-ASCII install paths are supported.** The gate that proposed refusing
  them rested on a stale claim in `check_clean_machine.py`, and the image audit
  still owes the install-directory case that nothing has ever asserted.
- **The documentation set is the reader's set plus the CLI, licence and
  external-solver pages.** The reader's set is fifteen pages since `io.plot`
  gained `reference/plotting.md`; the campaign specification's "fourteen"
  predates it.

## Legal and provenance

The `OTHER/LICENCE` campaign is delivered; its specification is archived at
`docs/references/development/logs/other-licence.spec.md`.

- **`ROADMAP.md` states milestones, not features.** It names the release
  status, the milestone and where the current state is kept; a phase updates it
  only when one of those changes. It carries no feature list and no list of
  open work: those restate the generated language guide and the withheld
  queue, and drifted from both within weeks.
- **A user-visible diagnostic names no internal phase code.**
- **A file that joins the target sysroot or `licenses/` needs a component
  group** in `tests/runtime/check_license_notices.py` and a line in its notice,
  or staging fails.
- **A new file kind fails until it is classified.** The licence map, the SPDX
  tags and the stdlib derivation records are enforced by
  `tests/docs/check_license_headers.py` and `check_stdlib_provenance.py`.

## What a release ships without

Nothing under *Deferred* in `docs/todo.md` blocks a release. Two of those phases have names that suggest otherwise:

- **`BUCLE/DEBUGINFO`** is absent, so a shipped compiler emits no source-level
  debug information - a known limitation rather than an oversight.
- **`BUCLE/PASS-ABORT-PARITY`** is absent, so the two modes still disagree
  about continuing after a failing pass, which is visible only to someone
  comparing diagnostic sets across `--mode`.
