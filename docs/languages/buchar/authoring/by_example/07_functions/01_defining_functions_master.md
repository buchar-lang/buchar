<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/07_functions/01_defining_functions.md"} -->
# Defining functions

`def` declares a function with typed parameters and a result type; a function
may return nothing, return several values as a tuple, or call itself.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_07_defining_functions/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_07_defining_functions/main.bu"} -->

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

<!-- activity {"source":"tests/buchar/cases/compile/rbe_07_defining_functions_activity/main.bu"} -->

## See also

- [Parameters: ref and own](02_ref_and_own.md)
- [Functions as values](03_function_values.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - procedures in full.
