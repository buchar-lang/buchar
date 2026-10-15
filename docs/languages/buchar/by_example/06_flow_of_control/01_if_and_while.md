<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# If and while

`if` runs a block when its condition is true, and `while` repeats a block as
long as its condition stays true; together they follow the Collatz sequence
from 27 down to 1.

## The program

```buchar
# The Collatz rule: halve an even number, otherwise triple it and add one.
var n: int = 27;
var steps: int = 0;
var peak: int = n;

while n != 1:
    if n % 2 == 0:
        n = n // 2;
    else:
        n = 3 * n + 1;
    ::
    steps += 1;
    if n > peak:
        peak = n;
    ::
::

print("steps:", steps);
print("peak:", peak);

# A choice among three nests a second `if` inside the `else`.
if steps < 50:
    print("a short run");
else:
    if steps < 200:
        print("a medium run");
    else:
        print("a long run");
    ::
::
```

It prints:

```text
steps: 111
peak: 9232
a medium run
```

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

## See also

- [For loops](02_for_loops.md)
- [Match](03_match.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - control flow in full.
