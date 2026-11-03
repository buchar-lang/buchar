<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../starters/09_identifier_or_call.md","starter":"examples/bglab/09_identifier_or_call"} -->
# 09 Identifier or call

A name, an assignment to it, or a call of it: all three begin with an
identifier. This grammar reads the identifier once and chooses from the token
after it, both in a statement and in an expression, so every choice is made
from one token.

## What it shows

- **Left factoring in a statement**: after the name, `=` makes an assignment
  and `(` a call, chosen by `predict!`.
- **Left factoring in an expression**: a name followed by `(` is a call, and
  without it a name, through an optional part after the shared identifier.
- **A node adopted by the one after it**: the `Name` read first becomes the
  `target` of an `Assign` or the `callee` of a `Call`.
- **Arguments as a list** separated by commas.

## The grammar

<!-- example-source {"file":"calls.bg"} -->

## The program

<!-- example-source {"file":"input.txt"} -->

## The tree

```text
bglab parse calls.bg input.txt --flatten
```

<!-- example-console {"file":"results/calls.flat.txt"} -->

<!-- example-figure {"file":"results/calls.svg","caption":"Assignments and calls, each built around the name read first"} -->

<!-- example-figure {"file":"results/calls.html","caption":"The same tree beside the program"} -->

## The grammar report

<!-- example-console {"file":"results/calls.sets.txt","from":"<primary> at"} -->

The optional argument list is a fork between `(` and whatever can follow a
`<primary>`, and `(` is not among them, so it is LL(1).

## Things to try

- Allow a call with no arguments, `reset();`.
- Allow a call to be called, `f(1)(2)`, by repeating the argument list
  instead of taking it once.
