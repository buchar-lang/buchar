<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

```buchar
let count: int = 3;
let step := 0.5;
print(count * step); # 1.5
```

## Mutation is visible

Before, assignment alone says whether a name changes:

```python
sample = 3.0
sample *= 2.0
```

After, `let` is fixed and `var` is mutable. A function that mutates caller
storage also uses `ref` in both its parameter and its call:

```buchar
def double(ref value: float) -> void:
    value = value * 2.;
::

var sample: float = 3.;
double(ref sample);
print(sample); # 6
```

## Dimensions are checked with types

Before, physical units often live only in names or comments:

```python
distance_m = 12.0
duration_s = 3.0
speed = distance_m / duration_s
```

After, the compiler carries the dimension through the arithmetic:

```buchar
basedim SI = meter second;
dim speed = meter / second;

using SI:
    let distance: meter = 12.;
    let duration: second = 3.;
    let result: speed = distance / duration;
    print(result); # 4 [speed]
::
```

## Collection extents participate in operations

Before, a shape mismatch may appear only when a path executes:

```python
total = left + right
```

After, the declared extents make the valid operation explicit:

```buchar
var left: vector[float, 3] = [1., 2., 3.];
var right: vector[float, 3] = [4., 5., 6.];
var total: vector[float, 3] = left + right;
print(total[2]); # 9
```

## Symbolic work finishes while compiling

Before, a program may carry a symbolic package into production:

```python
slope = diff(x * x, x)
```

After, `expr` and `@d` generate ordinary numerical code; the executable does
not contain a symbolic engine:

```buchar
expr square(x) = x * x;
expr slope(x) = @d[x](square);
print(slope(3.)); # 6
```

Continue with [getting started](getting_started.md), then use the
[diagnostics guide](diagnostics_and_pitfalls.md) when the compiler refuses a
program and the [language guide](../overview/language_ai_guide.md) for exact
syntax.
