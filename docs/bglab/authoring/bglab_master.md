<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../cli/bglab.md"} -->
# `bglab` — the BUCLE grammar lab

`bglab` reads a `.bg` grammar and a source file, and checks the source
against the grammar. When the grammar's snippets create nodes, it also shows
the syntax tree they build. It needs nothing else: no language provider, no
manifest, no AST description - though it checks the tree against one when
given, and reports the FIRST and FOLLOW sets that make a grammar LL(1) or not.
It is the interpreting parser of the BUCLE compilers on its own, without
semantics, code generation or LLVM, so it is a small executable for
experimenting with LL(1) grammars. It is distributed on its own, apart from
the BUCHAR compiler; [Getting started](../bglab/user/getting_started.md) says
how to install it.

---

## Usage

```text
bglab check <grammar> [--sets] [--ast <schema.json>]
bglab parse <grammar> <source>... [--tree <view>] [--flatten] [-o <file>]
            [--copyright <text>] [--licence <spdx-id>] [--ast <schema.json>]
bglab version
bglab licence
```

`<view>` is `text`, `json`, `dot`, `mermaid`, `svg` or `html`.

A bare `bglab` prints the banner and this usage to standard error.

Every example below runs on the grammar `calc.bg`, sums and products of
numbers:

<!-- bglab-file {"case":"doc_cli_check","file":"calc.bg"} -->

### `check` — what a grammar builds and how it reads a source

<!-- bglab-run {"case":"doc_cli_check","outcome":"pass"} -->

* `rules` counts the rules reachable from `<start>`.
* `node types` and `fields` are every `CREATE` type and every `SET`/`SETNODE`
  field the grammar's snippets name. `none` means the grammar checks syntax
  and builds no tree.
* The rest is the lexer that will read a source: `bglab`'s defaults, or what
  the grammar's `#lexer` lines state instead (below).

### Options of `check`

* `--sets` — after the summary, the grammar report: every rule's FIRST and
  FOLLOW sets and whether it can be empty, every fork with what each branch
  begins with, and every LL(1) conflict (below).
* `--ast <schema.json>` — check every `CREATE` type and every `SET`/`SETNODE`
  field the grammar's snippets name against a schema, and add a `schema` row to
  the summary. Each type or field the schema does not declare is an
  `error:` at its snippet, on standard error, and the exit code is 3.

### `parse` — check sources, show the tree

<!-- bglab-file {"case":"doc_cli_parse","file":"input.txt"} -->

<!-- bglab-run {"case":"doc_cli_parse","outcome":"pass"} -->

Each node line is the node's type, then the token the parser stood on when
the node was created — its name, and its text when the node carries it — and
that token's `line:column`. A scalar field prints as `name = "value"`, a child
as `name: <node>`. Fields print in the order the grammar's snippets set them
on that node. Field names are lowercase, because `bglab` matches a field name
in any case.

A grammar whose snippets create no node is a syntax check, and a source it
accepts prints `<source>: syntax OK`.

Several sources are parsed in turn. In the text view each tree is preceded by
`-- <source> --`; a source that fails does not stop the others. Here `two.txt`
ends after its `*`; its diagnostic is on standard error, shown after the
trees:

<!-- bglab-run {"case":"doc_cli_sources","outcome":"source-error"} -->

### Options of `parse`

* `--tree <view>` — the view: `text` (the default), `json`, `dot`,
  `mermaid`, `svg` or `html`. Every view but `text` takes exactly one source;
  the four picture views need a grammar that builds a tree.
* `--flatten` — show every chain of `item`/`next` cells as one list, written
  `name: [N]`. A chain at the root becomes the root's `items` list. It changes
  the view only, never the tree.
* `-o, --output <file>` — write the view to a file, byte for byte, instead of
  standard output.
* `--copyright <text>`, `--licence <spdx-id>` — `svg` and `html` only: state
  `SPDX-FileCopyrightText` and `SPDX-License-Identifier` as two comment lines
  inside the picture, first in an SVG and after `<!DOCTYPE html>` in a page,
  so its terms travel with it. Neither may hold `--` or a line break. Without
  them a picture states nothing.
* `--ast <schema.json>` — check each tree against a schema, at the source and
  at the snippet (below). The view is written as usual.

On a Windows console the text view is written as UTF-16, so the box-drawing
characters and any non-ASCII lexeme show correctly whatever the console code
page is. A pipe or a file receives UTF-8.

---

## The JSON view

`--tree json` takes exactly one source and writes one document. For `1 + 2`:

<!-- bglab-run {"case":"doc_cli_json","outcome":"pass","head":"28"} -->

* `format` names the contract. A reader checks it first; a change in what an
  existing key means takes a new number.
* `source` is the path as given on the command line.
* `root` is `null` when the grammar builds no tree.
* A node has `type` and `fields`. It has `token`, `line` and `column` when it
  was created on a token, and `lexeme` only when it carries the token's text.
