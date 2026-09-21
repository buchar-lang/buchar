<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic Dynamic Hardcoded Parity

This document describes how semantic dynamic and hardcoded paths remain
equivalent.

## Source Files

* `src/compiler/sem/execution.cpp`
* `src/compiler/sem/interpreter.cpp`
* `include/bucle/compiler/sem/ops/sem_ops.hpp`
* `src/compiler/sem/ops/sem_ops.cpp`
* `src/gen/emit_sem_passes.cpp`
* `tests/harness/bucle_harness/languages/behavior.py`
* `tests/harness/bucle_harness/deep.py`

## Parity Principle

Dynamic and hardcoded semantic execution may differ in dispatch machinery, but
they must produce the same `sem::Context` facts for supported cases.

## Shared Operation Layer

Both paths use:

```text
SemOpState
-> impl_sem_* functions
```

Dynamic mode extracts opcode arguments from JSON at runtime.

Generated/hardcoded mode emits C++ that passes the same resolved arguments to
the same `impl_sem_*` functions.

## Dynamic Bridge Passes

Some semantic work is inherently C++-based. `src/compiler/sem/execution.cpp`
bridges such work into dynamic mode before interpreting JSON.

Current bridge:

```text
resolve-uses
```

The bridge pass populates unit metadata and imported unit scopes before JSON
name resolution.

## Reset/Restore Contract

`interpretSemanticPackage` fully resets `sem::Context`. Fields populated before
that reset must be saved and restored.

Current restored bridge fields:

* `scopes`
* `symbols`
* `unitScopes`
* `unitFilePaths`
* `unitInitNames`
* `unitFinalNames`
* `unitInitSet`
* `unitFinalSet`
* `sourceFilePath`

Owned objects must be restored before raw pointer containers.

## Validation Harness

The unified compile harness compares dynamic and hardcoded results for
Pascalli semantic cases.

Compared artifacts:

* semantic dump
* BIR
* LLVM IR
* executable stdout

The harness also compares both modes to the same expected golden files.

## Adding New Semantic Behavior

When adding a new semantic opcode:

1. add validation support in `src/compiler/sem/validator.cpp`
2. add interpreter dispatch in `src/compiler/sem/interpreter.cpp`
3. implement shared behavior in `src/compiler/sem/ops/sem_ops.cpp`
4. add generated C++ emission in `src/gen/emit_sem_passes.cpp`
5. update language semantic JSON
6. validate dynamic and hardcoded parity

When adding a new `Context` field that may be populated by bridge passes,
update the save/restore block in `interpretSemanticPackage`.

When adding a C++ AST pass that populates `sem::Context`, register or bridge it
into dynamic execution if dynamic mode needs the same facts.
