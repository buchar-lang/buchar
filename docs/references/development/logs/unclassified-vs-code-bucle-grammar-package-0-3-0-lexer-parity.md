<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# VS Code BUCLE Grammar package 0.3.0 — lexer parity

**Commit:** pending (2026-08-01)

Revised `bucle-grammar-bgsyn` against the canonical `makeSyntaxSpec()` lexer
configuration and the AST Assembler compiler. The TextMate grammar now mirrors
the actual BGSYN token model: case-insensitive grammar controls, nested block
comments, immediate `#name` directives, quoted terminals without invented
escape semantics, angle-delimited nonterminals, placeholders, punctuation, and
non-nesting `{ ... }` code blocks.

AST Assembler blocks now have embedded scopes for the complete current opcode
set, all four registers, node types, field operands, token ownership modes,
log-indent modes, literals, and comments. Legacy regex-literal and arrow scopes
were removed because neither construct exists in the canonical syntax lexer.
The extension metadata, documentation, snippets, example, and installer now
target version 0.3.0.

## Files changed

- `editors/vscode/bucle-grammar-bgsyn/extension/package.json`
- `editors/vscode/bucle-grammar-bgsyn/extension/.vscodeignore` (new)
- `editors/vscode/bucle-grammar-bgsyn/extension/syntaxes/bucle-grammar.tmLanguage.json`
- `editors/vscode/bucle-grammar-bgsyn/extension/language-configuration.json`
- `editors/vscode/bucle-grammar-bgsyn/extension/snippets/bucle-grammar.json`
- `editors/vscode/bucle-grammar-bgsyn/extension/examples/example.bgsyn`
- `editors/vscode/bucle-grammar-bgsyn/extension/README.md`
- `editors/vscode/bucle-grammar-bgsyn/install_to_vsc.bat`
- `docs/todo.md`
- `docs/done.md`

## Generated files regenerated

- `editors/vscode/bucle-grammar-bgsyn/extension/bucle-grammar-bgsyn-0.3.0.vsix`
  (ignored installation artifact; 6,378 bytes; SHA-256
  `3B9E9847AF485DD6ECE6EBAA1137EF0AE44210CCC74021039BAA9CEF85F26A6B`)

## Validated

- Parsed all extension JSON files.
- Loaded and exercised the grammar with VS Code's bundled `vscode-textmate`
  and `vscode-oniguruma` engines; asserted directive, rule, nonterminal,
  grammar-control, placeholder, AST Assembler, terminal, and punctuation
  scopes, nested-comment behavior, and code-block scope termination.
- Tokenized all 24 canonical `.bgsyn` files (6,497 lines) under `languages/`
  without an unterminated TextMate region.
- Packaged with `vsce` 3.9.2 and confirmed the VSIX embeds the current grammar
  byte-for-byte, reports version 0.3.0, and excludes examples and nested VSIX
  artifacts.
- `git diff --check` passed.

## Remaining risk

The package was validated with VS Code's actual tokenizer but was not installed
or visually inspected in a new Extension Development Host. The prior 0.2.1
VSIX remains alongside 0.3.0 for rollback; the installer selects 0.3.0.