* A field has `name` and exactly one of `value` (a scalar), `node` (a child)
  or `list` (an array of nodes, with `--flatten`).

---

## The picture views

All four draw the same thing: one box per node, holding its type and its
scalar fields, and one edge per child, labelled with the field that holds it
- `lhs`, or `items[2]` for an element of a flattened list. A scalar longer
than 32 characters is cut in a box; the JSON view keeps it whole.

* `--tree dot` — a Graphviz digraph. `ordering=out` keeps children in field
  order, and a node's token is its tooltip. Draw it with
  `dot -Tsvg tree.dot -o tree.svg`.
* `--tree mermaid` — a Mermaid flowchart, for Markdown and web pages. Labels
  use Mermaid's entity codes (`#quot;`, `#lt;`) for characters Mermaid would
  read as syntax. Mermaid lays the tree out itself and becomes hard to read
  beyond a few dozen nodes; by default it refuses a diagram over 50,000
  characters or 500 edges. Use `svg` or `html` for a larger tree.
* `--tree svg` — the tree laid out by `bglab` itself, with a tidy-tree layout
  (Reingold and Tilford's, in the linear-time form of Buchheim, Jünger and
  Leipert): a parent is centred over its children and a subtree is drawn the
  same wherever it stands. It needs no script and no font beyond a monospace
  one; pointing at a node shows its token.
* `--tree html` — one offline page: the same picture, the source beside it,
  and a script that folds a subtree, reads out a node's token and source
  position, and highlights the source a node was built from. The page fetches
  nothing. Each source token states where it starts and where it ends, one past
  its last byte, as `data-line`, `data-col`, `data-end-line` and `data-end-col`,
  in the 1-based byte columns of the diagnostics; the `.bg` extension for VS
  Code reads them to select a node's source in the editor.

**A highlight is derived.** A node records only the token the parser stood
on when it created the node, and that token's start. The page lexes the
source again for the tokens' ends, and gives each node a span: a node without
children covers its own token; a node created after its children - a binary
operator, created on the token after its right operand - covers its first
child up to the token before its own; a node created on its first token, before
or among its children, covers that token up to its last child.

---

## The tree contract: `--ast`

A schema says which node types a tree may hold, which fields each has, and
whether a field holds a value (`scalar`) or a node (`child`). It is a
language's AST JSON, of which `bglab` reads only this much:

<!-- bglab-file {"case":"doc_cli_ast_ok","file":"schema.json"} -->

<!-- bglab-run {"case":"doc_cli_ast_ok","outcome":"pass"} -->

Every other key - a batch's `name`, a field's `type`, the C++ settings at the
top of a language's file - is ignored, so the AST JSON a BUCLE language is
generated from is a schema as it stands. A node type matches exactly; a field
name matches in any case. A field the schema declares and a tree never sets is
not a mismatch.

`bglab parse --ast` reports four mismatches, each at the source position of the
node - or of its nearest ancestor that has one - and, on an indented `note:`
line, at the snippet that created the node or set the field. This schema
declares `op` as a child, `lhs` as a scalar, no `rhs` and no `Number`:

<!-- bglab-file {"case":"doc_cli_ast","file":"schema.json"} -->

<!-- bglab-run {"case":"doc_cli_ast","outcome":"source-error","from":"input.txt:"} -->

Mismatches come in the order of the tree, a node before its children.

The same mismatch from the same snippet is reported once, at its first place
in the tree. Here two snippets set the fields of a `BinaryOp` - the one in
`<expr>` at line 5 and the one in `<term>` at line 19 - so each mismatch of
`op`, `lhs` and `rhs` is reported once for each. A snippet's position is that
of the grammar element it follows. `bglab` learns it from the parser, which
names each snippet as it runs it, so the note points at the snippet that did
it, not at every snippet that could have.

`bglab check --ast` reports what the grammar alone shows: a `CREATE` of a type
the schema lacks, and a `SET` or `SETNODE` of a field no node in the schema
declares.

<!-- bglab-run {"case":"doc_cli_ast_check","outcome":"grammar-error","from":"schema "} -->

A schema that is not JSON, or not of the shape above - a node without a
`name`, a `kind` other than `scalar` or `child`, a type or a field declared
twice - is refused at once with exit code 3.

---

## The grammar report: `--sets`

`bglab check --sets` adds the table a parser builds from the grammar. This
grammar has the dangling `else`: in `if a then if b then go x else go y` the
`else` could belong to either `if`.

<!-- bglab-file {"case":"doc_cli_sets","file":"statements.bg"} -->

<!-- bglab-run {"case":"doc_cli_sets","outcome":"pass","from":"Rules:"} -->

* Rules come in the order a walk from `<start>` first meets them. A token
  list is sorted; `<identifier>`, `<number>`, `<string>`, `<char>` and
  `<newline>` stand for the lexer's own tokens, and `<end of input>` for the
  end of the source.
