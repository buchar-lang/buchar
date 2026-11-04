<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# When bglab refuses

`bglab` says what it refused, where, and with which exit code. The code says
which of the three inputs is wrong: the command line (2), the grammar (3), or
the program (4). Each section below is one refusal as `bglab` prints it, then
what causes it and the repair. The last section is the mistake that is not
refused at all.

A program's message names the file, line and column, and quotes the line with
a caret under the place. A line `got token: id=..., lexeme='...'` under it
names the token the parser stood on.

---

## The command line: exit code 2

### A picture of a grammar that builds no tree

```text
$ bglab parse go.bg go.txt --tree svg
bglab parse: --tree svg draws a tree, and this grammar's snippets create no node; it checks syntax only
```

Every view but `text` draws a tree, and a grammar without snippets checks
syntax only. Add the instructions that build the tree, or leave out `--tree`.

### One view, several programs

```text
$ bglab parse calc.bg one.txt two.txt --tree json
bglab parse: --tree json takes exactly one source
```

The text view parses several programs in turn; every other view writes one
document for one program. Run `bglab` once per program.

---

## The grammar: exit code 3

### A rule without its semicolon

`rules.bg`:

```text
<start> = <greeting> ;

<greeting> = 'hello' $
```

```text
$ bglab check rules.bg
rules.bg:3:22: error: Expected ';' (TK_SEMI) after rule, got <end of file>.
<greeting> = 'hello' $
---------------------^
bglab: the grammar 'rules.bg' has errors
```

Every rule ends with `;`. The place reported is where the grammar parser
looked for it - here the end of the file.

### A rule used and never written

`rules.bg`:

```text
<start> = <greeting> [ <greeting> ] ;

<greting> = 'hello' $ ';' ;
```

```text
$ bglab check rules.bg
rules.bg:1:11: error: Undefined symbol 'greeting'
<start> = <greeting> [ <greeting> ] ;
----------^~~~~~~~~~
bglab: the grammar 'rules.bg' has errors
```

A rule's name is matched exactly, so `<greting>` is another rule. The message
points at the first use of the missing one.

### No `<start>`

`rules.bg`:

```text
<program> = 'hello' $ ';' ;
```

```text
$ bglab check rules.bg
rules.bg:1:27: error: Undefined symbol 'start'
<program> = 'hello' $ ';' ;
--------------------------^
bglab: the grammar 'rules.bg' has errors
```

Reading starts at `<start>`, so every grammar needs one.

### A rule written twice

`rules.bg`:

```text
<start> = <greeting> ;

<greeting> = 'hello' ;

<greeting> = 'hi' ;
```

```text
$ bglab check rules.bg
rules.bg:5:1: error: Rule <greeting> is defined twice; its first definition is at rules.bg:3:1.
<greeting> = 'hi' ;
^~~~~~~~~~
bglab: the grammar 'rules.bg' has errors
```

A rule has one body. Join the two with `,`: `<greeting> = 'hello' , 'hi' ;`.

### A `[ ]` that repeats nothing

`rules.bg`:

```text
<start> = [ <word> ] ;

<word> = $ , empty ;
```

```text
$ bglab check rules.bg
rules.bg:1:11: error: This [ ] repeats a body that can match nothing, so it would repeat forever. Make the body read at least one token.
<start> = [ <word> ] ;
----------^
bglab: the grammar 'rules.bg' has errors
```

`<word>` can match nothing, so a pass round the loop could read no token, and
the loop would never end. Let the bracket hold only what reads a token -
`[ $ ]` - and leave the choice of nothing to the bracket.

### A rule that begins with itself

`rules.bg`:

```text
<start> = <sum> ;

<sum> = <sum> '+' # , # ;
```

```text
$ bglab check rules.bg
rules.bg:3:1: error: Rule <sum> is left-recursive: <sum> -> <sum>. A parser that reads from the left would enter it forever.
<sum> = <sum> '+' # , # ;
^~~~~
bglab: the grammar 'rules.bg' has errors
```

The parser reads from the left, so it would enter `<sum>` again before reading
anything, without end. Read the first number, then the rest in a loop:

`rules.bg`:

```text
<start> = <sum> ;

<sum> = # [ '+' # ] ;
```

`sums.txt`:

