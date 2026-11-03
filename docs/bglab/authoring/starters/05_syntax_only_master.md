<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../starters/05_syntax_only.md","starter":"examples/bglab/05_syntax_only"} -->
# 05 Syntax only

A small turtle language - move forward, turn, lift or lower the pen, repeat a
block - and a grammar with no snippets at all. It says whether a program is
well formed and builds no tree. Every grammar can start like this; the
snippets that build a tree can come one rule at a time.

## What it shows

- **A syntax check**: a grammar without snippets, and `syntax OK`.
- **Recursion through a block**: `repeat` holds commands, and a command may be
  another `repeat`.
- **Keywords** the grammar quotes: `forward`, `turn`, `pen`, `up`, `down` and
  `repeat`.

## The grammar

<!-- example-source {"file":"turtle.bg"} -->

## The program

<!-- example-source {"file":"input.txt"} -->

## The check

```text
bglab parse turtle.bg input.txt
```

<!-- example-console {"file":"results/turtle.parse.txt"} -->

`bglab check` says that the grammar builds no tree:

<!-- example-console {"file":"results/turtle.check.txt","head":"4"} -->

## The grammar report

The block's loop is a fork: another command, or the `]` that closes the
block. Its two branches begin with different tokens, so it is LL(1).

<!-- example-console {"file":"results/turtle.sets.txt","from":"Forks:"} -->

## Things to try

- Give `<command>` snippets that build a node per command, one alternative at
  a time, and watch the tree grow.
- Allow `repeat` blocks to be empty, `repeat 3 [ ]`, and check that the fork
  is still LL(1).
