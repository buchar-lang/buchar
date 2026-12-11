<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Source-of-Truth Map

This document maps BUCLE compiler behavior and generated artifacts back to
their canonical source files.

Generated development outputs are useful for inspection, but they are not the
final source of truth. Current support is established by active harness cases
and harness discovery, then confirmed in canonical grammar, JSON and
handwritten source; a status page, `docs/todo.md` and the phase logs are
summaries or history, and file presence alone proves nothing.

For the exact schema-v2 workflow, read
[Language Generation and Submit Contract](language_generation_contract.md) and
[JSON Sources of Truth Reference](../language-integration/json_sources_of_truth_reference.md).

## Source Files

* `CMakeLists.txt`
* `CMakePresets.json`
* `docs/cli/`
* `docs/concepts/`
* `src/tools/bucle/`
* `src/compiler/sem/`
* `src/compiler/dyn-lower/`
* `src/gen/`
* `languages/*/manifest.json`
* `tests/harness/`

## Pipeline Ownership

| Stage | Input | Output | Canonical source areas | Dynamic path | Hardcoded path |
|---|---|---|---|---|---|
| Language discovery | `BUCLE_ENABLED_LANGS`, manifests | built language providers | `CMakeLists.txt`, `languages/*/manifest.json`, `languages/*/interface/` | `bucle` loads manifests and providers | providers are linked into `bucle` and cut CLIs |
| Lexer/parser generation | grammar and manifest generator config | generated lexer/parser C++ | `languages/<lang>/grammar/`, `src/gen/`, `src/tools/bucle/commands/gen_command.cpp` | runtime grammar parsing through `CodeParser` | generated or stable parser/lexer sources |
| AST model | language AST JSON | AST classes and descriptors | `languages/<lang>/ast/*.json`, `src/gen/` | AST descriptors used by dynamic parsing and passes | generated or stable AST C++ |
| Semantic analysis | AST and semantic contract | `bucle::sem::Context` | `languages/<lang>/sem/<lang>_sem.json`, `src/compiler/sem/`, language sem hooks | semantic JSON interpreter | native C++ passes, including generated sem C++ in Dev mode |
| AST -> BIR lowering | AST and `sem::Context` | `bir::Module` | `languages/<lang>/lowering/`, `src/compiler/dyn-lower/`, `src/compiler/lowering/`, `src/gen/emit_lower_package.cpp` | lowering package interpreter / registered dynamic lowerer | registered AST -> BIR lowerer |
| BIR -> LLVM lowering | `bir::Module` | LLVM IR / object / executable | `src/compiler/lowering/bir_to_llvm.cpp`, `src/compiler/backend/` | shared backend | shared backend |
| Parity validation | test cases | shared behavioral, frontend, and optional deep comparisons | `tests/harness/test.py`, `tests/harness/bucle_harness/`, and `tests/<lang>/cases/` | one side of comparison | one side of comparison |

## Artifact Ownership

| Artifact / behavior | Canonical source | Generated output | Validation path |
|---|---|---|---|
| Build presets | `CMakePresets.json` | `out/build/...` | configure/build with the relevant preset |
| Build target graph | `CMakeLists.txt` | generated build files under `out/build/` | CMake configure and build |
| Lexer/parser grammar | `languages/<lang>/grammar/` and manifest generator config | `out/generated/languages/<lang>/lexer`, `out/generated/languages/<lang>/parser` | `bucle gen --language <lang>` plus parse/compile smoke test |
| Stable lexer/parser | `languages/<lang>/lexer`, `languages/<lang>/parser` | none | Stable source-mode build |
| AST definitions | `languages/<lang>/ast/<lang>_ast.json` | `out/generated/languages/<lang>/ast` | AST generation plus parse/print path |
| Semantic contract | `languages/<lang>/sem/<lang>_sem.json` | `out/generated/languages/<lang>/sem` — **two generated files**: `passes.cpp` (hardcoded pass driver, runs on every compilation) and `package.cpp` (C++ package struct, used by dynamic interpreter) | dynamic semantic interpreter and generated sem build; BUCHAR sem rules added to JSON must be regenerated to take effect in hardcoded path |
| Lowering contract | `languages/<lang>/lowering/<lang>_lower.json` | `out/generated/languages/<lang>/lowering` | dynamic lowering interpreter and generated lower build |
| Semantic helper behavior | `src/compiler/sem/`, `include/bucle/compiler/sem/` | generated sem passes may call helpers | unified compile harness with `--strategy parity --deep` |
| Lowering opcode behavior | `src/compiler/dyn-lower/`, `include/bucle/compiler/lowering/ops/` (Tier A only), `languages/<lang>/lowering/` (Tier C), `src/gen/emit_lower_package.cpp` | generated lowering C++ | dynamic/hardcoded compile comparison. Core allowlists in `validator.cpp` contain only language-agnostic ops. BUBAS and BUCHAR Tier C ops live in their language trees and are dispatched via `registerLangOpcodeDispatcher` (dynamic) and directly in generated `GeneratedLowerer` classes (hardcoded). |
| BIR data model | `include/bucle/compiler/bir/`, `src/compiler/bir/` | textual BIR dumps | `bucle compile --emit bir` |
| LLVM backend | `src/compiler/lowering/`, `src/compiler/backend/` | `.ll`, `.bc`, `.obj`, `.exe` | `bucle compile --emit ll|bc|obj|exe` |
| Submit behavior | `languages/<lang>/manifest.json`, `src/tools/bucle/commands/submit_command.*` | promoted files under `languages/<lang>/` | targeted `bucle submit --what <artifact>` |

## Integration Contract Fields

Each language declares file ownership through three canonical JSON contracts.
The `bucle gen` command validates manifest ownership at the start of every run
and rejects violations as fatal errors.

