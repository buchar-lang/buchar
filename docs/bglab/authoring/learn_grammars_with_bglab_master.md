<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../howto/learn_grammars_with_bglab.md"} -->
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

<!-- bglab-file {"case":"doc_learn_hello","file":"hello.bg"} -->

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

<!-- bglab-file {"case":"doc_learn_hello","file":"hello.txt"} -->

<!-- bglab-run {"case":"doc_learn_hello","outcome":"pass"} -->

A program the grammar does not describe is refused at the place it goes
wrong, with what the grammar expected there:

<!-- bglab-file {"case":"doc_learn_hello_wrong","file":"wrong.txt"} -->

<!-- bglab-run {"case":"doc_learn_hello_wrong","outcome":"source-error"} -->

`bglab check` reads only the grammar. It reports a mistake in the grammar
itself, and says how a program will be read - which comments, strings and
characters it knows:

<!-- bglab-run {"case":"doc_learn_hello_check","outcome":"pass"} -->

---

## 2. Build a tree

A grammar says *whether* a program is well formed. To say *what* it means, the
grammar builds a tree as it reads, with short instructions in `: { ... }` after
the part they belong to. They run each time that part is matched.

<!-- bglab-file {"case":"doc_learn_greet","file":"greet.bg"} -->

<!-- bglab-run {"case":"doc_learn_greet","outcome":"pass"} -->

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

<!-- bglab-file {"case":"doc_learn_sum","file":"sum.bg"} -->

<!-- bglab-run {"case":"doc_learn_sum","outcome":"pass"} -->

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

<!-- bglab-file {"case":"doc_learn_precedence","file":"expr.bg"} -->

<!-- bglab-file {"case":"doc_learn_precedence","file":"expr.txt"} -->

<!-- bglab-run {"case":"doc_learn_precedence","outcome":"pass"} -->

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

<!-- bglab-file {"case":"doc_learn_list","file":"statements.bg","region":"list"} -->

Instructions after a whole `[ ... ]` run once, when the repetition ends; here
they drop the last cell and leave the first. Each `<statement>` leaves one
`Let` node on the stack:

<!-- bglab-file {"case":"doc_learn_list","file":"statements.txt"} -->

<!-- bglab-run {"case":"doc_learn_list","outcome":"pass"} -->

`--flatten` shows each such chain as one list, numbered by its length. It
changes only the view:

<!-- bglab-run {"case":"doc_learn_list_flat","outcome":"pass"} -->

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

<!-- bglab-file {"case":"doc_learn_conflict","file":"conflict.bg"} -->

Both alternatives begin with an identifier, so the tokens that can start them
- their **FIRST sets** - overlap, and one token cannot decide:

<!-- bglab-run {"case":"doc_learn_conflict","outcome":"source-error"} -->

Without `predict!` the grammar is accepted, but `<call>` is never reached: a
statement that begins with a name always goes into `<assignment>`, so `f();`
is refused at its `(`. `predict!` turns that silent dead end into a message
about the grammar.

**Left factoring** repairs it: read the shared beginning once, then choose
from what follows it.

<!-- bglab-file {"case":"doc_learn_factored","file":"factored.bg"} -->

<!-- bglab-file {"case":"doc_learn_factored","file":"input.txt"} -->

<!-- bglab-run {"case":"doc_learn_factored","outcome":"pass"} -->

`'='` and `'('` are different tokens, so the choice is now LL(1). The starter
[04_left_factoring](../bglab/starters/04_left_factoring.md) holds both
grammars, with the instructions that build the tree in each.

**Every choice at once.** `bglab check --sets` lists, for every rule, the
tokens it can begin with (FIRST) and the tokens that can come after it
(FOLLOW), then every place the parser chooses - a fork - with what each branch
begins with, and says whether one token decides it:

<!-- bglab-run {"case":"doc_learn_conflict_sets","outcome":"pass","from":"<statement> at"} -->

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

<!-- bglab-file {"case":"doc_learn_lexer","file":"commands.bg"} -->

<!-- bglab-file {"case":"doc_learn_lexer","file":"commands.txt"} -->

<!-- bglab-run {"case":"doc_learn_lexer","outcome":"pass"} -->

`bglab check` shows the lexer a grammar ends up with:

<!-- bglab-run {"case":"doc_learn_lexer_check","outcome":"pass","from":"identifiers","head":"1"} -->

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

<!-- bglab-file {"case":"doc_learn_schema","file":"ast.json"} -->

<!-- bglab-run {"case":"doc_learn_schema","outcome":"source-error","from":"expr.txt:"} -->

The error names both ends: where in the program the node was built, and which
snippet of the grammar built it - here line 38 of `expr.bg`, the `$` branch of
`<factor>`. The tree is still drawn above the error. `bglab check --ast` finds
the same from the grammar alone, before any program is written:

<!-- bglab-run {"case":"doc_learn_schema_check","outcome":"grammar-error","from":"expr.bg:38"} -->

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
