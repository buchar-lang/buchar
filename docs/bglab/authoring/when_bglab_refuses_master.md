<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../user/when_bglab_refuses.md"} -->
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

<!-- bglab-run {"case":"doc_refuse_picture","outcome":"usage-error"} -->

Every view but `text` draws a tree, and a grammar without snippets checks
syntax only. Add the instructions that build the tree, or leave out `--tree`.

### One view, several programs

<!-- bglab-run {"case":"doc_refuse_two_sources","outcome":"usage-error"} -->

The text view parses several programs in turn; every other view writes one
document for one program. Run `bglab` once per program.

---

## The grammar: exit code 3

### A rule without its semicolon

<!-- bglab-file {"case":"doc_refuse_semicolon","file":"rules.bg"} -->

<!-- bglab-run {"case":"doc_refuse_semicolon","outcome":"grammar-error"} -->

Every rule ends with `;`. The place reported is where the grammar parser
looked for it - here the end of the file.

### A rule used and never written

<!-- bglab-file {"case":"doc_refuse_undefined","file":"rules.bg"} -->

<!-- bglab-run {"case":"doc_refuse_undefined","outcome":"grammar-error"} -->

A rule's name is matched exactly, so `<greting>` is another rule. The message
points at the first use of the missing one.

### No `<start>`

<!-- bglab-file {"case":"doc_refuse_no_start","file":"rules.bg"} -->

<!-- bglab-run {"case":"doc_refuse_no_start","outcome":"grammar-error"} -->

Reading starts at `<start>`, so every grammar needs one.

### A rule written twice

<!-- bglab-file {"case":"doc_refuse_rule_twice","file":"rules.bg"} -->

<!-- bglab-run {"case":"doc_refuse_rule_twice","outcome":"grammar-error"} -->

A rule has one body. Join the two with `,`: `<greeting> = 'hello' , 'hi' ;`.

### A `[ ]` that repeats nothing

<!-- bglab-file {"case":"doc_refuse_empty_loop","file":"rules.bg"} -->

<!-- bglab-run {"case":"doc_refuse_empty_loop","outcome":"grammar-error"} -->

`<word>` can match nothing, so a pass round the loop could read no token, and
the loop would never end. Let the bracket hold only what reads a token -
`[ $ ]` - and leave the choice of nothing to the bracket.

### A rule that begins with itself

<!-- bglab-file {"case":"doc_refuse_left_recursion","file":"rules.bg"} -->

<!-- bglab-run {"case":"doc_refuse_left_recursion","outcome":"grammar-error"} -->

The parser reads from the left, so it would enter `<sum>` again before reading
anything, without end. Read the first number, then the rest in a loop:

<!-- bglab-file {"case":"doc_refuse_left_recursion_fixed","file":"rules.bg"} -->

<!-- bglab-file {"case":"doc_refuse_left_recursion_fixed","file":"sums.txt"} -->

<!-- bglab-run {"case":"doc_refuse_left_recursion_fixed","outcome":"pass"} -->

### `predict` in the middle of a choice

<!-- bglab-file {"case":"doc_refuse_predict_place","file":"rules.bg"} -->

<!-- bglab-run {"case":"doc_refuse_predict_place","outcome":"grammar-error"} -->

`predict` chooses between all the alternatives of its rule or its `[ ]`, so it
stands first: `<start> = predict 'go' $ , 'stop' ;`.

### An instruction bglab does not know

<!-- bglab-file {"case":"doc_refuse_instruction","file":"rules.bg"} -->

<!-- bglab-run {"case":"doc_refuse_instruction","outcome":"grammar-error"} -->

The register is a separate word: `PUSH RA`. [Tree-building
instructions](../reference/tree_instructions.md) lists every instruction. The
whole snippet is underlined, because the snippet is read as one unit.

### A `#lexer` line with an unknown key

<!-- bglab-file {"case":"doc_refuse_lexer_key","file":"rules.bg"} -->

<!-- bglab-run {"case":"doc_refuse_lexer_key","outcome":"grammar-error"} -->

The message lists every key a line takes; this one is
`identifiersCaseSensitive`.

---

## The program: exit code 4

### A program the grammar does not describe

<!-- bglab-file {"case":"doc_refuse_unexpected","file":"hello.bg"} -->

<!-- bglab-file {"case":"doc_refuse_unexpected","file":"hello.txt"} -->

