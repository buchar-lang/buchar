<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 06 The dangling else

`if a then if b then go x else go y` reads two ways: the `else` belongs to the
inner `if`, or to the outer one. The grammar that allows both readings is not
LL(1), and only FOLLOW sets show it.

## What it shows

- **A conflict FIRST sets miss.** The optional `else` part is a fork between
  entering the bracket and leaving it. Leaving it matches nothing, so what it
  begins with is whatever can follow `<statement>` - and that includes
  `else`.
- **How the parser resolves it**: it takes the first branch the next token
  begins, so an `else` always joins the nearest `if`. Most languages state
  that rule in words.
- **An optional child**: an `If` node has an `else` field only when the
  program has one.

## The grammar

`if_else.bg`:

```text
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// bglab-sample: input.txt

// The dangling else. `if a then if b then go x else go y` reads two ways:
// the else belongs to the inner if, or to the outer one. The optional
// else part is a fork whose way in and way out can both begin with
// 'else', so it is not LL(1), and `bglab check if_else.bg --sets` names
// it. The parser takes the first branch that the next token begins, so an
// else always joins the nearest if.

<start> = <statement> ;

<statement> =
    'if' $ : {
        CREATE RA If;
        SETA CONDITION $;
        PUSH RA
    }
    'then' <statement> : {
        POP RB;
        POP RA;
        SETNODEA THEN RB;
        PUSH RA
    }
    [
        'else' <statement> : {
            POP RB;
            POP RA;
            SETNODEA ELSE RB;
            PUSH RA
        }
    ]?
    ,
    'go' $ : {
        CREATE RA Go;
        SETA TARGET $;
        PUSH RA
    }
    ;
```

## The program

`input.txt`:

```text
if ready then
    if raining then go inside
    else go outside
```

## The tree

```text
bglab parse if_else.bg input.txt
```

```text
If  TK_IDENTIFIER  1:4
├─ condition = "ready"
└─ then: If  TK_IDENTIFIER  2:8
   ├─ condition = "raining"
   ├─ then: Go  TK_IDENTIFIER  2:24
   │  └─ target = "inside"
   └─ else: Go  TK_IDENTIFIER  3:13
      └─ target = "outside"
```

The `else` belongs to the inner `if`, the one testing `raining`, whatever the
indentation suggests.

![The else joins the nearest if](../../../examples/bglab/06_dangling_else/results/if_else.svg)

*Figure 1.* The else joins the nearest if

*Figure 2.* The same tree beside the program [Open the page](../../../examples/bglab/06_dangling_else/results/if_else.html).

## The grammar report

```text
bglab check if_else.bg --sets
```

```text
...
Rules: what each can begin with (FIRST), what can come after it (FOLLOW)
<start>
  FIRST     'go', 'if'
  FOLLOW    <end of input>
  empty     never
<statement>
  FIRST     'go', 'if'
  FOLLOW    'else', <end of input>
  empty     never

Forks: where the parser chooses, and what each branch begins with
<statement> at if_else.bg:16:5, 2 branches - LL(1)
  1  16:5    'if'
  2  36:5    'go'
<statement> at if_else.bg:28:9, 2 branches - not LL(1)
  1  28:9    'else'
  2  27:5    empty, then FOLLOW(<statement>): 'else', <end of input>
  conflict: branches 1 and 2 can both begin with 'else'

LL(1): not at 1 of 2 forks
if_else.bg:28:9: warning: rule <statement> is not LL(1) here: branches 1 and 2 can both begin with 'else'
```

Branch 2 of the second fork is the way out of `[ 'else' <statement> ]?`. It
reads nothing, so it begins with FOLLOW of `<statement>`, and `else` is in
that set because a statement can stand right before the `else` of an
enclosing `if`.

## Things to try

- End every `if` with `end`, so that each `if` closes before an outer `else`
  can come, and check the report again.
- Give the language braces around each branch, as the starter
  [10_tiny_imperative](10_tiny_imperative.md) does.
