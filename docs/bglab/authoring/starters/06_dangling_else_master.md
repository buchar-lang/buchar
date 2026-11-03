<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../starters/06_dangling_else.md","starter":"examples/bglab/06_dangling_else"} -->
# 06 The dangling else

`if a then if b then go x else go y` reads two ways: the `else` belongs to the
inner `if`, or to the outer one. The grammar that allows both readings is not
LL(1), and only FOLLOW sets show it.

## What it shows

- **A conflict FIRST sets miss.** The optional `else` part is a fork between
  entering the bracket and leaving it. Leaving it matches nothing, so what it
  begins with is whatever can follow `<statement>` - and that includes
  `else`.
- **How the parser resolves it**: it takes the first branch the next token
  begins, so an `else` always joins the nearest `if`. Most languages state
  that rule in words.
- **An optional child**: an `If` node has an `else` field only when the
  program has one.

## The grammar

<!-- example-source {"file":"if_else.bg"} -->

## The program

<!-- example-source {"file":"input.txt"} -->

## The tree

```text
bglab parse if_else.bg input.txt
```

<!-- example-console {"file":"results/if_else.parse.txt"} -->

The `else` belongs to the inner `if`, the one testing `raining`, whatever the
indentation suggests.

<!-- example-figure {"file":"results/if_else.svg","caption":"The else joins the nearest if"} -->

<!-- example-figure {"file":"results/if_else.html","caption":"The same tree beside the program"} -->

## The grammar report

```text
bglab check if_else.bg --sets
```

<!-- example-console {"file":"results/if_else.sets.txt","from":"Rules:"} -->

Branch 2 of the second fork is the way out of `[ 'else' <statement> ]?`. It
reads nothing, so it begins with FOLLOW of `<statement>`, and `else` is in
that set because a statement can stand right before the `else` of an
enclosing `if`.

## Things to try

- End every `if` with `end`, so that each `if` closes before an outer `else`
  can come, and check the report again.
- Give the language braces around each branch, as the starter
  [10_tiny_imperative](10_tiny_imperative.md) does.
