<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Generated and Handmade Files

This page distinguishes generated canonical artifacts from handmade
language-specific files.

For the complete command-by-command output tree and registrar flow, see
[`Semantic and Lowering Wiring`](../../../references/architecture/semantic_and_lowering_wiring.md).

## Generator Inputs

| Input | Path |
| --- | --- |
| manifest | `languages/bubas/manifest.json` |
| grammar root | `languages/bubas/grammar/bubas.bg` |
| grammar modules | `languages/bubas/grammar/modules/*.bg` |
| AST schema | `languages/bubas/ast/bubas_ast.json` |
| semantic package | `languages/bubas/sem/bubas_sem.json` |
| lowering package | `languages/bubas/lowering/bubas_lower.json` |
| formatter description | `languages/bubas/fmt/bubas_fmt.json` |

## Generated Canonical Files

These are produced under `out/generated/languages/bubas/` by `bucle gen ...`
when the relevant manifest sections are enabled, and may be submitted to
`languages/bubas/`.

| Artifact | Generated Output | Stable Destination |
| --- | --- | --- |
| lexer | `out/generated/languages/bubas/lexer/` | `languages/bubas/lexer/` |
| parser | `out/generated/languages/bubas/parser/` | `languages/bubas/parser/` |
| AST | `out/generated/languages/bubas/ast/` | `languages/bubas/ast/` |
| semantic composition adapter | `out/generated/languages/bubas/sem/` | `languages/bubas/sem/` |
| lowering package/engine C++ | `out/generated/languages/bubas/lowering/` | `languages/bubas/lowering/` |
| CMake wiring | `out/generated/languages/bubas/init/cmake/` | `languages/bubas/cmake/` |
| tool scaffold | `out/generated/languages/bubas/tools/` | `languages/bubas/tools/` |
| formatter C++ | `out/generated/languages/bubas/fmt/` | `languages/bubas/fmt/` |

## Generated Command Map

`bucle gen lexer --language bubas`:

```text
lexer/include/bucle/langs/bubas/lexer/bubas_tokens.hpp
lexer/src/bubas_lexspec.cpp
```

`bucle gen parser --language bubas`:

```text
parser/include/bucle/langs/bubas/parser/bubas_parser.hpp
parser/src/bubas_parser.cpp
parser/src/bubas_parser_common.hpp
parser/src/rules/bubas.cpp
parser/src/rules/bubas_arithmetics.cpp
parser/src/rules/bubas_statements.cpp
parser/src/rules/bubas_strings.cpp
```

`bucle gen ast --language bubas`:

```text
ast/include/bucle/langs/bubas/ast/accept_hook.hpp
ast/include/bucle/langs/bubas/ast/registry.hpp
ast/include/bucle/langs/bubas/ast/bubas_<batch>.hpp
ast/include/bucle/langs/bubas/lowering/visitor_api.hpp
ast/src/registry.cpp
ast/src/bubas_<batch>.cpp
```

The AST batches are `arithmetics`, `statements`, `strings`, and `values`.

`bucle gen sem --language bubas` emits:

```text
sem/include/bucle/langs/bubas/sem/package.hpp
sem/include/bucle/langs/bubas/sem/passes.hpp
sem/src/package.cpp
sem/src/passes.cpp
```

The manifest enables this generator. These package and pass-scaffold files are
submitted Stable products; BUBAS's policy pass remains handwritten.

`bucle gen lower --language bubas`:

```text
lowering/include/bucle/langs/bubas/lowering/package.hpp
lowering/include/bucle/langs/bubas/lowering/lowering_engine.hpp
lowering/src/package.cpp
lowering/src/lowering_engine.cpp
```

`bucle gen init --language bubas` emits the submit-safe CMake fragment plus
semantic and lowering composition adapters:

```text
init/cmake/bubas_init.cmake
sem/include/bucle/langs/bubas/sem/semantic_registry.generated.hpp
sem/src/semantic_registry.generated.cpp
lowering/include/bucle/langs/bubas/lowering/lowering_registry.generated.hpp
lowering/src/lowering_registry.generated.cpp
```

Protected interface files are handwritten. One-time scaffold files are emitted
only by `bucle bootstrap --language bubas`.

`bucle gen tools --language bubas` emits the ten cut-CLI files under
`tools/bubas/`. `bucle gen fmt --language bubas` emits the two formatter headers
and three formatter sources under `fmt/`.

## Handmade Semantic Files

| File | Role |
| --- | --- |
| `languages/bubas/sem/bubas_sem.json` | semantic package and bridge contract |
| `languages/bubas/sem/src/semantic_filter_pass.cpp` | two-stage semantic filter and factory |
| `languages/bubas/sem/src/json_hooks.cpp` | BUBAS name-policy registration |
| `languages/bubas/sem/include/bucle/langs/bubas/sem/semantic_filter_pass.hpp` | handwritten filter declaration |
| `languages/bubas/sem/include/bucle/langs/bubas/sem/json_hooks.hpp` | hook declarations |
| `languages/bubas/interface/src/bubas_control_panel.cpp` | language init, pass/lowerer registration |

## Handmade Lowering Files

| File | Role |
| --- | --- |
| `languages/bubas/lowering/src/context.cpp` | BUBAS lowering context and runtime helper handles |
| `languages/bubas/lowering/include/bucle/langs/bubas/lowering/context.hpp` | BUBAS-specific lowering context |
| `languages/bubas/lowering/src/bubas_lower_ops.cpp` | Tier C lowering op implementations |
| `languages/bubas/lowering/include/bucle/langs/bubas/lowering/bubas_lower_ops.hpp` | Tier C lowering op declarations |
| `languages/bubas/lowering/src/lower_hooks.cpp` | lowering hook surface |
| `languages/bubas/lowering/src/dynamic_lowerer.cpp` | dynamic adapter and Tier C dispatcher |
| `languages/bubas/lowering/src/bubas_runtime.cpp` | linked LLVM runtime materializer registration |
| `languages/bubas/interface/src/lowering_entrypoint.cpp` | hardcoded lowering entrypoint |
| `languages/bubas/runtime/bubas_rt.c`, `bubas_string_rt.c` | runtime fragments in C, registered by `bubas_runtime.cpp` |

## Safe Regeneration

The schema-v2 factory-reset workflow is:

```text
bucle gen --language bubas
bucle submit --language bubas --what all
```

`--clean` removes only obsolete files listed by the previous submitted lock.
Targeted generation and submission remain available for narrow changes.
