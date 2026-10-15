<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Converting between numbers

A number widens to a wider type by itself, while narrowing a variable is
written as a call, so the places a value may lose its fraction or its range
are visible in the source.

## The program

```buchar
# Widening happens by itself, because no value is lost.
let count: int = 7;
let share: float = count;          # an int fills a float
let small: int8 = 100;
let total: int = small;            # a narrow integer fills a wider one
let signal: complex = share;       # a float fills a complex
print(share / 2., total * 2, signal);

# Narrowing is written as a call, and each call rounds its own way.
let reading: float = -2.7;
print(int(reading), trunc(reading), round(reading));
print(floor(reading), ceil(reading));

# bool and int convert both ways.
print(int(true), int(false), bool(1), bool(0));

# A width name converts to that width and checks that the value fits.
var measured: int = 200;
let byte: uint8 = uint8(measured);
let wide: int16 = int16(measured * 100);
print(byte, wide);
```

It prints:

```text
3.5 200 7+0i
-2 -2 -3
-3 -2
1 0 true false
200 20000
```

## How it works

- An `int` fills a `float`, a narrow integer such as `int8` fills an `int`,
  and a `float` fills a `complex`, all without a call.
- `int(x)` and `trunc(x)` drop the fraction, so -2.7 becomes -2. `round(x)`
  goes to the nearest integer, -3. All three give an `int`.
- `floor(x)` and `ceil(x)` round down and up, and give a `float`.
- `int` turns `true` and `false` into 1 and 0, and `bool` turns 1 and 0
  back.
- `uint8(measured)` converts to `uint8` and checks that the value fits, and
  `int16(...)` does the same for `int16`.

## What the compiler refuses

An `int` variable does not fill a `uint8` by itself, even when its value
would fit:

```buchar
var measured: int = 200;
# An int variable does not narrow by itself, even when its value would fit.
let byte: uint8 = measured;   # error: type mismatch: cannot initialize 'uint8' from 'int'
print(byte);
```

## Activity

Set `measured` to `300`, which does not fit in a `uint8`, and run the program
to see where it stops and what it reports.

## See also

- [Integers and floats](../02_primitives/01_numbers.md)
- [Converting to and from text](02_strings.md)
- [Builtin lookup](../../reference/builtins.md) - every conversion function
  and how it fails.
