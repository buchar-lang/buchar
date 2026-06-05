# BUCHAR Grammar Rules Reference

This page is a compact index of the rule groups. Use `rg "^<[^>]+>"`
under `languages/buchar/grammar` for the exact current list.

| Module | Main Rule Groups |
| --- | --- |
| `buchar.bgsyn` | `<program_body>`, `<start>` |
| `buchar_declarations.bgsyn` | identifiers, grouped declarations, tuple declarations, uses, dimension declarations, function declarations, top-level dispatch |
| `buchar_types.bgsyn` | primitive, tuple, quantity, dynamic array, static array, view, list, set, and expression types |
| `buchar_expressions.bgsyn` | argument lists, expression sequences, postfixes, primary expressions, tuple/grouped forms, precedence layers |
| `buchar_statements.bgsyn` | return, if, while, for, postfix-led statements, rebase, match, statement lists |
| `buchar_dimensions.bgsyn` | dimension atom, power, multiplication, division |
| `buchar_symbolic.bgsyn` | symbolic operator forms and binding lists |

## Development Contract

When a grammar rule constructs a new AST node or field shape, update:

* `languages/buchar/ast/buchar_ast.json`;
* affected semantic rules or hooks in `languages/buchar/sem/`;
* affected lowering hooks in `languages/buchar/lowering/buchar_lower.json`;
* dynamic and hardcoded validation tests.

Then run generation and submit. Do not leave final parser behavior implemented
only in generated files.
