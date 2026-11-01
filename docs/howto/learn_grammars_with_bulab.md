<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Learn grammars with `bulab`

`bulab` reads two files - a grammar and a program written in the language the
grammar describes - and says whether the program is well formed. When the
grammar also says which nodes to build, `bulab` shows the syntax tree, as text
or as a picture. This page writes a first grammar, makes it build a tree, and
reads the tree. Five starter grammars come with `bulab`, in the
`examples/bulab` folder beside it, and the last section lists them.

A grammar file ends in `.bgsyn`. The program can be any text file.

**Getting it.** `bulab` is a download of its own, apart from the BUCHAR
compiler: an installer, `bulab-<version>-win-x64-setup.exe`, and a portable
`bulab-<version>-win-x64.zip` holding the same folder. The installer needs no
administrator rights. It puts `bulab` in
`%LOCALAPPDATA%\Programs\BUCLE\bulab` and, if you tick the box, on your
`PATH`; the zip runs from wherever you unpack it. Either way the folder holds
`bulab.exe`, this guide under `docs`, the starter grammars under
`examples\bulab` and the licences under `licenses`. Check that it runs:

```text
bulab version
```

---

## 1. A first grammar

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

```text
$ bulab parse hello.bgsyn hello.txt
hello.txt: syntax OK
```

A program the grammar does not describe is refused at the place it goes
wrong, with what the grammar expected there:

```text
$ bulab parse hello.bgsyn wrong.txt
wrong.txt:2:7: error: Unexpected token. Expected <identifier>, got '42'. While matching rule: greeting.
hello 42;
------^~
```

`bulab check hello.bgsyn` reads only the grammar: it reports a mistake in the
grammar itself, and says how the program will be read - which comments,
strings and characters it knows.

---

## 2. Build a tree

A grammar says *whether* a program is well formed. To say *what* it means, the
grammar builds a tree as it reads, with short instructions in `: { ... }` after
the part they belong to. They run each time that part is matched.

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
$ bulab parse greet.bgsyn greet.txt
Greeting  TK_IDENTIFIER  1:7
└─ name = "world"
```

The instructions work on four registers, `RA` to `RD`, and a stack:

| Instruction | Does |
| --- | --- |
| `CREATE RA Greeting` | make a new node of type `Greeting` in `RA` |
| `SETA NAME $` | give the node in `RA` a field `name` holding the identifier just read; `#` and `@` take a number or a string, `"text"` takes that text |
| `SETNODEA LHS RB` | give the node in `RA` a field `lhs` holding the node in `RB` |
| `PUSH RA` | put the node in `RA` on the stack |
| `POP RB` | take the top node off the stack into `RB` |
| `DUP` | push the top node a second time |

The letter after `SET` or `SETNODE` names the register: `SETB`, `SETNODEC`
and so on. Type names are yours to choose; `bulab` needs no list of them.

A node with children is built from nodes already on the stack. Each `<number>`
pushes one node, so after `1 + 2` the stack holds two, the right one on top:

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
$ bulab parse sum.bgsyn sum.txt
Add  TK_EOF  1:5
├─ lhs: Number  TK_NUMBER  1:1
│  └─ value = "1"
└─ rhs: Number  TK_NUMBER  1:5
   └─ value = "2"
```

When the program has been read, the node left on the stack is the root of the
tree.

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

```text
<expr> = <term> [ <add> ] ;
<add>  = '+' <term> : { ... } , '-' <term> : { ... } ;
<term> = <factor> [ <multiply> ] ;
```

* **Precedence** comes from nesting: an `<expr>` is made of `<term>`s, so a
  product is complete before a sum can take it as an operand.
* **Associativity** comes from the loop: each pass round `[ <add> ]` pops the
  tree built so far as its left operand, so `8 - 3 - 2` becomes
  `(8 - 3) - 2`.

The starter `01_arithmetic` is the whole grammar, with `/`, a unary minus and
brackets.

---

## 5. Lists

A list is built as a chain of cells, each holding one element in `item` and
the rest of the list in `next`. While the list grows, the stack keeps its
first cell, to hand back at the end, and its last, to append to:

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
they drop the last cell and leave the first.

`--flatten` shows each such chain as one list, numbered by its length. It
changes only the view:

```text
$ bulab parse statements.bgsyn input.txt --flatten
Program  TK_EOF  3:11
└─ body: [3]
   ├─ Let  TK_IDENTIFIER  1:5
   │  ├─ name = "width"
   │  └─ value: Number  TK_NUMBER  1:13
   │     └─ value = "3"
   ...
```

The starters `02_statements` and `03_json` build lists this way.

---

## 6. LL(1): choosing from one token

`bulab` reads a program from left to right and decides between alternatives
by looking at the next token. A grammar whose every choice can be made from
one token is **LL(1)**. `predict!` in front of a rule's alternatives asks the
parser to choose that way and to refuse the grammar where it cannot:

```text
<statement> = predict! <assignment> , <call> ;
<assignment> = $ '=' # ';' ;
<call> = $ '(' ')' ';' ;
```

Both alternatives begin with an identifier, so the tokens that can start them
- their **FIRST sets** - overlap, and one token cannot decide:

```text
input.txt:1:1: error: SYNERR-4: predict fork in rule 'statement' is not LL(1) (FIRST sets overlap or >1 epsilon branch).
x = 1;
^
```

**Left factoring** repairs it: read the shared beginning once, then choose
from what follows it.

```text
<statement> = $ <rest> ';' ;
<rest> = predict! '=' # , '(' ')' ;
```

`'='` and `'('` are different tokens, so the choice is now LL(1). The starter
`04_left_factoring` holds both grammars, with the instructions that build the
tree in each.

**Every choice at once.** `bulab check --sets` lists, for every rule, the
tokens it can begin with (FIRST) and the tokens that can come after it
(FOLLOW), then every place the parser chooses - a fork - with what each branch
begins with, and says whether one token decides it:

```text
$ bulab check conflict.bgsyn --sets
...
<statement> at conflict.bgsyn:39:15, 2 branches - not LL(1)
  1  39:15   <identifier>
  2  39:39   <identifier>
  conflict: branches 1 and 2 can both begin with <identifier>
