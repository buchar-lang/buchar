<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: MIT -->

# BUCLE Grammar (BGSYN)

Syntax highlighting and snippets for BUCLE grammar description files with the
`.bgsyn` extension. Version 0.3.0 follows the canonical lexer in
`src/compiler/frontend/syntax/syntax_specs.cpp`.

## Highlighted syntax

- `//` line comments and nested `/* ... */` block comments.
- `#include "file"`, `#include <file>`, and generic `#name` directives.
- `#lexer <key> <JSON value>` lines, which state the program lexer: the key,
  and the JSON strings, booleans and numbers after it.
- Rule definitions such as `<statement> = ... ;` and nonterminal references.
- Single- and double-quoted terminals. BGSYN terminal delimiters do not process
  backslash escapes.
- Grammar controls: `empty`, `nl`, `cut`, `recover`, `predict`, and `predict!`.
- Placeholders: `$` (identifier), `#` (number), and `@` (string).
- Grammar punctuation and quantifiers: `, ; : . = [ ] ( ) * + ? !`.
- `{ ... }` AST Assembler blocks, including all current opcodes, registers
  `RA` through `RD`, token ownership modes, node types, fields, and log-indent
  modes.

The extension intentionally does not colour regex literals, arrows, or braces
as grammar grouping operators because those constructs are not part of the
canonical BGSYN lexer specification.

## Development

Open the `extension` directory in VS Code and press F5 to launch an Extension
Development Host. Open `examples/example.bgsyn` to inspect the scopes.

To package and install the extension:

```powershell
vsce package --allow-missing-repository --no-rewrite-relative-links
code --install-extension .\bucle-grammar-bgsyn-0.3.0.vsix --force
```
