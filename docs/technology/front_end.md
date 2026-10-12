<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# The front end

BUCHAR is built on BUCLE, a compiler chassis that also carries two smaller
languages: PASCALLI, a Pascal-inspired language, and BUBAS, a TinyBASIC-inspired
BASIC with a ZX Spectrum flavour. The front end is the part of BUCLE that turns
source text into a syntax tree. A language does not implement it. The language
describes its syntax in a grammar file, and the chassis does the rest.

## One grammar, two parsers

A language's syntax is written in the BUCLE Grammar Language, BGL. A BGL
grammar holds two things: the syntax, as rules, and the construction of the
syntax tree, as short actions attached to the rules. It holds no semantics.
The grammar is context-free, so rules such as "this name must be declared" or
"these two quantities must have the same dimension" belong to the semantic
layer, which is described separately.

One grammar becomes two parsers:

- an **interpreting parser**, which loads the grammar at run time and walks
  it;
- a **generated parser**, C++ code written from the grammar and compiled into
  the compiler.

Both follow the same algorithm, and both build the tree by running the same
compiled actions. The part that decides which branch to take on a given token
is one piece of code, shared by the interpreting parser and the generator. The
rest of each parser is written twice and kept in step by the test suite, which
fails if the two disagree on any test program.

The interpreting parser is what a language author works with: a grammar edit
takes effect on the next run, with no rebuild. The generated parser is what a
released compiler runs.

## Recursive descent, with checked prediction

Each grammar rule becomes a recursive-descent procedure. Where a rule offers
alternatives, the parser tries them in order, and when one fails, it
backtracks to the next. This backtracking is local: tokens are never given
back once consumed, so a grammar is written so that its alternatives part
company on their first tokens. Nothing is memoised.

A fork marked `predict` is dispatched instead of tried. The parser looks at one
token and jumps straight to the only alternative that can start with it. This
is LL(1) prediction, and it rests on FIRST sets - the set of tokens each
alternative can begin with - which are computed by iterating over the grammar's
rule graph until nothing changes. A `predict` fork is accepted only if its
alternatives' FIRST sets are pairwise disjoint and at most one alternative can
match nothing. A fork that fails the test is rejected: the generated parser
does not compile, and the interpreting parser refuses the fork when it reaches
it.

Prediction does not change the language a grammar accepts. It makes correct
input parse without trial and error, and it makes errors land where they
belong.

## Syntax errors on the right line

Three grammar markers shape what a syntax error says.

- **`cut`** commits a rule. After a `cut`, a mismatch is an error at that
  point, not a reason to try another alternative. Placed after the token that
  identifies a construct, it turns "something is wrong at the end of the file"
  into "this declaration is missing its value".
- **`predict!`** is a `predict` that must match. A token that starts none of
  its alternatives is an error listing the tokens that would have.
- **`recover`** marks a recovery point. When an error occurs below it, the
  parser reports it, skips to a separator such as `;`, and carries on, so a
  single compile can report several syntax errors.

When several alternatives fail, the error reported is the one furthest into
the input, and an error pinned by a `cut` is never replaced. Messages name
what was expected, here with the list shortened:

```text
main.bu:10:12: error: Unexpected token. Expected one of { <identifier>, '(',
'bool', 'int', 'float', ... }, got ')'. While matching rule: type_expr.
    let y: ) = 0;
-----------^
```

A parse reports at most twenty errors, and any error fails the parse. Today
only BUCHAR's grammar uses `recover`, at statement boundaries.

## The tree is built by a small machine

The actions attached to grammar rules are written in AST Assembler, a small
instruction language, and executed by the AST Computer, a stack machine with:

- four registers, `RA` to `RD`, each holding a handle to a node;
- a stack of node handles;
- an arena that owns every node it creates until the node is attached to a
  parent.

Its instructions create a node of a named type, set a node's text fields,
attach one node to another as a child, record the token just matched, and
move handles between the registers and the stack. The machine knows nothing else, which is why a grammar cannot
carry semantics: there is no instruction for it.

Because a node is always owned - by the arena or by its parent - and the
registers and the stack only refer to it, a branch that fails halfway or an
error the parser recovers from leaves nothing to clean up. The partial tree is
simply dropped.

Action code is compiled once. The interpreting parser runs it from the
grammar, and the generated parser carries the same instructions as constant
tables, so both run the same tree-building code through one executor. The
generated parser leaves out the machine's tracing instructions.

## One lexer engine for everything

A single lexer engine, configured by a specification rather than written per
language, reads every language's sources and the grammar files too. A
specification states the terminals, the comment and string delimiters, and
which features are on:

- **Operators match longest first**, so `<=` is never read as `<` followed by
  `=`.
- **Keywords match whole words**, through the identifier path, so a keyword
  never matches the start of a longer name.
- **Comments may nest**, per delimiter. BUCHAR's block comments do.
- **`#include` works where a language enables it**, with cycle detection.
  Grammar files, PASCALLI and BUBAS use it. BUCHAR does not, because `#`
  starts a comment there.

## Parity is a discipline

Every language therefore has two front ends, and the same holds further down:
the semantic passes and the lowering a language describes in JSON also run in
an interpreted and a generated form. The
compiler's test suite treats agreement between them as a requirement:

- **No expected output is accepted until both pipelines produce it.** Recording
  a test's expected result runs the interpreted and the generated pipeline,
  and refuses to record anything if they differ.
- **What is compared.** Front-end tests compare exit status, tokens, the
  syntax tree and diagnostics. Compile tests compare diagnostics, the
  program's exit status and its output. A deeper mode also compares the
  semantic tables, BIR and LLVM IR.
- **Generation is idempotent.** Running the generator twice gives
  byte-identical output.
