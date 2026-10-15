<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Integers and floats

`2` is an `int` and `2.` is a `float`: the decimal point decides the type of a
number, and the type decides how it divides, how it prints, and where it wraps.

## The program

```buchar
# Digits alone spell an int; a point or an exponent spells a float.
let whole := 7;
let real := 7.;
print(whole / 2, real / 2.);       # int / int truncates; float / float does not
print(whole // 2, whole % 2);      # // and % on integers
print(whole / 2., 1e3);            # an int beside a float widens to float
print(2 ^ 10, 2. ^ 10, 2. ^ 0.5);

# A float prints with six significant digits.
print(1. / 3., 2. / 3. * 1e6);

# int is 64 bits wide and wraps around at its ends.
let largest: int = 9223372036854775807;
print(largest + 1);

# A narrow width is chosen by name, and wraps at its own ends.
var level: uint8 = 250;
level += 10;
var offset: int8 = -100;
offset -= 30;
print(level, offset);
```

It prints:

```text
3 3.5
3 1
3.5 1000
1024 1024 1.41421
0.333333 666667
-9223372036854775808
4 126
```

## How it works

- `7` is an `int` and `7.` is a `float`. A number written with a decimal point
  or an exponent, such as `1e3`, is a `float`; digits alone are an `int`.
- `/` between two integers gives an integer and drops the fraction, so
  `whole / 2` is `3`. Between two floats it is ordinary division.
- `//` is integer division and `%` its remainder.
- An `int` beside a `float`, as in `whole / 2.`, is widened to a `float`
  first.
- `^` raises to a power. An integer to an integer power is an exact `int`; a
  `float` operand gives a `float`.
- `print` shows a `float` with six significant digits, and leaves out a point
  that has nothing after it, as `1000` shows.
- `int` is 64 bits wide. Arithmetic past its largest value wraps around to the
  most negative one instead of stopping the program.
- `uint8` and `int8` are one byte each, and wrap at their own ends: 250 + 10 in
  a `uint8` is 4, and -100 - 30 in an `int8` is 126. The other widths are
  `int16`, `int32`, `int64`, `uint16`, `uint32` and `uint64`.

## What the compiler refuses

A declared `int` does not take a number with a fraction:

```buchar
# A literal with a point is a float, and an int does not take a fraction.
let count: int = 2.5;   # error: type mismatch: cannot initialize 'int' from 'float'
print(count);
```

## Activity

Declare `level` as a `uint16` instead of a `uint8`, and check that the sum now
prints as 260.

## See also

- [Booleans and characters](02_bool_and_char.md)
- [Converting between numbers](../05_conversions/01_numeric.md)
- [Formatted output](../01_hello_world/02_formatted_output.md) - choosing how
  many digits a `float` prints with.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - the full rules for
  integer widths.
