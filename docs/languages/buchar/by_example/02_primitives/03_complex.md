<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Working with complex numbers

`complex` is a built-in number with a real and an imaginary part, written
`complex(re, im)` or with the imaginary unit `I`, and the arithmetic
operators work on it as they do on a `float`.

## The program

```buchar
# complex(re, im) builds a complex number; I is the imaginary unit.
let z: complex = complex(3., 4.);
let w := 1. - 2. * I;
print(z, w);

# The four operations, and integer powers.
print(z + w, z - w, z * w, z / w);
print(I ^ 2, z ^ -1);

# An int or a float widens to complex; its imaginary part is zero.
let two: complex = 2;
print(two, z * 2);

# The parts of a complex number are read by functions.
print(real(z), imag(z), conj(z));
print(abs(z), arg(I), abs2(z));

# Principal square root of -4.
print(sqrt(complex(-4., 0.)));
print(z == complex(3., 4.));
```

It prints:

```text
3+4i 1-2i
4+2i 2+6i 11-2i -1+2i
-1+0i 0.12-0.16i
2+0i 6+8i
3 4 3-4i
5 1.5708 25
0+2i
true
```

## How it works

- `complex(3., 4.)` builds the number 3+4i from its two parts.
- `I` is the imaginary unit, so `1. - 2. * I` is another way to write 1-2i.
  It is upper case; a lower-case `i` stays free for your own names.
- `+`, `-`, `*` and `/` take two complex values, and `^` raises one to an
  integer power, negative ones included.
- An `int` or a `float` widens to `complex` with an imaginary part of zero,
  both in a declaration such as `let two: complex = 2;` and in arithmetic such
  as `z * 2`.
- `real`, `imag` and `conj` read the parts and the conjugate. `abs` is the
  magnitude, `arg` the angle in radians, and `abs2` the squared magnitude.
- `sqrt` of a complex value is the principal root, so `sqrt` of -4 is 2i.
- `==` compares both parts.

## Activity

Find the two roots of x^2 + 2x + 5 = 0 with the quadratic formula: declare
`a`, `b` and `c` as floats, bind `root` to
`sqrt(complex(b * b - 4. * a * c, 0.))`, and print `(-b + root) / (2. * a)` and `(-b - root) / (2. * a)`.

## See also

- [Integers and floats](01_numbers.md)
- [Builtin lookup](../../reference/builtins.md) - `real`, `imag`, `conj`,
  `abs`, `arg` and `abs2`.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - the complex
  functions in full.
