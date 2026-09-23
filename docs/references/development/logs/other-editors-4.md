<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/EDITORS-4 - refresh editor-package identity and BGSYN artwork

**Commit:** `4abe400a` (2026-09-21)

Every editor package format with a native author field now names `Pavel Mokry`:
the two VS Code/VSCodium extension manifests, the Pulsar package manifest, the
GNU Emacs package header, and the KSyntaxHighlighting definition. Both VS Code
extensions use the personal `pavel-mokry` publisher namespace, replacing the
false `nbcf` identity before either extension is publicly released. Notepad++
UDL and Vim runtime packages have no native author field and were left
structurally unchanged.

The BUCLE grammar extension now carries the requested canonical 128 px BUCLE
hammer artwork from `graphics/web/extension_icon_bucle_128.png`. The editor
drift checker enforces both the canonical icon bytes and the author identity.

## Files changed

- `editors/vscode/bucle-grammar-bgsyn/extension/package.json` and
  `editors/vscode/buchar-language-bu/extension/package.json` - added package
  author metadata and set the personal publisher namespace.
- `editors/pulsar/language-buchar/package.json`,
  `editors/emacs/buchar-mode.el`, and
  `editors/ksyntaxhighlighting/buchar.xml` - set native author metadata.
- `editors/vscode/bucle-grammar-bgsyn/extension/icon.png` - replaced the old
  package icon with the canonical BUCLE 128 px artwork.
- `tests/editors/check_buchar_syntax.py` - added author drift assertions for
  every native author-bearing editor format and publisher drift assertions for
  both VS Code packages.
- `docs/editors/vscode.md`, `docs/editors/buchar.md`, and
  `docs/references/phases/buchar-install-1.md` - updated package identities and
  future registry-publication references.
- `docs/todo.md` and this log - closed phase tracking.

## Generated files regenerated

- `out/vsix/buchar-language-bu-0.8.0.vsix` and
  `out/vsix/bucle-grammar-bgsyn-0.3.0.vsix` were rebuilt with VSCE 4.0.0 so
  both carry the new publisher identity.
- `out/docs/phase_index.md` was regenerated.

No generated compiler or language product changed.

## Validated

- `python tests/editors/check_buchar_syntax.py --build dev` passed, covering
  editor manifests, native formats, canonical package icons, and compiler
  parsing of the shared fixtures.
- `build_vsix.ps1 -Extension all` packaged the BUCHAR VSIX successfully
  (18,430 bytes) and the BGSYN VSIX successfully (14,930 bytes).
- Read-only VSIX inspection confirmed the complete identities
  `pavel-mokry.buchar-language-bu` and
  `pavel-mokry.bucle-grammar-bgsyn`, embedded author `Pavel Mokry`, and icon
  bytes equal to each extension's canonical artwork.
- `python tests/docs/validate_agent_docs.py` passed; the phase index
  regenerated; `git diff --check` passed.

The first read-only VSIX inspection command failed because this PowerShell's
.NET runtime lacks `Convert.ToHexString`; its compatibility rerun using
`BitConverter` passed. The first accompanying `rg` expression also had a shell
quoting error; the corrected author-field inventory passed. A later combined
two-package archive audit had a PowerShell loop-to-pipeline parsing error; the
corrected audit collected the loop result before formatting and passed.

## Remaining risk

No GUI editor smoke test or registry publication was performed. Package-manager
presentation remains consumer-specific, but the source and built VSIX metadata
and artwork were inspected directly. No compiler build or parity campaign was
needed because this phase changed no language or compiler source.
