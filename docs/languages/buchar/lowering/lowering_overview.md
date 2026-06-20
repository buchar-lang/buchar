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
static-array indexing, record construction, member/dot specifiers, and current
quantity/unit scopes.

Fixed strings lower as address-only inline `{ i32 length, [N+1 x i8] data }`
aggregates. Shared assignment lowering selects destination-aware literal,
fixed/fixed, ARC/fixed, and fixed/ARC conversion helpers using BUCHAR runtime
names supplied by `buchar_lower.json`. Default fixed-string parameters are
immutable borrowed addresses and do not copy or participate in ARC cleanup.

Several AST forms are intentionally mapped to BUCHAR no-op lowering while their
full semantics are developed: collection type nodes, type-only declarations,
semantic-only unit/dimension declarations, symbolic declarations, and some
constructor surfaces.
