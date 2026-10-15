<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# For loops

A `for` loop runs once for each number of a `range` or each element of a
collection; `at` names the element's index, `where` filters the elements, and
`break` and `continue` cut a pass short.

## The program

```buchar
# range(a, b) counts from a up to b - 1; range(b) starts at 0.
var total: int = 0;
for k in range(1, 11):
    total += k;
::
print("1 + ... + 10 =", total);

# A loop over a collection visits its elements in order; `at` names the index.
let primes: array[int, 6] = [2, 3, 5, 7, 11, 13];
for p at i in primes:
    print(i, p);
::

# `where` keeps only the elements its condition accepts.
var odd_sum: int = 0;
for p in primes where p % 2 == 1:
    odd_sum += p;
::
print("sum of the odd primes:", odd_sum);

# `continue` skips to the next element and `break` leaves the loop.
for n in range(20):
    if n % 3 != 0:
        continue;
    ::
    if n > 10:
        break;
    ::
    print("multiple of 3:", n);
::
```

It prints:

```text
1 + ... + 10 = 55
0 2
1 3
2 5
3 7
4 11
5 13
sum of the odd primes: 39
multiple of 3: 0
multiple of 3: 3
multiple of 3: 6
multiple of 3: 9
```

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

## See also

- [If and while](01_if_and_while.md)
- [Lists and sets](../09_collections/02_lists_and_sets.md) - more collections
  to loop over.
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - control flow in full.
