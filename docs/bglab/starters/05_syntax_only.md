<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 05 Syntax only

A small turtle language - move forward, turn, lift or lower the pen, repeat a
block - and a grammar with no snippets at all. It says whether a program is
well formed and builds no tree. Every grammar can start like this; the
snippets that build a tree can come one rule at a time.

## What it shows

- **A syntax check**: a grammar without snippets, and `syntax OK`.
- **Recursion through a block**: `repeat` holds commands, and a command may be
  another `repeat`.
- **Keywords** the grammar quotes: `forward`, `turn`, `pen`, `up`, `down` and
  `repeat`.

## The grammar

`turtle.bg`:

```text
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// bglab-sample: input.txt

// A grammar with no assembler snippets: it says whether a program is well
// formed, and builds no tree. Every grammar starts like this; the snippets
// that build a tree can come one rule at a time.
//
// A small turtle language. `repeat` holds a block of commands, and a block
// may hold another `repeat`, so the rules are recursive.

<start> = <command> [ <command> ] ;

<command> =
    'forward' # ';'
    ,
    'turn' # ';'
    ,
    'pen' <pen_state> ';'
    ,
    'repeat' # '[' <command> [ <command> ] ']'
    ;

<pen_state> = 'up' , 'down' ;
```

## The program

`input.txt`:

```text
pen down;
repeat 4 [
  forward 50;
  repeat 2 [ turn 45; ]
]
pen up;
```

## The check

```text
bglab parse turtle.bg input.txt
```

```text
input.txt: syntax OK
```

`bglab check` says that the grammar builds no tree:

```text
grammar      turtle.bg
rules        3
node types   none - the grammar checks syntax only
fields       none
...
```

## The grammar report

The block's loop is a fork: another command, or the `]` that closes the
block. Its two branches begin with different tokens, so it is LL(1).

```text
...
Forks: where the parser chooses, and what each branch begins with
<start> at turtle.bg:13:23, 2 branches - LL(1)
  1  13:23   'forward', 'pen', 'repeat', 'turn'
  2  13:21   empty, then FOLLOW(<start>): <end of input>
<command> at turtle.bg:16:5, 4 branches - LL(1)
  1  16:5    'forward'
  2  18:5    'turn'
  3  20:5    'pen'
  4  22:5    'repeat'
<command> at turtle.bg:22:32, 2 branches - LL(1)
  1  22:32   'forward', 'pen', 'repeat', 'turn'
  2  22:30   ']'
<pen_state> at turtle.bg:25:15, 2 branches - LL(1)
  1  25:15   'up'
  2  25:22   'down'

LL(1): every fork
```

## Things to try

- Give `<command>` snippets that build a node per command, one alternative at
  a time, and watch the tree grow.
- Allow `repeat` blocks to be empty, `repeat 3 [ ]`, and check that the fork
  is still LL(1).
