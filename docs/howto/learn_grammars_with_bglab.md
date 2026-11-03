<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Learn grammars with `bglab`

`bglab` reads two files - a grammar and a program written in the language the
grammar describes - and says whether the program is well formed. When the
grammar also says which nodes to build, `bglab` shows the syntax tree, as text
or as a picture. This page writes a first grammar, makes it build a tree, and
reads the tree. Ten starter grammars come with `bglab`, in the
`examples/bglab` folder beside it, and the last section lists them.

A grammar file ends in `.bg`. The program can be any text file. Every example
on this page is a pair of files and the command that reads them; save the two
files in one folder and run the command there.

[Getting started](../bglab/user/getting_started.md) says how to install
`bglab` and check that it runs.

---

## 1. A first grammar

`hello.bg`:

```text
<start> = <greeting> [ <greeting> ] ;

<greeting> = 'hello' $ ';' ;
```

A grammar is a list of **rules**. Each rule names a construct on the left and
says what it is made of on the right, ending with `;`. Reading starts at
`<start>`. This grammar accepts one or more greetings, each the word `hello`, a
name, and a semicolon.

| Written | Means |
| --- | --- |
| `<greeting>` | the rule of that name |
| `'hello'`, `';'` | exactly that text in the program |
| `$` | an identifier: a name such as `world` |
| `#` | a number |
| `@` | a string in double quotes |
| `&` | a character in single quotes |
| `a , b` | `a` or `b`: alternatives, between whole rule bodies |
| `[ a ]` | `a` repeated, zero or more times |
| `[ a ]?` | `a` once or not at all |

Check a program against it:

`hello.txt`:

```text
hello world;
hello bglab;
```

```text
$ bglab parse hello.bg hello.txt
hello.txt: syntax OK
```

A program the grammar does not describe is refused at the place it goes
wrong, with what the grammar expected there:

`wrong.txt`:

```text
hello world;
hello 42;
```

```text
$ bglab parse hello.bg wrong.txt
wrong.txt:2:7: error: Unexpected token. Expected <identifier>, got '42'. While matching rule: greeting.
hello 42;
------^~
  got token: id=11, lexeme='42'
```

`bglab check` reads only the grammar. It reports a mistake in the grammar
itself, and says how a program will be read - which comments, strings and
characters it knows:

```text
$ bglab check hello.bg
grammar      hello.bg
rules        2
node types   none - the grammar checks syntax only
fields       none
identifiers  case-sensitive
newlines     skipped
directives   off
string       "..."  escapes
char         '...'  escapes
comment      /*...*/  nested
comment      //... end of line
```

---

## 2. Build a tree

A grammar says *whether* a program is well formed. To say *what* it means, the
grammar builds a tree as it reads, with short instructions in `: { ... }` after
the part they belong to. They run each time that part is matched.

`greet.bg`:

```text
<start> = <greeting> ;

<greeting> =
    'hello' $ : {
        CREATE RA Greeting;
        SETA NAME $;
        PUSH RA
    }
    ';'
    ;
```

```text
$ bglab parse greet.bg greet.txt
Greeting  TK_IDENTIFIER  1:7
└─ name = "world"
```

The instructions work on four registers, `RA` to `RD`, and a stack:

| Instruction | Does |
| --- | --- |
| `CREATE RA Greeting` | make a new node of type `Greeting` in `RA` |
| `SETA NAME $` | give the node in `RA` a field `name` holding the identifier just read; `#`, `@` and `&` take a number, a string or a character, `"text"` takes that text |
| `SETNODEA LHS RB` | give the node in `RA` a field `lhs` holding the node in `RB` |
| `PUSH RA` | put the node in `RA` on the stack |
| `POP RB` | take the top node off the stack into `RB` |
| `DUP` | push the top node a second time |

The letter after `SET` or `SETNODE` names the register: `SETB`, `SETNODEC`
and so on. Type names are yours to choose; `bglab` needs no list of them.
[Tree-building instructions](../bglab/reference/tree_instructions.md) lists
every instruction.

