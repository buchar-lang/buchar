<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Generated and Handmade Files

BUCHAR uses schema-v2 indexed ownership. The manifest is the authority for which
files are handwritten and which files are generated.

## Canonical Inputs

| File | Role |
| --- | --- |
| `languages/buchar/manifest.json` | language ownership and generation contract |
| `languages/buchar/grammar/buchar.bgsyn` | grammar root |
| `languages/buchar/grammar/modules/*.bgsyn` | grammar modules |
| `languages/buchar/ast/buchar_ast.json` | AST schema |
| `languages/buchar/sem/buchar_sem.json` | semantic package source |
| `languages/buchar/lowering/buchar_lower.json` | lowering package source |

## Permanent Handwritten C++

The manifest lists handwritten semantic hooks, lowering hooks, Tier C lowering
ops, runtime support, context, dynamic lowerer, and interface files. These files
must not be replaced by generated output.

## Generated Stable Files

Submitted generated files live under `languages/buchar/lexer`, `parser`, `ast`,
`sem`, `lowering`, `cmake`, and `tools`. They are produced by:

```text
bucle gen --language buchar
bucle submit --language buchar --what all
```

Do not hand-edit generated stable files as the final fix. If a generated file is
wrong, fix the canonical input or generator path, regenerate, and submit.