```text
1 + 2 + 3
```

```text
$ bglab parse rules.bg sums.txt
sums.txt: syntax OK
```

### `predict` in the middle of a choice

`rules.bg`:

```text
<start> = 'go' $ , predict 'stop' ;
```

```text
$ bglab check rules.bg
rules.bg:1:20: error: 'predict' must begin the first alternative of a rule or of a [ ].
<start> = 'go' $ , predict 'stop' ;
-------------------^~~~~~~
bglab: the grammar 'rules.bg' has errors
```

`predict` chooses between all the alternatives of its rule or its `[ ]`, so it
stands first: `<start> = predict 'go' $ , 'stop' ;`.

### An instruction bglab does not know

`rules.bg`:

```text
<start> = $ : { CREATE RA Name; SETA NAME $; PUSHA } ;
```

```text
$ bglab check rules.bg
rules.bg:1:15: error: Invalid assembler snippet: Unknown assembler opcode: 'PUSHA'
<start> = $ : { CREATE RA Name; SETA NAME $; PUSHA } ;
--------------^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  while parsing rule: start
bglab: the grammar 'rules.bg' has errors
```

The register is a separate word: `PUSH RA`. [Tree-building
instructions](../reference/tree_instructions.md) lists every instruction. The
whole snippet is underlined, because the snippet is read as one unit.

### A `#lexer` line with an unknown key

`rules.bg`:

```text
#lexer caseSensitive false

<start> = 'hello' $ ';' ;
```

```text
$ bglab check rules.bg
rules.bg:1:1: error: #lexer: unknown key 'caseSensitive'; a line takes one of: identifiersCaseSensitive, skipCommentsToWhitespace, handleDirectives, emitNewline, includePaths, delimiters, delimiter
```

The message lists every key a line takes; this one is
`identifiersCaseSensitive`.

---

## The program: exit code 4

### A program the grammar does not describe

`hello.bg`:

```text
<start> = <greeting> [ <greeting> ] ;

<greeting> = 'hello' $ ';' ;
```

`hello.txt`:

```text
hello world;
hello there
hello again;
```

```text
$ bglab parse hello.bg hello.txt
hello.txt:3:1: error: Unexpected token. Expected ';', got 'hello'. While matching rule: greeting.
hello again;
^~~~~
  got token: id=2000, lexeme='hello'
```

The parser reports the first token it could not use, and the rule it was in.
The mistake is often just before it: here the `;` missing at the end of line
2 is reported at the `hello` that begins line 3.

### A token no branch can begin, under `predict!`

`commands.bg`:

```text
<start> = <command> [ <command> ] ;

<command> = predict! 'go' $ ';' , 'stop' ';' ;
```

`commands.txt`:

```text
go north;
wait;
stop;
```

```text
$ bglab parse commands.bg commands.txt
commands.txt:2:1: error: Unexpected token. Expected one of { 'go', 'stop' }, got 'wait'. While matching rule: command.
wait;
^~~~
  got token: id=10, lexeme='wait'
```

`predict!` lists every token a branch can begin with. Add the branch the
program needs, or correct the program.

### `predict!` at the end of a list

`settings.bg`:

```text
<start> = <entry> [ <entry> ] ;

<entry> = predict! 'name' '=' @ ';' , 'size' '=' # ';' ;
```

`settings.txt`:

```text
name = "demo";
size = 12;
```

```text
$ bglab parse settings.bg settings.txt
settings.txt:2:10: error: Unexpected token. Expected one of { 'name', 'size' }, got <end of file>. While matching rule: entry.
size = 12;
---------^
  got token: id=1
```

Every entry is correct. After the last one the loop tries `<entry>` once
more, and `predict!` refuses the end of the program, which no branch begins.
A rule that a `[ ]` repeats takes plain `predict`, which lets the loop end.

### A choice one token cannot make

`conflict.bg`:

```text
<start> = <statement> [ <statement> ] ;

<statement> = predict! <assignment> , <call> ;

<assignment> = $ '=' # ';' ;

<call> = $ '(' ')' ';' ;
```

```text
$ bglab parse conflict.bg input.txt
input.txt:1:1: error: SYNERR-4: predict fork in rule 'statement' is not LL(1) (FIRST sets overlap or >1 epsilon branch).
x = 1;
^
  while matching rule: statement
  rule stack: start -> statement
  got token: id=10, lexeme='x'
```

