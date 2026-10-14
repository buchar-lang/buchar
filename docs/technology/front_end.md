<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# The front end

BUCHAR is built on BUCLE, a compiler chassis that also carries two smaller
languages: PASCALLI, a Pascal-inspired language, and BUBAS, a TinyBASIC-inspired
BASIC with a ZX Spectrum flavour. The front end is the part of the compiler
that reads source text and turns it into a syntax tree - a structured picture
of the program, in the shape the programmer wrote it. No language writes its
own front end. Each one describes its syntax in a grammar, and the chassis
builds the front end from that description.

## One grammar, two parsers

A grammar holds two things: the syntax rules, and instructions for building the
syntax tree as each rule matches. It holds no meaning. Whether a name has been
declared, or whether two quantities have the same dimension, is decided later,
by the semantic layer.

The chassis turns one grammar into two parsers:

- an **interpreting parser**, which reads the grammar when the compiler starts,
  so a change to the grammar takes effect on the next run, with no rebuild;
- a **generated parser**, C++ code written from the grammar and compiled into
  the compiler.

Language development uses the first; the released compiler runs the second.
Both follow the same algorithm and build the tree with the same instructions,
and the compiler's test suite fails if they ever disagree on a test program.

## Recursive descent, with checked prediction

The parser is recursive descent: each grammar rule becomes a procedure that
calls the procedures of the rules inside it. Where a rule offers alternatives,
the parser can try them in order and fall back to the next when one fails.

Where the grammar asks for it, the parser does not try at all. It looks at the
next token and goes straight to the only alternative that can begin with it.
This is LL(1) prediction. It is safe only if no two alternatives can begin with
the same token, so the chassis computes the set of tokens each alternative can
start with and refuses a choice in which two of those sets overlap. The
released compiler could not have been built from a grammar with such a choice,
so the parser never has to guess.

Prediction does not change which programs are accepted. It makes a correct
program parse without trial and error, and it makes a mistake get reported
where it is.

## Syntax errors on the right line

A parser that tries alternatives tends to report an error where it gave up -
often far from the mistake, sometimes at the end of the file. BUCHAR's grammar
prevents that. Once the parser has seen enough to know what a construct is, say
`let` and a name, it commits to it, and a later mismatch is reported right
there: this declaration is missing its type, not something further on is wrong.

A message names what would have been accepted, here with the list shortened:

```text
main.bu:10:12: error: Unexpected token. Expected one of { <identifier>, '(',
'bool', 'int', 'float', ... }, got ')'. While matching rule: type_expr.
    let y: ) = 0;
-----------^
```

Inside a body - of a function, a branch or a loop - the parser skips past a
broken statement to the next one and carries on, so one compile can report
several syntax errors rather than only the first. It reports at most twenty.
Any syntax error stops the compile before the program's meaning is checked.

## Building the tree

The tree-building instructions attached to the grammar run on a small stack
machine inside the compiler. It can create a node, give it text, attach it to
another node, and record the token just read - and nothing else. A grammar
therefore cannot carry meaning even by accident: there is no instruction for
it.

Every node is owned by exactly one thing at a time, the machine or its parent
node. When an alternative fails halfway, or the parser recovers from an error,
the half-built part of the tree is simply dropped, and nothing has to be
cleaned up.

## One lexer for every language

Before parsing, the lexer splits the source into tokens: names, numbers,
operators, strings. One lexer serves every language on the chassis and the
grammars themselves; a language configures it rather than writing its own. The
rules a BUCHAR programmer meets are these:

- **Operators match longest first**, so `<=` is never read as `<` followed by
  `=`.
- **Keywords match whole words**, so a keyword never matches the start of a
  longer name: `letter` is a name, not `let` followed by `ter`.
- **Block comments nest**, so a block of code that already contains a comment
  can itself be commented out.

## Parity is a discipline

Every language therefore has two front ends, and the same holds further down:
the semantic checks and the lowering also run in an interpreted and a
generated form. The compiler's test suite treats agreement between the two as
a requirement:

- **No expected result is accepted until both forms produce it.** Recording a
  test's expected result runs both, and records nothing if they differ.
- **What is compared** is what a user could observe - tokens, the syntax tree,
  diagnostics, the program's output and its exit status - and, in a deeper
  mode, the compiler's intermediate results as well.
- **Generation is repeatable.** Running the generator twice gives
  byte-identical code.