* A **fork** is every place the parser chooses: between a rule's alternatives,
  and whether to enter, repeat or leave a `[ ]`. Each branch is numbered and
  placed at the grammar element it starts with; a bracket's way out is placed
  at its `[`.
* A branch that can be **empty** - a way out of a bracket, or an alternative
  that matches nothing - begins with whatever can follow its rule, its FOLLOW
  set. This is what shows the dangling `else` above, which FIRST sets alone
  would call LL(1).
* A fork is **LL(1)** when no token begins two of its branches. Every fork
  that is not ends the report as a `warning:` line.

A conflict is not an error, and the exit code stays 0. The parser takes the
first branch the next token can begin and does not return to try another once
that branch has read a token, so the later branch of a conflict is never taken
for a token both can begin with. Here the `else` is always read by the
nearest `if`. Only a `predict` fork, which commits to a branch on one token,
refuses a conflict. The sets come from the same FIRST computation the parsers
use for `predict`.

---

## The grammar's own lexer: `#lexer`

Without a language manifest, `bglab` reads sources with C-like defaults:
case-sensitive identifiers; `"..."` strings and `'...'` characters, both with
escapes; nested `/* */` and `//` comments; no directives; newlines skipped.

A grammar states its own lexer with `#lexer` lines. Each is
`#lexer <key> <JSON value>`, where the key is one of a manifest's
`generator.lexer.spec` keys, or `delimiter`, which adds one element of
`delimiters`:

<!-- bglab-file {"case":"doc_cli_lexer","file":"pascal.bg"} -->

<!-- bglab-run {"case":"doc_cli_lexer","outcome":"pass"} -->

<!-- bglab-file {"case":"doc_cli_lexer_parse","file":"hello.txt"} -->

<!-- bglab-run {"case":"doc_cli_lexer_parse","outcome":"pass"} -->

| Key | Value |
| --- | --- |
| `identifiersCaseSensitive`, `skipCommentsToWhitespace`, `handleDirectives`, `emitNewline` | `true` or `false` |
| `includePaths` | an array of strings |
| `delimiters` | an array of delimiter objects |
| `delimiter` | one delimiter object; repeatable |

A delimiter object needs `id` (`TK_STRING`, `TK_CHARLIT`, `TK_BLOCKTEXT`, or
another builtin token), `open` and `close`, and may carry `name`, `isComment`,
`allowNesting`, `includeDelims`, `allowEscapes` and `singleLine`. A `close` of
`"\n"` ends at the end of the line; a `singleLine` delimiter that meets a line
end before its `close` is refused at its opener.

* A key the lines state replaces the default; a key stated twice is an error.
* If the lines state any delimiter, they replace the delimiter list as a whole,
  so a Pascal-like grammar does not inherit `/* */`.
* A line may stand anywhere in the grammar, including an `#include`d module.
* An unknown key, a value of the wrong type, or an unknown delimiter member is
  refused at its `file:line:column`.

The BUCLE compilers read the same lines when they build a language from its
grammar, and a `#lexer` line wins over the language's manifest, so the lexer
`bglab` shows is the one a compiler built from the grammar uses.

---

## Exit codes

| Code | Meaning |
| --- | --- |
| `0` | every source was accepted |
| `1` | the `-o` file could not be written |
| `2` | usage: an unknown command or view, a missing argument, a view other than `text` with several sources, a picture view or `--ast` with a grammar that builds no tree, or `--copyright`/`--licence` outside `svg` and `html` |
| `3` | the grammar, or one of its `#lexer` lines, has an error; the `--ast` schema cannot be read; or `check --ast` found a type or field the schema does not declare |
| `4` | at least one source was refused, or with `--ast` built a tree that breaks the schema; its diagnostic is on standard error |

[When bglab refuses](../bglab/user/when_bglab_refuses.md) shows each message
with its repair.

---

## `version`

`bglab version` (also `--version`, `-V`) states the version, build number and
commit of the build, and the banner. `bglab` links no LLVM, so it states no
LLVM version.

---

## `licence`

`bglab licence` states what a redistributed `bglab` contains - this project's
lexer, grammar, parser and tree code, libc++, libunwind, the compiler-rt
builtins, the mingw-w64 runtime, nlohmann/json and cxxopts, and no LLVM or LLD
library - and that nothing it prints or draws places an obligation on its
user. It then reports which of the notice files that cover it are present
beside the executable, all in `licenses/`: this project's texts, the
nlohmann/json and cxxopts licences, the LLVM Project's licence as
`LLVM-LICENSE.TXT` and the mingw-w64 runtime notice as
`COPYING.MinGW-w64-runtime.txt`.

---

## See also

* [Learn grammars with `bglab`](../howto/learn_grammars_with_bglab.md) — a first grammar, the instructions that build a tree, reading it, and the starter grammars
* [Grammar language](../bglab/reference/grammar_language.md) — every element a grammar may hold
* [Tree-building instructions](../bglab/reference/tree_instructions.md) — every instruction a snippet may hold
