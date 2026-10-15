<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Defining functions

`def` declares a function with typed parameters and a result type; a function
may return nothing, return several values as a tuple, or call itself.

## The program

```buchar
# A function names its parameter types and, after `->`, its result type.
def hypotenuse(a: float, b: float) -> float:
    return sqrt(a * a + b * b);
::

# A function that returns nothing has the result type `void`.
def report(label: string, value: float) -> void:
    print(label, value);
::

# Several results travel together as a tuple.
def divide(a: int, b: int) -> tuple[int, int]:
    return a // b, a % b;
::

# A function may call itself.
def gcd(a: int, b: int) -> int:
    if b == 0:
        return a;
    ::
    return gcd(b, a % b);
::

report("hypotenuse:", hypotenuse(3., 4.));

let (quotient, remainder) := divide(17, 5);
print("17 = 5 *", quotient, "+", remainder);

print("gcd(84, 36) =", gcd(84, 36));
```

It prints:

```text
hypotenuse: 5
17 = 5 * 3 + 2
gcd(84, 36) = 12
```

## How it works

- `def hypotenuse(a: float, b: float) -> float:` names each parameter with
  its type, and the result type after `->`. `return` gives the result, and
  `::` closes the body.
- `-> void` declares a function that returns nothing; `report` is called as a
  statement of its own.
- `-> tuple[int, int]` returns two values at once, written `return a // b,
  a % b;`.
- `let (quotient, remainder) := divide(17, 5);` unpacks the tuple into two
  names in one declaration.
- `gcd` calls itself until `b` is 0: Euclid's algorithm.
- A `def` is declared at the top level of the file, and the program's
  statements call it after its definition.

## Activity

Add a function `lcm(a: int, b: int) -> int` that returns
`a // gcd(a, b) * b`, define it below `gcd`, and print `lcm(84, 36)`.

## See also

- [Parameters: ref and own](02_ref_and_own.md)
- [Functions as values](03_function_values.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - procedures in full.
