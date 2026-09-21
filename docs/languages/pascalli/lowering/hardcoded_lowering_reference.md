<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Hardcoded Lowering Reference

## Sources of Truth

* `languages/pascalli/lowering/src/lowering_engine.cpp`
* `languages/pascalli/lowering/src/bir_lowerer.cpp`
* `languages/pascalli/lowering/src/context.cpp`
* `languages/pascalli/lowering/include/bucle/langs/pascalli/lowering/context.hpp`

## Current Hardcoded Entry

`generated_lower_entry` constructs a shared `LoweringContext` and uses
`GeneratedLowerer` to dispatch by AST node type. Each generated dispatch function
calls the same shared lowering op implementation used by dynamic lowering.

This is the hardcoded path that should be kept in parity with dynamic lowering.

## Legacy Visitor Reference

`BirLowererVisitor` in `bir_lowerer.cpp` is still valuable as a readable behavior
reference. It directly implements:

* typed literals and operators;
* variable slots;
* read/write builtins;
* assignments;
* compound statements;
* program lowering;
* procedure/function declarations and calls;
* structured control flow;
* labels and goto.

However, final fixes for generated/dynamic parity should be made in the shared
op/package path unless the task specifically concerns the legacy visitor.

## Runtime Helpers

`context.cpp` declares BIR functions for Pascalli runtime helpers on demand:

* `write_i64`
* `write_f64`
* `write_bool`
* `write_cstr`
* `write_newline`
* `read_i64`
* `read_f64`
* `read_line`

The dynamic path recreates equivalent helper declarations through shared lowering
ops, not through the Pascalli `Hooks` struct.
