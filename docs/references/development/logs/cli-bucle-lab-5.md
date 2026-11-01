<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# CLI/BUCLE-LAB-5 - `bulab` as a product of its own

**Commit:** `c5ab42f0` (2026-11-01)

The fifth and last phase of the `CLI/BUCLE-LAB` campaign. Before it, `bulab`
was an optional component of the BUCHAR installer, and a teacher who wanted a
grammar workbench downloaded a compiler. Now one build yields two products,
each with its own image, zip, Inno Setup installer, checksums and release
record: BUCHAR without `bulab`, and `bulab` - 2.8 MB installed, 1.1 MB zipped
- with its guide, its starter grammars and its notices. The web export carries
`bulab` in a subtree of its own for the site's planned `bucle/bulab` section
and its Download page.

## Gates

The maintainer changed DG-BUCLE-LAB-2-A at the start of the phase: no `bulab`
in the BUCHAR installer, two separate images, one toolchain. The amendment and
the two gates it opened are in `docs/visions.md`, *A grammar is enough to see
its tree*.

- **DG-BUCLE-LAB-2-A, amended - two products, two images.** The BUCHAR image
  loses `bulab` and `bulab_starters`; one CPack configuration still serves
  both, switched by `CPACK_BUCHAR_PRODUCT`, with the installer compiler and
  signing stated once.
- **DG-BUCLE-LAB-5-A - how the products separate.** The documentation moves
  with the tool and is rendered as a set of its own; the `bulab` notices sit
  in one `licenses/` directory, the LLVM and mingw-w64 texts renamed there;
  the installer targets `%LOCALAPPDATA%\Programs\BUCLE\bulab`; the `.bgsyn`
  extension looks there instead of in the BUCHAR installation.
- **DG-BUCLE-LAB-5-B - how the site receives `bulab`.** A `bulab/` subtree in
  the one web export - docs, starters, release record - with the manifest
  unchanged in format.

## What changed

| Piece | Where |
| --- | --- |
| A product per component; `bulab_docs` and `bulab_licenses`; `EXCLUDE_FROM_ALL` for every component not BUCHAR's; per-product lists and `--product` | `tests/packaging/install_set.py` |
| The bulab notice set staged at configure time; the `CPACK_BULAB_*` values | `CMakeLists.txt` |
| The product switch, the bulab archive's component install and its top-level folder | `src/scripts/windows/packaging/cpack_project_config.cmake` |
| The bulab installer's extras: the PATH task, two folder links, the default components | `bulab_setup.iss`, `bulab_setup_code.pas` (new) |
| The PATH helpers and the `/COMPONENTS=` probe, moved unchanged out of BUCHAR's code | `setup_path.pas` (new), `buchar_setup_code.pas` |
| The bulab documentation set; `--product` in the renderer and its checks; `{{PRODUCT}}` in the page template | `tests/docs/shipped_docs.py`, `render_html_docs.py`, `check_doc_closure.py`, `check_shipped_commands.py`, `check_rendered_image.py`, `scan_doc_constructs.py`, `docs/authoring/page.html` |
| `bulab licence`'s list at the bulab image's paths; NOTICE's bulab paragraph | `src/tools/bulab/commands/licence_command.cpp`, `NOTICE` |
| The licence audit: bulab's list derived from the compilers', a bulab image and the build-tree stage audited both ways | `tests/runtime/check_license_notices.py` |
| The image audit per product; the bulab probe parses a starter to its recorded tree | `tests/packaging/check_install_image.py`, `image_baseline_bulab.txt` (new), `image_baseline.txt` |
| Both products cut in one run, or one with `--product` | `src/scripts/windows/packaging/release.py` |
| The bulab clean-machine gate; the bootstrap picks a gate by installer name | `bulab_sandbox_gate.ps1` (new), `sandbox_bootstrap.ps1`, `tests/packaging/check_sandbox_install.py` |
| The export's `bulab/` subtree and `--bulab-release-record`; its freshness check | `web_export.py`, `tests/packaging/check_release_current.py` |
| The extension's last search step | `editors/vscode/bucle-grammar-bgsyn/extension/` |

