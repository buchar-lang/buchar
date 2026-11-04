<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../reference/grammar_language.md"} -->
# Grammar language

A `.bg` grammar is a list of rules, read from `<start>`. This page lists
everything a grammar may hold. The instructions inside `: { ... }` have a page
of their own, [Tree-building instructions](tree_instructions.md).

---

## A grammar file

<!-- bglab-file {"case":"doc_ref_grammar","file":"settings.bg"} -->

<!-- bglab-file {"case":"doc_ref_grammar","file":"settings.txt"} -->

<!-- bglab-run {"case":"doc_ref_grammar","outcome":"pass"} -->

* A **rule** is `<name> = ... ;`. A rule may also end with `.`, as the last
  one above does.
* Reading starts at **`<start>`**, which every grammar defines. The other rules
  may come in any order, and a rule may be used before it is written.
* **Comments** are `//` to the end of the line and `/* ... */`.
* Space and line breaks between elements carry no meaning.

---

## Elements

| Written | Matches |
| --- | --- |
| `<name>` | the rule `name` |
| `'text'`, `"text"` | exactly that text: a keyword such as `'while'`, or punctuation such as `':='` |
| `$` | an identifier |
| `#` | a number |
| `@` | a string, `"..."` unless the grammar's lexer says otherwise |
| `&` | a character, `'...'` unless the grammar's lexer says otherwise |
| `nl` | a line end, when the grammar's lexer emits line ends |
| `empty` | nothing: a branch that reads no token |
| `a b` | `a`, then `b` |
| `a , b` | `a` or `b` |
| `[ a ]`, `[ a ]*` | `a` any number of times, none included |
| `[ a ]?` | `a` once or not at all |
| `[ a ]+` | `a` once or more |
| `[ a , b ]` | `a` or `b`, as many times as the bracket's mark says |
| `predict a , b` | `a` or `b`, chosen from the next token |
| `predict! a , b` | the same, and a token neither can begin is an error at once |
| `cut` | nothing; commits to the branch it stands in |
| `recover( 't' )` | nothing; makes its rule a place to resume after a mistake, at the next `'t'` |
| `: { ... }` | after any element: the instructions to run when it matches |

Alternatives separate whole sequences, so `'a' 'b' , 'c'` is `'a' 'b'` or
`'c'`. Inside `[ ]` they choose within the bracket, and the mark after `]`
says how often:

<!-- bglab-file {"case":"doc_ref_bracket_choice","file":"moves.bg"} -->

<!-- bglab-file {"case":"doc_ref_bracket_choice","file":"moves.txt"} -->

<!-- bglab-run {"case":"doc_ref_bracket_choice","outcome":"pass"} -->

`[ <move> ]+` needs one move at least, so a program with none is refused:

<!-- bglab-file {"case":"doc_ref_one_or_more_empty","file":"none.txt"} -->

<!-- bglab-run {"case":"doc_ref_one_or_more_empty","outcome":"source-error"} -->

A keyword is a word the program's lexer reads as itself and never as an
identifier.

---

## How the parser chooses

The parser reads the program from left to right and keeps one token in view.
At every choice - between alternatives, and whether to enter, repeat or leave
a `[ ]` - it takes the first branch that token can begin, in the order the
grammar writes them. Once a branch has read a token, the parser does not go
back to try another. A grammar whose every choice can be made this way, with
no token beginning two branches, is **LL(1)**, and `bglab check --sets` shows
every choice and whether it is.

`predict` asks the parser to choose by the token, and refuses the grammar where
two branches can begin with it. It stands first in the first alternative of a
rule or of a `[ ]`, and chooses between that rule's or that bracket's
alternatives. `predict!` also refuses a token no branch can begin, at that
token:

<!-- bglab-file {"case":"doc_refuse_no_branch","file":"commands.bg"} -->

<!-- bglab-file {"case":"doc_refuse_no_branch","file":"commands.txt"} -->

<!-- bglab-run {"case":"doc_refuse_no_branch","outcome":"source-error"} -->

Use `predict!` where one of the branches must come. A rule that a `[ ]`
repeats is tried once more at the end of the list, so it takes plain
`predict`, which lets the list end; `<entry>` above uses it for that reason.
[When bglab refuses](../user/when_bglab_refuses.md) shows `predict!` in its
place.

`cut` and `recover( ... )` decide how a mistake is reported: [Grammar
patterns](../user/grammar_patterns.md) uses them to report every bad
statement of a program.

---

## Directives

A line beginning with `#` is a directive.

| Directive | Does |
| --- | --- |
| `#include "file.bg"` | reads another grammar file in its place, relative to this one |
| `#lexer <key> <value>` | states how the program is cut into tokens; the [command reference](../../cli/bglab.md) lists every key |

---

## Token names

A node line shows the token the parser stood on when the node was created.
Each kind of token has a name:

<!-- bglab-file {"case":"doc_ref_tokens","file":"tokens.txt"} -->

<!-- bglab-run {"case":"doc_ref_tokens","outcome":"pass"} -->

| Token | Name |
| --- | --- |
| an identifier, `$` | `TK_IDENTIFIER` |
| a number, `#` | `TK_NUMBER` |
| a string, `@` | `TK_STRING` |
| a character, `&` | `TK_CHARLIT` |
| a line end, `nl` | `TK_NEWLINE` |
| the end of the program | `TK_EOF` |
| a keyword or punctuation the grammar quotes | `TOK_` and its spelling: `TOK_WHILE`, and for punctuation the characters' names, `TOK_LPAREN`, `TOK_COLON_EQ` |

The node the rules create last - `Program`, after the end of the program - is
the root, and stands on `TK_EOF`.
