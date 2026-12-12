<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# MSVSC/TASKS-1 - the editor packages become a place to work

**Commit:** `dfa27fad` (2026-09-24)

## Summary

The BUCHAR VS Code/VSCodium package is now a dependency-free executable
extension at version 0.9.0. It discovers `buchar` from `buchar.path`, `PATH`, or
the per-user Windows installation, contributes compile, executable-build and
run tasks, runs the active file from an editor-title button or Ctrl+F5, streams
program output to a BUCHAR channel, and delegates document formatting to
`buchar fmt`. Formatted temporary source is parsed by the compiler before an
edit is returned, so a formatter defect cannot replace the open document with
syntactically invalid source.

The manifest's `$buchar` problem matcher captures the compiler's existing
`file:line:column: severity: message` diagnostic. The editor conformance check
runs the cut CLI on `guide_diag_extent_bad`, whose message contains a colon and
several numbers, and verifies all five captures against its golden. Vim and
Neovim receive the same contract through `:compiler buchar`, a
`:BucharCompile` command, and the quickfix list; GNU Emacs receives it through
Compilation mode and `M-x buchar-compile`.

The approved A2/B1/C1/D1 decisions are recorded in `docs/visions.md`. The VSIX
remains the authored JavaScript without a dependency tree or bundler. The
installer helper no longer copies extension source into a profile: it installs
a VSIX through VS Code/VSCodium's registry or fails with the package command to
run.

## Files changed

- VS Code package: `package.json`, `extension.js`, and `README.md` under
  `editors/vscode/buchar-language-bu/extension/`.
- Vim/Neovim adapter: `compiler/buchar.vim`, the buffer-local compile command
  in `ftplugin/buchar.vim`, and its README.
- GNU Emacs adapter: the compilation regexp, compile command and customization
  in `buchar-mode.el`, plus its README.
- Editor checks: the shared Python conformance check and the native Vim/Neovim
  and Emacs batch suites under `tests/editors/`.
- Packaging and install workflow: `build_vsix.ps1` commentary and the
  registry-only `install_to_vsc.ps1` behavior.
- User and design documentation: `docs/editors/`, `docs/visions.md`, this log,
  the archived phase specification, and removal of the open queue entry.

## Generated files regenerated

- `out/docs/phase_index.md` after phase closure (untracked).
- `out/vsix/buchar-language-bu-0.9.0.vsix` with pinned
  `@vscode/vsce@4.0.0` (untracked build artifact, 22.36 KB).
- No canonical language or compiler-generated source changed.

## Validated

- `node --check extension.js` and manifest JSON parsing: pass.
- `python tests/editors/check_buchar_syntax.py --build dev`: pass, including
  one real compiler diagnostic matched against its source-located golden.
- Vim 9.2 and Neovim 0.12 native batch suite: pass, including quickfix line,
  column, severity and long-message parsing.
- GNU Emacs 31.1 ERT suite: 4/4 pass, including Compilation-mode capture.
- PowerShell parser check for both VSIX scripts: pass. A missing VSIX fails
  without creating a source-copy directory.
- Supported formatter golden copied below `local/playground/buchar/`: `fmt
  --in-place`, `fmt --check`, and `parse` pass; the result also compiles to LLVM
  IR and EXE and runs with output `2`, `-2`, `2`.
- `build_vsix.ps1 -Extension buchar`: pass with the pinned packager; the VSIX
  contains ten files including the authored `extension.js`.
- Registry installation into isolated workspace-local VS Code extension and
  user-data directories: pass; `--list-extensions --show-versions` reports
  `pavel-mokry.buchar-language-bu@0.9.0`.
- `python tests/docs/validate_agent_docs.py`: pass.
- `git diff --check`: pass.

Four failed diagnostics were retained. The first sandboxed package attempt
could neither reach npm nor write its user cache; the approved external rerun
passed. The first Vim run exposed mixed CRLF/LF in patched scripts; normalizing
them made Vim and Neovim pass. Formatting the comprehensive extension example
returned success but dropped its `sparsearray[...]` type, and the next parse
failed; that finding produced the parse-before-edit guard. Finally,
`python tests/buchar/fmt/run_fmt.py` reported 0/8 because every current
formatter result retains the seven-line repository banner that every golden
omits. Neither formatter defect belongs to this editor-only phase, and no
compiler source or golden was changed to conceal them. VS Code also printed a
non-fatal crash-reporter access warning during each isolated install/list
command; the registry operations themselves succeeded.

## Remaining risk

- The VSIX was packaged, installed and enumerated through a clean isolated
  profile, but no automated Extension Host driver clicked the title button or
  inspected the Problems panel. The process paths and diagnostic captures are
  covered below that UI boundary; the phase's live visual check remains manual.
- The parse guard catches syntactically invalid formatter output. It cannot
  prove that parse-valid output preserved meaning; that remains the compiler
  formatter's contract, and its existing golden suite is currently red for the
  banner mismatch described above.
- Compiler-absent discovery is covered by the explicit resolution code and
  documentation, not by an Extension Host assertion of the displayed message.
