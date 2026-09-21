<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic Context Reference

This document describes `bucle::sem::Context`, the semantic fact container
produced after AST construction and consumed by AST -> BIR lowering.

## Source Files

* `include/bucle/compiler/sem/context.hpp`
* `include/bucle/compiler/sem/scope.hpp`
* `include/bucle/compiler/sem/symbol.hpp`
* `include/bucle/compiler/sem/type.hpp`
* `include/bucle/compiler/sem/value.hpp`
* `include/bucle/compiler/sem/builtin.hpp`
* `src/compiler/sem/context.cpp`
* `src/compiler/sem/interpreter.cpp`
* `src/compiler/sem/execution.cpp`

## Role

`Context` is the shared semantic output of both execution paths:

* dynamic semantic JSON interpretation
* hardcoded/native C++ semantic passes

Lowering reads this context. It should not re-derive semantic facts already
recorded here.

## Top-Level Fields

| Field | Meaning |
|---|---|
| `languageKey` | language identifier associated with the context |
| `identifiersCaseSensitive` | identifier comparison policy |
| `errors` | positioned semantic diagnostics |
| `sourceFilePath` | source path used by passes such as module resolution |
| `unitScopes` | resolved imported unit scopes |
| `unitFilePaths` | absolute unit file paths in DFS order |
| `unitInitNames` | unit initialization names in DFS order |
| `unitFinalNames` | unit finalization names in reverse order |
| `unitInitSet` | unit names that define initialization |
| `unitFinalSet` | unit names that define finalization |
| `scopes` | owned `Scope` objects |
| `symbols` | owned `Symbol` objects |
| `types` | owned semantic `Type` objects |
| `globalScope` | first created global scope |

## AST-Keyed Fact Tables

| Table | Key | Value | Purpose |
|---|---|---|---|
| `owningScope` | AST node | `Scope*` | scope owned by or active for a node |
| `resolvedSymbol` | AST node | `Symbol*` | identifier/callee/declaration binding |
| `resolvedType` | AST node | `Type*` | resolved expression, declaration, or type-spec type |
| `constValue` | AST node | `ConstValue` | compile-time literal/constant value |
| `resolvedCall` | AST node | `CallBinding` | builtin/runtime call classification |
| `valueCategory` | AST node | `ValueCategory` | `LValue`, `RValue`, or invalid |

## Owned Objects and Raw Pointers

`Context` owns scopes, symbols, and types through `std::unique_ptr` vectors.
Most fact tables store raw pointers to those owned objects.

When moving or preserving context fields, owned objects must be restored before
raw-pointer containers that refer to them. This is parity-critical for dynamic
bridge passes such as `resolve-uses`.

## Scopes

```cpp
enum class ScopeKind {
  Global,
  Unit,
  Routine,
  Block,
  Loop,
  Conditional,
  Type
};
```

A `Scope` contains:

* kind
* parent scope
* owning AST node
* name table from canonical identifier string to `Symbol*`

## Symbols

```cpp
enum class SymbolKind {
  Variable,
  Constant,
  Parameter,
  Procedure,
  Function,
  TypeName,
  Label,
  Builtin
};
```

A `Symbol` records:

* name
* declaration node
* declared type
* declaring scope
* mutability
* external/forward flags
* parameter passing mode

## Types

Semantic `TypeKind` includes language-facing types:

```text
Error, Void, Integer, Real, Boolean, String,
Array, Record, Pointer, Enum, Char,
Byte, Shortint, Word, Longword,
Subrange, Set, Procedure, Function,
UserDefined, PhysicalQuantity, SymbolicExpr
```

Semantic types are not BIR types. AST -> BIR lowering maps semantic types into
BIR types as needed.

## Constants and Calls

`ConstValue` supports:

* none
* integer
* real
* boolean
* string

`CallBinding` records:

* resolved callee symbol
* builtin kind
* runtime-intrinsic flag

Builtin kinds include output/input procedures and scalar/string standard
functions such as `Abs`, `Sqr`, `Length`, `Copy`, `Insert`, and `Delete`.

## Context Creation Helpers

`Context` has inline helper methods:

* `createScope`
* `createSymbol`
* `createType`

These allocate owned objects and return raw pointers valid for the lifetime of
the context.

## Dynamic Reset/Restore Rule

`interpretSemanticPackage` performs a full context reset:

```text
sem = {}
```

Before that reset it saves bridge-populated unit metadata and owned
scope/symbol objects. After the reset it restores:

1. source file path
2. owned scopes
3. owned symbols
4. raw-pointer unit metadata

Any future `Context` field populated before `interpretSemanticPackage` must be
added to this save/restore block.