**A plain install is still the BUCHAR image.** The `bulab` components install
`EXCLUDE_FROM_ALL`, so every reader of `out/install/<version>/` - the audit,
the sandbox gate, the release steps - saw no change, and the `bulab` image is
staged one `--component` at a time into `out/install/bulab-<version>/`.

**Two CPack behaviours were measured, not read.** The archive generator ignores
`CPACK_COMPONENTS_ALL` while `CPACK_ARCHIVE_COMPONENT_INSTALL` is off and zips
the plain install, so the first `bulab` zip held `buchar.exe` and no
`bulab.exe`; the `bulab` branch turns component install on with all components
in one archive. The component archive's top-level folder,
`CPACK_COMPONENT_INCLUDE_TOPLEVEL_DIRECTORY`, is read by the Inno Setup
generator too and put every file one folder below `{app}`, so it is set for the
ZIP alone.

**The documentation was written for both readers.** The guide gained a short
*Getting it* paragraph - the two downloads, the per-user folder, the `PATH`
box - so the pages read as the site's `bucle/bulab` section as well as offline,
and the reference points at it. Each rendered `bulab` page carries the BUCLE
mark and a two-group sidebar, *Learn* and *Use*, whose ids are export contract.

## Coverage

- The `bulab` image: its own baseline of 58 paths; the probe - the image's
  first starter parsed to `results/arithmetic.parse.txt` - relocated, from a
  non-ASCII directory, and read-only; its documentation, notices and build
  paths.
- The `bulab` installer through `bulab_sandbox_gate.ps1`, twelve checks:
  install without elevation, the layout and nothing of BUCHAR's, the `PATH`
  entry, a copied starter parsed, `bulab licence` finding every notice, the
  documentation, the Start-menu group, and an uninstall that removes the
  directory, the `BUCLE` folder Setup created above it, the `PATH` entry and
  the group.
- The shipped-commands self-test gained a control: a BUCHAR page that runs
  `bulab` is refused.

## Files changed

- Build and packaging: `CMakeLists.txt`; `src/scripts/windows/packaging/`
  `cpack_project_config.cmake`, `buchar_setup_code.pas`, `release.py`,
  `sandbox_bootstrap.ps1`, `web_export.py`; new `bulab_setup.iss`,
  `bulab_setup_code.pas`, `setup_path.pas`, `bulab_sandbox_gate.ps1`.
- `bulab`: `src/tools/bulab/commands/licence_command.cpp`.
- Legal: `NOTICE`.
- Tests: `tests/packaging/install_set.py`, `check_install_image.py`,
  `check_release_current.py`, `check_sandbox_install.py`,
  `image_baseline.txt`, new `image_baseline_bulab.txt`;
  `tests/runtime/check_license_notices.py`; `tests/docs/shipped_docs.py`,
  `render_html_docs.py`, `check_doc_closure.py`, `check_shipped_commands.py`,
  `check_rendered_image.py`, `scan_doc_constructs.py`.
- Editor: `editors/vscode/bucle-grammar-bgsyn/extension/extension.js`,
  `README.md`, `package.json`.
- Docs: `docs/authoring/page.html`, `docs/cli/bulab.md`,
  `docs/howto/learn_grammars_with_bulab.md`, `docs/editors/vscode.md`;
  `docs/references/development/release_constraints.md`,
  `python_tooling_reference.md`, `python_tooling_at_situations.md`,
  `tooling/tooling_11_installer_build.md`, `worktree_folders_contract.md`;
  `docs/references/phases/buchar-install.md`.
- `docs/visions.md` - DG-BUCLE-LAB-2-A's amendment, DG-BUCLE-LAB-5-A and -B.
- `docs/references/phases/cli-bucle-lab.md` - the phase landed, the campaign
  closed; `docs/todo.md` - the campaign's section removed.

## Generated files regenerated

- `out/generated/` for BUCHAR, PASCALLI and BUBAS by the Stable `bucle gen`
  before the first Dev build; no generator input changed, so nothing was
  submitted.
- `out/docs/html/` and the new `out/docs/bulab-html/` by `render_html_docs.py`.
- `out/editors/pulsar/language-buchar/` by `build_package.ps1`, a release
  input this worktree held from an older tree.
