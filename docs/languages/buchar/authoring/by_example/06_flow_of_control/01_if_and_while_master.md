<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/06_flow_of_control/01_if_and_while.md"} -->
# If and while

`if` runs a block when its condition is true, and `while` repeats a block as
long as its condition stays true; together they follow the Collatz sequence
from 27 down to 1.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_06_if_and_while/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_06_if_and_while/main.bu"} -->

## How it works

- `while n != 1:` tests its condition before every pass, and `::` closes the
  loop's block.
- `if n % 2 == 0:` runs the block under it when the condition holds;
  `else:` runs the other one. A single `::` closes the whole `if`, `else`
  included.
- An `if` without an `else` does nothing when its condition is false, as the
  test that updates `peak` shows.
- A choice among three is an `if` placed inside the `else` of another.
- `%` is the remainder and `//` the integer quotient; `+=` adds to a
  variable in place.
- `steps` and `peak` change, so they are declared with `var`; a `let` value
  cannot be assigned again.

## Activity

Start the sequence from 7 instead of 27. Count the steps by hand for the first
few values, then check which message the last `if` chooses.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_06_if_and_while_activity/main.bu"} -->

## See also

- [For loops](02_for_loops.md)
- [Match](03_match.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - control flow in full.
