<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BIR Type System

This document describes the current BIR type model and its LLVM lowering.

## Source Files

* `include/bucle/compiler/bir/types.hpp`
* `src/compiler/bir/types.cpp`
* `include/bucle/compiler/bir/builder.hpp`
* `src/compiler/bir/builder.cpp`
* `src/compiler/bir/printer.cpp`
* `src/compiler/lowering/bir_to_llvm.cpp`

## Core Type

```cpp
enum class TypeKind { Void, I, F, Ptr, Array, Struct, Function };

struct Type {
  TypeKind kind;
  unsigned bits = 0;
  std::vector<Type*> params;
  std::string name;
  CopyKind copyKind = CopyKind::Trivial;
};
```

`Type` is intentionally compact. The meaning of `bits`, `params`, and `name`
depends on `kind`.

## Type Kinds

| Kind | Fields | Meaning |
|---|---|---|
| `Void` | none | no value |
| `I` | `bits` | integer type, including `i1`, `i8`, `i32`, `i64` |
| `F` | `bits` | floating-point type, currently mainly `f64` |
| `Ptr` | `params[0]` optional | pointer to element type; missing element lowers like pointer to `i8` |
| `Array` | `params[0]`, `bits` | fixed array of element type and count |
| `Struct` | `params`, `name` optional | aggregate with field types |
| `Function` | `params` | argument types followed by return type |

## Function Type Convention

Function types store the return type as the final element in `params`:

```text
params[0..n-1] = argument types
params.back() = return type
```

This convention is used by:

* `Builder::typeFn`
* `Builder::typeFnV`
* BIR printer
* BIR -> LLVM lowering
* indirect-call result detection

## Builder Type Helpers

| Helper | Result |
|---|---|
| `typeVoid()` | `Void` |
| `typeI1()` | `I` with `bits = 1` |
| `typeI8()` | `I` with `bits = 8` |
| `typeI32()` | `I` with `bits = 32` |
| `typeI64()` | `I` with `bits = 64` |
| `typeF64()` | `F` with `bits = 64` |
| `typePtr(elem)` | `Ptr` with optional pointee |
| `typeArray(elemTy, count)` | `Array` with element type and count |
| `typeStruct(name, fields)` | `Struct` with field list |
| `typeFixedString(capacity)` | canonical `{ i32, [capacity + 1 x i8] }` inline aggregate |
| `typeFn(ret, params)` | `Function` from initializer-list params |
| `typeFnV(ret, params)` | `Function` from vector params |

All helpers append a new `Type` object to `Module::types` and return a raw
pointer to it.

`isAddressOnly`, `isTriviallyCopyable`, and `needsDrop` recursively classify
arrays and structs. Managed leaf types make every containing aggregate
non-trivially-copyable and drop-requiring; fixed-string aggregates remain
address-only and trivially copyable.

## LLVM Mapping

| BIR type | LLVM type |
|---|---|
| `Void` | `void` |
| `I` 1/8/16/32/64 | corresponding LLVM integer type |
| other `I` widths | `llvm::IntegerType::get(width)`; missing width falls back to 64 |
| `F` 32 | `float` |
| `F` 64 | `double` |
| other `F` widths | `double` |
| `Ptr` | unqualified LLVM pointer to lowered element type |
| `Array` | LLVM array of lowered element type and count |
| `Struct` | anonymous LLVM struct type from lowered field types |
| `Function` | LLVM function type with final BIR param as return type |

Struct lowering currently uses anonymous structurally-created LLVM struct types
so matching field lists produce compatible LLVM struct types for alloca and GEP.

## Printed Type Names

The BIR printer uses these forms:

| BIR type | Printed form |
|---|---|
| `Void` | `void` |
| `I` | `i<bits>` |
| `F` | `f<bits>` |
| `Ptr` | `ptr` |
| `Array` | `array` |
| `Struct` | `struct` or `struct <name>` |
| `Function` | `fn(<args>) -> <ret>` |

Pointer and array printed forms are intentionally compact and do not currently
show element types.
