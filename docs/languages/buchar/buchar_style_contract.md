<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Style Contract

This contract governs new and substantially changed BUCHAR source, including
the standard library, examples, and tests. Syntax decides what a program means;
this document decides how BUCHAR code communicates that meaning consistently.

## Governing principle

Names do not duplicate facts already carried by BUCHAR syntax. The declaration
keywords `type`, `let`, and `var` identify types, immutable bindings, and mutable
bindings. The `ref` keyword makes writable aliases and mutation across a call
boundary explicit at both declaration and call sites.

Semantic highlighting should distinguish type names, immutable bindings, and
mutable bindings at use sites. BUCHAR does not encode those categories with
Hungarian-style name prefixes.

## Identifier spelling

All ordinary identifiers use lowercase `snake_case`:

```buchar
type solver_options = record:
    max_iterations: int = 100;
    tolerance: float = 1.0e-10;
::

let dimension: int = right_hand_side.dimensions(0);
var residual: vector[float, dimension];
```

This covers variables, parameters, functions, procedures, record and enum
types, record fields, modules, prefixes, units, dimensions, and file names.
Physical dimension-system names such as `SI`, `CGS`, `AbsFPS`, and `GravFPS`
remain the sole spelling exception because they are established acronyms.

## Binding and visibility signals

Use the declaration keyword as the primary category signal:

- `type` introduces a type.
- `let` introduces an immutable binding.
- `var` introduces a mutable binding.
- `ref` introduces or passes a non-owning writable alias.

A leading underscore is reserved for a module-private declaration. BUCHAR
modules export every other top-level name:

```buchar
let _default_restart: int = 30;
var _workspace_generation: int = 0;

def _validate_options(options: solver_options) -> bool:
    return options.max_iterations >= 0;
::
```

Do not use a leading underscore merely to mark an unused local or parameter.
The prefix has one meaning: the top-level declaration is private to its module.

`UPPER_SNAKE_CASE` is reserved for genuine module-level named constants. It is
not used for computed immutable locals merely because they are declared with
`let`:

```buchar
let DEFAULT_TOLERANCE: float = 1.0e-10;

def solve(...) -> numerical_status:
    let initial_residual: float = norm(right_hand_side);
    ...
::
```

## Enumeration values

Enum values are unqualified constants in BUCHAR. Each value therefore starts
with a short lowercase prefix made from the initial letters of the enum type's
words, followed by an underscore and a descriptive name:

```buchar
type numerical_status = enum[
    ns_success,
    ns_iteration_limit,
    ns_breakdown,
    ns_invalid_input
];
```

The prefix is part of the public spelling. Keep it short but unambiguous in the
enum's exporting scope. For a one-word enum, use the word's initial letter when
that is unambiguous; otherwise use a short recognisable contraction.

## Mutation-oriented operations

Every call that may mutate caller-owned storage writes `ref` at the call site:

```buchar
axpy(alpha, direction, ref solution);
spmv_into(matrix, direction, ref product);
```

Use these suffixes consistently:

- `_into` writes a separately supplied destination.
- `_inplace` transforms one of its logical operands.

Conventional numerical names such as `axpy` remain valid, but convention does
not replace the explicit `ref` marker.

## Rank-only collection types

A type that means "any extent" states its rank and no extent: one `..` per
axis, and the bare `vector[T]`, `matrix[T]` and `sparsematrix[T]` for the
types whose name fixes the rank:

```buchar
def norm_of(v: vector[float]) -> float;
def trace_of(a: matrix[float]) -> float;
def solve(a: sparsematrix[float], b: vector[float]) -> vector[float];
def smooth(ref field: dynarray[float, .., .., ..]) -> void;
var loaded: matrix[float];           # empty until resized or loaded
var settings: vector[float, 1] = [5.0];
```

Placeholder extents such as `vector[float, 1]` or `dynarray[float, 1, 1]` are
not written for "any extent", because they read as extents. An extent is
written where the program means one: a declaration that allocates, or one
initialized by an array literal, which a rank-only type refuses.

## Numerical solver interface

Sparse iterative solvers share this argument order and return a status whose
zero ordinal denotes success:

```buchar
def solver(a: sparsematrix[float],
           b: vector[float],
           ref solution: vector[float],
           options: solver_options) -> numerical_status;
```

The caller owns `solution`, allowing its allocation to be reused across solves.
The solver overwrites it from a zero initial guess. Numerical values never act
as error sentinels: convergence, invalid input, recurrence breakdown, and an
iteration limit are represented by `numerical_status`.

## Review checklist

Before accepting new BUCHAR source, verify that:

- ordinary names are lowercase `snake_case`;
- `let`, `var`, and `ref` match the binding's actual mutability;
- a leading underscore denotes only module privacy;
- enum values carry the type-derived prefix;
- mutations across calls are explicit with `ref`;
- a type meaning "any extent" is rank-only, never placeholder extents;
- destination-writing and in-place operations use the standard suffixes.
