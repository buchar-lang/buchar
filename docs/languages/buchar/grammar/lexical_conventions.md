<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Lexical Conventions

Lexical behavior is defined in `languages/buchar/manifest.json` and generated
into `languages/buchar/lexer/`.

## Identifiers

BUCHAR identifiers are case-sensitive. The semantic name policy also records
case-sensitive ASCII canonicalization.

## Strings and Comments

The manifest lexer spec defines:

* double-quoted strings with escapes;
* single-quoted strings with escapes;
* nested block comments delimited by `/*` and `*/`;
* line comments beginning with `#` and ending at newline.

Comments are skipped to whitespace.

## Tokens

Parser token names use the `TOK_` prefix. Lexer token IDs use the `TK_` prefix.
The generated lexer token header is submitted under
`languages/buchar/lexer/include/`.
