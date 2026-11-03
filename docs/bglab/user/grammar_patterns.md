<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

`returns.bg`:

```text
<start> = <return> [ <return> ] ;

<return> = 'return' [ # ]? ';' ;
```

`returns.txt`:

```text
return 1;
return;
```

```text
$ bglab parse returns.bg returns.txt
returns.txt: syntax OK
```

---

## One or more, with separators

`[ a ]` matches `a` any number of times, none included. For *one or more*,
write the first element and then the loop: `a [ a ]`. With a separator, the
separator opens each pass round the loop:

`tuples.bg`:

```text
<start> = <tuple> [ <tuple> ] ;

<tuple> = '(' # [ ',' # ] ')' ;
```

`tuples.txt`:

```text
(1) (1, 2) (1, 2, 3)
```

```text
$ bglab parse tuples.bg tuples.txt
tuples.txt: syntax OK
```

The first number is required, so an empty tuple is refused at its `)`:

`empty.txt`:

```text
(1) ()
```

```text
$ bglab parse tuples.bg empty.txt
empty.txt:1:6: error: Unexpected token. Expected <number>, got ')'. While matching rule: tuple.
(1) ()
-----^
  got token: id=2002, lexeme=')'
```

---

## A list in source order

To build a list, keep two cells on the stack while it grows: the first, to
hand back when the list ends, and the last, to append to. The first element
makes one cell and pushes it twice; each later element makes a cell, links it
to the last one, and replaces the last one on the stack; the instructions
after the whole `[ ... ]` drop the last cell.

`call.bg`:

```text
<start> =
    $ : {
        CREATE RA Call;
        SETA NAME $;
        PUSH RA
    }
    '(' <arguments> ')' : {
        POP RB;
        POP RA;
        SETNODEA ARGS RB;
        PUSH RA
    }
    ;

<arguments> =
    <argument> : {
        POP RA;
        CREATE RB Item;
        SETNODEB ITEM RA;
        PUSH RB;
        DUP
    }
    [
        ',' <argument> : {
            POP RA;
            POP RB;
            POP RC;
            CREATE RD Item;
            SETNODED ITEM RA;
            SETNODEB NEXT RD;
            PUSH RC;
            PUSH RD
        }
    ]
    : {
        POP RD
    }
    ;

<argument> =
    # : {
        CREATE RA Number;
        SETA VALUE #;
        PUSH RA
    }
    ;
```

`call.txt`:

```text
max(3, 1, 4)
```

```text
$ bglab parse call.bg call.txt --flatten
Call  TK_IDENTIFIER  1:1
├─ name = "max"
└─ args: [3]
   ├─ Number  TK_NUMBER  1:5
   │  └─ value = "3"
   ├─ Number  TK_NUMBER  1:8
   │  └─ value = "1"
   └─ Number  TK_NUMBER  1:11
      └─ value = "4"
```

`--flatten` draws the chain of `Item` cells as the one list `args: [3]`.
The instructions on `',' <argument>` run once per pass round the loop; the
ones after `]` run once, when it ends.

---

## A branch that matches nothing

`empty` is a branch that reads no token. With instructions of its own it
builds a node for the case the program leaves out:

`decls.bg`:

```text
<start> =
    <decl> : {
        POP RA;
        CREATE RB Item;
        SETNODEB ITEM RA;
        PUSH RB;
        DUP
    }
    [
        <decl> : {
            POP RA;
            POP RB;
            POP RC;
            CREATE RD Item;
            SETNODED ITEM RA;
            SETNODEB NEXT RD;
            PUSH RC;
            PUSH RD
        }
    ]
    : {
        POP RD
    }
    ;

<decl> =
    $ : {
        CREATE RA Decl;
        SETA NAME $;
        PUSH RA
    }
    <type> : {
        POP RB;
        POP RA;
        SETNODEA TYPE RB;
        PUSH RA
    }
    ';'
    ;

<type> =
    ':' $ : { CREATE RA Type; SETA NAME $; PUSH RA }
    ,
    empty : { CREATE RA Inferred; PUSH RA }
    ;
```

`decls.txt`:

```text
x: int;
y;
z: text;
```

```text
$ bglab parse decls.bg decls.txt --flatten
Item  TK_IDENTIFIER  2:1
└─ items: [3]
   ├─ Decl  TK_IDENTIFIER  1:1
   │  ├─ name = "x"
   │  └─ type: Type  TK_IDENTIFIER  1:4
   │     └─ name = "int"
   ├─ Decl  TK_IDENTIFIER  2:1
   │  ├─ name = "y"
   │  └─ type: Inferred  TOK_SEMI  2:2
   └─ Decl  TK_IDENTIFIER  3:1
      ├─ name = "z"
      └─ type: Type  TK_IDENTIFIER  3:4
         └─ name = "text"
```

