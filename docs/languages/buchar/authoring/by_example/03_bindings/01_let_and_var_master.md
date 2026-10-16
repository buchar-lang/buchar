<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/03_bindings/01_let_and_var.md"} -->
# `let` and `var`

`let` names a value that never changes and `var` names storage that may, so
the first word of a declaration tells the reader whether to expect it to
change.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_03_let_and_var/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_03_let_and_var/main.bu"} -->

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

<!-- activity {"source":"tests/buchar/cases/compile/rbe_03_let_and_var_activity/main.bu"} -->
<!-- activity {"source":"tests/buchar/cases/compile/rbe_03_let_and_var_activity_error/main.bu"} -->

## See also

- [Scope](02_scope.md)
- [BUCHAR style contract](../../buchar_style_contract.md) - choosing between
  `let` and `var`, and how to name both.
- [Coming from Python, MATLAB, or Fortran](../../user/coming_from_python_matlab_fortran.md)
