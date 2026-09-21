<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../user/coming_from_python_matlab_fortran.md"} -->
# Coming from Python, MATLAB, or Fortran

BUCHAR keeps familiar numerical expressions and loops, but makes five facts
part of the program: a value's type, whether a binding may change, physical
dimensions, collection extents, and which algebra runs while compiling.

## Values keep one type

Before, a scripting-language variable may acquire an unrelated value later:

```python
count = 3
count = "three"
```

After, inference saves spelling but does not make the type dynamic:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_compare_types/main.bu","outcome":"compile-pass"} -->

## Mutation is visible

Before, assignment alone says whether a name changes:

```python
sample = 3.0
sample *= 2.0
```

After, `let` is fixed and `var` is mutable. A function that mutates caller
storage also uses `ref` in both its parameter and its call:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_compare_mutability/main.bu","outcome":"compile-pass"} -->

## Dimensions are checked with types

Before, physical units often live only in names or comments:

```python
distance_m = 12.0
duration_s = 3.0
speed = distance_m / duration_s
```

After, the compiler carries the dimension through the arithmetic:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_compare_dimensions/main.bu","outcome":"compile-pass"} -->

## Collection extents participate in operations

Before, a shape mismatch may appear only when a path executes:

```python
total = left + right
```

After, the declared extents make the valid operation explicit:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_compare_shapes/main.bu","outcome":"compile-pass"} -->

## Symbolic work finishes while compiling

Before, a program may carry a symbolic package into production:

```python
slope = diff(x * x, x)
```

After, `expr` and `@d` generate ordinary numerical code; the executable does
not contain a symbolic engine:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_compare_symbolic/main.bu","outcome":"compile-pass"} -->

Continue with [getting started](getting_started.md), then use the
[diagnostics guide](diagnostics_and_pitfalls.md) when the compiler refuses a
program and the [language guide](../overview/language_ai_guide.md) for exact
syntax.
