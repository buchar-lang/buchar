<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# VS Code BUCHAR package — symbolic/runtime colouring

**Commit:** pending (2026-08-01)

Revised the original `buchar-language-bu` TextMate package against the current
BUCHAR lexer, modular grammar, Symbolic VM signature table, and language guide.
Runtime `def` declarations retain ordinary function scopes, while compile-time
`expr` declarations use directive/preprocessor scopes and generic
`@name[parameters](operands)` calls use dedicated symbolic-function and sigil
scopes. This follows the grammar boundary: the extension colours syntax shape,
while the compiler's signature table remains the authority for recognised
operator names and contracts.

The package was also brought to current syntax: `::` is the block terminator,
`.` is member access, `dynarray`, `ref`, `own`, `where`, `at`, and `with` are
covered, and removed `expression` / `..<` spellings are no longer presented as
current syntax. Runtime builtins, constants, declaration names, member calls,
bracket pairing, indentation, snippets, and the smoke example were refreshed.

## Files changed

- `editors/vscode/buchar-language-bu/extension/package.json`
- `editors/vscode/buchar-language-bu/extension/.vscodeignore` (new)
- `editors/vscode/buchar-language-bu/extension/syntaxes/buchar.tmLanguage.json`
- `editors/vscode/buchar-language-bu/extension/language-configuration.json`
- `editors/vscode/buchar-language-bu/extension/snippets/buchar.json`
- `editors/vscode/buchar-language-bu/extension/examples/example.bu`
- `editors/vscode/buchar-language-bu/extension/README.md`
- `editors/vscode/buchar-language-bu/install_to_vsc.bat`
- `docs/done.md`

## Generated files regenerated

- `editors/vscode/buchar-language-bu/extension/buchar-language-bu-0.2.0.vsix`
  (ignored installation artifact; SHA-256
  `EBA11229BD1ED998856E25E6BF8B4016E100157EDA1A07D9739342895819C109`)

## Validated

- All extension JSON parsed successfully.
- Every TextMate regex and language-configuration regex compiled under .NET.
- Focused capture checks distinguished runtime `def`, symbolic `expr`, nested
  `@simplify(@d...)`, and comparison operators.
- Every keyword in `buchar_lexspec.cpp` is represented in the TextMate grammar.
- The refreshed `examples/example.bu` parsed successfully with the current
  release Buchar parser.
- `vsce package --allow-missing-repository --no-rewrite-relative-links` created
  the eight-file, 7,224-byte VSIX and reported its contents.
- `git diff --check` passed.

## Remaining risk

TextMate highlighting is lexical, not semantic: it deliberately colours any
well-shaped `@identifier` as a Symbolic VM call and leaves recognition and
contract errors to the compiler. Themes may map the standard scopes differently;
the README supplies an optional explicit contrast palette. The package was not
validated with VS Code's actual TextMate/Oniguruma engine or visually inspected
in an Extension Development Host during this phase. Version 0.2.1 closes the
resulting tokenizer defect in the next entry.
