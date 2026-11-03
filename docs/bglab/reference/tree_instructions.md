<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Tree-building instructions

The instructions in a grammar's `: { ... }` snippets build the syntax tree
while the program is read. This page lists every one. [Learn grammars with
`bglab`](../../howto/learn_grammars_with_bglab.md) introduces them;
[Grammar language](grammar_language.md) says where a snippet may stand.

---

## The machine

A snippet works on four **registers**, `RA`, `RB`, `RC` and `RD`, each holding
one node or nothing, and one **stack** of nodes shared by every snippet of the
run. Instructions are separated by `;`, and the last needs none. The registers
keep their nodes from one snippet to the next, but the stack is how one rule
hands a node to another: a rule leaves its node on the stack, and the rule that
used it takes it off.

When the program has been read, the node on top of the stack is the root of
the tree.

---

## When a snippet runs

* After a token - `'text'`, `$`, `#`, `@`, `&` - when that token matches,
  while the parser still stands on it, so `$` and the others read its text.
* After a `<rule>`, when the rule has matched.
* After a whole `[ ... ]`, once, when the repetition ends, whether or not it
  matched anything.
* After `empty`, when that branch is taken.

A snippet that has run is not undone if its branch fails afterwards, and in a
loop the parser tries the repeated rule once more at the end. A snippet
belongs where the branch is already decided: after its first token, not
before it.

---

## Instructions

| Instruction | Does |
| --- | --- |
| `CREATE RA Type` | a new node of type `Type`, in `RA`; any name you choose |
| `SETA FIELD value` | gives the node in `RA` the text field `field` |
| `SETNODEA FIELD RB` | gives the node in `RA` the child field `field`, holding the node in `RB` |
| `PUSH RA` | puts the node in `RA` on top of the stack, and empties `RA` |
| `POP RA` | takes the top node off the stack into `RA` |
| `DUP` | pushes the top node again |
| `SWAP` | exchanges the two top nodes |
| `OVER` | pushes the node below the top again |
| `PUSHTOKEN COPY` | keeps the token the parser stands on, for a node created later |
| `POPTOKENA COPY` | gives the node in `RA` the token `PUSHTOKEN` kept |

The letter after `SET`, `SETNODE` and `POPTOKEN` names the register the
instruction works on: `SETB`, `SETNODEC`, `POPTOKEND`. Field names are shown
in lower case. `ADOPT` may stand for `COPY` in both token instructions, with
the same tree.

---

## Field values

A text field takes quoted text, bare text, or the text of the token just read:

`setting.bg`:

```text
<start> =
    $ : {
        CREATE RA Setting;
        SETA KEY $
    }
    '=' @ : {
        SETA VALUE @;
        SETA UNIT "none";
        SETA ORIGIN file;
        PUSH RA
    }
    ';'
    ;
```

`setting.txt`:

```text
colour = "deep blue";
```

```text
$ bglab parse setting.bg setting.txt
Setting  TK_IDENTIFIER  1:1
├─ key = "colour"
├─ value = "deep blue"
├─ unit = "none"
└─ origin = "file"
```

| Value | Gives |
| --- | --- |
| `"text"` | that text; `"#"` is the character `#` |
| `text` | that word as written |
| `$`, `#`, `@`, `&` | the text of the token just read, without its quotes |

---

## Reordering the stack

Two `<number>`s leave two nodes on the stack, the second on top. `SWAP` puts
the first back on top, so the first `POP` takes the first number:

`pair.bg`:

```text
<start> =
    <number> <number> : {
        SWAP;
        POP RB;
        POP RC;
        CREATE RA Pair;
        SETNODEA FIRST RB;
        SETNODEA SECOND RC;
        PUSH RA
    }
    ;

<number> = # : { CREATE RA Number; SETA VALUE #; PUSH RA } ;
```

```text
$ bglab parse pair.bg pair.txt
Pair  TK_EOF  1:3
├─ first: Number  TK_NUMBER  1:1
│  └─ value = "1"
└─ second: Number  TK_NUMBER  1:3
   └─ value = "2"
```

`OVER` pushes the node below the top a second time. It reaches a node without
taking the one above it off the stack; here it marks the first number before
both are taken:

`pair.bg`:

```text
<start> =
    <number> <number> : {
        OVER;
        POP RC;
        SETC MARK "seen";
        POP RB;
        POP RA;
        CREATE RD Pair;
        SETNODED FIRST RA;
        SETNODED SECOND RB;
        PUSH RD
    }
    ;

<number> = # : { CREATE RA Number; SETA VALUE #; PUSH RA } ;
```

```text
$ bglab parse pair.bg pair.txt
Pair  TK_EOF  1:3
├─ first: Number  TK_NUMBER  1:1
│  ├─ value = "1"
│  └─ mark = "seen"
└─ second: Number  TK_NUMBER  1:3
   └─ value = "2"
```

`DUP` and `OVER` push the same node twice, never a copy. A node can be the
child of one field only; [When bglab refuses](../user/when_bglab_refuses.md)
shows what attaching it twice says.

---

## A node's token

A node takes the token the parser stands on when it is created. A block
created on its name shows the name's position:

`block.bg`:

```text
<start> =
    'begin'
    $ : {
        CREATE RA Block;
        SETA NAME $
    }
    'end' : { PUSH RA }
    ;
```

`block.txt`:

```text
begin main end
```

```text
$ bglab parse block.bg block.txt
Block  TK_IDENTIFIER  1:7
└─ name = "main"
```

`PUSHTOKEN` keeps the token of `begin`, and `POPTOKENA` gives it to the block
created later, so the block begins where its text begins:

`block.bg`:

```text
<start> =
    'begin' : { PUSHTOKEN COPY }
    $ : {
        CREATE RA Block;
        POPTOKENA COPY;
        SETA NAME $
    }
    'end' : { PUSH RA }
    ;
```

```text
$ bglab parse block.bg block.txt
Block  TOK_BEGIN "begin"  1:1
└─ name = "main"
```

A node given a token this way also carries its text, shown after the token's
name. The `html` view highlights a node's source from its token, so a node
that begins where its text begins highlights from there.
