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
| identifiers case-sensitive | `true` |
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

Pascalli identifiers are case-sensitive by manifest configuration. The AST node
factory still uses language-scoped node names; identifier case policy here is
about source identifiers and lexer matching, not AST node registration.
