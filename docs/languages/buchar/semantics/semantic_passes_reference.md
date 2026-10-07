<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Semantic Passes Reference

Semantic passes are declared in `languages/buchar/sem/buchar_sem.json` and
generated into stable C++ under `languages/buchar/sem/src/`.

| Pass | Order | Purpose |
| --- | --- | --- |
| `build_scopes` | preorder | creates global, routine, block, using, and rebase scopes |
| `collect_decls` | preorder | declares values, grouped values, functions, params, tuple targets, modules, dimensions, units, prefixes, rules, rebase/show symbols, and type names |
| `validate_reserved_names` | preorder | rejects declarations that shadow builtin functions or constants |
| `resolve_names` | preorder | binds identifiers to declarations |
| `check_forward_refs` | preorder | rejects variable use before declaration and self-reference during initialization |
| `resolve_builtins` | preorder | binds builtin call names |
| `resolve_types` | postorder; every function `BODY` deferred until after the main walk | resolves expression, declaration, tuple, quantity, dimension, static-array, record, function-type, unit, and call types; every signature is typed before any body, and a call ahead of its callee's signature is rejected |
| `fixup_recursive_call_types` | postorder | repairs the result type of a call rejected in `resolve_types`, checks call arguments, and runs the checks that need a typed function body (missing `return`, function frame storage) |

The pass aliases and default pass plan are recorded in
`languages/buchar/manifest.json`.
