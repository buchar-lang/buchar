<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../starters/01_arithmetic.md","starter":"examples/bglab/01_arithmetic"} -->
# 01 Arithmetic

Sums, differences, products and quotients of numbers and names, with a unary
minus and brackets. The grammar is the classic one for expressions: one rule
per level of precedence, and a loop at each level for associativity.

## What it shows

- **Precedence from nesting.** An `<expr>` is `<term>`s joined by `+` and `-`,
  and a `<term>` is `<unary>`s joined by `*` and `/`, so a product is complete
  before a sum takes it as an operand.
- **Left associativity from a loop.** Each pass round `[ <add> ]` pops the tree
  built so far as its left operand, so `8 - 3 - 2` is `(8 - 3) - 2`.
- **A prefix operator** that binds tightest of all and may repeat.
- **Brackets that build no node**: they only decide which operator applies
  first.

## The grammar

<!-- example-source {"file":"arithmetic.bg"} -->

## The program

<!-- example-source {"file":"input.txt"} -->

## The tree

In the starter's folder:

```text
bglab parse arithmetic.bg input.txt
```

<!-- example-console {"file":"results/arithmetic.parse.txt"} -->

The root is the second `-`: its left operand is `8 - 3`, and its right operand
the whole quotient `2 * -x / (1 + y)`. The `Negate` node holds only `x`,
because the minus binds tighter than `*`.

<!-- example-figure {"file":"results/arithmetic.svg","caption":"The tree of 8 - 3 - 2 * -x / (1 + y), drawn by bglab"} -->

<!-- example-figure {"file":"results/arithmetic.html","caption":"The same tree beside the program; click a node to see its text"} -->

## The grammar report

`bglab check arithmetic.bg --sets` finds every fork LL(1): each choice is
made from one token.

<!-- example-console {"file":"results/arithmetic.sets.txt","from":"LL(1):"} -->

## Things to try

- Add `%` beside `*` and `/`, with an alternative of its own in `<multiply>`.
- Add a power operator `^` that binds tighter than `*` and groups to the
  right, so that `2 ^ 3 ^ 2` is `2 ^ (3 ^ 2)`: a rule between `<unary>` and
  `<primary>` that calls itself for its right operand instead of looping.
