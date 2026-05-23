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
