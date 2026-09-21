<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Lexical Conventions

BUBAS lexer settings are declared in `languages/bubas/manifest.json`.

## Source Files

* `languages/bubas/manifest.json`
* `languages/bubas/lexer/`
* `out/generated/languages/bubas/lexer/`

## Manifest Lexer Settings

| Setting | Value |
| --- | --- |
| namespace | `bucle::langs::bubas::lexer` |
| factory | `makeBubasLexerSpec` |
| token enum prefix | `TK_` |
| token id base | `1000` |
| identifiers case-sensitive | `false` |
| comments skipped to whitespace | `true` |
| directives handled | `true` |
| newline token emitted | `true` |

## Case Sensitivity — name-policy parity risk

BUBAS identifiers are case-insensitive (`identifiersCaseSensitive: false` in
the lexer manifest, matching `namePolicy.caseSensitive: false` in
`languages/bubas/sem/bubas_sem.json`). Both must agree, the same way PASCALLI's
lexer and semantic contract must agree (see PASCALLI's lexical conventions
page for the worked-example contrast with case-sensitive BUCHAR).

BUBAS carries an extra hazard the other languages do not: `sem.enabled` is
`false` in `languages/bubas/manifest.json`, so `bucle gen` never produces a
compiled-in `SemanticPackage`/`get_bubas_semantic_package()` for it. The
hardcoded compile pipeline therefore cannot read `namePolicy.caseSensitive`
from a generated, single-source-of-truth package the way BUCHAR and PASCALLI
do — it instead relies on a **hand-maintained literal**
(`registerLanguageNamePolicy("bubas", {false, "ascii"})`) registered directly
in `languages/bubas/sem/src/json_hooks.cpp`, deliberately UNLINKED from this
JSON contract. If `bubas_sem.json`'s `namePolicy.caseSensitive` is ever
changed without updating that literal to match, the hardcoded and dynamic
pipelines will silently disagree on identifier case-folding, breaking
dynamic == hardcoded parity. See the comment block in `json_hooks.cpp` and
the "Pascalli L10" follow-up entry in the phase logs for full context. The
durable fix is to enable BUBAS sem generation (`sem.enabled: true`) and source
the registration from `get_bubas_semantic_package().namePolicy`, mirroring
BUCHAR/PASCALLI.

## Delimiters

| Delimiter | Meaning |
| --- | --- |
| double-quoted string | `TK_STRING`, escapes allowed, delimiters not included |
| `REM ... newline` | line comment |

## Newline Significance

BUBAS enables `emitNewline`, and grammar rules consume `nl` explicitly. This is
central to program structure:

```text
<program_line> = <line_number> <statement_sequence> nl [nl]*
```

This differs from Pascalli, where newlines are normal whitespace.

## Type Suffix

`$` is a grammar token consumed after every identifier by `<type_switch>`.
Presence of `$` creates `StringTypeASTNode`; absence creates
`NumericTypeASTNode`.
