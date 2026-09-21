<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic Pipeline Overview

Semantic analysis consumes the AST and produces `bucle::sem::Context`.

```text
AST
-> semantic analysis
-> sem::Context
-> AST -> BIR lowering
```

## Source Files

* `include/bucle/compiler/sem/execution.hpp`
* `src/compiler/sem/execution.cpp`
* `src/compiler/sem/interpreter.cpp`
* `src/compiler/sem/passes/pass_manager.cpp`
* `src/compiler/sem/ops/sem_ops.cpp`
* `languages/pascalli/sem/pascalli_sem.json`

## Shared Output

Both dynamic and hardcoded semantic execution produce the same output shape:

```cpp
bucle::sem::Context
```

The context contains:

* scopes
* symbols
* semantic types
* AST-keyed facts
* unit metadata
* diagnostics

## Dynamic Path

Dynamic semantic execution:

```text
semantic JSON path
-> loadSemanticPackageFromFile
-> validateSemanticPackage
-> resolveSemanticExecutionOrder
-> optional C++ bridge pre-passes
-> interpretSemanticPackage
-> sem::Context
```

Dynamic mode requires `SemanticExecutionOptions::semanticContractPath`.

## Hardcoded Path

Hardcoded semantic execution:

```text
PassManager
-> configureForLanguage(languageKey)
-> add selected AST passes
-> runOnAST
-> takeSemanticContext
```

If a semantic contract path is available, hardcoded mode loads the package only
to copy the identifier case policy into the resulting context.

## Shared Opcode Layer

The dynamic interpreter and generated/native semantic passes both dispatch to
the same semantic opcode implementations:

```text
SemOpState
-> impl_sem_* functions
-> sem::Context mutation
```

This shared helper layer is the main implementation mechanism for preserving
dynamic/hardcoded parity.

## Error Handling

Semantic passes record diagnostics in `Context::errors`.

`runSemanticPipeline` treats recorded semantic errors as failure even when the
pass machinery itself returns success.

## Lowering Boundary

AST -> BIR lowering receives semantic facts through `sem::Context`. It should
consume facts such as resolved symbols, resolved types, call bindings, value
categories, and constants rather than recomputing them.
