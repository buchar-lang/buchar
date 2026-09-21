<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Pipeline Overview

Pascalli uses the full BUCLE language pipeline.

```text
Pascalli source
-> Pascalli lexer/parser
-> Pascalli AST
-> semantic pass plan
-> sem::Context
-> AST-to-BIR lowering
-> bir::Module
-> LLVM IR
-> object / executable
```

## Source Files

* `languages/pascalli/interface/src/provider_adapter.cpp`
* `languages/pascalli/interface/src/pascalli_control_panel.cpp`
* `languages/pascalli/grammar/pascalli.bgsyn`
* `languages/pascalli/grammar/modules/*.bgsyn`
* `languages/pascalli/sem/pascalli_sem.json`
* `languages/pascalli/sem/src/module_resolution_pass.cpp`
* `languages/pascalli/lowering/pascalli_lower.json`
* `languages/pascalli/lowering/src/lowering_engine.cpp`
* `languages/pascalli/lowering/src/dynamic_lowerer.cpp`
* `languages/pascalli/lowering/src/pascalli_runtime.cpp`
* `src/cli/cmd/compile_engine.cpp`

## Provider and Frontend

The Pascalli provider registers under the `pascalli` language key and supplies:

* lexer spec
* parser construction
* file parsing
* language-scoped AST node registration

The provider adapter is linked into both the fused `bucle` CLI and the Pascalli
cut CLI. The cut CLI is hardcoded-only; dynamic mode is exercised through
`bucle compile --language pascalli --mode dynamic`.

## Language Initialization

`pascalli_control_panel.cpp` registers the language initialization callback. It
sets up:

* semantic pass aliases
* default semantic pass plan
* `ModuleResolutionPass`
* generated or hardcoded semantic pass registration
* hardcoded AST-to-BIR lowerer registration

The default pass plan includes `resolve-uses`, `build-scopes`, `collect-decls`,
`resolve-names`, `resolve-builtins`, and `resolve-types`.

## Dynamic Path

Dynamic mode uses:

* grammar-driven frontend construction
* `languages/pascalli/sem/pascalli_sem.json`
* semantic package interpretation
* bridge handling for parity-critical C++ AST passes such as unit resolution
* `languages/pascalli/lowering/pascalli_lower.json`
* dynamic lowering package interpretation

Dynamic output is compared against hardcoded output by `run_sem.py`.

## Hardcoded Path

Hardcoded mode uses:

* compiled Pascalli provider
* stable or generated parser/lexer depending on CMake source mode
* registered C++ semantic passes and generated pass code
* registered AST-to-BIR lowerer
* generated lowering package code where applicable

The Pascalli cut CLI uses this path.

## Backend Handoff

Both modes produce BIR and then use the shared BUCLE backend:

```text
bir::Module
-> BIR verifier/printer
-> BIR-to-LLVM lowering
-> runtime helper materialization
-> LLVM verification
-> .ll / .bc / .obj / .exe
```

Unit files discovered through `sem.unitFilePaths` are compiled through the
hardcoded provider pipeline even when the outer program compile mode is dynamic.
