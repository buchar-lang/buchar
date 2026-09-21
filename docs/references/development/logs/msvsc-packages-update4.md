<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# MSVSC/PACKAGES-UPDATE4 - synchronize the BUCHAR VS Code extension

**Commit:** `bea9d026` (2026-09-03)

Updated `buchar-language-bu` from 0.4.0 to 0.5.0 and synchronized it with the
implemented BUCHAR surface since PACKAGES-UPDATE3. The TextMate grammar now
recognizes `complex`, `variant`, `assoc`, the I/O and direct-solver resource and
enum types, checked fixed-width integer conversions, `I`, status/provider
constants, `is`/`as`, and every current canonical runtime builtin. Free builtin
matching now excludes dotted member calls, so names such as `remove` retain
their member scope after a receiver.

The extension no longer describes `><` as planned: BUCHAR/5-25 implemented the
operator after the preceding package release. Eight snippets cover complex and
variant values, associative containers, checked narrow conversion, and binary
or text record streams. The refreshed executable example exercises narrow
conversion, complex values and `I`, variant type matching, `assoc`, and infix
outer product. README, installer, package metadata, and VSIX naming all agree
on version 0.5.0.

## Files changed

- `editors/vscode/buchar-language-bu/extension/syntaxes/buchar.tmLanguage.json`
- `editors/vscode/buchar-language-bu/extension/snippets/buchar.json`
- `editors/vscode/buchar-language-bu/extension/examples/example.bu`
- `editors/vscode/buchar-language-bu/extension/package.json`
- `editors/vscode/buchar-language-bu/extension/README.md`
- `editors/vscode/buchar-language-bu/install_to_vsc.bat`
- `docs/todo.md`, `docs/done.md`, and the generated phase index

## Generated files regenerated

- BUCHAR, PASCALLI, and BUBAS products under ignored `out/generated/`, before
  rebuilding the Dev preset
- `docs/references/development/phase_index.md`
- `editors/vscode/buchar-language-bu/extension/buchar-language-bu-0.5.0.vsix`
  (ignored installation artifact; eight files; 9,340 bytes; SHA-256
  `9D95BC7840EE39FF09E364B6205607B168766735D1073172E527793C5466FD3E`)

## Validated

- Parsed all four extension JSON files successfully. VS Code's bundled
  TextMate and Oniguruma engines passed 21 representative scope assertions for
  types, constructors, constants, variant operators, `><`, builtins, and member
  disambiguation. Electron emitted a sandboxed Crashpad access warning that did
  not affect tokenization.
- Checked the builtin regex against every name in canonical `buchar_sem.json`,
  plus the `range` pseudo-function; none was missing and dotted `remove` did not
  match the free-builtin pattern.
- Rebuilt both permitted LLVM-MinGW Release Stable and Dev presets cleanly. The
  first Stable and Dev example compilations used stale local binaries and
  rejected the newly implemented `assoc` literal; rebuilding Stable, then
  regenerating all three languages before rebuilding Dev, resolved both.
- Compiled, linked, and ran the example with each rebuilt compiler. Both printed
  the expected narrow, complex, variant, association, outer-product, sparse,
  and control-flow results.
- Packaged the extension with cached VSCE 3.9.2 and inspected the archived
  package metadata. An initial `npx` attempt failed with sandboxed npm `EACCES`
  while trying to reach the registry; the existing cached VSCE completed
  without network access.
- Documentation validation, generated-index validation, JSON checks, and
  `git diff --check` passed.

## Remaining risk

The TextMate builtin expression remains a deliberately editor-owned copy of the
canonical semantic table, so a future builtin addition still requires an
extension update. The VSIX is ignored and remains a local installation artifact
rather than a tracked binary. No compiler or generated language product changed.
