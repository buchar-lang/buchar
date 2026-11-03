<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../starters/08_tree_contract.md","starter":"examples/bglab/08_tree_contract"} -->
# 08 A tree contract

Assignments of arithmetic expressions, and two schemas of the tree they
build. `complete.json` declares every node type and field the grammar uses;
`incomplete.json` forgets `Name` and declares the `op` of `Binary` as a
child. `--ast` checks the tree against either.

## What it shows

- **A schema**: node types, their fields, and whether each holds a value
  (`scalar`) or a node (`child`).
- **A tree that meets its schema**, and **one that breaks it**, each mismatch
  named twice: where in the program the node was built, and which snippet of
  the grammar built it.
- **One report per snippet**: two snippets set `op`, one for `+` and one for
  `*`, so its mismatch is reported once for each.

## The grammar

<!-- example-source {"file":"assign.bg"} -->

## The program

<!-- example-source {"file":"input.txt"} -->

## The tree

```text
bglab parse assign.bg input.txt --flatten
```

<!-- example-console {"file":"results/assign.flat.txt"} -->

<!-- example-figure {"file":"results/assign.svg","caption":"Two assignments and the expressions they hold"} -->

<!-- example-figure {"file":"results/assign.html","caption":"The same tree beside the program"} -->

## The complete schema

<!-- example-source {"file":"complete.json"} -->

```text
bglab parse assign.bg input.txt --ast complete.json
```

The tree meets it, so `bglab` draws the tree and reports nothing:

<!-- example-console {"file":"results/assign.complete.ast.txt","head":"3"} -->

## The incomplete schema

<!-- example-source {"file":"incomplete.json"} -->

```text
bglab parse assign.bg input.txt --ast incomplete.json
```

<!-- example-console {"file":"results/assign.incomplete.ast.txt","from":"input.txt:"} -->

The tree is still drawn above the errors, and the exit code is 4.

## Things to try

- Repair `incomplete.json` one mismatch at a time, parsing after each.
- Run `bglab check assign.bg --ast incomplete.json`, which finds what the
  grammar alone shows, before any program is written.
