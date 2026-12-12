<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# MSVSC/PACKAGES-UPDATE6 - synchronize BUCHAR editor packages with `bigint`

**Commit:** `e3856883` (2026-11-14)

**Kind:** other-maintenance

BUCHAR's editor packages now exercise the `bigint` type introduced by
`BUCHAR/5-38`, rather than merely carrying it in their hand-authored vocabulary
lists. The shared compiler-parsed fixture, Vim and Emacs assertions, VS Code
example, snippet catalogue, and package documentation cover an
arbitrary-precision declaration. The frontend scan also found that
`BUCHAR/1-60` had updated only the TextMate grammar for `nand`, `xor`,
`shl`/`shr`, and `<<`/`>>`; the Vim, Emacs, KSyntaxHighlighting, and Notepad++
adapters now carry those spellings too.

The VS Code/VSCodium package advances from 0.9.0 to 0.10.0. Its tracked image
baseline and tooling documentation name the resulting
`buchar-language-bu-0.10.0.vsix`.

## Files changed

- `editors/buchar/fixtures/lexical.bu` and `tests/editors/` add executable
  `bigint` and bitwise/shift conformance plus native Vim and Emacs assertions.
- `editors/vim/buchar/syntax/buchar.vim`, `editors/emacs/buchar-mode.el`,
  `editors/ksyntaxhighlighting/buchar.xml`, and
  `editors/notepadpp/buchar-notepadpp-udl.xml` synchronize the bitwise operator
  family omitted by the earlier frontend phase.
- `editors/vscode/buchar-language-bu/extension/` advances to 0.10.0 and adds a
  `bigint` snippet, executable example, and capability documentation.
- `docs/editors/vscode.md` and
  `tests/packaging/image_baseline_buchar.txt` name the 0.10.0 VSIX.
- `docs/todo.md` opened and closed this unscheduled phase; this file records it.

## Generated files regenerated

- Regenerated the BUCHAR, PASCALLI, and BUBAS Dev products under
  `out/generated/languages/` with the rebuilt Stable generator.
- Built `out/editors/vscode/buchar-language-bu-0.10.0.vsix`: 10 files,
  22,931 bytes, SHA-256
  `6F1253F0FEEEA8796768DD5CF73D9A6DB26DEE22D90D7A6DF127ABA5F3EF3409`.
- Reassembled the Pulsar package under `out/editors/pulsar/language-buchar/`.
- Regenerated `out/docs/phase_index.md` and `out/docs/decision_index.md`.

No tracked compiler-generated product changed.

## Validated

- Stable and Dev LLVM-MinGW Release presets configured and built without
  warnings after clearing Stable's stale optional `BUCHAR_SUPERLU_ROOT` cache
  entry, which pointed into the integration worktree.
- `python tests/editors/check_buchar_syntax.py --build dev` passed every adapter
  format, both compiler-parsed fixtures, package identity/artwork, and the real
  diagnostic matcher.
- Git-for-Windows Vim passed `tests/editors/check_buchar_vim.vim`, including
  native `bigint`, `xor`, and `>>` scopes.
- The refreshed VS Code example compiled and ran through the Dev cut CLI,
  printing its arbitrary-precision quotient along with the existing example
  output.
- VSCE 4.0.0 packaged the 0.10.0 extension; JSON/XML parsing, JavaScript syntax,
  Pulsar assembly, and all 10 `test_editor_packages.py` package-content tests
  passed.
- Dev compile parity passed `t1400_bigint_arithmetic` and
  `t1227_shift_semantics` in hardcoded and dynamic modes.
- `python tests/docs/validate_agent_docs.py` and `git diff --check` passed.

Initial validation exposed stale local products rather than source defects:
the old Dev/Stable generators rejected the baseline's `ENDTOKENC` opcode, and
the old Dev parser rejected `shl`. Rebuilding Stable, regenerating all three
languages, and rebuilding Dev resolved both failures. The first VSIX command
was blocked by PowerShell execution policy and passed with the documented
`-ExecutionPolicy Bypass`. Bare `vim` and `emacs` commands were absent from
`PATH`; Vim passed through the documented Git-for-Windows executable, while no
Emacs executable was available.

## Remaining risk

- The Emacs ERT/byte-compilation check could not run because Emacs is not
  installed or otherwise available on this machine. Its changed vocabulary is
  covered structurally by the cross-adapter checker, but native font-lock
  behavior remains unexecuted here.
- No GUI editor smoke test or external Marketplace/Open VSX publication was
  performed. Theme-dependent colours remain consumer behavior.
