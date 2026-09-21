<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Lexical Conventions

Pascalli lexer settings are declared in `languages/pascalli/manifest.json` and
emitted into generated lexer sources.

## Source Files

* `languages/pascalli/manifest.json`
* `languages/pascalli/lexer/`
* `out/generated/languages/pascalli/lexer/`

## Manifest Lexer Settings

| Setting | Value |
| --- | --- |
| namespace | `bucle::langs::pascalli::lexer` |
| factory | `makePascalliLexerSpec` |
| token enum prefix | `TK_` |
| token id base | `1000` |
| identifiers case-sensitive | `false` |
| comments skipped to whitespace | `true` |
| directives handled | `true` |
| emitted newline token | not enabled in manifest |

## Delimiters

| Delimiter | Meaning |
| --- | --- |
| double-quoted string | `TK_STRING`, escapes allowed, delimiters not included |
| single-quoted string | `TK_STRING`, escapes allowed, delimiters not included |
| `(* ... *)` | block comment, nesting allowed |
| `// ... newline` | line comment |

## Token Sources

Quoted grammar terminals become lexer terminals during generation. This is why
new keywords or symbols introduced in grammar modules must be regenerated into
the lexer/parser outputs before validation.

## Case Sensitivity

Pascalli identifiers are case-insensitive by manifest configuration, matching
traditional Pascal — `RunCount`, `runcount`, and `RUNCOUNT` denote the same
identifier. This is a deliberate contrast with BUCHAR (case-sensitive),
demonstrating BUCLE's per-language name-policy flexibility. The lexer's
`identifiersCaseSensitive = false` setting and the semantic contract's
`namePolicy.caseSensitive = false` must agree; both are sourced from
`pascalli_sem.json` / `manifest.json` and regenerated together. The AST node
factory still uses language-scoped node names; identifier case policy here is
about source identifiers and symbol-table lookups, not AST node registration.
