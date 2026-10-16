<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/06_flow_of_control/02_for_loops.md"} -->
# For loops

A `for` loop runs once for each number of a `range` or each element of a
collection; `at` names the element's index, `where` filters the elements, and
`break` and `continue` cut a pass short.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_06_for_loops/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_06_for_loops/main.bu"} -->

## How it works

- `range(1, 11)` counts from 1 to 10: the upper bound is not included.
  `range(20)` counts from 0 to 19.
- `for p at i in primes:` binds each element to `p` and its index, counted
  from 0, to `i`.
- `for p in primes where p % 2 == 1:` runs the body only for the elements
  whose condition is `true`, so 2 is skipped and 3 + 5 + 7 + 11 + 13 = 39.
- `continue` ends the current pass and goes on with the next value; `break`
  leaves the loop. Once `n` reaches 12, nothing more is printed.
- Without `ref`, the loop variable is read-only: the loop reads the
  collection and does not change it.

## Activity

Add `at i` to the `where` loop, so that it reads
`for p at i in primes where p % 2 == 1:`, and print each odd prime with its
index inside it.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_06_for_loops_activity/main.bu"} -->

## See also

- [If and while](01_if_and_while.md)
- [Lists and sets](../09_collections/02_lists_and_sets.md) - more collections
  to loop over.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - control flow in full.
