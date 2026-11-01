<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: MIT -->

# BUCLE Grammar (BGSYN)

Syntax highlighting, snippets and a live parse tree for BUCLE grammar
description files with the `.bgsyn` extension. The highlighting of version
0.4.0 follows the canonical lexer in
`src/compiler/frontend/syntax/syntax_specs.cpp`; the parse tree comes from
`bulab`, the BUCLE grammar lab.

## Parse tree

Run **BUCLE Grammar: Show Parse Tree**, or the tree button above a `.bgsyn`
editor, to open the tree `bulab` builds from a sample program beside the
grammar.

- Saving the grammar, a grammar it includes, or the sample parses it again.
- Grammar and sample errors appear in the Problems panel at their line and
  column. While either has errors, the view keeps the last tree that parsed
  under a banner saying why.
- A click on a node, or Enter on a focused one, selects the program text the
  node was built from. The page explains how that span is derived.
- A grammar whose rules build no tree shows the result of its syntax check.

The grammar names its sample in a comment, relative to the grammar:

```text
// bulab-sample: input.txt
```

Without the comment the extension asks for a sample once and remembers it for
the workspace; **BUCLE Grammar: Choose Sample Source** picks another.

The extension finds `bulab` through the `bulab.path` setting, then `PATH`, then
the per-user bulab installation at
`%LOCALAPPDATA%\Programs\BUCLE\bulab\bulab.exe`.
The view runs `bulab parse <grammar> <sample> --tree html` and loads nothing
from the network.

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
Development Host. Open `examples/example.bgsyn` to inspect the scopes, or a
starter grammar from `examples/bulab/` to try the parse tree.
`python tests/editors/check_bgsyn_extension.py --build <dev|stable>` runs the
view's helpers in `bulab.js` against a built `bulab`.

To package and install the extension:

```powershell
vsce package --allow-missing-repository --no-rewrite-relative-links
code --install-extension .\bucle-grammar-bgsyn-0.3.0.vsix --force
```
