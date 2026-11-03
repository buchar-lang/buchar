<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 04 Left factoring

Two grammars for one language of assignments and calls. In `conflict.bg` both
kinds of statement begin with a name, so one token cannot choose between them;
`factored.bg` reads the name once and chooses from what follows it.

## What it shows

- **An LL(1) conflict**: two alternatives whose FIRST sets overlap.
- **`predict!`**, which refuses the conflicting choice when the parser reaches
  it, instead of taking the first alternative and never reaching the second.
- **Left factoring**: the shared beginning moves out of the alternatives, and
  the choice moves to the token after it.
- **A tree that changes shape with the grammar**: in the factored grammar the
  name becomes a `Name` node first, and the statement that follows adopts it.

## The conflict

`conflict.bg`:

```text
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// bglab-sample: input.txt

// An LL(1) conflict.
//
// `predict!` asks the parser to choose an alternative from one token of
// lookahead. Both alternatives of <statement> begin with an identifier, so
// one token cannot tell them apart: their FIRST sets overlap, the fork is not
// LL(1), and the parser refuses it when it reaches it. factored.bg is the
// repair.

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

<statement> = predict! <assignment> , <call> ;

<assignment> =
    $ : {
        CREATE RA Assign;
        SETA TARGET $;
        PUSH RA
    }
    '=' # : {
        POP RA;
        SETA VALUE #;
        PUSH RA
    }
    ';'
    ;

<call> =
    $ : {
        CREATE RA Call;
        SETA CALLEE $;
        PUSH RA
    }
    '(' ')' ';'
    ;
```

`input.txt`:

```text
x = 1;
draw();
```

```text
bglab parse conflict.bg input.txt
```

```text
input.txt:1:1: error: SYNERR-4: predict fork in rule 'statement' is not LL(1) (FIRST sets overlap or >1 epsilon branch).
x = 1;
^
  while matching rule: statement
  rule stack: start -> statement
  got token: id=10, lexeme='x'
```

The grammar report names the fork and the token both branches begin with:

```text
...
<statement> at conflict.bg:39:15, 2 branches - not LL(1)
  1  39:15   <identifier>
  2  39:39   <identifier>
  conflict: branches 1 and 2 can both begin with <identifier>

LL(1): not at 1 of 2 forks
conflict.bg:39:15: warning: rule <statement> is not LL(1) here: branches 1 and 2 can both begin with <identifier>
```

## The repair

`factored.bg`:

```text
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// bglab-sample: input.txt

// The conflict in conflict.bg, left-factored.
//
// The identifier both alternatives began with is read once, in <statement>,
// and the fork moves to what follows it: '=' or '('. Those two FIRST sets are
// disjoint, so `predict!` decides from one token.
//
// The tree changes shape with the grammar: the identifier becomes a Name node
// first, and whichever alternative follows adopts it.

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
    <rest> ';'
    ;

<rest> =
    predict!
    '=' # : {
        POP RB;
        CREATE RA Assign;
        SETNODEA TARGET RB;
        SETA VALUE #;
        PUSH RA
    }
    ,
    '(' ')' : {
        POP RB;
        CREATE RA Call;
        SETNODEA CALLEE RB;
        PUSH RA
    }
    ;
```

```text
bglab parse factored.bg input.txt --flatten
```

```text
Item  TK_IDENTIFIER  2:1
└─ items: [2]
   ├─ Assign  TK_NUMBER  1:5
   │  ├─ target: Name  TK_IDENTIFIER  1:1
   │  │  └─ name = "x"
   │  └─ value = "1"
   └─ Call  TOK_RPAREN  2:6
      └─ callee: Name  TK_IDENTIFIER  2:1
         └─ name = "draw"
```

```text
...
LL(1): every fork
```

![The assignment and the call of the factored grammar](../../../examples/bglab/04_left_factoring/results/factored.svg)

*Figure 1.* The assignment and the call of the factored grammar

*Figure 2.* The same tree beside the program [Open the page](../../../examples/bglab/04_left_factoring/results/factored.html).

## Things to try

- Remove `predict!` from `conflict.bg` and parse again: the grammar is
  accepted, and the call is refused at its `(`.
- Add a third statement that begins with a name, `x += 1;`, to the factored
  grammar.
