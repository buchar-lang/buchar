<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `let` and `var`

`let` names a value that never changes and `var` names storage that may, so
the first word of a declaration tells the reader whether to expect it to
change.

## The program

```buchar
# let names a value that never changes; var names storage that may.
let rate: float = 0.05;
var balance: float = 1000.;
for year in range(1, 4):
    balance = balance * (1. + rate);
    print(year, balance);
::

# := takes the type from the value instead of an annotation.
let years := 3;
let label := "after " + str(years) + " years";
print(label, balance);

# One declaration may name several bindings.
var low, high: int = 1, 10;
low, high = (high, low);
print(low, high);

# A tuple unpacks into one binding per element.
let (quotient, remainder) := (17 // 5, 17 % 5);
print(quotient, remainder);
```

It prints:

```text
1 1050
2 1102.5
3 1157.62
after 3 years 1157.62
10 1
3 2
```

## How it works

- `let rate: float = 0.05;` declares an immutable binding with its type
  written after the `:`.
- `var balance: float = 1000.;` declares a mutable one, which the loop
  assigns with `=`.
- `let years := 3;` leaves out the type: `:=` takes it from the value, here
  an `int`. A declaration either writes its type and `=`, or writes `:=`.
- `var low, high: int = 1, 10;` declares two bindings of one type at once.
- `low, high = (high, low);` assigns a tuple to both names together, which
  swaps them.
- `let (quotient, remainder) := (...)` unpacks a tuple into one new binding
  per element.

## Activity

Add `rate = 0.06;` after the loop and read what the compiler says. Then
declare `rate` with `var` instead, and check that the program compiles again.

## See also

- [Scope](02_scope.md)
- [BUCHAR style contract](../../buchar_style_contract.md) - choosing between
  `let` and `var`, and how to name both.
- [Coming from Python, MATLAB, or Fortran](../../user/coming_from_python_matlab_fortran.md)