A node with children is built from nodes already on the stack. Each `<number>`
pushes one node, so after `1 + 2` the stack holds two, the right one on top:

`sum.bg`:

```text
<start> =
    <number> '+' <number> : {
        POP RC;
        POP RB;
        CREATE RA Add;
        SETNODEA LHS RB;
        SETNODEA RHS RC;
        PUSH RA
    }
    ;

<number> =
    # : {
        CREATE RA Number;
        SETA VALUE #;
        PUSH RA
    }
    ;
```

```text
$ bglab parse sum.bg sum.txt
Add  TK_EOF  1:5
├─ lhs: Number  TK_NUMBER  1:1
│  └─ value = "1"
└─ rhs: Number  TK_NUMBER  1:5
   └─ value = "2"
```

When the program has been read, the node on top of the stack is the root of
the tree.

---

## 3. Read the tree

Each node line is the node's **type**, then the **token** the parser was
standing on when the node was created - `TK_NUMBER` for a number,
`TK_IDENTIFIER` for a name, `TK_EOF` for the end of the program - and that
token's `line:column`. Under it come the node's fields, in the order they were
set: `name = "value"` for text, `name:` and a node for a child.

The token is where the parser stood, which is not always where the node's text
begins. `Greeting` was created on the name `world`, after `hello` had been
read, so it shows the name's position. `Add` above was created after both
numbers were read, when the parser stood at the end of the program.

Field names are shown in lower case whatever case the instructions use.

---

## 4. Precedence and associativity

In `8 - 3 - 2 * x`, the multiplication happens first, and the two
subtractions happen left to right. A grammar says both with its rules:

`expr.bg`:

```text
<start> = <expr> ;

// A sum is terms joined by + or -. Each pass round the loop pops the
// tree built so far as its left operand.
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

// A term is factors joined by * or /, so a product is complete
// before a sum takes it as an operand.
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
    ,
    '/' <factor> : {
        POP RC;
        POP RB;
        CREATE RA Binary;
        SETA OP "/";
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

`expr.txt`:

```text
8 - 3 - 2 * x
```

```text
$ bglab parse expr.bg expr.txt
Binary  TK_EOF  1:13
├─ op = "-"
├─ lhs: Binary  TOK_MINUS  1:7
│  ├─ op = "-"
│  ├─ lhs: Number  TK_NUMBER  1:1
│  │  └─ value = "8"
│  └─ rhs: Number  TK_NUMBER  1:5
│     └─ value = "3"
└─ rhs: Binary  TK_EOF  1:13
   ├─ op = "*"
   ├─ lhs: Number  TK_NUMBER  1:9
   │  └─ value = "2"
   └─ rhs: Name  TK_IDENTIFIER  1:13
      └─ name = "x"
```

* **Precedence** comes from nesting: an `<expr>` is made of `<term>`s, so a
  product is complete before a sum can take it as an operand. The `*` node is
  the right operand of the last `-`.
* **Associativity** comes from the loop: each pass round `[ <add> ]` pops the
  tree built so far as its left operand, so `8 - 3 - 2` becomes
  `(8 - 3) - 2`, and the first `-` is the left operand of the second.

The starter [01_arithmetic](../bglab/starters/01_arithmetic.md) adds a unary
minus.

---

## 5. Lists

A list is built as a chain of cells, each holding one element in `item` and
the rest of the list in `next`. While the list grows, the stack keeps its
first cell, to hand back at the end, and its last, to append to:

`statements.bg`:

```text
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
```

Instructions after a whole `[ ... ]` run once, when the repetition ends; here
they drop the last cell and leave the first. Each `<statement>` leaves one
`Let` node on the stack:

`statements.txt`:

```text
let width = 3;
let height = 4;
let depth = 5;
```

```text
$ bglab parse statements.bg statements.txt
Item  TOK_LET  2:1
├─ item: Let  TK_IDENTIFIER  1:5
│  ├─ name = "width"
│  └─ value: Number  TK_NUMBER  1:13
│     └─ value = "3"
└─ next: Item  TOK_LET  3:1
   ├─ item: Let  TK_IDENTIFIER  2:5
   │  ├─ name = "height"
   │  └─ value: Number  TK_NUMBER  2:14
   │     └─ value = "4"
   └─ next: Item  TK_EOF  3:14
      └─ item: Let  TK_IDENTIFIER  3:5
         ├─ name = "depth"
         └─ value: Number  TK_NUMBER  3:13
            └─ value = "5"
