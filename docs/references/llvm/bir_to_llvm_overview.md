<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BIR to LLVM Overview

This document describes the backend stage that consumes BIR and produces LLVM
IR and emitted artifacts.

## Source Files

* `include/bucle/compiler/lowering/bir_to_llvm.hpp`
* `src/compiler/lowering/bir_to_llvm.cpp`
* `include/bucle/compiler/backend/runtime/llvm_runtime.hpp`
* `src/compiler/backend/runtime/llvm_runtime.cpp`
* `include/bucle/compiler/backend/llvm/pipeline.hpp`
* `src/compiler/backend/llvm/pipeline.cpp`
* `src/cli/cmd/compile_engine.cpp`

## Pipeline Position

```text
AST + sem::Context
-> BIR
-> LLVM IR
-> .ll / .bc / .obj / .exe
```

## Main Entry

```cpp
std::unique_ptr<LLVMOut> lowerBIRtoLLVM(const bir::Module& in,
                                        const BIRToLLVMOptions& opt);
```

`LLVMOut` owns:

* `llvm::LLVMContext`
* `llvm::Module`

The compile engine then calls:

```text
materializeBuiltinRuntime
optimizeAndEmit
```

## Lowering Order

`lowerBIRtoLLVM` lowers in this order:

1. create all LLVM function declarations
2. create all LLVM basic blocks
3. lower instructions block by block
4. verify the LLVM module with `llvm::verifyModule`

Creating all functions and blocks before instructions allows calls and branches
to refer to later declarations and labels.

## Value Mapping

LLVM lowering maintains one value map per BIR function:

```text
BIR ValueId -> llvm::Value*
```

Values do not cross BIR function boundaries.

## Runtime Materialization

Runtime helpers are materialized after BIR has been translated into LLVM IR.

This means BIR may contain declaration-only functions such as `write_i64` or
`pascal_string_from_literal`; runtime materialization fills definitions only
when those declarations are present.

## Emission

Backend artifact emission is handled by:

```cpp
bucle::llvmutil::optimizeAndEmit
```

Supported output kinds:

* `.ll`
* `.bc`
* `.obj`
* `.exe`

BIR text emission is handled earlier by the compile engine and does not go
through LLVM.
