<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 07 A lexer of its own

A Pascal-like program: `PROGRAM`, `BEGIN`, `End` in any case, strings in
single quotes, comments in braces and in `(* *)`. `bglab` reads programs the
way C does unless the grammar says otherwise, and `#lexer` lines are how it
says so.

## What it shows

- **Keywords in any case**: `identifiersCaseSensitive false`.
- **A string delimiter of its own**: `'...'`, which `@` then matches.
- **Two kinds of comment**, one of which may nest.
- **Separators between statements**: `;` stands between statements, so the
  last one needs none.

## The grammar

`pascal.bg`:

```text
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// bglab-sample: input.txt

// A Pascal-like program, read by a lexer the grammar states itself.
// Keywords ignore case, strings are in single quotes, and comments are
// { ... } or (* ... *). `bglab check pascal.bg` shows the lexer that
// results.

#lexer identifiersCaseSensitive false
#lexer delimiter {"id":"TK_STRING","name":"TK_STRING","open":"'","close":"'"}
#lexer delimiter {"id":"TK_BLOCKTEXT","name":"TK_BRACECOMMENT","open":"{","close":"}","isComment":true}
#lexer delimiter {"id":"TK_BLOCKTEXT","name":"TK_BLOCKCOMMENT","open":"(*","close":"*)","isComment":true,"allowNesting":true}

<start> =
    'program' $ : {
        CREATE RA Program;
        SETA NAME $;
        PUSH RA
    }
    ';' <block> : {
        POP RB;
        POP RA;
        SETNODEA BODY RB;
        PUSH RA
    }
    '.'
    ;

// Statements are separated by ';', so the last one needs none.
<block> = 'begin' <statements> 'end' ;

<statements> =
    <statement> : {
        POP RA;
        CREATE RB Item;
        SETNODEB ITEM RA;
        PUSH RB;
        DUP
    }
    [
        ';' <statement> : {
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
    'writeln' '(' @ : {
        CREATE RA WriteLn;
        SETA TEXT @;
        PUSH RA
    }
    ')'
    ,
    $ : {
        CREATE RA Assign;
        SETA NAME $;
        PUSH RA
    }
    ':=' # : {
        POP RA;
        CREATE RB Number;
        SETB VALUE #;
        SETNODEA VALUE RB;
        PUSH RA
    }
    ;
```

The delimiter lines replace the default list as a whole, so `"..."` strings
and `//` comments do not exist for this program.

## The lexer that results

```text
bglab check pascal.bg
```

```text
grammar      pascal.bg
rules        4
node types   Program, Item, WriteLn, Assign, Number
fields       name, body, item, next, text, value
identifiers  case-insensitive
newlines     skipped
directives   off
string       '...'
comment      {...}
comment      (*...*)  nested
```

## The program

`input.txt`:

```text
{ A greeting, in the language the grammar describes. }
PROGRAM Hello;
BEGIN
  WriteLn('Hello, world');   (* keywords in any case *)
  count := 3;
  writeln('Done')
End.
```

## The tree

```text
bglab parse pascal.bg input.txt --flatten
```

```text
Program  TK_IDENTIFIER  2:9
├─ name = "Hello"
└─ body: [3]
   ├─ WriteLn  TK_STRING  4:11
   │  └─ text = "Hello, world"
   ├─ Assign  TK_IDENTIFIER  5:3
   │  ├─ name = "count"
   │  └─ value: Number  TK_NUMBER  5:12
   │     └─ value = "3"
   └─ WriteLn  TK_STRING  6:11
      └─ text = "Done"
```

The comments are gone before the parser starts, and `PROGRAM`, `WriteLn` and
`End` matched keywords the grammar writes in lower case.

![The Pascal-like program as a tree](../../../examples/bglab/07_own_lexer/results/pascal.svg)

*Figure 1.* The Pascal-like program as a tree

*Figure 2.* The same tree beside the program [Open the page](../../../examples/bglab/07_own_lexer/results/pascal.html).

## Things to try

- Make the lexer emit line ends and end each statement with `nl` instead of
  `;`, as a BASIC would.
- Add `//` comments with a third delimiter line.
