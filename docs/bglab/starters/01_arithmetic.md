<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 01 Arithmetic

Sums, differences, products and quotients of numbers and names, with a unary
minus and brackets. The grammar is the classic one for expressions: one rule
per level of precedence, and a loop at each level for associativity.

## What it shows

- **Precedence from nesting.** An `<expr>` is `<term>`s joined by `+` and `-`,
  and a `<term>` is `<unary>`s joined by `*` and `/`, so a product is complete
  before a sum takes it as an operand.
- **Left associativity from a loop.** Each pass round `[ <add> ]` pops the tree
  built so far as its left operand, so `8 - 3 - 2` is `(8 - 3) - 2`.
- **A prefix operator** that binds tightest of all and may repeat.
- **Brackets that build no node**: they only decide which operator applies
  first.

## The grammar

`arithmetic.bg`:

```text
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// bglab-sample: input.txt

// Arithmetic with precedence and associativity.
//
// Precedence comes from the rule order: an <expr> is <term>s joined by '+'
// and '-', and a <term> is <unary>s joined by '*' and '/', so a product is
// complete before a sum can take it as an operand.
//
// Associativity comes from the loop: each pass round [ ... ] takes the node
// built so far as its left operand, so 8 - 3 - 2 is (8 - 3) - 2.

<start> = <expr> ;

<expr> = <term> [ <add> ] ;

// Each alternative pops its right operand, then the tree built so far.
<add> =
    '+' <term> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "+";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ,
    '-' <term> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "-";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ;

<term> = <unary> [ <multiply> ] ;

<multiply> =
    '*' <unary> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "*";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ,
    '/' <unary> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "/";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ;

// A minus in front of an operand binds tightest of all, and may repeat.
<unary> =
    '-' <unary> : {
        POP RB;
        CREATE RA Negate;
        SETNODEA OPERAND RB;
        PUSH RA
    }
    ,
    <primary>
    ;

// Brackets build no node: they only decide which operator is applied first.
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
8 - 3 - 2 * -x / (1 + y)
```

## The tree

In the starter's folder:

```text
bglab parse arithmetic.bg input.txt
```

```text
Binary  TK_EOF  1:24
├─ op = "-"
├─ lhs: Binary  TOK_MINUS  1:7
│  ├─ op = "-"
│  ├─ lhs: Number  TK_NUMBER  1:1
│  │  └─ value = "8"
│  └─ rhs: Number  TK_NUMBER  1:5
│     └─ value = "3"
└─ rhs: Binary  TK_EOF  1:24
   ├─ op = "/"
   ├─ lhs: Binary  TOK_SLASH  1:16
   │  ├─ op = "*"
   │  ├─ lhs: Number  TK_NUMBER  1:9
   │  │  └─ value = "2"
   │  └─ rhs: Negate  TOK_SLASH  1:16
   │     └─ operand: Name  TK_IDENTIFIER  1:14
   │        └─ name = "x"
   └─ rhs: Binary  TOK_RPAREN  1:24
      ├─ op = "+"
      ├─ lhs: Number  TK_NUMBER  1:19
      │  └─ value = "1"
      └─ rhs: Name  TK_IDENTIFIER  1:23
         └─ name = "y"
```

The root is the second `-`: its left operand is `8 - 3`, and its right operand
the whole quotient `2 * -x / (1 + y)`. The `Negate` node holds only `x`,
because the minus binds tighter than `*`.

![The tree of 8 - 3 - 2 * -x / (1 + y), drawn by bglab](../../../examples/bglab/01_arithmetic/results/arithmetic.svg)

*Figure 1.* The tree of 8 - 3 - 2 * -x / (1 + y), drawn by bglab

*Figure 2.* The same tree beside the program; click a node to see its text [Open the page](../../../examples/bglab/01_arithmetic/results/arithmetic.html).

## The grammar report

`bglab check arithmetic.bg --sets` finds every fork LL(1): each choice is
made from one token.

```text
...
LL(1): every fork
```

## Things to try

- Add `%` beside `*` and `/`, with an alternative of its own in `<multiply>`.
- Add a power operator `^` that binds tighter than `*` and groups to the
  right, so that `2 ^ 3 ^ 2` is `2 ^ (3 ^ 2)`: a rule between `<unary>` and
  `<primary>` that calls itself for its right operand instead of looping.
