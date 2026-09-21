<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Source Map

This page is the first source-of-truth index for BUCHAR-specific work.

## Status Sources

* `docs/references/development/logs/` - completed BUCHAR and shared infrastructure work.
* `docs/todo.md` - current BUCHAR roadmap, risks, and ongoing work.

## Language Tree

| Area | Canonical Path | Purpose |
| --- | --- | --- |
| manifest | `languages/buchar/manifest.json` | schema-v2 generation, submit, source paths, and ownership |
| grammar | `languages/buchar/grammar/` | grammar root and included grammar modules |
| AST schema | `languages/buchar/ast/buchar_ast.json` | generated AST node contract |
| AST stable output | `languages/buchar/ast/include/`, `languages/buchar/ast/src/` | submitted AST headers and sources |
| semantic package | `languages/buchar/sem/buchar_sem.json` | dynamic semantic rules and generated semantic source input |
| semantic C++ | `languages/buchar/sem/include/`, `languages/buchar/sem/src/` | semantic hooks, generated passes, package, and registrar |
| lowering package | `languages/buchar/lowering/buchar_lower.json` | dynamic lowering rules and generated lowering source input |
| lowering C++ | `languages/buchar/lowering/include/`, `languages/buchar/lowering/src/` | Tier C ops, dynamic lowerer, context, runtime, package |
| formatter | `languages/buchar/fmt/` | declarative formatter package and submitted generated formatter |
| interface | `languages/buchar/interface/` | provider adapter, control panel, lowering entrypoint |
| lexer/parser | `languages/buchar/lexer/`, `languages/buchar/parser/` | submitted stable generated frontend |
| stdlib | `languages/buchar/stdlib/` | BUCHAR standard library, a subject tree: `math/` (`linalg.bu`, `sparse.bu`), `physics/units/` (the unit systems), `physics/units/conv/` (the conversion bridges) |
| tools | `languages/buchar/tools/buchar/` | BUCHAR cut CLI (`lex`, `parse`, `compile`, `fmt`, `run`) |
| CMake fragment | `languages/buchar/cmake/buchar_init.cmake` | language-specific build wiring |
| tests | `tests/buchar/`, `tests/harness/python/` | parse scripts, compile harness, and regression cases |

## Related Core References

* `docs/references/architecture/language_generation_contract.md`
* `docs/references/language-integration/json_sources_of_truth_reference.md`
* `docs/references/architecture/dynamic_vs_hardcoded_modes.md`
* `docs/references/architecture/parity_and_validation.md`