```

`--flatten` shows each such chain as one list, numbered by its length. It
changes only the view:

```text
$ bglab parse statements.bg statements.txt --flatten
Item  TOK_LET  2:1
└─ items: [3]
   ├─ Let  TK_IDENTIFIER  1:5
   │  ├─ name = "width"
   │  └─ value: Number  TK_NUMBER  1:13
   │     └─ value = "3"
   ├─ Let  TK_IDENTIFIER  2:5
   │  ├─ name = "height"
   │  └─ value: Number  TK_NUMBER  2:14
   │     └─ value = "4"
   └─ Let  TK_IDENTIFIER  3:5
      ├─ name = "depth"
      └─ value: Number  TK_NUMBER  3:13
         └─ value = "5"
```

The starters [02_statements](../bglab/starters/02_statements.md) and
[03_json](../bglab/starters/03_json.md) build lists this way, and
[Grammar patterns](../bglab/user/grammar_patterns.md) builds one with
separators.

---

## 6. LL(1): choosing from one token

`bglab` reads a program from left to right and decides between alternatives
by looking at the next token. It takes the first branch that token can begin,
and once a branch has read a token it does not go back to try another. A
grammar whose every choice can be made from one token is **LL(1)**.
`predict!` in front of a rule's alternatives asks the parser to choose that
way and to refuse the grammar where it cannot:

`conflict.bg`:

```text
<start> = <statement> [ <statement> ] ;

<statement> = predict! <assignment> , <call> ;

<assignment> = $ '=' # ';' ;

<call> = $ '(' ')' ';' ;
```

Both alternatives begin with an identifier, so the tokens that can start them
- their **FIRST sets** - overlap, and one token cannot decide:

```text
$ bglab parse conflict.bg input.txt
input.txt:1:1: error: SYNERR-4: predict fork in rule 'statement' is not LL(1) (FIRST sets overlap or >1 epsilon branch).
x = 1;
^
  while matching rule: statement
  rule stack: start -> statement
  got token: id=10, lexeme='x'
