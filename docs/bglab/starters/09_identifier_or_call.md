<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

`calls.bg`:

```text
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// bglab-sample: input.txt

// A name, an assignment to it, or a call of it: all three begin with an
// identifier. Read once, the identifier is followed by what tells them
// apart - '=' or '(' in a statement, '(' or anything else in an
// expression - so every choice is made from one token.

<start> =
    <statement> : {
        POP RA;
        CREATE RB Item;
        SETNODEB ITEM RA;
        PUSH RB;
        DUP
    }
    [
        <statement> : {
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

<statement> =
    $ : {
        CREATE RA Name;
        SETA NAME $;
        PUSH RA
    }
    <after_name> ';'
    ;

<after_name> =
    predict!
    '=' <expr> : {
        POP RB;
        POP RA;
        CREATE RC Assign;
        SETNODEC TARGET RA;
        SETNODEC VALUE RB;
        PUSH RC
    }
    ,
    '(' <arguments> ')' : {
        POP RB;
        POP RA;
        CREATE RC Call;
        SETNODEC CALLEE RA;
        SETNODEC ARGS RB;
        PUSH RC
    }
    ;

<arguments> =
    <expr> : {
        POP RA;
        CREATE RB Item;
        SETNODEB ITEM RA;
        PUSH RB;
        DUP
    }
    [
        ',' <expr> : {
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

<expr> = <primary> [ <add> ] ;

<add> =
    '+' <primary> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "+";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ;

// In an expression the name may be followed by an argument list or not:
// an optional part after the shared identifier.
<primary> =
    # : {
        CREATE RA Number;
        SETA VALUE #;
        PUSH RA
    }
    ,
    $ : {
        CREATE RA Name;
        SETA NAME $;
        PUSH RA
    }
    [
        '(' <arguments> ')' : {
            POP RB;
            POP RA;
            CREATE RC Call;
            SETNODEC CALLEE RA;
            SETNODEC ARGS RB;
            PUSH RC
        }
    ]?
    ;
```

## The program

`input.txt`:

```text
total = price(apple) + price(pear, 2);
print(total);
count = total + 1;
```

## The tree

```text
bglab parse calls.bg input.txt --flatten
```

```text
Item  TK_IDENTIFIER  2:1
└─ items: [3]
   ├─ Assign  TOK_SEMI  1:38
   │  ├─ target: Name  TK_IDENTIFIER  1:1
   │  │  └─ name = "total"
   │  └─ value: Binary  TOK_SEMI  1:38
   │     ├─ op = "+"
   │     ├─ lhs: Call  TOK_RPAREN  1:20
   │     │  ├─ callee: Name  TK_IDENTIFIER  1:9
   │     │  │  └─ name = "price"
   │     │  └─ args: [1]
   │     │     └─ Name  TK_IDENTIFIER  1:15
   │     │        └─ name = "apple"
   │     └─ rhs: Call  TOK_RPAREN  1:37
   │        ├─ callee: Name  TK_IDENTIFIER  1:24
   │        │  └─ name = "price"
   │        └─ args: [2]
   │           ├─ Name  TK_IDENTIFIER  1:30
   │           │  └─ name = "pear"
   │           └─ Number  TK_NUMBER  1:36
   │              └─ value = "2"
   ├─ Call  TOK_RPAREN  2:12
   │  ├─ callee: Name  TK_IDENTIFIER  2:1
   │  │  └─ name = "print"
   │  └─ args: [1]
   │     └─ Name  TK_IDENTIFIER  2:7
   │        └─ name = "total"
   └─ Assign  TOK_SEMI  3:18
      ├─ target: Name  TK_IDENTIFIER  3:1
      │  └─ name = "count"
      └─ value: Binary  TOK_SEMI  3:18
         ├─ op = "+"
         ├─ lhs: Name  TK_IDENTIFIER  3:9
         │  └─ name = "total"
         └─ rhs: Number  TK_NUMBER  3:17
            └─ value = "1"
```

![Assignments and calls, each built around the name read first](../../../examples/bglab/09_identifier_or_call/results/calls.svg)

*Figure 1.* Assignments and calls, each built around the name read first

*Figure 2.* The same tree beside the program [Open the page](../../../examples/bglab/09_identifier_or_call/results/calls.html).

## The grammar report

```text
...
<primary> at calls.bg:108:5, 2 branches - LL(1)
  1  108:5   <number>
  2  114:5   <identifier>
<primary> at calls.bg:120:9, 2 branches - LL(1)
  1  120:9   '('
  2  119:5   empty, then FOLLOW(<primary>): ')', '+', ',', ';'

LL(1): every fork
```

The optional argument list is a fork between `(` and whatever can follow a
`<primary>`, and `(` is not among them, so it is LL(1).

## Things to try

- Allow a call with no arguments, `reset();`.
- Allow a call to be called, `f(1)(2)`, by repeating the argument list
  instead of taking it once.