```

A branch that can match nothing - the way out of a `[ ]` - begins with
whatever follows its rule, so the report also catches the conflicts FIRST sets
alone miss, such as the dangling `else`. Without `predict!` the parser simply
tries the branches in order, so a conflict is a lesson, not an error.

---

## 7. Pictures

`--tree` chooses the view of the tree. Every view but `text` takes one
program.

| View | What it is |
| --- | --- |
| `text` | the box-drawn tree above, the default |
| `json` | the tree as data, for another program to read |
| `svg` | a picture laid out by `bulab`, for slides and handouts; pointing at a node shows its token |
| `html` | one page holding the picture and the program side by side: click a node to highlight the text it was built from, fold a subtree, and read a node's token and position |
| `dot` | a graph for Graphviz: `bulab parse g.bgsyn p.txt --tree dot -o tree.dot`, then `dot -Tpng tree.dot -o tree.png` |
| `mermaid` | a flowchart for Markdown and web pages that draw Mermaid |

```text
$ bulab parse arithmetic.bgsyn input.txt --tree html -o tree.html
```

`-o` writes the view to a file. An `svg` or `html` file is complete in
itself: it needs no network connection and no other program.

A picture can state who made it and on what terms, as two SPDX lines inside
the file, so the terms travel with it into a slide or a handout:

```text
$ bulab parse g.bgsyn p.txt --tree svg --copyright "2026 Your Name" --licence CC-BY-4.0 -o tree.svg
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

**Beside the grammar in VS Code.** The *BUCLE Grammar (BGSYN)* extension shows
the `html` view next to the grammar you are editing. Run *Show Parse Tree*
from the button above a `.bgsyn` file. Saving the grammar or the program draws
the tree again, errors appear in the Problems panel at their line, and a click
on a node selects its text in the program. A comment in the grammar names the
program to parse:

```text
// bulab-sample: input.txt
```

The path is relative to the grammar. A grammar without the comment asks for a
program once; *Choose Sample Source* picks another. The extension finds
`bulab` on your `PATH` or in the installer's folder; the `bulab.path` setting
names any other copy.

---

## 8. The program's lexer

Before a program is parsed it is cut into tokens: names, numbers, strings,
punctuation. Without other instructions `bulab` reads programs the way C does:
names are case-sensitive, strings are in `"..."`, and comments are `//` to the
end of the line or `/* ... */`. A grammar can state its own rules with
`#lexer` lines, for example a language whose keywords ignore case:

```text
#lexer identifiersCaseSensitive false
```

`bulab check` shows the lexer a grammar ends up with. The `bulab` command
reference lists every `#lexer` setting.

---

## 9. A contract for the tree

A compiler reads the tree a grammar builds, so the two must agree on what a
tree may hold: which node types, which fields each has, and whether a field
holds a value or another node. Written down, that agreement is a **schema**,
and `--ast` checks a tree against one. This schema describes the starter
`01_arithmetic`, but forgets its `Name` node:

```json
{
  "batches": [
    {
      "nodes": [
        { "name": "Binary", "fields": [ { "name": "op", "kind": "scalar" },
                                        { "name": "lhs", "kind": "child" },
                                        { "name": "rhs", "kind": "child" } ] },
        { "name": "Negate", "fields": [ { "name": "operand", "kind": "child" } ] },
        { "name": "Number", "fields": [ { "name": "value", "kind": "scalar" } ] }
      ]
    }
  ]
}
```

```text
$ bulab parse arithmetic.bgsyn input.txt --ast ast.json
input.txt:1:14: error: the schema has no node type 'Name'
  arithmetic.bgsyn:86:5: note: created by the snippet in rule <primary>
```

The error names both ends: where in the program the node was built, and which
snippet of the grammar built it. `bulab check arithmetic.bgsyn --ast ast.json`
finds the same from the grammar alone, before any program is written.

Each starter is a folder holding its grammars, a program `input.txt`, and a
`results` folder with what `bulab` makes of them: `<grammar>.check.txt` and
`<grammar>.parse.txt` are the output of `bulab check` and `bulab parse`,
`<grammar>.flat.txt` the same with `--flatten`, and `<grammar>.svg` and
`<grammar>.html` the pictures. What is in `results` may be reused under
CC-BY-4.0.

| Starter | Shows |
| --- | --- |
| `01_arithmetic` | precedence and associativity: `+ - * /`, a unary minus, brackets |
| `02_statements` | a program as a list of statements |
| `03_json` | a JSON subset: objects, arrays, strings, numbers, `true`, `false`, `null` |
| `04_left_factoring` | an LL(1) conflict refused by `predict!`, and its left-factored repair |
| `05_syntax_only` | a recursive turtle language with no instructions: syntax only |

To change one, copy its folder somewhere you can write, edit the grammar, and
run `bulab parse` on it again.

---

## See also

* [`bulab` command reference](../cli/bulab.md) - every command, option and exit code
