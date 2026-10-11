<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Diagnostics and pitfalls

BUCHAR reports syntax, type, shape, mutability, and dimension failures at their
source before LLVM emission. Each rejected program below is followed by a
separate program that compiles.

## Dimensions must agree

```buchar
import physics.units.si_units;

using SI:
    var distance: meter = 10.;
    var duration: second = 2.;
    let bad := distance + duration;
::
```

The repair is to perform an operation whose dimensions make physical sense:

```buchar
import physics.units.si_units;

using SI:
    var distance: meter = 10.;
    var duration: second = 2.;
    let speed := distance / duration;
    print(speed);
::
```

## Collection extents are part of the operation

```buchar
var left: vector[float, 3] = [1., 2., 3.];
var right: vector[float, 2] = [4., 5.];
let bad := left + right;
```

Use equal extents, or explicitly construct the shape the operation requires:

```buchar
var left: vector[float, 3] = [1., 2., 3.];
var right: vector[float, 3] = [4., 5., 6.];
let total := left + right;
print(total[2]);
```

## `or` joins conditions, not values

A comparison binds more tightly than `or`, so the right operand here is the
integer `2`, not a second comparison:

```buchar
var x: int = 2;
let either := x == 1 or 2;
```

Write each condition in full:

```buchar
var x: int = 2;
let either := x == 1 or x == 2;
print(either);
```

## A symbolic expression with formals must be called

A bare reference leaves its formals free, so it cannot stand in an ordinary
value position:

```buchar
expr twice(value) = value * 2.;
let result := twice;
```

Apply it with one argument for each formal:

```buchar
expr twice(value) = value * 2.;
var sample: float = 3.;
let result: float = twice(sample);
print(result);
```

## Structural values must be known while compiling

A runtime variable cannot decide the length of generated source:

```buchar
var count: int = 3;
let bad := @table[i = 0..count](i);
```

A literal makes the generated extent explicit at the replay site:

```buchar
var values: vector[int, 4] = @table[i = 0..3](i);
print(values[3]);
```

## Mutation requires `var`

```buchar
let count: int = 1;
count = 2;
```

```buchar
var count: int = 1;
count = 2;
print(count);
```

## Cross-call mutation requires `ref` twice

The parameter and the call site both state that the callee may write storage:

```buchar
def bump(ref value: int) -> void:
    value = value + 1;
::

var count: int = 1;
bump(count);
```

```buchar
def bump(ref value: int) -> void:
    value = value + 1;
::

var count: int = 1;
bump(ref count);
print(count);
```

## When a message surprises you

Read the first source-located error first; later errors may be consequences.
Then reduce the expression while preserving its type, shape, and dimension.
The [language guide](../overview/buchar_ai_guide.md) is the syntax authority,
and [current limits](current_limits.md) separates a refused spelling from an
unsupported capability.
