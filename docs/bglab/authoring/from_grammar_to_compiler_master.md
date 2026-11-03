<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../technology/from_grammar_to_compiler.md"} -->
# From grammar to compiler

The grammar language `bglab` reads is the one real compilers are built from.
BUCLE is a compiler chassis that carries three languages: BUCHAR, a language
for scientific computing, PASCALLI, a Pascal-inspired language, and BUBAS, a
BASIC. None of them has a hand-written parser. Each describes its syntax in
`.bg` grammars, with the same rules, placeholders, `predict!`, `#lexer` lines
and tree-building snippets as the grammars on these pages, and the chassis
builds the front end - the part of a compiler that turns source text into a
syntax tree - from that description.

`bglab` is that front end on its own. This page says what comes after the
tree in a compiler, and which parts of `bglab` a compiler shares.

---

## One grammar, two parsers

The chassis turns one grammar into two parsers:

* an **interpreting parser**, which reads the grammar when it starts, so a
  change to the grammar takes effect on the next run. `bglab` is this parser.
* a **generated parser**, source code written from the grammar and compiled
  into the compiler. A released compiler runs this one.

Both follow the same algorithm, run the same snippets on the same stack
machine, and build the same tree. The compilers' own tests parse every test
program with both and fail if the two disagree in a token, a node or a
diagnostic. A grammar that works in `bglab` therefore works the same once it
is compiled in.

---

## The tree's contract

A compiler's later stages read the tree, so a language states what the tree
may hold in an AST description: every node type, its fields, and whether each
field holds a value or a node. The chassis generates the compiler's node
classes from that description. `bglab --ast` reads the same file and checks a
tree against it, so a grammar's author learns that a snippet sets a field the
compiler has no place for before the compiler is built.

The schemas on these pages are that file with only the keys `bglab` reads;
[the command reference](../../cli/bglab.md) lists them.

---

## After the tree

A syntax tree records what the program says, in the shape it was written. It
does not record what it means. A compiler goes on from the tree in stages,
none of which `bglab` has:

1. **Semantic analysis** checks what the grammar cannot: that every name is
   declared, that the types of an operation fit, that a function is called
   with the arguments it takes. It reports those mistakes at the place in the
   program the tree's tokens record.
2. **Lowering** turns the checked tree into a simpler program of explicit
   steps, an intermediate representation shared by every language on the
   chassis.
3. **Code generation** turns that into machine code, through LLVM, and links
   an executable.

This is why a grammar holds only syntax and tree building: there is no
instruction for meaning. A grammar can make `x + 1` a node with an operator
and two operands; whether `x` exists is the next stage's question.

---

## One lexer for every language

Before parsing, the lexer cuts the source into tokens. One lexer serves every
language on the chassis and the grammars themselves; a language configures it
rather than writing its own, and `#lexer` lines are that configuration. A
compiler built from a grammar reads its `#lexer` lines too, so the tokens
`bglab` shows are the tokens the compiler sees.

Three rules hold in every configuration:

- **Punctuation matches longest first**, so `:=` is one token, never `:`
  followed by `=`.
- **Keywords match whole words**, so a keyword never matches the start of a
  longer name: `letter` is a name, not `let` followed by `ter`.
- **Block comments may nest** where the configuration says so, so code that
  already holds a comment can itself be commented out.

---

## See also

* [Grammar language](../reference/grammar_language.md) - every element a grammar may hold
* [Tree-building instructions](../reference/tree_instructions.md) - the stack machine the snippets run on