- `tests/packaging/image_baseline_bulab.txt` by `check_install_image.py
  --product bulab --write-baseline`; `image_baseline.txt` by removing its 39
  `bulab` lines by hand, because a re-record on this machine would also drop
  the conditional oneMKL adapter.

## Validated

- Stable and Dev configured and built with no warning; `bulab.exe` is
  2,853,888 bytes in both trees, as after LAB-4.
- Scratch images staged from Dev: the BUCHAR image, 1,186 files and none of
  them `bulab`'s, passed `check_install_image.py` 15 of 15 with the oneMKL
  adapter a visible skip; the `bulab` image passed `--product bulab` 10 of 10.
- `cpack` into scratch for each product: the `bulab` zip (78 entries under
  `bulab-0.1.0-win-x64/`) and installer (AppId, `Programs\BUCLE\bulab`, the
  BUCLE icon, the shared PATH code checked in the generated script); the
  BUCHAR zip with 1,436 entries and no `bulab` file, and its installer
  compiled with the split Pascal code.
- `release.py --build dev --trust none --product bulab`: 9 checks, none
  failed, 2 skipped (no signature to verify; no winget package), the record
  not publishable as an unsigned run from a dirty tree must be. `--product
  buchar` into a scratch prefix: 7 checks, none failed, 2 skipped, the six
  editor downloads equal to `editors/` once this worktree's stale Pulsar
  package was rebuilt with `build_package.ps1`.
- `web_export.py` bound to both records: `check_release_current.py` passed
  both records' packages, the exported records, the editor downloads, the
  examples and the starters, and failed only on the dirty tree and on
  `quality.svg`, whose working copy here is CRLF although `.svg` is LF
  (`git ls-files --eol`) - a stale checkout, not the render. A BUCHAR record
  passed as `--bulab-release-record` is refused.
- `check_sandbox_install.py --product bulab`: 12 of 12 in Windows Sandbox and
  12 of 12 in the host lane. `check_sandbox_install.py` on the BUCHAR
  installer built from this tree: 16 of 16 in Windows Sandbox.
- `check_license_notices.py`: 129 checks on Dev and on Stable (the bulab stage
  included), 95 on the BUCHAR image, 70 on the `bulab` image.
- `run_bulab.py` 38 of 38, `check_starters.py` 5 of 5,
  `check_bgsyn_extension.py` 31 of 31, each on Dev and on Stable.
- `web_export.py --build dev` into scratch: `bulab/docs/` and
  `bulab/examples/bulab/` written; `check_release_current.py` over it passed
  the starter, example and benchmark-record checks and failed, as it must, on
  the absent records and the dirty tree.
- `render_html_docs.py --check` for both sets and `--self-test` 57 of 57;
  `check_rendered_image.py --stage` for both sets; `check_doc_closure.py` and
  `check_shipped_commands.py` over 244 pages with their self-tests;
  `scan_doc_constructs.py`; `render_snippet_docs.py --check`;
  `validate_agent_docs.py`; `check_license_headers.py`; `git diff --check`.
- The harness self-tests: 72 of 73, the one failure the one LAB-4 queued.

## Remaining risk

- **No signed run.** Neither tree is configured with a thumbprint, so the
  signing hook and `check_signatures.py` never saw a `bulab` payload. Both are
  product-agnostic - the hook signs CPack's staging directory, the check every
  PE file - but a release signs both products for the first time.
- **`release.py` was exercised from Dev into a scratch prefix only**, not as
  a release from Stable into `out/install/`.
- **The site has not consumed `bulab/`.** The subtree and its paths are
  contract from this side; `buchar-lang`'s import, its `bucle/bulab` section
  and its Download entries are that repository's work.
- **A build tree's own `bulab licence` reports two notices absent**, because
  the bulab set is staged in `gen/bulab_licenses/`, not beside the compilers'
  `licenses/`; the images are complete.
- **The `.bgsyn` extension's version was not raised**, although its search
  list changed; it ships in no installer.
- **`bulab` has no winget package**; `release.py` skips the step visibly.
