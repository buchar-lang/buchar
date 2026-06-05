# BUCHAR Semantic Passes Reference

Semantic passes are declared in `languages/buchar/sem/buchar_sem.json` and
generated into stable C++ under `languages/buchar/sem/src/`.

| Pass | Order | Purpose |
| --- | --- | --- |
| `build_scopes` | preorder | creates global, routine, block, using, and rebase scopes |
| `collect_decls` | preorder | declares values, grouped values, functions, params, tuple targets, dimensions, prefixes, rules, and rebase symbols |
| `resolve_names` | preorder | binds identifiers to declarations |
| `resolve_builtins` | preorder | binds builtin call names |
| `resolve_types` | postorder | resolves expression, declaration, tuple, quantity, dimension, static-array, and call types |

The pass aliases and default pass plan are recorded in
`languages/buchar/manifest.json`.
