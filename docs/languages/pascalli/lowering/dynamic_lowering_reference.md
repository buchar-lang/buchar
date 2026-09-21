<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Dynamic Lowering Reference

## Sources of Truth

* `languages/pascalli/lowering/src/dynamic_lowerer.cpp`
* `languages/pascalli/lowering/src/package.cpp`
* `languages/pascalli/lowering/pascalli_lower.json`
* `src/compiler/dyn-lower/interpreter.cpp`
* `src/compiler/dyn-lower/execution.cpp`

## Flow

Dynamic lowering registers language key `pascalli` with
`registerDynamicLowerer`. At compile time the dynamic lowerer:

1. receives the AST root, semantic context, output BIR module, and lowering package;
2. constructs `bucle::lower::LoweringContext`;
3. constructs `LoweringInterpreter`;
4. calls `interp.lower(root, err)`.

The interpreter reads the package node hook for each AST node and executes its
parametric op steps.

## Package Source

When a prebuilt lowering package is registered by `package.cpp`, the runtime uses
that package instead of loading JSON from disk. The JSON file remains the
canonical source to edit for package behavior; `package.cpp` is the stable
materialized form.

## Traversal

The interpreter sets `LoweringContext::lowerExprCallback` and
`lowerStmtCallback` so statement ops can recursively lower child expressions and
statements. Expression hooks are evaluated post-order; statement hooks are
entered directly and drive their children through op-specific callbacks.

## Error Boundary

Dynamic lowering should fail through the interpreter error string when the
package is invalid, a node hook is missing for required behavior, or an opcode is
not legal. Semantic invalidity should normally be diagnosed before lowering.
