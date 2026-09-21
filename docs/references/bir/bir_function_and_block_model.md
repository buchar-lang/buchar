<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BIR Function and Block Model

This document describes BIR functions, basic blocks, insertion points, and
control-flow representation.

## Source Files

* `include/bucle/compiler/bir/function.hpp`
* `include/bucle/compiler/bir/basic_block.hpp`
* `include/bucle/compiler/bir/builder.hpp`
* `src/compiler/bir/builder.cpp`
* `src/compiler/lowering/bir_to_llvm.cpp`

## Functions

A BIR function has:

* `name`
* `type`
* ordered `blocks`

The LLVM lowering first creates all LLVM function declarations, then creates
all LLVM basic blocks, then lowers instructions. This allows calls and branches
to refer to functions and blocks that appear later in BIR order.

## Declaration Stubs

A function with no blocks is a declaration-only stub.

Examples in BIR dumps:

```text
func write_i64(): void {
}
```

The LLVM lowerer emits these as external function declarations.

## Basic Blocks

A BIR basic block has:

* `name`
* ordered instruction list

Example:

```text
entry:
  %1 = const.i64 0
  ret.i32 %1
```

Branch targets are represented by block names:

* `Br` uses `immStr`
* `CondBr` uses `immStr` for true target and `callee` for false target

During LLVM lowering, each function builds a `name -> llvm::BasicBlock*` map.

## Insertion Points

`Builder::createBlock` sets the current function and current block.

`Builder::positionAtEnd` sets only the current block pointer. Lowering code
must ensure the builder is positioned at the block where instructions should be
appended.

## Terminators

The current BIR verifier is permissive and does not enforce terminator rules.

Lowering code is therefore responsible for emitting coherent control flow:

* blocks that should exit a function need `Ret`
* unconditional edges use `Br`
* conditional edges use `CondBr`
* fallthrough is not an explicit BIR concept

## Value Scope

The BIR-to-LLVM lowerer creates a fresh value map per function:

```text
ValueId -> llvm::Value*
```

Values defined in one function are not visible in another function.
