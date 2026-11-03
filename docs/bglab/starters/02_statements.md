<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 02 Statements

A program as a list of statements: `let` a name be an expression, and
`print` an expression. The list is built as a chain of cells, the shape every
list in a syntax tree takes here.

## What it shows

- **A list as a chain.** Each `Item` cell holds one statement in `item` and
  the rest of the list in `next`.
- **Two cells on the stack** while the list grows: the first, handed back at
  the end, and the last, appended to.
- **A root that wraps the list**: `Program`, created after the last statement.
- **`--flatten`**, which draws the chain as one list.

## The grammar

`statements.bg`:

```text
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// bglab-sample: input.txt

// A program is a list of statements.
//
// A list is a chain of cells: each Item holds one statement in `item` and the
// rest of the list in `next`. The stack keeps two things while the list grows,
// the first cell (to hand back at the end) and the last one (to append to).
// `bglab parse --flatten` draws such a chain as one list.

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
        POP RD;
        POP RB;
        CREATE RA Program;
        SETNODEA BODY RB;
        PUSH RA
    }
    ;

<statement> =
    'let' $ : {
        CREATE RA Let;
        SETA NAME $;
        PUSH RA
    }
    '=' <expr> : {
        POP RB;
        POP RA;
        SETNODEA VALUE RB;
        PUSH RA
    }
    ';'
    ,
    'print' <expr> : {
        POP RB;
        CREATE RA Print;
        SETNODEA VALUE RB;
        PUSH RA
    }
    ';'
    ;

<expr> = <operand> [ <plus> ] ;

<plus> =
    '+' <operand> : {
        POP RC;
        POP RB;
        CREATE RA Add;
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ;

<operand> =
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
    ;
```

## The program

`input.txt`:

```text
let width = 3;
let area = width + width + 1;
print area;
```

## The tree

```text
bglab parse statements.bg input.txt --flatten
```

```text
Program  TK_EOF  3:11
└─ body: [3]
   ├─ Let  TK_IDENTIFIER  1:5
   │  ├─ name = "width"
   │  └─ value: Number  TK_NUMBER  1:13
   │     └─ value = "3"
   ├─ Let  TK_IDENTIFIER  2:5
   │  ├─ name = "area"
   │  └─ value: Add  TOK_SEMI  2:29
   │     ├─ lhs: Add  TOK_PLUS  2:26
   │     │  ├─ lhs: Name  TK_IDENTIFIER  2:12
   │     │  │  └─ name = "width"
   │     │  └─ rhs: Name  TK_IDENTIFIER  2:20
   │     │     └─ name = "width"
   │     └─ rhs: Number  TK_NUMBER  2:28
   │        └─ value = "1"
   └─ Print  TOK_SEMI  3:11
      └─ value: Name  TK_IDENTIFIER  3:7
         └─ name = "area"
```

Without `--flatten` the same tree shows its cells, each `next` one level
deeper than the last:

```text
Program  TK_EOF  3:11
└─ body: Item  TOK_LET  2:1
   ├─ item: Let  TK_IDENTIFIER  1:5
   │  ├─ name = "width"
   │  └─ value: Number  TK_NUMBER  1:13
   │     └─ value = "3"
   └─ next: Item  TOK_PRINT  3:1
      ├─ item: Let  TK_IDENTIFIER  2:5
      │  ├─ name = "area"
      │  └─ value: Add  TOK_SEMI  2:29
      │     ├─ lhs: Add  TOK_PLUS  2:26
      │     │  ├─ lhs: Name  TK_IDENTIFIER  2:12
...
```

![The statements of the program as one flattened list](../../../examples/bglab/02_statements/results/statements.svg)

*Figure 1.* The statements of the program as one flattened list

*Figure 2.* The same tree beside the program [Open the page](../../../examples/bglab/02_statements/results/statements.html).

## Things to try

- Add an `if` statement whose body is one statement.
- Add a statement that is an expression alone, such as `area;`, and read
  what `bglab check statements.bg --sets` says about the choice it adds.