<!-- bglab-run {"case":"doc_refuse_unexpected","outcome":"source-error"} -->

The parser reports the first token it could not use, and the rule it was in.
The mistake is often just before it: here the `;` missing at the end of line
2 is reported at the `hello` that begins line 3.

### A token no branch can begin, under `predict!`

<!-- bglab-file {"case":"doc_refuse_no_branch","file":"commands.bg"} -->

<!-- bglab-file {"case":"doc_refuse_no_branch","file":"commands.txt"} -->

<!-- bglab-run {"case":"doc_refuse_no_branch","outcome":"source-error"} -->

`predict!` lists every token a branch can begin with. Add the branch the
program needs, or correct the program.

### `predict!` at the end of a list

<!-- bglab-file {"case":"doc_refuse_predict_loop","file":"settings.bg"} -->

<!-- bglab-file {"case":"doc_refuse_predict_loop","file":"settings.txt"} -->

<!-- bglab-run {"case":"doc_refuse_predict_loop","outcome":"source-error"} -->

Every entry is correct. After the last one the loop tries `<entry>` once
more, and `predict!` refuses the end of the program, which no branch begins.
A rule that a `[ ]` repeats takes plain `predict`, which lets the loop end.

### A choice one token cannot make

<!-- bglab-file {"case":"doc_learn_conflict","file":"conflict.bg"} -->

<!-- bglab-run {"case":"doc_learn_conflict","outcome":"source-error"} -->

Both branches of the `predict!` fork begin with an identifier.
`bglab check --sets` names the fork, and left factoring repairs it, as in
[Learn grammars with `bglab`](../../howto/learn_grammars_with_bglab.md).

### A grammar that leaves no node on the stack

<!-- bglab-file {"case":"doc_refuse_empty_stack","file":"name.bg"} -->

<!-- bglab-run {"case":"doc_refuse_empty_stack","outcome":"source-error"} -->

The tree is the node on top of the stack when the program has been read. A
grammar that creates nodes and never pushes one leaves the stack empty. End
the snippet that completes a node with `PUSH`.

### A field set after `PUSH`

<!-- bglab-file {"case":"doc_refuse_pushed_register","file":"name.bg"} -->

<!-- bglab-run {"case":"doc_refuse_pushed_register","outcome":"source-error"} -->

`PUSH RA` moves the node to the stack and leaves `RA` empty. Set the fields
first and push last, or `POP` the node back before setting more.

### Attaching a register that holds no node

<!-- bglab-file {"case":"doc_refuse_empty_register","file":"pair.bg"} -->

<!-- bglab-run {"case":"doc_refuse_empty_register","outcome":"source-error"} -->

`SETNODEA FIRST RB` attaches the node in `RB`, and nothing put one there.
`POP RB` takes a node off the stack into it.

### One node attached twice

<!-- bglab-file {"case":"doc_refuse_attached_twice","file":"pair.bg"} -->

<!-- bglab-run {"case":"doc_refuse_attached_twice","outcome":"source-error"} -->

A node is the child of one field only. Create a second node for the second
field.

### A snippet on a branch the parser leaves

<!-- bglab-file {"case":"doc_refuse_abandoned","file":"fields.bg"} -->

<!-- bglab-file {"case":"doc_refuse_abandoned","file":"fields.txt"} -->

<!-- bglab-run {"case":"doc_refuse_abandoned","outcome":"source-error"} -->

Every field is correct. After the last one, the loop tries `<field>` once
more. `<access>` takes its `empty` branch and its snippet pushes a `Default`
node; then `$` finds the end of the program and the loop ends, with a node on
the stack that the instructions after the loop do not expect. A snippet that
has run is not undone. Put the choice after a token, where the parser only
reaches it inside a field, as the optional type in [Grammar
patterns](grammar_patterns.md) does.

---

## Not refused: two nodes left on the stack

<!-- bglab-file {"case":"doc_refuse_two_roots","file":"two.bg"} -->

<!-- bglab-file {"case":"doc_refuse_two_roots","file":"two.txt"} -->

<!-- bglab-run {"case":"doc_refuse_two_roots","outcome":"pass"} -->

The tree is the node on top of the stack, and nodes below it are dropped
without a word: the `Number` above is gone. When a tree lacks a part the
program has, look for a snippet that pushes a node nobody pops.