Both branches of the `predict!` fork begin with an identifier.
`bglab check --sets` names the fork, and left factoring repairs it, as in
[Learn grammars with `bglab`](../../howto/learn_grammars_with_bglab.md).

### A grammar that leaves no node on the stack

`name.bg`:

```text
<start> = $ : { CREATE RA Name; SETA NAME $ } ;
```

```text
$ bglab parse name.bg name.txt
name.txt: error: ASTComputer::pop> POP from empty stack
```

The tree is the node on top of the stack when the program has been read. A
grammar that creates nodes and never pushes one leaves the stack empty. End
the snippet that completes a node with `PUSH`.

### A field set after `PUSH`

`name.bg`:

```text
<start> =
    $ : {
        CREATE RA Name;
        PUSH RA;
        SETA NAME $
    }
    ;
```

```text
$ bglab parse name.bg name.txt
name.txt:1:1: error: Parse error: ASTComputer::setField> empty register
world
^~~~~
  got token: id=10, lexeme='world'
```

`PUSH RA` moves the node to the stack and leaves `RA` empty. Set the fields
first and push last, or `POP` the node back before setting more.

### Attaching a register that holds no node

`pair.bg`:

```text
<start> =
    # : {
        CREATE RA Pair;
        SETNODEA FIRST RB;
        PUSH RA
    }
    ;
```

```text
$ bglab parse pair.bg pair.txt
pair.txt:1:1: error: Parse error: ASTComputer::setNode> src empty
1
^
  got token: id=11, lexeme='1'
```

`SETNODEA FIRST RB` attaches the node in `RB`, and nothing put one there.
`POP RB` takes a node off the stack into it.

### One node attached twice

`pair.bg`:

```text
<start> =
    # : {
        CREATE RB Number;
        SETB VALUE #;
        CREATE RA Pair;
        SETNODEA FIRST RB;
        SETNODEA SECOND RB;
        PUSH RA
    }
    ;
```

```text
$ bglab parse pair.bg pair.txt
pair.txt:1:1: error: Parse error: ASTComputer::setNode> child not in arena
1
^
  got token: id=11, lexeme='1'
```

A node is the child of one field only. Create a second node for the second
field.

### A snippet on a branch the parser leaves

`fields.bg`:

```text
<start> =
    <field> : {
        POP RA;
        CREATE RB Item;
        SETNODEB ITEM RA;
        PUSH RB;
        DUP
    }
    [
        <field> : {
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

<field> =
    <access> $ : {
        POP RB;
        CREATE RA Field;
        SETA NAME $;
        SETNODEA ACCESS RB;
        PUSH RA
    }
    ';'
    ;

<access> =
    'public' : { CREATE RA Public; PUSH RA }
    ,
    'private' : { CREATE RA Private; PUSH RA }
    ,
    empty : { CREATE RA Default; PUSH RA }
    ;
```

`fields.txt`:

```text
public name;
count;
private secret;
```

```text
$ bglab parse fields.bg fields.txt
fields.txt:3:15: error: Parsing failed: no AST in RA.
private secret;
--------------^
  got token: id=1
```

Every field is correct. After the last one, the loop tries `<field>` once
more. `<access>` takes its `empty` branch and its snippet pushes a `Default`
node; then `$` finds the end of the program and the loop ends, with a node on
the stack that the instructions after the loop do not expect. A snippet that
has run is not undone. Put the choice after a token, where the parser only
reaches it inside a field, as the optional type in [Grammar
patterns](grammar_patterns.md) does.

---

## Not refused: two nodes left on the stack

`two.bg`:

```text
<start> =
    # : { CREATE RA Number; SETA VALUE #; PUSH RA }
    $ : { CREATE RA Name; SETA NAME $; PUSH RA }
    ;
```

`two.txt`:

```text
1 x
```

```text
$ bglab parse two.bg two.txt
Name  TK_IDENTIFIER  1:3
└─ name = "x"
```

The tree is the node on top of the stack, and nodes below it are dropped
without a word: the `Number` above is gone. When a tree lacks a part the
program has, look for a snippet that pushes a node nobody pops.
