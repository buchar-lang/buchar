<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Lowering Overview

BUCHAR lowering maps semantically checked AST nodes to BIR. The lowering package
is declared in `languages/buchar/lowering/buchar_lower.json` and implemented by
a generated hardcoded engine plus BUCHAR-specific Tier C op functions.

## Sources of Truth

* `languages/buchar/lowering/buchar_lower.json`
* `languages/buchar/lowering/src/lower_ops.cpp`
* `languages/buchar/lowering/include/bucle/langs/buchar/lowering/lower_ops.hpp`
* `languages/buchar/lowering/src/dynamic_lowerer.cpp`
* `languages/buchar/lowering/src/context.cpp`
* `languages/buchar/lowering/src/buchar_runtime.cpp`
* generated `languages/buchar/lowering/src/lowering_engine.cpp`
* generated `languages/buchar/lowering/src/package.cpp`

## Coverage

Lowering currently covers primitive literals, strings, booleans, identifiers,
unary and binary operators, builtin calls, value declarations, grouped value
declarations, functions, assignments, conditionals, loops, returns, statement
sequences, tuple literals, tuple unpacking, augmented assignment, match/case,
static/dynamic-array indexing, list and set construction/operations, collection
value copying and ARC cleanup, record construction, aggregate member assignment,
module composites, member/dot specifiers, and current quantity/unit scopes.

Fixed strings lower as address-only inline `{ i32 length, [N+1 x i8] data }`
aggregates. Shared assignment lowering selects destination-aware literal,
fixed/fixed, ARC/fixed, and fixed/ARC conversion helpers using BUCHAR runtime
names supplied by `buchar_lower.json`. Default fixed-string parameters are
immutable borrowed addresses and do not copy or participate in ARC cleanup.

Collection type nodes and other type-only declarations may lower to no-op because
their meaning is consumed by semantics, but collection constructors, literals,
subscripts, and supported member calls are executable lowering paths. Semantic-only
unit/dimension declarations and symbolic declarations remain explicit no-op
surfaces where no runtime action is required or Symbolic VM work is incomplete.
