<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Unit Module Linkage

This document describes linkage handling for unit modules.

## Source Files

* `include/bucle/compiler/bir/module.hpp`
* `src/compiler/lowering/bir_to_llvm.cpp`
* `src/cli/cmd/compile_engine.cpp`
* `src/compiler/backend/runtime/llvm_runtime.cpp`

## BIR Unit Fields

`bir::Module` contains:

```cpp
bool isUnit = false;
std::unordered_set<std::string> exportedFunctions;
```

These fields guide LLVM linkage for unit object files.

## BIR Function Linkage

During BIR -> LLVM function declaration creation:

```text
external if:
  module is not a unit
  or function has no blocks
  or function name is exported
  or function name is main

internal otherwise
```

Declaration-only stubs remain external so calls to runtime or external
functions can resolve at link time.

## Runtime Helper Linkage

Runtime helpers are materialized after BIR -> LLVM lowering. They bypass the
initial BIR function linkage decision.

For unit modules, the compile engine walks all LLVM functions after runtime
materialization and changes defined, non-exported, externally-linked functions
to internal linkage.

It skips:

* declarations
* functions already not externally linked
* functions listed in `birMod.exportedFunctions`

## Why This Matters

Unit object files can each materialize runtime helper definitions. Without
internal linkage, linking a program object with multiple unit objects can
produce duplicate-symbol errors.

The intended model is:

* exported unit routines remain link-visible
* runtime helpers defined inside each unit remain private to that unit object
* declarations remain external when the actual definition must be supplied
  elsewhere

## Dynamic EXE Unit Path

In dynamic EXE mode, the compile engine still compiles unit files through the
hardcoded provider pipeline.

Reason: unit compilation requires provider parsing and C++ module-resolution
behavior that is not purely JSON-driven.
