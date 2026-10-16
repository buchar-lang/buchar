<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/06_flow_of_control/03_match.md"} -->
# Match

`match` picks one of several blocks by comparing a value with the constants
listed after each `case`, and `else` takes every value no `case` lists.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_06_match/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_06_match/main.bu"} -->

## How it works

- `match day:` names the value to compare. Each `case` lists one or more
  constants, separated by commas, and the first arm that lists the value runs.
- An arm's body ends where the next `case` or `else` begins; one `::` closes
  the whole `match`.
- `else:` runs when no `case` matches.
- `case '0':` with nothing under it is an empty arm: a `'0'` is matched and
  nothing happens, so it reaches neither count.
- The selector may be an integer, a `char`, as in `for c in "a0bcde0i"`, or
  an enumeration value, as with `season`. The `season` match lists all four
  values and has no `else`.

## Activity

Add `case 5:` to the first `match` so that day 5 prints `friday`. Then move
it below `else:` and read what the compiler says.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_06_match_activity/main.bu"} -->
<!-- activity {"source":"tests/buchar/cases/compile/rbe_06_match_activity_friday/main.bu"} -->

## See also

- [If and while](01_if_and_while.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - `match`, `char` and
  enumerations.
