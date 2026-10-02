<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/symbolic/06_compile_time_table.md","example":"examples/buchar/symbolic/06_compile_time_table"} -->
# A table of binomial coefficients built by the compiler

A row of binomial coefficients is computed, checked and stored entirely by the
compiler, and the finished program uses it as if someone had typed the numbers
in. The executable contains seven integers - 1, 6, 15, 20, 15, 6, 1 - as an
initialised array: no factorials computed at run time, no loop filling the
table, no startup cost before the first use.

## What it demonstrates

- `{...}` listings and `@table`, which builds one from an index range.
- `@product` and `@sum` over an index range.
- `@length` and `@part`, which ask a listing about itself.
- `@select`, a lazy compile-time choice: only the branch it chooses is
  evaluated.
- A listing materialised into a run-time `array[int, 7]`.

## Building the row

```text
C(n, k) = n! / (k! (n - k)!)
```

`0!` to `6!` are exact integers, `@product[i = 1..k](i)`. An empty range for
`k = 0` is refused, so `@select(k == 0, 1, ...)` supplies the 1 - and because
`@select` evaluates only the branch it chooses, the empty product is never
formed at all.

The factorials are integers on purpose. The compact running product
`C(n, k) = product of (n - k + i) / i` over floats gives
`{1, 6, 15, 20, 15, 6.000000000000001, 1}` for this row: no single ratio is
exact and the errors do not all cancel. Over integers every division divides
evenly. The listing machinery does not choose between the two - the types in the
expression do.

## The checks

```text
sum over k of C(n, k)          = 2^n          64 for n = 6
C(n, k)                        = C(n, n - k)
sum over k of (-1)^k C(n, k)   = 0
(1 + x)^6                      = sum over k of C(6, k) x^k
```

The last is measured at run time: the expansion evaluated from the array against
`(1 + x)^6` computed directly. Agreement is what proves the array is the table
it claims to be rather than seven plausible numbers.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

The row sum appears twice on purpose: once as `@sum`, folded by the compiler,
and once accumulated by the program from the array at run time. Two different
machines agree on one identity, and the second would notice if the array had
dropped or reordered an element.

Every difference in the seven-point table is exactly zero. Both routes are exact
there because every value involved - `0.015625 = 2^-6`, 11.390625, 244.140625 -
is a dyadic rational a double represents exactly.

The fine grid shows what happens otherwise, and it is not the table's fault. Away
from `x = -1` the two agree to the last bit or two. Next to `x = -1` the sum adds
terms of size 20 to reach `(0.01)^6 = 1e-12`, so the rounding of each term is a
large fraction of the answer: 4.5e-3 relative at `x = -1.01`. Any expanded form
of a polynomial loses relative accuracy next to a multiple root, and the
factored form is the one to evaluate there.

## Results

<!-- example-figure {"file":"results/main.table.svg","caption":"The row C(6, k) as bars, each labelled with the integer the array holds."} -->

<!-- example-figure {"file":"results/main.expansion.svg","caption":"The polynomial built from the table as markers on the direct power (1 + x)^6, dashed, across -2 to 1 on a decade axis."} -->

<!-- example-figure {"file":"results/main.difference.svg","caption":"Their relative difference on a decade axis: rounding everywhere, and large only next to the root at x = -1."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
