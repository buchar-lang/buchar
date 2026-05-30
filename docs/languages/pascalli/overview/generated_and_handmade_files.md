# Pascalli Generated and Handmade Files

This page distinguishes generated canonical artifacts from handmade
language-specific files.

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
| init wiring | `out/generated/languages/pascalli/init/` | `languages/pascalli/` |
| tool scaffold | `out/generated/languages/pascalli/tools/` | `languages/pascalli/tools/` |
| formatter C++ | `out/generated/languages/pascalli/fmt/` | `languages/pascalli/fmt/` |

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
| `languages/pascalli/lowering/src/bir_lowerer.cpp` | hardcoded AST-to-BIR lowerer |
| `languages/pascalli/lowering/include/bucle/langs/pascalli/lowering/bir_lowerer.hpp` | hardcoded lowerer declaration |
| `languages/pascalli/lowering/src/context.cpp` | Pascalli lowering context helper implementation |
| `languages/pascalli/lowering/include/bucle/langs/pascalli/lowering/context.hpp` | Pascalli-specific lowering context and hooks |
| `languages/pascalli/lowering/src/lower_hooks.cpp` | language-specific lowering hook surface |
| `languages/pascalli/lowering/src/dynamic_lowerer.cpp` | dynamic lowering adapter registration |
| `languages/pascalli/interface/src/lowering_entrypoint.cpp` | hardcoded lowering entrypoint |

## Safe Regeneration

Use targeted generation and submit commands:

```text
bucle gen sem --language pascalli
bucle submit --language pascalli --what sem
bucle gen lower --language pascalli
bucle submit --language pascalli --what lowering
bucle gen --language pascalli --fmt on
bucle submit --language pascalli --what fmt
```

Do not use `--clean` with `--what all`.
