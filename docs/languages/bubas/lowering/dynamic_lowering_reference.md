<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Dynamic Lowering Reference

## Sources of Truth

* `languages/bubas/lowering/src/dynamic_lowerer.cpp`
* `languages/bubas/lowering/src/package.cpp`
* `src/compiler/dyn-lower/interpreter.cpp`
* `src/compiler/dyn-lower/execution.cpp`

## Flow

The BUBAS dynamic lowerer registers language key `bubas` with
`registerDynamicLowerer`. At compile time it:

1. receives the AST root, semantic context, output BIR module, package, and error
   string;
2. constructs shared `LoweringContext`;
3. constructs `LoweringInterpreter`;
4. interprets the package against the AST root.

BUBAS currently has sparse semantic analysis, so the dynamic lowering path must
not rely on rich semantic facts being present. It uses AST fields and
`LoweringContext` state.

## Package Source

The dynamic path uses the prebuilt BUBAS package registered by
`languages/bubas/lowering/src/package.cpp`. There is no stable BUBAS lowering
JSON file in `languages/bubas/lowering/`.

## Important Behavior

Dynamic BUBAS lowering is expected to produce the same BIR as the hardcoded path
for state-machine dispatch, variables, arrays, strings, and runtime helper calls.
The decisive validation harness is compile parity, because BUBAS behavior is
currently observable through BIR, LLVM IR, executable output, and stdout rather
than through rich semantic dumps.