```

Without `predict!` the grammar is accepted, but `<call>` is never reached: a
statement that begins with a name always goes into `<assignment>`, so `f();`
is refused at its `(`. `predict!` turns that silent dead end into a message
about the grammar.

**Left factoring** repairs it: read the shared beginning once, then choose
from what follows it.

`factored.bg`:

```text
<start> = <statement> [ <statement> ] ;

<statement> = $ <rest> ';' ;

<rest> = predict! '=' # , '(' ')' ;
```

`input.txt`:

```text
x = 1;
f();
```

```text
$ bglab parse factored.bg input.txt
input.txt: syntax OK
```

`'='` and `'('` are different tokens, so the choice is now LL(1). The starter
[04_left_factoring](../bglab/starters/04_left_factoring.md) holds both
grammars, with the instructions that build the tree in each.

**Every choice at once.** `bglab check --sets` lists, for every rule, the
tokens it can begin with (FIRST) and the tokens that can come after it
(FOLLOW), then every place the parser chooses - a fork - with what each branch
begins with, and says whether one token decides it:

```text
$ bglab check conflict.bg --sets
...
<statement> at conflict.bg:3:15, 2 branches - not LL(1)
  1  3:15    <identifier>
  2  3:39    <identifier>
  conflict: branches 1 and 2 can both begin with <identifier>

LL(1): not at 1 of 2 forks
conflict.bg:3:15: warning: rule <statement> is not LL(1) here: branches 1 and 2 can both begin with <identifier>
```

A branch that can match nothing - the way out of a `[ ]` - begins with
whatever follows its rule, so the report also catches the conflicts FIRST sets
alone miss, such as the dangling `else` of the starter
[06_dangling_else](../bglab/starters/06_dangling_else.md).

---

## 7. Pictures

`--tree` chooses the view of the tree. Every view but `text` takes one
program.

| View | What it is |
| --- | --- |
| `text` | the box-drawn tree above, the default |
| `json` | the tree as data, for another program to read |
| `svg` | a picture laid out by `bglab`, for slides and handouts; pointing at a node shows its token |
| `html` | one page holding the picture and the program side by side: click a node to highlight the text it was built from, fold a subtree, and read a node's token and position |
| `dot` | a graph for Graphviz: `bglab parse g.bg p.txt --tree dot -o tree.dot`, then `dot -Tpng tree.dot -o tree.png` |
| `mermaid` | a flowchart for Markdown and web pages that draw Mermaid |

```text
bglab parse expr.bg expr.txt --tree html -o tree.html
```

`-o` writes the view to a file. An `svg` or `html` file is complete in
itself: it needs no network connection and no other program.

A picture can state who made it and on what terms, as two SPDX lines inside
the file, so the terms travel with it into a slide or a handout:

```text
bglab parse expr.bg expr.txt --tree svg --copyright "2026 Your Name" --licence CC-BY-4.0 -o tree.svg
```

**Mermaid's limits.** Mermaid lays the tree out itself, and its layout becomes
hard to read beyond a few dozen nodes. It refuses a diagram longer than
50,000 characters or with more than 500 edges unless the page that draws it
raises those limits. For a larger tree, use `svg` or `html`.

**Where a highlight comes from.** A node records only the token the parser
stood on when it was created, so the `html` view derives each node's span: a
node without children shows its own token; a node created after its children
shows them and what was read up to its token; a node created on its first
token shows that token up to its last child.

**Beside the grammar in VS Code.** The *BUCLE Grammar (BG)* extension shows
the `html` view next to the grammar you are editing; [Getting
started](../bglab/user/getting_started.md) says how to install it. Run *Show
Parse Tree* from the button above a `.bg` file. Saving the grammar or the
program draws the tree again, errors appear in the Problems panel at their
line, and a click on a node selects its text in the program. A comment in the
grammar names the program to parse:

```text
// bglab-sample: input.txt
```

The path is relative to the grammar. A grammar without the comment asks for a
program once; *Choose Sample Source* picks another. The extension finds
`bglab` on your `PATH` or in the installer's folder; the `bglab.path` setting
names any other copy.

---

## 8. The program's lexer

Before a program is parsed it is cut into tokens: names, numbers, strings,
punctuation. Without other instructions `bglab` reads programs the way C does:
names are case-sensitive, strings are in `"..."`, and comments are `//` to the
end of the line or `/* ... */`. A grammar can state its own rules with
`#lexer` lines, for example a language whose keywords ignore case:

`commands.bg`:

```text
#lexer identifiersCaseSensitive false

<start> = <command> [ <command> ] ;

<command> = 'print' # ';' ;
```

`commands.txt`:

```text
print 1;
PRINT 2;
Print 3;
```

```text
$ bglab parse commands.bg commands.txt
commands.txt: syntax OK
```

`bglab check` shows the lexer a grammar ends up with:

```text
$ bglab check commands.bg
...
identifiers  case-insensitive
...
```

The [command reference](../cli/bglab.md) lists every `#lexer` setting, and
the starter [07_own_lexer](../bglab/starters/07_own_lexer.md) states a whole
Pascal-like lexer.

---

## 9. A contract for the tree

A compiler reads the tree a grammar builds, so the two must agree on what a
tree may hold: which node types, which fields each has, and whether a field
holds a value or another node. Written down, that agreement is a **schema**,
and `--ast` checks a tree against one. This schema describes the grammar of
section 4, but forgets its `Name` node:

`ast.json`:

```json
{
  "batches": [
    {
      "nodes": [
        { "name": "Binary", "fields": [ { "name": "op",  "kind": "scalar" },
                                        { "name": "lhs", "kind": "child" },
                                        { "name": "rhs", "kind": "child" } ] },
        { "name": "Number", "fields": [ { "name": "value", "kind": "scalar" } ] }
      ]
    }
  ]
}
```

```text
$ bglab parse expr.bg expr.txt --ast ast.json
...
expr.txt:1:6: error: the schema has no node type 'Name'
  expr.bg:38:5: note: created by the snippet in rule <factor>
```

The error names both ends: where in the program the node was built, and which
snippet of the grammar built it - here line 38 of `expr.bg`, the `$` branch of
`<factor>`. The tree is still drawn above the error. `bglab check --ast` finds
the same from the grammar alone, before any program is written:

```text
$ bglab check expr.bg --ast ast.json
...
expr.bg:38:5: error: no node type in the schema has a field 'name' (in rule <factor>)
expr.bg:38:5: error: the schema has no node type 'Name' (in rule <factor>)
```

The starter [08_tree_contract](../bglab/starters/08_tree_contract.md) keeps a
schema the tree meets and one it breaks.

---

## 10. The starters

Each starter is a folder holding its grammars, a program `input.txt`, and a
`results` folder with what `bglab` makes of them: `<grammar>.check.txt`,
`<grammar>.sets.txt` and `<grammar>.parse.txt` are the output of `bglab
check`, `bglab check --sets` and `bglab parse`, `<grammar>.flat.txt` the same
with `--flatten`, `<grammar>.<schema>.ast.txt` a parse against a schema, and
`<grammar>.svg` and `<grammar>.html` the pictures. What is in `results` may
be reused under CC-BY-4.0.

| Starter | Shows |
| --- | --- |
| [01_arithmetic](../bglab/starters/01_arithmetic.md) | precedence and associativity: `+ - * /`, a unary minus, brackets |
| [02_statements](../bglab/starters/02_statements.md) | a program as a list of statements |
| [03_json](../bglab/starters/03_json.md) | a JSON subset: objects, arrays, strings, numbers, `true`, `false`, `null` |
| [04_left_factoring](../bglab/starters/04_left_factoring.md) | an LL(1) conflict refused by `predict!`, and its left-factored repair |
| [05_syntax_only](../bglab/starters/05_syntax_only.md) | a recursive turtle language with no instructions: syntax only |
| [06_dangling_else](../bglab/starters/06_dangling_else.md) | the conflict FOLLOW sets find and FIRST sets miss |
| [07_own_lexer](../bglab/starters/07_own_lexer.md) | a Pascal-like program read by a lexer the grammar states |
| [08_tree_contract](../bglab/starters/08_tree_contract.md) | a schema the tree meets, and one it breaks |
| [09_identifier_or_call](../bglab/starters/09_identifier_or_call.md) | a name, an assignment or a call, told apart from one token |
| [10_tiny_imperative](../bglab/starters/10_tiny_imperative.md) | a small whole language: variables, loops, conditions |

To change one, copy its folder somewhere you can write, edit the grammar, and
run `bglab parse` on it again.

---

## See also

* [Grammar patterns](../bglab/user/grammar_patterns.md) - the shapes a grammar takes again and again
* [Grammar language](../bglab/reference/grammar_language.md) - every element a grammar may hold
* [When bglab refuses](../bglab/user/when_bglab_refuses.md) - every message and its repair
* [`bglab` command reference](../cli/bglab.md) - every command, option and exit code
