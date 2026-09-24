<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Source Map

This page is the first source-of-truth index for BUBAS-specific work.

## Status Sources

* `docs/references/development/logs/` - completed BUBAS and shared infrastructure work
* `docs/todo.md` - remaining BUBAS work and risks

## Language Tree

| Area | Canonical Path | Purpose |
| --- | --- | --- |
| manifest | `languages/bubas/manifest.json` | generation, submit, source paths, language metadata |
| grammar | `languages/bubas/grammar/` | grammar root and included grammar modules |
| AST schema | `languages/bubas/ast/bubas_ast.json` | generated AST node contract |
| AST stable output | `languages/bubas/ast/include/`, `languages/bubas/ast/src/` | submitted AST headers and sources |
| semantic package | `languages/bubas/sem/bubas_sem.json` | generated package inputs, type names, and dynamic bridge |
| semantic C++ | `languages/bubas/sem/include/`, `languages/bubas/sem/src/` | handwritten filter/hooks plus submitted generated package/pass products |
| lowering C++ | `languages/bubas/lowering/include/`, `languages/bubas/lowering/src/` | hardcoded lowerer, dynamic adapter, context, package |
| runtime | `languages/bubas/runtime/` | BUBAS runtime source files |
| formatter | `languages/bubas/fmt/` | `bubas_fmt.json` (canonical), generated formatter C++, defaults, fmt init |
| interface | `languages/bubas/interface/` | provider adapter, control panel, lowering entrypoint |
| tools | `languages/bubas/tools/bubas/` | BUBAS cut CLI (`lex`, `parse`, `compile`, `fmt`) |
| CMake fragment | `languages/bubas/cmake/bubas_init.cmake` | language-specific build wiring |
| tests | `tests/bubas/` | parse and compile validation |

## Related Core References

* `docs/references/language-integration/`
* `docs/references/semantics/`
* `docs/references/lowering/`
* `docs/references/bir/`
* `docs/references/llvm/`
