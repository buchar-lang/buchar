<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../user/grammar_patterns.md"} -->
# Grammar patterns

A few shapes come back in almost every grammar: a part that may be missing, a
list with separators, a branch that matches nothing, a program checked for
more than one mistake. Each section below is one shape, as a grammar, a
program, and what `bglab` makes of them. [Learn grammars with
`bglab`](../../howto/learn_grammars_with_bglab.md) introduces the notation;
[Grammar language](../reference/grammar_language.md) lists all of it.

One rule runs through every pattern: the parser takes the first branch the
next token can begin, and once a branch has read a token it does not go back.
So a choice is always made from one token, and a pattern is a way of putting
that token where the parser looks.

---

## A part that may be missing

`[ a ]?` matches `a` once or not at all.

<!-- bglab-file {"case":"doc_pattern_optional","file":"returns.bg"} -->

<!-- bglab-file {"case":"doc_pattern_optional","file":"returns.txt"} -->

<!-- bglab-run {"case":"doc_pattern_optional","outcome":"pass"} -->

---

## One or more, with separators

`[ a ]` matches `a` any number of times, none included. For *one or more*,
write the first element and then the loop: `a [ a ]`. With a separator, the
separator opens each pass round the loop:

<!-- bglab-file {"case":"doc_pattern_one_or_more","file":"tuples.bg"} -->

<!-- bglab-file {"case":"doc_pattern_one_or_more","file":"tuples.txt"} -->

<!-- bglab-run {"case":"doc_pattern_one_or_more","outcome":"pass"} -->

The first number is required, so an empty tuple is refused at its `)`:

<!-- bglab-file {"case":"doc_pattern_one_or_more_empty","file":"empty.txt"} -->

<!-- bglab-run {"case":"doc_pattern_one_or_more_empty","outcome":"source-error"} -->

---

## A list in source order

To build a list, keep two cells on the stack while it grows: the first, to
hand back when the list ends, and the last, to append to. The first element
makes one cell and pushes it twice; each later element makes a cell, links it
to the last one, and replaces the last one on the stack; the instructions
after the whole `[ ... ]` drop the last cell.

<!-- bglab-file {"case":"doc_pattern_arguments","file":"call.bg"} -->

<!-- bglab-file {"case":"doc_pattern_arguments","file":"call.txt"} -->

<!-- bglab-run {"case":"doc_pattern_arguments","outcome":"pass"} -->

`--flatten` draws the chain of `Item` cells as the one list `args: [3]`.
The instructions on `',' <argument>` run once per pass round the loop; the
ones after `]` run once, when it ends.

---

## A branch that matches nothing

`empty` is a branch that reads no token. With instructions of its own it
builds a node for the case the program leaves out:

<!-- bglab-file {"case":"doc_pattern_empty","file":"decls.bg"} -->

<!-- bglab-file {"case":"doc_pattern_empty","file":"decls.txt"} -->

<!-- bglab-run {"case":"doc_pattern_empty","outcome":"pass"} -->

`<type>` comes after the name, so the parser reaches it only inside a
declaration. Instructions that run and are then left behind are not undone:
an `empty` branch at the *start* of a rule that a loop tries once more at the
end of the program builds a node nobody asked for.
[When bglab refuses](when_bglab_refuses.md) shows what that looks like.

---

## Keywords and names

A word in quotes in the grammar is a **keyword**: the program's lexer reads
it as that word and never as an identifier, so `$` does not match it.

<!-- bglab-file {"case":"doc_pattern_keyword","file":"return.bg"} -->

<!-- bglab-file {"case":"doc_pattern_keyword","file":"return.txt"} -->

<!-- bglab-run {"case":"doc_pattern_keyword","outcome":"source-error"} -->

By default a keyword matches only in the case the grammar writes it; a
`#lexer identifiersCaseSensitive false` line makes keywords match in any
case, as in [Learn grammars with
`bglab`](../../howto/learn_grammars_with_bglab.md).

---

## A name, an assignment or a call

`x = 1;` and `f();` both begin with an identifier, so a choice between an
`<assignment>` rule and a `<call>` rule cannot be made from one token. Read
the identifier once, then choose from what follows it - **left factoring**.
The starter [04_left_factoring](../starters/04_left_factoring.md) shows the
conflict and its repair; [09_identifier_or_call](../starters/09_identifier_or_call.md)
does the same inside expressions, where a name may or may not be followed by
an argument list.

---

## Precedence

Each level of precedence is one rule, and each rule is made of the next one
down: a sum of products of factors. The deepest rule binds tightest. The
starter [01_arithmetic](../starters/01_arithmetic.md) is the whole pattern,
and [10_tiny_imperative](../starters/10_tiny_imperative.md) adds a level for
comparisons.

---

## More than one mistake in one run

By default the first mistake ends the run:

<!-- bglab-file {"case":"doc_pattern_no_recover","file":"plain.bg"} -->

<!-- bglab-file {"case":"doc_pattern_no_recover","file":"program.txt"} -->

<!-- bglab-run {"case":"doc_pattern_no_recover","outcome":"source-error"} -->

Two words make the parser report every bad statement and carry on.
`recover( ';' )` at the start of a rule marks it as a place to resume: after
a mistake inside it, the parser skips to the next `;`, reads it, and goes on.
`cut` after a statement's first word commits to that statement, so a mistake
after it is reported where it is, rather than as a statement that matches
nothing:

<!-- bglab-file {"case":"doc_pattern_recover","file":"recover.bg"} -->

<!-- bglab-run {"case":"doc_pattern_recover","outcome":"source-error"} -->

The run still exits with 4: a program with mistakes is refused, however many
of them are reported.

---

## A grammar in several files

`#include "file"` reads another grammar file in its place. A rule written once
can then serve several grammars.

<!-- bglab-file {"case":"doc_pattern_include","file":"main.bg"} -->

<!-- bglab-file {"case":"doc_pattern_include","file":"numbers.bg"} -->

<!-- bglab-file {"case":"doc_pattern_include","file":"numbers.txt"} -->

<!-- bglab-run {"case":"doc_pattern_include","outcome":"pass"} -->

The path is relative to the grammar that includes it.

---

## Lines that end statements

By default the lexer skips line ends like any other space. A `#lexer
emitNewline true` line makes each line end a token, and `nl` in the grammar
matches it:

<!-- bglab-file {"case":"doc_pattern_newlines","file":"lines.bg"} -->

<!-- bglab-file {"case":"doc_pattern_newlines","file":"lines.txt"} -->

<!-- bglab-run {"case":"doc_pattern_newlines","outcome":"pass"} -->

Two settings on one line are then refused at the second:

<!-- bglab-file {"case":"doc_pattern_newlines_wrong","file":"wrong.txt"} -->

<!-- bglab-run {"case":"doc_pattern_newlines_wrong","outcome":"source-error"} -->
