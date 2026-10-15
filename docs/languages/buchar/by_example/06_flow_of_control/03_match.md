<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Match

`match` picks one of several blocks by comparing a value with the constants
listed after each `case`, and `else` takes every value no `case` lists.

## The program

```buchar
# `match` compares one value against the constants of each `case`.
for day in range(1, 8):
    match day:
        case 6, 7:
            print(day, "weekend");
        case 3:
            print(day, "midweek");
        else:
            print(day, "workday");
    ::
::

# An arm may be empty: a 0 does nothing, so it is not counted below.
var vowels: int = 0;
var others: int = 0;
for c in "a0bcde0i":
    match c:
        case 'a', 'e', 'i', 'o', 'u':
            vowels += 1;
        case '0':
        else:
            others += 1;
    ::
::
print("vowels:", vowels, "others:", others);

type season = enum[s_winter, s_spring, s_summer, s_autumn];
let now: season = s_autumn;
match now:
    case s_winter:
        print("cold");
    case s_spring, s_autumn:
        print("mild");
    case s_summer:
        print("hot");
::
```

It prints:

```text
1 workday
2 workday
3 midweek
4 workday
5 workday
6 weekend
7 weekend
vowels: 3 others: 3
mild
```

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

## See also

- [If and while](01_if_and_while.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - `match`, `char` and
  enumerations.
