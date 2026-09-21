<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Generated and Handmade Files

This page distinguishes generated canonical artifacts from handmade
language-specific files.

For the complete command-by-command output tree and registrar flow, see
[`Semantic and Lowering Wiring`](../../../references/architecture/semantic_and_lowering_wiring.md).

## Generator Inputs

| Input | Path |
| --- | --- |
| manifest | `languages/pascalli/manifest.json` |
| grammar root | `languages/pascalli/grammar/pascalli.bgsyn` |
| grammar modules | `languages/pascalli/grammar/modules/*.bgsyn` |
| AST schema | `languages/pascalli/ast/pascalli_ast.json` |
| semantic package | `languages/pascalli/sem/pascalli_sem.json` |
| lowering package | `languages/pascalli/lowering/pascalli_lower.json` |
| formatter description | `languages/pascalli/fmt/pascalli_fmt.json` |

## Generated Canonical Files

These are produced under `out/generated/languages/pascalli/` by `bucle gen ...`
and may be submitted to `languages/pascalli/`.

| Artifact | Generated Output | Stable Destination |
| --- | --- | --- |
| lexer | `out/generated/languages/pascalli/lexer/` | `languages/pascalli/lexer/` |
| parser | `out/generated/languages/pascalli/parser/` | `languages/pascalli/parser/` |
| AST | `out/generated/languages/pascalli/ast/` | `languages/pascalli/ast/` |
| semantic package/pass C++ | `out/generated/languages/pascalli/sem/` | `languages/pascalli/sem/` |
| lowering package/engine C++ | `out/generated/languages/pascalli/lowering/` | `languages/pascalli/lowering/` |
| CMake wiring | `out/generated/languages/pascalli/init/cmake/` | `languages/pascalli/cmake/` |
| tool scaffold | `out/generated/languages/pascalli/tools/` | `languages/pascalli/tools/` |
| formatter C++ | `out/generated/languages/pascalli/fmt/` | `languages/pascalli/fmt/` |

## Generated Command Map

`bucle gen lexer --language pascalli`:

```text
lexer/include/bucle/langs/pascalli/lexer/pascalli_tokens.hpp
lexer/src/pascalli_lexspec.cpp
```

`bucle gen parser --language pascalli`:

```text
parser/include/bucle/langs/pascalli/parser/pascalli_parser.hpp
parser/src/pascalli_parser.cpp
parser/src/pascalli_parser_common.hpp
parser/src/rules/pascalli.cpp
parser/src/rules/pascalli_arithmetics.cpp
parser/src/rules/pascalli_conditionals.cpp
parser/src/rules/pascalli_constants.cpp
parser/src/rules/pascalli_declarations.cpp
parser/src/rules/pascalli_labels.cpp
parser/src/rules/pascalli_loops.cpp
parser/src/rules/pascalli_parameters.cpp
parser/src/rules/pascalli_procedures.cpp
parser/src/rules/pascalli_statements.cpp
parser/src/rules/pascalli_types.cpp
parser/src/rules/pascalli_values.cpp
parser/src/rules/pascalli_variables.cpp
```

`bucle gen ast --language pascalli`:

```text
ast/include/bucle/langs/pascalli/ast/accept_hook.hpp
ast/include/bucle/langs/pascalli/ast/registry.hpp
ast/include/bucle/langs/pascalli/ast/pascalli_<batch>.hpp
ast/include/bucle/langs/pascalli/lowering/visitor_api.hpp
ast/src/registry.cpp
ast/src/pascalli_<batch>.cpp
```

The AST batches are `arithmetic`, `conditionals`, `constants`, `declarations`,
`labels`, `loops`, `parameters`, `procedures`, `statements`, `types`, `values`,
and `variables`.

`bucle gen sem --language pascalli`:

```text
sem/include/bucle/langs/pascalli/sem/package.hpp
sem/include/bucle/langs/pascalli/sem/passes.hpp
sem/src/package.cpp
sem/src/passes.cpp
```

`bucle gen lower --language pascalli`:

```text
lowering/include/bucle/langs/pascalli/lowering/package.hpp
lowering/include/bucle/langs/pascalli/lowering/lowering_engine.hpp
lowering/src/package.cpp
lowering/src/lowering_engine.cpp
```

`bucle gen init --language pascalli` emits the submit-safe CMake fragment plus
semantic and lowering composition adapters. Protected interface files are
handwritten. Bootstrap scaffold files are emitted only by `bucle bootstrap` as
listed in
[`Semantic and Lowering Wiring`](../../../references/architecture/semantic_and_lowering_wiring.md).

`bucle gen tools --language pascalli` emits the ten cut-CLI files under
`tools/pascalli/`. `bucle gen fmt --language pascalli` emits the two formatter
headers and three formatter sources under `fmt/`.

## Handmade Semantic Files

| File | Role |
| --- | --- |
| `languages/pascalli/sem/src/json_hooks.cpp` | language-specific semantic hook surface; currently mostly replaced by shared parametric ops |
| `languages/pascalli/sem/include/bucle/langs/pascalli/sem/json_hooks.hpp` | semantic hook declarations |
| `languages/pascalli/sem/src/module_resolution_pass.cpp` | hardcoded unit/use resolution, file discovery, cycle detection, scope injection |
| `languages/pascalli/sem/include/bucle/langs/pascalli/sem/module_resolution_pass.hpp` | module resolution pass declaration |
| `languages/pascalli/interface/src/pascalli_control_panel.cpp` | pass aliases, default pass plan, semantic registration, lowerer registration |

## Handmade Lowering Files

| File | Role |
| --- | --- |
| `languages/pascalli/lowering/src/bir_lowerer.cpp` | legacy handwritten visitor reference; not the active hardcoded entrypoint |
| `languages/pascalli/lowering/include/bucle/langs/pascalli/lowering/bir_lowerer.hpp` | legacy visitor declaration |
| `languages/pascalli/lowering/src/context.cpp` | legacy visitor-path helper declarations |
| `languages/pascalli/lowering/include/bucle/langs/pascalli/lowering/context.hpp` | legacy visitor-path context and hooks |
| `languages/pascalli/lowering/src/lower_hooks.cpp` | legacy/bootstrap hook surface |
| `languages/pascalli/lowering/src/dynamic_lowerer.cpp` | dynamic lowering adapter registration |
| `languages/pascalli/lowering/src/pascalli_runtime.cpp` | linked LLVM runtime materializer registration |
| `languages/pascalli/interface/src/lowering_entrypoint.cpp` | hardcoded lowering entrypoint |

## Safe Regeneration

Targeted generation and submit commands remain useful:

```text
bucle gen sem --language pascalli
bucle submit --language pascalli --what sem
bucle gen lower --language pascalli
bucle submit --language pascalli --what lowering
bucle gen --language pascalli --fmt on
bucle submit --language pascalli --what fmt
```

PASCALLI also supports a complete factory reset:

```text
bucle gen --language pascalli
bucle submit --language pascalli --what all
```

`--clean` removes only obsolete files listed by the previous submitted lock.
