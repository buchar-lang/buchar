<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 08 A tree contract

Assignments of arithmetic expressions, and two schemas of the tree they
build. `complete.json` declares every node type and field the grammar uses;
`incomplete.json` forgets `Name` and declares the `op` of `Binary` as a
child. `--ast` checks the tree against either.

## What it shows

- **A schema**: node types, their fields, and whether each holds a value
  (`scalar`) or a node (`child`).
- **A tree that meets its schema**, and **one that breaks it**, each mismatch
  named twice: where in the program the node was built, and which snippet of
  the grammar built it.
- **One report per snippet**: two snippets set `op`, one for `+` and one for
  `*`, so its mismatch is reported once for each.

## The grammar

`assign.bg`:

```text
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// bglab-sample: input.txt

// Assignments, and the contract their tree keeps. complete.json declares
// every node type and field this grammar builds; incomplete.json forgets
// Name and declares Binary's op as a child. `bglab parse assign.bg
// input.txt --ast incomplete.json` names each mismatch twice: where in the
// program the node was built, and which snippet built it.

<start> =
    <assignment> : {
        POP RA;
        CREATE RB Item;
        SETNODEB ITEM RA;
        PUSH RB;
        DUP
    }
    [
        <assignment> : {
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

<assignment> =
    $ : {
        CREATE RA Assign;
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
    ;

<expr> = <term> [ <add> ] ;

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
    ;

<term> = <factor> [ <multiply> ] ;

<multiply> =
    '*' <factor> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "*";
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ;

<factor> =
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
width = 3;
area = width * (width + 1);
```

## The tree

```text
bglab parse assign.bg input.txt --flatten
```

```text
Item  TK_IDENTIFIER  2:1
└─ items: [2]
   ├─ Assign  TK_IDENTIFIER  1:1
   │  ├─ name = "width"
   │  └─ value: Number  TK_NUMBER  1:9
   │     └─ value = "3"
   └─ Assign  TK_IDENTIFIER  2:1
      ├─ name = "area"
      └─ value: Binary  TOK_SEMI  2:27
         ├─ op = "*"
         ├─ lhs: Name  TK_IDENTIFIER  2:8
         │  └─ name = "width"
         └─ rhs: Binary  TOK_RPAREN  2:26
            ├─ op = "+"
            ├─ lhs: Name  TK_IDENTIFIER  2:17
            │  └─ name = "width"
            └─ rhs: Number  TK_NUMBER  2:25
               └─ value = "1"
```

![Two assignments and the expressions they hold](../../../examples/bglab/08_tree_contract/results/assign.svg)

*Figure 1.* Two assignments and the expressions they hold

*Figure 2.* The same tree beside the program [Open the page](../../../examples/bglab/08_tree_contract/results/assign.html).

## The complete schema

`complete.json`:

```json
{
  "batches": [
    {
      "nodes": [
        { "name": "Item",   "fields": [ { "name": "item",  "kind": "child" },
                                        { "name": "next",  "kind": "child" } ] },
        { "name": "Assign", "fields": [ { "name": "name",  "kind": "scalar" },
                                        { "name": "value", "kind": "child" } ] },
        { "name": "Binary", "fields": [ { "name": "op",    "kind": "scalar" },
                                        { "name": "lhs",   "kind": "child" },
                                        { "name": "rhs",   "kind": "child" } ] },
        { "name": "Number", "fields": [ { "name": "value", "kind": "scalar" } ] },
        { "name": "Name",   "fields": [ { "name": "name",  "kind": "scalar" } ] }
      ]
    }
  ]
}
```

```text
bglab parse assign.bg input.txt --ast complete.json
```

The tree meets it, so `bglab` draws the tree and reports nothing:

```text
Item  TK_IDENTIFIER  2:1
├─ item: Assign  TK_IDENTIFIER  1:1
│  ├─ name = "width"
...
```

## The incomplete schema

`incomplete.json`:

```json
{
  "batches": [
    {
      "nodes": [
        { "name": "Item",   "fields": [ { "name": "item",  "kind": "child" },
                                        { "name": "next",  "kind": "child" } ] },
        { "name": "Assign", "fields": [ { "name": "name",  "kind": "scalar" },
                                        { "name": "value", "kind": "child" } ] },
        { "name": "Binary", "fields": [ { "name": "op",    "kind": "child" },
                                        { "name": "lhs",   "kind": "child" },
                                        { "name": "rhs",   "kind": "child" } ] },
        { "name": "Number", "fields": [ { "name": "value", "kind": "scalar" } ] }
      ]
    }
  ]
}
```

```text
bglab parse assign.bg input.txt --ast incomplete.json
```

```text
...
input.txt:2:27: error: field 'op' of 'Binary' holds a value where the schema declares a child node
  assign.bg:69:9: note: set by the snippet in rule <multiply>
input.txt:2:8: error: the schema has no node type 'Name'
  assign.bg:87:5: note: created by the snippet in rule <factor>
input.txt:2:26: error: field 'op' of 'Binary' holds a value where the schema declares a child node
  assign.bg:55:9: note: set by the snippet in rule <add>
```

The tree is still drawn above the errors, and the exit code is 4.

## Things to try

- Repair `incomplete.json` one mismatch at a time, parsing after each.
- Run `bglab check assign.bg --ast incomplete.json`, which finds what the
  grammar alone shows, before any program is written.
