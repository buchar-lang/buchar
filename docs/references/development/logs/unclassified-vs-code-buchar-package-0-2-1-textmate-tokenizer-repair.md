<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# VS Code BUCHAR package 0.2.1 — TextMate tokenizer repair

**Commit:** pending (2026-08-01)

The installed 0.2.0 package loaded, but VS Code's tokenizer applied only the
early comment/string rules. Two TextMate defects caused the loss of colouring:

1. The `expr` declaration used an unbounded region whose nested `\G` rule
   interfered with the child scanner and whose `;` end was consumed by the
   punctuation rule. Once opened, the symbolic meta scope leaked into following
   runtime statements.
2. The final group-punctuation character classes compiled under .NET but made
   VS Code's combined Oniguruma scanner produce no matches. Explicit escaped
   alternations now match `(` / `[` and `)` / `]`.

The `expr` rule is now bounded to the grammar-determined header
`expr name(formals)`: it scopes the keyword, symbolic declaration name, formal
names, commas, and parentheses, closes at the mandatory `)`, and leaves the body
to ordinary expression and Symbolic VM rules. Version 0.2.1 carries the repair.

## Files changed

- `editors/vscode/buchar-language-bu/extension/syntaxes/buchar.tmLanguage.json`
- `editors/vscode/buchar-language-bu/extension/package.json`
- `editors/vscode/buchar-language-bu/extension/README.md`
- `editors/vscode/buchar-language-bu/install_to_vsc.bat`
- `docs/done.md`

## Generated files regenerated

- `editors/vscode/buchar-language-bu/extension/buchar-language-bu-0.2.1.vsix`
  (ignored installation artifact; 7,095 bytes; SHA-256
  `FA8878224FEFDF2D4AA5896BA56AFC24B2BE1FB41436B14E1A9860F94C50E96C`)

## Validated

- Inspected `local/tmp/screenshot_2026-08-01.png` and confirmed the partial-rule
  symptom.
- Confirmed the installed 0.2.0 grammar was byte-identical to the packaged
  grammar, ruling out installation corruption.
- Tokenized a complete representative sequence with VS Code's bundled
  `vscode-textmate` and `vscode-oniguruma`: runtime declarations, types,
  assignments, the `expr` header and formal, nested `@simplify(@d...)`, the
  following `if`, builtins, numbers, punctuation, and `::` all received their
  intended scopes.
- Confirmed the `if` after the symbolic declaration does not retain
  `meta.declaration.function.symbolic.buchar`.
- Extension JSON parsed, `vsce package` produced the eight-file VSIX, and
  `git diff --check` passed.

## Remaining risk

The corrected package was validated with VS Code's actual tokenizer but was not
installed or visually inspected in a new Extension Development Host. The user
must replace installed 0.2.0 with 0.2.1 and reload the VS Code window.
