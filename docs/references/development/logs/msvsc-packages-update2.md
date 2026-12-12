<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# MSVSC/PACKAGES-UPDATE2 - BUCHAR enum, derive, and listing highlighting

**Commit:** `e9b1cd67` (2026-08-10)

Updated `buchar-language-bu` from 0.2.1 to 0.3.0 against the current BUCHAR
grammar and language guide. The TextMate grammar now scopes named enum bodies
and their members, `derive` headers in the established compile-time family,
nullary and grouped `expr` declarations, symbolic listing braces, and the enum
builtins `ord`/`pred`/`succ`. Brace pairing, derive indentation, snippets, the
executable smoke example, package documentation, and installer version agree
with that syntax. TextMate still recognises lexical shape only; the compiler
remains authoritative for enum identity and Symbolic VM contracts.

## Files changed

- `editors/vscode/buchar-language-bu/extension/syntaxes/buchar.tmLanguage.json`
- `editors/vscode/buchar-language-bu/extension/language-configuration.json`
- `editors/vscode/buchar-language-bu/extension/snippets/buchar.json`
- `editors/vscode/buchar-language-bu/extension/examples/example.bu`
- `editors/vscode/buchar-language-bu/extension/package.json`
- `editors/vscode/buchar-language-bu/extension/README.md`
- `editors/vscode/buchar-language-bu/install_to_vsc.bat`
- `docs/done.md` and the generated phase index

## Generated files regenerated

- `docs/references/development/phase_index.md`
- `editors/vscode/buchar-language-bu/extension/buchar-language-bu-0.3.0.vsix`
  (ignored installation artifact; eight files; 7.51 KB; SHA-256
  `1AF54AC59C6E9D35D892F3FED981C2A8CE4CD43E6A8F6570B6DE971C47AB0833`)

## Validated

- Configured and built the complete permitted
  `clang-cl-release (buchar/stable)` release preset: 273/273 steps passed.
  The Dev configure also completed but warned that ungenerated Dev frontend
  sources were absent, so the Stable preset supplied the compiler check.
- Parsed every extension JSON file and tokenized representative enum, derive,
  grouped-expression, listing, and following runtime lines with VS Code's
  bundled `vscode-textmate` and `vscode-oniguruma`; all asserted scopes passed
  without a leaked meta region. Electron emitted a sandboxed Crashpad access
  warning, which did not affect tokenization.
- Compiled the refreshed example through LLVM emission. The first checks found
  and removed an invalid module/top-level mixture, over-declared grouped-output
  formals, and a record-field collision in the sample; the final compile passed
  and wrote `local/editor-package-validation/example.ll`.
- `vsce` 3.9.2 packaging passed after the uncached offline attempt failed and
  the approved online invocation installed the packager. The VSIX has exactly
  the expected eight entries, excludes examples, and its grammar, snippets, and
  package metadata are byte-identical to their source files.
- Documentation validation and `git diff --check` passed after regenerating the
  phase index; the validator's pre-regeneration run reported only that expected
  stale index.

## Remaining risk

The package was exercised with VS Code's actual tokenizer but was not installed
or visually inspected in an Extension Development Host. Theme-specific colours
remain theme-owned. The VSIX is intentionally ignored by Git and must be kept as
a local delivery artifact or rebuilt from the tracked 0.3.0 sources.
