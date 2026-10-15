<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BIR Module Model

This document describes the top-level BIR object model.

BIR is represented as a module containing functions, functions containing basic
blocks, and basic blocks containing instructions.

## Source Files

* `include/bucle/compiler/bir/module.hpp`
* `include/bucle/compiler/bir/function.hpp`
* `include/bucle/compiler/bir/basic_block.hpp`
* `include/bucle/compiler/bir/instruction.hpp`
* `include/bucle/compiler/bir/types.hpp`
* `src/compiler/bir/builder.cpp`
* `src/compiler/lowering/bir_to_llvm.cpp`

## Core Types

```text
bir::Module
  -> std::deque<bir::Function>
       -> std::deque<bir::BasicBlock>
            -> std::vector<bir::Instr>
```

## `bir::Module`

`bir::Module` owns the full BIR unit:

```cpp
struct Module {
  std::string name = "bucle-module";
  bool isUnit = false;
  std::unordered_set<std::string> exportedFunctions;
  std::vector<Type*> types;
  std::deque<Function> funcs;
};
```

Fields:

| Field | Meaning |
|---|---|
| `name` | module name used for printed BIR and LLVM module creation |
| `isUnit` | marks a Pascal-style unit module |
| `exportedFunctions` | names that remain externally visible from unit modules |
| `types` | module-owned BIR type objects |
| `funcs` | module-owned BIR functions |

`funcs` is a `std::deque` so adding functions does not invalidate existing
`Function*` pointers held by the builder or lowering context.

## `bir::Function`

```cpp
struct Function {
  std::string name;
  Type* type = nullptr;
  std::deque<BasicBlock> blocks;
};
```

`type` is expected to be a BIR function type. Function type parameters store
argument types first and the return type last.

`blocks` is a `std::deque` so adding blocks does not invalidate existing
`BasicBlock*` pointers held by the builder or lowering visitors.

An empty `blocks` list represents a declaration-only function stub. The LLVM
lowerer creates an external declaration for these functions.

## `bir::BasicBlock`

```cpp
struct BasicBlock {
  std::string name;
  std::vector<Instr> insts;
};
```

Basic blocks are named. Branch instructions target blocks by name through
instruction string payloads.

## Unit Modules

`Module::isUnit` affects LLVM linkage.

During BIR -> LLVM function declaration creation, every defined function is
emitted with internal linkage unless it is:

* a declaration-only stub
* listed in `exportedFunctions`, in a unit module
* named `main`

A program module has no exports, so `main` is its only external definition
(`BUCLE/OPT-6`). LLVM may then inline a function called once and delete it,
without waiting for `--lto`.

After runtime helper materialization, the compile engine also demotes defined
runtime helper functions in unit modules to internal linkage when they are not
exported.

## Ownership Notes

Type objects are allocated into `Module::types` by `Builder` helper methods.
They are raw pointers owned for the module lifetime.

The current model does not unique structurally identical types. Multiple calls
to a type helper may append multiple equivalent type objects.
