<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../starters/07_own_lexer.md","starter":"examples/bglab/07_own_lexer"} -->
# 07 A lexer of its own

A Pascal-like program: `PROGRAM`, `BEGIN`, `End` in any case, strings in
single quotes, comments in braces and in `(* *)`. `bglab` reads programs the
way C does unless the grammar says otherwise, and `#lexer` lines are how it
says so.

## What it shows

- **Keywords in any case**: `identifiersCaseSensitive false`.
- **A string delimiter of its own**: `'...'`, which `@` then matches.
- **Two kinds of comment**, one of which may nest.
- **Separators between statements**: `;` stands between statements, so the
  last one needs none.

## The grammar

<!-- example-source {"file":"pascal.bg"} -->

The delimiter lines replace the default list as a whole, so `"..."` strings
and `//` comments do not exist for this program.

## The lexer that results

```text
bglab check pascal.bg
```

<!-- example-console {"file":"results/pascal.check.txt"} -->

## The program

<!-- example-source {"file":"input.txt"} -->

## The tree

```text
bglab parse pascal.bg input.txt --flatten
```

<!-- example-console {"file":"results/pascal.flat.txt"} -->

The comments are gone before the parser starts, and `PROGRAM`, `WriteLn` and
`End` matched keywords the grammar writes in lower case.

<!-- example-figure {"file":"results/pascal.svg","caption":"The Pascal-like program as a tree"} -->

<!-- example-figure {"file":"results/pascal.html","caption":"The same tree beside the program"} -->

## Things to try

- Make the lexer emit line ends and end each statement with `nl` instead of
  `;`, as a BASIC would.
- Add `//` comments with a third delimiter line.
