<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Worktree Folders Contract

Every worktree carries two folders Git ignores, `out/` and `local/`. Each has
one purpose, and the test that tells them apart is what deleting one loses:

| Folder | Holds | Written by | Deleting it loses |
| --- | --- | --- | --- |
| `out/` | products for distribution or for reuse by the codebase | a repository tool or a documented recipe, from the tracked tree | nothing; rerun the tool |
| `local/` | the development arena: phase source, scratch, harness work, captured logs | agents and the maintainer while a phase runs | nothing that matters |

A file that fits neither row does not belong in the worktree. Private material
that must be kept but never published lives in `buchar-internal/`, beside the
canonical checkout and outside Git. A document or a phase log may name a file
there, always by that sibling-relative path and never by an absolute one, which
`check_reproducible_paths.py --tracked` refuses.

## `out/`

| Path | Product | Writer |
| --- | --- | --- |
| `build/<preset>-win/` | the build trees | the release presets |
| `generated/` | generated language products | `bucle gen` |
| `docs/` | the phase index, rendered HTML per product (`html-buchar/`, `html-bglab/`), the preview layouts (`preview-<product>/`) | `generate_phase_index.py`, `render_html_docs.py`, `check_rendered_image.py` |
| `editors/<editor>/` | editor packages; `vscode/` holds the `.vsix` files | `build_vsix.ps1`, the editors' `build_package.ps1` |
| `graphics/` | the icon pipeline's work directory | `build_icons.ps1` |
| `install/<version>-<product>/` | the install images, `<version>-buchar/` and `<version>-bglab/` side by side | `cmake --install`, `release.py` |
| `web-export/<version>/` | the website export | `web_export.py` |
| `package/` | release packages and provider packs | CPack, `release.py`, the provider scripts |
| `providers/<provider>/` | third-party provider builds, the input to their packs | `build_superlu_provider.ps1` |
| `sandbox/` | the Windows Sandbox stages: `gate/` for the clean-machine lane, `manual/` for a session to click through | `check_sandbox_install.py`, `--manual` for the second; see [Windows Sandbox Setup](windows_sandbox_setup.md) |
| `venv-docs/` | the documentation Python environment | [Documentation Toolchain Setup](documentation_toolchain_setup.md) |
| `venv-graphics/` | the icon pipeline's Python environment, Pillow at its pin | [Logos, icons, and web artefacts](../../graphics.md) |

**One image per product and version.** `install/<version>-<product>/` and
`web-export/<version>/` are the only names the checkers and the website import
read (DG-INSTALL-4-C, DG-WEB-1-J), and a rebuild replaces them. A copy worth
keeping is written beside them with a `-<yyyy>-<mm>-<dd>-<label>` suffix by
`release.py --label` or `web_export.py --label`. A copy made only to check something is scratch and
goes under `local/tmp/`.

**Two names are fixed by what reads them**, although neither is a product:
`ir/`, the output directory of ad-hoc debugging compiles that the
`.vscode/launch.json` entries and the debugging pages name, and `test/`, the
write container BUCHAR test programs name relative to their working directory,
which their sources and goldens spell out.

## `local/`

| Path | Holds |
| --- | --- |
| `playground/<language>/` | phase source and ad-hoc programs, one folder per language |
| `tmp/<phase-or-tool>/` | scratch artifacts, check images, and every tool's working area, the harness's included |
| `logs/<phase>/` | captured build, test and generation logs |

Never add a top-level folder to either `out/` or `local/`.

## Rules

**WF1 - `out/` holds only what a tool or a documented recipe writes.** Nothing
hand-made goes there, because a rebuild or a `--replace` may delete it. A
tool's default output lands under `out/` only when the product is distributed
or reused; a check's own scratch goes to `local/tmp/<tool>/`.

**WF2 - `local/` is disposable.** Housekeeping may delete anything in it, so no
tracked file relies on a file under `local/` already existing. Instructions may
still tell a reader to create one.

**WF3 - A phase log names no path under `local/`.** It names the command that
recreates an artifact instead. `validate_agent_docs.py` enforces this as DT10
in the [Work Tracking Contract](work_tracking_contract.md).