### `manifest.json` - schema-v2 ownership

```json
"ownership": {
  "handwritten": {
    "sources": [],
    "headers": [],
    "resources": []
  },
  "handwrittenBuildFiles": [],
  "generatedBuildFiles": []
}
```

Validation rules:
- Protected handwritten paths must exist under `languages/<lang>/`.
- `handwrittenBuildFiles` must also be declared protected.
- Generated build files must not collide with protected handwritten paths.

PASCALLI, BUBAS, and BUCHAR use this schema.

### `*_sem.json` — `"extensions"` block

```json
"extensions": {
  "hookHeader":    "<include path for the sem hook declaration header>",
  "hookRegistrar": "<C++ function name that registers all sem hooks>"
}
```

`hookHeader` is an include-style path (e.g. `bucle/langs/pascalli/sem/json_hooks.hpp`).
The corresponding file must appear in the manifest's protected headers.
`hookRegistrar` names the explicit registrar function created during GEN-5/6/7 migration.

### `*_lower.json` — `"extensions"` and `"tierCOpcodes"` blocks

```json
"extensions": {
  "contextType":      "<fully qualified LoweringContext subclass, if any>",
  "opcodeHeader":     "<include path for Tier C op declaration header, if any>",
  "opcodeRegistrar":  "<generated composition function name>",
  "dynamicLowererFn": "<handwritten dynamic lowering function>",
  "dynamicLowererHeader": "<include path declaring dynamicLowererFn>",
  "runtimeRegistrar": "<fully qualified handwritten runtime registration function>",
  "runtimeHeader":    "<include path declaring runtimeRegistrar>"
},
"tierCOpcodes": [
  { "name": "<opcode id from lower.json nodeHooks>", "kind": "expr|stmt" }
]
```

The generated lowering composition adapter calls `opcodeRegistrar` from
language initialization and wires the declared dynamic lowerer, optional Tier C
dispatcher and allowlists, and runtime registrar. `tierCOpcodes` l## Language Source Map

| Language | Manifest path | Pipeline scope |
|---|---|---|
| `pascalli` | `languages/pascalli/manifest.json` | schema-v2 factory reset; full grammar, AST, semantic, lowering, CMake, tools, formatter, and submit wiring; Tier A/B lowering only |
| `buchar` | `languages/buchar/manifest.json` | schema-v2 factory reset; generated AST/semantic/lowering packages; language-owned Tier-C lowering; formatter |
| `bubas` | `languages/bubas/manifest.json` | schema-v2 factory reset; semantic package with no passes, language-owned Tier-C lowering, formatter |

Per layer, every path below is under `languages/<lang>/` unless it starts at
the repository root. *Generated* files are submitted products of `bucle gen`,
listed in `generated_files.json`: fix their generator or canonical input, never
the file.

| Layer | Canonical input | Handwritten source | Generated, submitted |
|---|---|---|---|
| Grammar | `grammar/<lang>.bg`, `grammar/modules/*.bg` | - | `lexer/`, `parser/` |
| AST | `ast/<lang>_ast.json` | - | `ast/include/`, `ast/src/` |
| Semantics | `sem/<lang>_sem.json` | `sem/src/json_hooks.cpp`; `sem/src/module_resolution_pass.cpp` (PASCALLI, BUCHAR); BUCHAR's `block_integrity_pass.cpp` and `symbolic_*.cpp` | `sem/src/package.cpp`, `sem/src/passes.cpp` |
| Lowering | `lowering/<lang>_lower.json` | `lowering/src/dynamic_lowerer.cpp`; Tier-C ops in BUBAS `bubas_lower_ops.cpp` and BUCHAR `lower_ops.cpp`; PASCALLI uses core `src/compiler/lowering/ops/lower_ops.cpp` | `lowering/src/package.cpp`, `lowering/src/lowering_engine.cpp` |
| Runtime | - | `lowering/src/<lang>_runtime.cpp`, the materializer; C fragments in `runtime/*.c`; shared core in `src/compiler/backend/runtime/` | - |
| Formatter | `fmt/<lang>_fmt.json` | - | `fmt/include/`, `fmt/src/` |
| Tests | - | `tests/<lang>/cases/frontend/`, `tests/<lang>/cases/compile/`, `tests/<lang>/fmt/`, run through `tests/harness/test.py` | goldens, written by `test.py update` |

Query manifest flags, canonical JSON counts, case totals, markers and highest
test numbers with
[Live Repository Inventory](../development/live_repository_inventory.md).

actory reset; empty semantic package, language-owned Tier-C lowering, formatter, and compile parity wiring |

Query manifest flags and canonical AST/semantic/lowering JSON counts with
[Live Repository Inventory](../development/live_repository_inventory.md).

## Source Mode Controls

`CMakeLists.txt` defines per-language source modes:

* `BUCLE_ENABLED_LANGS`
* `BUCLE_LANG_<LANG>_SOURCE`
* `BUCLE_LANG_<LANG>_AST_SOURCE`
* `BUCLE_LANG_<LANG>_SEM_SOURCE`
* `BUCLE_LANG_<LANG>_LOWER_SOURCE`

The main source mode controls parser and lexer source selection:

* `Dev` uses `out/generated/languages/<lang>/parser` and `out/generated/languages/<lang>/lexer`
* `Stable` uses `languages/<lang>/parser` and `languages/<lang>/lexer`
* `Off` skips the hardcoded frontend

AST, semantic, and lowering source modes independently select generated or
stable roots. Generated language CMake fragments consume the exported semantic
and lowering roots separately.

## Generated Output Rule

When generated output exposes the behavior to fix, trace it back to the
canonical source before completing the change.

Do not treat files under `out/generated/` as canonical. Do not edit files under
`out/build/`.