`<type>` comes after the name, so the parser reaches it only inside a
declaration. Instructions that run and are then left behind are not undone:
an `empty` branch at the *start* of a rule that a loop tries once more at the
end of the program builds a node nobody asked for.
[When bglab refuses](when_bglab_refuses.md) shows what that looks like.

---

## Keywords and names

A word in quotes in the grammar is a **keyword**: the program's lexer reads
it as that word and never as an identifier, so `$` does not match it.

`return.bg`:

```text
<start> = 'return' $ ';' ;
```

`return.txt`:

```text
return return;
```

```text
$ bglab parse return.bg return.txt
return.txt:1:8: error: 'return' is a keyword and cannot be used as a name.
return return;
-------^~~~~~
```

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

`plain.bg`:

```text
<start> = <statement> [ <statement> ] ;

<statement> =
    'let' $ '=' # ';'
    ,
    'print' $ ';'
    ;
```

`program.txt`:

```text
let x = 1;
let = 2;
print x;
print 3;
let y = 4;
```

```text
$ bglab parse plain.bg program.txt
program.txt:2:5: error: Unexpected token. Expected <identifier>, got '='. While matching rule: statement.
let = 2;
----^
  got token: id=2001, lexeme='='
```

Two words make the parser report every bad statement and carry on.
`recover( ';' )` at the start of a rule marks it as a place to resume: after
a mistake inside it, the parser skips to the next `;`, reads it, and goes on.
`cut` after a statement's first word commits to that statement, so a mistake
after it is reported where it is, rather than as a statement that matches
nothing:

`recover.bg`:

```text
<start> = <statement> [ <statement> ] ;

<statement> = recover( ';' ) <body> ;

<body> =
    'let' cut $ '=' # ';'
    ,
    'print' cut $ ';'
    ;
```

```text
$ bglab parse recover.bg program.txt
program.txt:2:5: error: Unexpected token. Expected <identifier>, got '='. While matching rule: body.
let = 2;
----^
program.txt:4:7: error: Unexpected token. Expected <identifier>, got '3'. While matching rule: body.
print 3;
------^
```

The run still exits with 4: a program with mistakes is refused, however many
of them are reported.

---

## A grammar in several files

`#include "file"` reads another grammar file in its place. A rule written once
can then serve several grammars.

`main.bg`:

```text
#include "numbers.bg"

<start> =
    <number> : {
        POP RA;
        CREATE RB Item;
        SETNODEB ITEM RA;
        PUSH RB;
        DUP
    }
    [
        ',' <number> : {
            POP RA;
            POP RB;
            POP RC;
            CREATE RD Item;
            SETNODED ITEM RA;
            SETNODEB NEXT RD;
            PUSH RC;
            PUSH RD
        }
    ]
    : {
        POP RD
    }
    ;
```

`numbers.bg`:

```text
<number> =
    # : {
        CREATE RA Number;
        SETA VALUE #;
        PUSH RA
    }
    ;
```

`numbers.txt`:

```text
1, 2, 3
```

```text
$ bglab parse main.bg numbers.txt --flatten
Item  TOK_COMMA  1:2
└─ items: [3]
   ├─ Number  TK_NUMBER  1:1
   │  └─ value = "1"
   ├─ Number  TK_NUMBER  1:4
   │  └─ value = "2"
   └─ Number  TK_NUMBER  1:7
      └─ value = "3"
```

The path is relative to the grammar that includes it.

---

## Lines that end statements

By default the lexer skips line ends like any other space. A `#lexer
emitNewline true` line makes each line end a token, and `nl` in the grammar
matches it:

`lines.bg`:

```text
#lexer emitNewline true

<start> = <line> [ <line> ] ;

<line> = $ '=' # nl ;
```

`lines.txt`:

```text
width = 3
height = 4
```

```text
$ bglab parse lines.bg lines.txt
lines.txt: syntax OK
```

Two settings on one line are then refused at the second:

`wrong.txt`:

```text
width = 3 height = 4
```

```text
$ bglab parse lines.bg wrong.txt
wrong.txt:1:11: error: Unexpected token. Expected <newline>, got 'height'. While matching rule: line.
width = 3 height = 4
----------^~~~~~
  got token: id=10, lexeme='height'
```
