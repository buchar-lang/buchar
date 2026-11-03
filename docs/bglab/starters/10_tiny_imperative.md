<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 10 A tiny imperative language

A small whole language: variables, assignment, printing, `while` loops and
`if` conditions over integer expressions with comparison. Everything the
earlier starters show comes together here.

## What it shows

- **Statements chosen by `predict`**, each by its first token: `var`, a name,
  `print`, `while`, `if`.
- **Plain `predict` where a list may end**: the statement loops try once more
  at the end of a block and of the program.
- **Blocks in braces**, which hold a list of statements and keep `else`
  unambiguous.
- **Three levels of precedence**: comparison, sum, product.

## The grammar

`tiny.bg`:

```text
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// bglab-sample: input.txt

// A small whole language: variables, assignment, printing, loops and
// conditions over integer expressions with comparison. Blocks are in
// braces, so an else belongs to the if before its block and the grammar
// stays LL(1); `bglab check tiny.bg --sets` reports no conflict.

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

<statements> =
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

// `predict` and not `predict!`: the loops above try one statement more at
// the end of a block and of the program, and must be able to stop.
<statement> =
    predict
    'var' $ : {
        CREATE RA Var;
        SETA NAME $;
        PUSH RA
    }
    '=' <expr> ';' : {
        POP RB;
        POP RA;
        SETNODEA VALUE RB;
        PUSH RA
    }
    ,
    $ : {
        CREATE RA Assign;
        SETA NAME $;
        PUSH RA
    }
    '=' <expr> ';' : {
        POP RB;
        POP RA;
        SETNODEA VALUE RB;
        PUSH RA
    }
    ,
    'print' <expr> ';' : {
        POP RB;
        CREATE RA Print;
        SETNODEA VALUE RB;
        PUSH RA
    }
    ,
    'while' <expr> 'do' <block> : {
        POP RC;
        POP RB;
        CREATE RA While;
        SETNODEA CONDITION RB;
        SETNODEA BODY RC;
        PUSH RA
    }
    ,
    'if' <expr> 'then' <block> : {
        POP RC;
        POP RB;
        CREATE RA If;
        SETNODEA CONDITION RB;
        SETNODEA THEN RC;
        PUSH RA
    }
    [
        'else' <block> : {
            POP RB;
            POP RA;
            SETNODEA ELSE RB;
            PUSH RA
        }
    ]?
    ;

<block> = '{' <statements> '}' ;

<expr> = <sum> [ <compare> ]? ;

<compare> =
    '<' <sum> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "<";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ,
    '>' <sum> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP ">";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ,
    '==' <sum> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "==";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ;

<sum> = <product> [ <add> ] ;

<add> =
    '+' <product> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "+";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ,
    '-' <product> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "-";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ;

<product> = <primary> [ <multiply> ] ;

<multiply> =
    '*' <primary> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "*";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ,
    '/' <primary> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "/";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ;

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
    ,
    '(' <expr> ')'
    ;
```

## The program

`input.txt`:

```text
var n = 10;
var sum = 0;
var i = 1;
while i < n + 1 do {
    sum = sum + i;
    i = i + 1;
}
if sum > 50 then {
    print sum;
} else {
    print 0;
}
```

## The tree

```text
bglab parse tiny.bg input.txt --flatten
```

```text
Item  TOK_VAR  2:1
└─ items: [5]
   ├─ Var  TK_IDENTIFIER  1:5
   │  ├─ name = "n"
   │  └─ value: Number  TK_NUMBER  1:9
   │     └─ value = "10"
   ├─ Var  TK_IDENTIFIER  2:5
   │  ├─ name = "sum"
   │  └─ value: Number  TK_NUMBER  2:11
   │     └─ value = "0"
   ├─ Var  TK_IDENTIFIER  3:5
   │  ├─ name = "i"
   │  └─ value: Number  TK_NUMBER  3:9
   │     └─ value = "1"
   ├─ While  TOK_IF  8:1
   │  ├─ condition: Binary  TOK_DO  4:17
   │  │  ├─ op = "<"
   │  │  ├─ lhs: Name  TK_IDENTIFIER  4:7
   │  │  │  └─ name = "i"
   │  │  └─ rhs: Binary  TOK_DO  4:17
   │  │     ├─ op = "+"
   │  │     ├─ lhs: Name  TK_IDENTIFIER  4:11
   │  │     │  └─ name = "n"
   │  │     └─ rhs: Number  TK_NUMBER  4:15
   │  │        └─ value = "1"
   │  └─ body: [2]
   │     ├─ Assign  TK_IDENTIFIER  5:5
   │     │  ├─ name = "sum"
   │     │  └─ value: Binary  TOK_SEMI  5:18
   │     │     ├─ op = "+"
   │     │     ├─ lhs: Name  TK_IDENTIFIER  5:11
   │     │     │  └─ name = "sum"
   │     │     └─ rhs: Name  TK_IDENTIFIER  5:17
   │     │        └─ name = "i"
   │     └─ Assign  TK_IDENTIFIER  6:5
   │        ├─ name = "i"
   │        └─ value: Binary  TOK_SEMI  6:14
   │           ├─ op = "+"
   │           ├─ lhs: Name  TK_IDENTIFIER  6:9
   │           │  └─ name = "i"
   │           └─ rhs: Number  TK_NUMBER  6:13
   │              └─ value = "1"
   └─ If  TOK_ELSE  10:3
      ├─ condition: Binary  TOK_THEN  8:13
      │  ├─ op = ">"
      │  ├─ lhs: Name  TK_IDENTIFIER  8:4
      │  │  └─ name = "sum"
      │  └─ rhs: Number  TK_NUMBER  8:10
      │     └─ value = "50"
      ├─ then: [1]
      │  └─ Print  TOK_SEMI  9:14
      │     └─ value: Name  TK_IDENTIFIER  9:11
      │        └─ name = "sum"
      └─ else: [1]
         └─ Print  TOK_SEMI  11:12
            └─ value: Number  TK_NUMBER  11:11
               └─ value = "0"
```

![The whole program as one tree](../../../examples/bglab/10_tiny_imperative/results/tiny.svg)

*Figure 1.* The whole program as one tree

*Figure 2.* The same tree beside the program; fold a block to read the rest [Open the page](../../../examples/bglab/10_tiny_imperative/results/tiny.html).

## The grammar report

```text
...
LL(1): every fork
```

## Things to try

- Add `else if` without braces between the two keywords, and read what the
  grammar report says about it.
- Add functions, `fn name(a, b) { ... }`, and a `return` statement.
