<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../starters/10_tiny_imperative.md","starter":"examples/bglab/10_tiny_imperative"} -->
# 10 A tiny imperative language

A small whole language: variables, assignment, printing, `while` loops and
`if` conditions over integer expressions with comparison. Everything the
earlier starters show comes together here.

## What it shows

- **Statements chosen by `predict`**, each by its first token: `var`, a name,
  `print`, `while`, `if`.
- **Plain `predict` where a list may end**: the statement loops try once more
  at the end of a block and of the program.
- **Blocks in braces**, which hold a list of statements and keep `else`
  unambiguous.
- **Three levels of precedence**: comparison, sum, product.

## The grammar

<!-- example-source {"file":"tiny.bg"} -->

## The program

<!-- example-source {"file":"input.txt"} -->

## The tree

```text
bglab parse tiny.bg input.txt --flatten
```

<!-- example-console {"file":"results/tiny.flat.txt"} -->

<!-- example-figure {"file":"results/tiny.svg","caption":"The whole program as one tree"} -->

<!-- example-figure {"file":"results/tiny.html","caption":"The same tree beside the program; fold a block to read the rest"} -->

## The grammar report

<!-- example-console {"file":"results/tiny.sets.txt","from":"LL(1):"} -->

## Things to try

- Add `else if` without braces between the two keywords, and read what the
  grammar report says about it.
- Add functions, `fn name(a, b) { ... }`, and a `return` statement.
