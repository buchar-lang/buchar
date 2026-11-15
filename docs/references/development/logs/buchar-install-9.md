<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/INSTALL-9 - the release version derives its patch from the release number

**Commit:** `c16543de` (2026-11-15)

**Kind:** other-maintenance

A follow-up to `BUCHAR/INSTALL-8`. The version that names the install images,
the archives, the installers and the web export was `project(VERSION 0.1.0)`,
hand-set, and every release recipe copied it by hand in one of three ways. It
now derives its patch from INSTALL-8's release number, and every recipe reads
it from the build tree. Both decisions were taken at the start of the phase:
`DG-INSTALL-9-A` in `docs/decisions/build.md` and `DG-INSTALL-9-B` in
`docs/decisions/process.md`.

## The version (DG-INSTALL-9-A)

- `project(buchar VERSION 0.1)`: major and minor stay hand-set. `CMakeLists.txt`
  derives `BUCLE_BUILD_VERSION` = `<major>.<minor>.<release>` after the
  release number, with patch `0` when the release number is `unknown`.
- Every former `PROJECT_VERSION` consumer reads it: `buildVersion()` (the
  first line of `version`), the default install prefix, `CPACK_PACKAGE_VERSION`
  with `CPACK_PACKAGE_VERSION_PATCH`, and the archive name. bglab's names
  follow through `CPACK_PACKAGE_VERSION`. Inno's `VersionInfoVersion` is
  `<version>.<build number>`.
- The default install prefix is re-set when it still carries this rule's own
  help string, so a tree configured on an earlier day follows the version; a
  `-D` value is still kept.
- `check_sandbox_install.py` picked the "newest" installer by sorting names as
  text, which would put `0.1.99` after `0.1.100`; it now compares versions as
  numbers.

## The recipes (DG-INSTALL-9-B)

- `release.py --build <tree> --print-version` prints `CPACK_PACKAGE_VERSION`
  from the tree's `CPackConfig.cmake` and cuts nothing; `--trust` is now
  required to cut rather than to parse.
- `installer_from_scratch.md` takes `$v` right after step 3's configure and
  says that configure fixes the version. Every row of its "go again" table now
  runs step 3, because a tree configured before the released commit names an
  older day; the re-run flags are needed only for a same-day re-cut.
- Tooling sheets 00, 04-07 and 09-13 take `$v` from `--print-version`; sheet 07's
  publication half gained the configure and build it lacked. Sheet 00 defines
  `$v`. `python_tooling_reference.md`, `python_tooling_at_situations.md`,
  `install_image_pipeline.md` and `docs/cli/version.md` follow, as do the usage
  examples in five packaging scripts that named `0.1.0`.

## Validation

- `llvm-mingw-release-stable` configured and built twice, no warnings. The
  configure reports `buchar 0.1.194 (release 194, build 1753, ...)` and install
  image `out/install/0.1.194-buchar`; `CPackConfig.cmake` holds version
  `0.1.194`, patch `194`, `VersionInfoVersion` `0.1.194.1753`. `buchar version`
  prints `buchar 0.1.194`.
- `release.py --build stable --trust none --replace-image`: images
  `0.1.194-buchar` and `0.1.194-bglab`, and `buchar-0.1.194-win-x64` and
  `bglab-0.1.194-win-x64` zip, installer, checksums and record. The first cut
  failed both audits and the editors step on a documentation render and a
  Pulsar package older than the tree; after re-rendering and rebuilding them
  (step 5) both products passed, BUCHAR 7 checks and bglab 11, 0 failed. Not
  publishable, as an unsigned cut from a dirty tree must be.
- `web_export.py` with both records wrote `out/web-export/0.1.194`.
- `release.py` without `--trust` exits 2 naming it.
- The installer sort orders `0.1.0 < 0.1.99 < 0.1.100` and puts an unparsable
  name first.
- `python tests/docs/decision_routes.py --check` and
  `python tests/docs/validate_agent_docs.py`: OK.

## Remaining risk

- Two cuts on one day share a version. Publishing twice in a day will need a
  new day or a minor bump, since winget requires a new version per publish.
- Each release day leaves its own folders under `out/install/`, `out/package/`,
  `out/web-export/` and the site's `imports/`; `buchar-lang`'s pinning in
  `site.json` changes with every day it imports.
- Nothing checks that the build tree was configured at the released commit. A
  skipped step 3 yields a version naming an older day, as it already yielded an
  older commit in `buchar version`; the recipes now always run step 3.
- `check_release_current.py` and the Sandbox gate were not run: the worktree is
  dirty, which the former refuses, and the gate's change is the sort alone.
