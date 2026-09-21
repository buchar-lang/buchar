<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Source Map

This page is the first source-of-truth index for Pascalli-specific work.

## Status Sources

* `docs/references/development/logs/` - completed Pascalli and shared infrastructure work
* `docs/todo.md` - remaining Pascalli work and risks

## Language Tree

| Area | Canonical Path | Purpose |
| --- | --- | --- |
| manifest | `languages/pascalli/manifest.json` | generation, submit, source paths, pass plan metadata |
| grammar | `languages/pascalli/grammar/` | grammar root and included grammar modules |
| AST schema | `languages/pascalli/ast/pascalli_ast.json` | generated AST node contract |
| AST stable output | `languages/pascalli/ast/include/`, `languages/pascalli/ast/src/` | submitted AST headers and sources |
| semantic package | `languages/pascalli/sem/pascalli_sem.json` | dynamic semantic rules and generated semantic source input |
| semantic C++ | `languages/pascalli/sem/include/`, `languages/pascalli/sem/src/` | semantic passes, hooks, module resolution, generated package |
| lowering package | `languages/pascalli/lowering/pascalli_lower.json` | dynamic lowering rules and generated lowering source input |
| lowering C++ | `languages/pascalli/lowering/include/`, `languages/pascalli/lowering/src/` | hardcoded lowerer, dynamic adapter, context, package |
| formatter | `languages/pascalli/fmt/` | `pascalli_fmt.json` (canonical), generated formatter C++, defaults, fmt init |
| interface | `languages/pascalli/interface/` | provider adapter, control panel, lowering entrypoint |
| tools | `languages/pascalli/tools/pascalli/` | Pascalli cut CLI (`lex`, `parse`, `compile`, `fmt`) |
| CMake fragment | `languages/pascalli/cmake/pascalli_init.cmake` | language-specific build wiring |
| tests | `tests/pascalli/`, `tests/harness/python/` | semantic, compile, and parity validation |

## Related Core References

* `docs/references/language-integration/pascalli_pipeline_reference.md`
* `docs/references/semantics/`
* `docs/references/lowering/`
* `docs/references/bir/`
* `docs/references/llvm/`
