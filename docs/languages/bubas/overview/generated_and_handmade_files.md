# BUBAS Generated and Handmade Files

This page distinguishes generated canonical artifacts from handmade
language-specific files.

## Generator Inputs

| Input | Path |
| --- | --- |
| manifest | `languages/bubas/manifest.json` |
| grammar root | `languages/bubas/grammar/bubas.bgsyn` |
| grammar modules | `languages/bubas/grammar/modules/*.bgsyn` |
| AST schema | `languages/bubas/ast/bubas_ast.json` |
| semantic package | `languages/bubas/sem/bubas_sem.json` |

The BUBAS manifest currently marks semantic generation as disabled and does not
declare a `lower` block, while stable semantic and lowering files exist in the
language tree. Materialization must document this current split precisely.

## Generated Canonical Files

These are produced under `out/generated/languages/bubas/` by `bucle gen ...`
when the relevant manifest sections are enabled, and may be submitted to
`languages/bubas/`.

| Artifact | Generated Output | Stable Destination |
| --- | --- | --- |
| lexer | `out/generated/languages/bubas/lexer/` | `languages/bubas/lexer/` |
| parser | `out/generated/languages/bubas/parser/` | `languages/bubas/parser/` |
| AST | `out/generated/languages/bubas/ast/` | `languages/bubas/ast/` |
| init wiring | `out/generated/languages/bubas/init/` | `languages/bubas/` |
| tool scaffold | `out/generated/languages/bubas/tools/` | `languages/bubas/tools/` |

Submit mappings also include `sem` and `lowering`; verify generated availability
before submitting those artifacts for BUBAS.

## Handmade Semantic Files

| File | Role |
| --- | --- |
| `languages/bubas/sem/bubas_sem.json` | minimal semantic contract |
| `languages/bubas/sem/src/passes.cpp` | stable semantic pass source |
| `languages/bubas/sem/src/json_hooks.cpp` | BUBAS semantic hook surface |
| `languages/bubas/sem/include/bucle/langs/bubas/sem/passes.hpp` | semantic pass declarations |
| `languages/bubas/sem/include/bucle/langs/bubas/sem/json_hooks.hpp` | hook declarations |
| `languages/bubas/interface/src/bubas_control_panel.cpp` | language init, pass/lowerer registration |

## Handmade Lowering Files

| File | Role |
| --- | --- |
| `languages/bubas/lowering/src/bir_lowerer.cpp` | hardcoded AST-to-BIR lowerer |
| `languages/bubas/lowering/include/bucle/langs/bubas/lowering/bir_lowerer.hpp` | hardcoded lowerer declaration |
| `languages/bubas/lowering/src/context.cpp` | BUBAS lowering context and runtime helper handles |
| `languages/bubas/lowering/include/bucle/langs/bubas/lowering/context.hpp` | BUBAS-specific lowering context |
| `languages/bubas/lowering/src/lower_hooks.cpp` | lowering hook surface |
| `languages/bubas/lowering/src/dynamic_lowerer.cpp` | dynamic lowering adapter registration |
| `languages/bubas/lowering/src/package.cpp` | stable prebuilt lowering package |
| `languages/bubas/interface/src/lowering_entrypoint.cpp` | hardcoded lowering entrypoint |
| `languages/bubas/runtime/bubas_runtime.cpp` | BUBAS runtime implementation |

## Safe Regeneration

Use targeted generation and submit commands:

```text
bucle gen lexer --language bubas
bucle submit --language bubas --what lexer
bucle gen parser --language bubas
bucle submit --language bubas --what parser
bucle gen ast --language bubas
bucle submit --language bubas --what ast
```

Do not use `--clean` with `--what all`.
