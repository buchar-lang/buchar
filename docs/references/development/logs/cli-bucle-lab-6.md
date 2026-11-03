<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# CLI/BUCLE-LAB-6 - the grammar workbench `bulab` becomes `bglab`

**Commit:** `bcedcea6` (2026-11-03)

After `BUCLE/GRAMMAR-EXT-1` made `.bg` the grammar file extension, the grammar
workbench was renamed from `bulab` to `bglab`, the BUCLE Grammar Lab. It was
renamed before the first public release, while no outside user depended on the
old name. DG-BUCLE-LAB-A in `docs/visions.md` records the amendment.

## Outcome

The executable is `bglab.exe`, built from `src/tools/bglab/` with the
`src/platform/windows/bglab.rc` resource. Its tests are in `tests/bglab/`
(`run_bglab.py`, `check_starters.py`) and its starter grammars in
`examples/bglab/`. Its pages are `docs/cli/bglab.md` and
`docs/howto/learn_grammars_with_bglab.md`. The mark is in
`graphics/logos/bglab/`, with `graphics/icons/bglab.ico` and the `bglab_*` web
artefacts. The CMake target, the install components (`bglab`, `bglab_docs`,
`bglab_starters`, `bglab_licenses`), the `CPACK_BGLAB_*` packaging variables,
the Inno Setup script and code, the sandbox gate, `release.py --product bglab`,
the `bglab/` web export folder and its `--bglab-release-record` flag, the
rendered docs at `out/docs/bglab-html`, and the image baseline all carry the new
name.

The tree JSON contract is now `bglab-tree/1`. Nothing outside the repository
read `bulab-tree/1`. The VS Code grammar extension's setting is `bglab.path`
and its commands are `bglab.showParseTree` and `bglab.chooseSample`.

The installer AppId GUID did not change. An installed `bulab` therefore
upgrades in place rather than leaving an orphan in Apps & features. The
default directory became `{localappdata}\Programs\BUCLE\bglab`.

Closed phase logs and the closed specifications `cli-bucle-lab.md` and
`buchar-install.md` keep `bulab` as history. Phase and gate codes
(`CLI/BUCLE-LAB-*`, `DG-BUCLE-LAB-*`) are identities and did not change. The
icon pipeline reproduces every renamed PNG and ICO byte for byte.

## Validation

- Dev and Stable reconfigured and built with no warnings. No generator input
  changed, so the language products were not regenerated.
- `run_bglab.py`: 41 cases OK on Dev and Stable. `check_starters.py`: 5
  starters OK on Dev and Stable. `check_bg_extension.py --build dev`: 31 checks
  OK.
- `validate_agent_docs.py`, `check_shipped_commands.py`,
  `check_doc_closure.py`, `check_license_notices.py --build dev`: OK.
  `git diff --check`: clean.
- `build_icons.ps1`: every file in `graphics/icons/` and `graphics/web/` is
  byte-identical to its pre-rename counterpart.
- `release.py --build dev --trust none --product bglab`: staged, passed all 10
  image checks (baseline 58 files, relocated and non-ASCII and read-only runs,
  link closure, licence notices, build paths, hash manifest), and packaged
  `bglab-0.1.0-win-x64-setup.exe` and the zip. The generated Inno Setup script
  names `bglab` and keeps AppId `{F6CB0248-82E8-4C4C-80EB-5355AA0AA701}`.
- `web_export.py --build dev`: the export carries `bglab/` and no `bulab` path
  or text.
- Not run: `bglab_sandbox_gate.ps1` (Windows Sandbox), installing the
  extension into VS Code, and the language harnesses, because no compiler code
  changed.

## Remaining risk

- Inno Setup reuses a previous install's directory by default. An installed
  `bulab` that upgrades therefore stays in `...\BUCLE\bulab`, and the VS Code
  extension finds it there only through `PATH` or `bglab.path`. This affects
  development machines only.
- A VS Code user setting `bulab.path` is no longer read. Set `bglab.path`
  instead.
- The build trees still hold a stale `bulab.exe` from before the rename. It is
  harmless and goes with the next clean build.
