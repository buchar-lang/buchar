<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../starters/02_statements.md","starter":"examples/bglab/02_statements"} -->
# 02 Statements

A program as a list of statements: `let` a name be an expression, and
`print` an expression. The list is built as a chain of cells, the shape every
list in a syntax tree takes here.

## What it shows

- **A list as a chain.** Each `Item` cell holds one statement in `item` and
  the rest of the list in `next`.
- **Two cells on the stack** while the list grows: the first, handed back at
  the end, and the last, appended to.
- **A root that wraps the list**: `Program`, created after the last statement.
- **`--flatten`**, which draws the chain as one list.

## The grammar

<!-- example-source {"file":"statements.bg"} -->

## The program

<!-- example-source {"file":"input.txt"} -->

## The tree

```text
bglab parse statements.bg input.txt --flatten
```

<!-- example-console {"file":"results/statements.flat.txt"} -->

Without `--flatten` the same tree shows its cells, each `next` one level
deeper than the last:

<!-- example-console {"file":"results/statements.parse.txt","head":"12"} -->

<!-- example-figure {"file":"results/statements.svg","caption":"The statements of the program as one flattened list"} -->

<!-- example-figure {"file":"results/statements.html","caption":"The same tree beside the program"} -->

## Things to try

- Add an `if` statement whose body is one statement.
- Add a statement that is an expression alone, such as `area;`, and read
  what `bglab check statements.bg --sets` says about the choice it adds.
