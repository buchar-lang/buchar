<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 03 JSON

A subset of JSON: objects, arrays, strings, numbers without a sign, `true`,
`false` and `null`. Objects and arrays nest, so the grammar is recursive, and
both may be empty.

## What it shows

- **Recursion**: a `<value>` may be an `<object>` or an `<array>`, which hold
  `<value>`s.
- **Two kinds of list**, members and elements, each a chain of `Item` cells.
- **An empty list**: `[ ... ]?` takes the chain once or not at all, so `{}`
  and `[]` are values too.
- **Keywords as values**: `true`, `false` and `null` build a `Literal` node.

## The grammar

`json.bg`:

```text
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// bglab-sample: input.txt

// A subset of JSON: objects, arrays, strings, numbers without a sign, true,
// false and null.
//
// An object and an array each hold a chain of Item cells, as a statement list
// does. Both may be empty, so the chain is optional: [ ... ]? takes it once or
// not at all.

<start> = <value> ;

<value> =
    <object>
    ,
    <array>
    ,
    @ : {
        CREATE RA String;
        SETA TEXT @;
        PUSH RA
    }
    ,
    # : {
        CREATE RA Number;
        SETA VALUE #;
        PUSH RA
    }
    ,
    'true' : {
        CREATE RA Literal;
        SETA VALUE "true";
        PUSH RA
    }
    ,
    'false' : {
        CREATE RA Literal;
        SETA VALUE "false";
        PUSH RA
    }
    ,
    'null' : {
        CREATE RA Literal;
        SETA VALUE "null";
        PUSH RA
    }
    ;

<object> =
    '{' : {
        CREATE RA Object;
        PUSH RA
    }
    [
        <members> : {
            POP RB;
            POP RA;
            SETNODEA MEMBERS RB;
            PUSH RA
        }
    ]?
    '}'
    ;

<members> =
    <member> : {
        POP RA;
        CREATE RB Item;
        SETNODEB ITEM RA;
        PUSH RB;
        DUP
    }
    [
        ',' <member> : {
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

<member> =
    @ : {
        CREATE RA Member;
        SETA KEY @;
        PUSH RA
    }
    ':' <value> : {
        POP RB;
        POP RA;
        SETNODEA VALUE RB;
        PUSH RA
    }
    ;

<array> =
    '[' : {
        CREATE RA Array;
        PUSH RA
    }
    [
        <elements> : {
            POP RB;
            POP RA;
            SETNODEA ELEMENTS RB;
            PUSH RA
        }
    ]?
    ']'
    ;

<elements> =
    <value> : {
        POP RA;
        CREATE RB Item;
        SETNODEB ITEM RA;
        PUSH RB;
        DUP
    }
    [
        ',' <value> : {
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

## The program

`input.txt`:

```text
{
  "name": "bglab",
  "views": ["text", "svg"],
  "size": 3,
  "ready": true,
  "notes": {}
}
```

## The tree

```text
bglab parse json.bg input.txt --flatten
```

```text
Object  TOK_LBRACE  1:1
└─ members: [5]
   ├─ Member  TK_STRING  2:3
   │  ├─ key = "name"
   │  └─ value: String  TK_STRING  2:11
   │     └─ text = "bglab"
   ├─ Member  TK_STRING  3:3
   │  ├─ key = "views"
   │  └─ value: Array  TOK_LBRACK  3:12
   │     └─ elements: [2]
   │        ├─ String  TK_STRING  3:13
   │        │  └─ text = "text"
   │        └─ String  TK_STRING  3:21
   │           └─ text = "svg"
   ├─ Member  TK_STRING  4:3
   │  ├─ key = "size"
   │  └─ value: Number  TK_NUMBER  4:11
   │     └─ value = "3"
   ├─ Member  TK_STRING  5:3
   │  ├─ key = "ready"
   │  └─ value: Literal  TOK_TRUE  5:12
   │     └─ value = "true"
   └─ Member  TK_STRING  6:3
      ├─ key = "notes"
      └─ value: Object  TOK_LBRACE  6:12
```

![The JSON object as a tree of members and values](../../../examples/bglab/03_json/results/json.svg)

*Figure 1.* The JSON object as a tree of members and values

*Figure 2.* The same tree beside the JSON text [Open the page](../../../examples/bglab/03_json/results/json.html).

## The grammar report

```text
...
LL(1): every fork
```

## Things to try

- Allow a minus before a number, as JSON does.
- Write a program with a trailing comma, `[1, 2,]`, and read where `bglab`
  refuses it and what it expected there.
