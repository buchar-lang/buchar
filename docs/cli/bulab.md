<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `bulab` — the BUCLE grammar lab

`bulab` reads a `.bgsyn` grammar and a source file, and checks the source
against the grammar. When the grammar's assembler snippets create nodes, it
also shows the syntax tree they build. It needs nothing else: no language
provider, no manifest, no AST description. It is the interpreting parser of
`bucle parse --mode dynamic` on its own, without semantics, lowering or LLVM,
so it is a small executable for experimenting with LL(1) grammars.

---

## Usage

```text
bulab check <grammar>
bulab parse <grammar> <source>... [--tree <view>] [--flatten] [-o <file>]
            [--copyright <text>] [--licence <spdx-id>]
bulab version
bulab licence
```

`<view>` is `text`, `json`, `dot`, `mermaid`, `svg` or `html`.

A bare `bulab` prints the banner and this usage to standard error.

### `check` — what a grammar builds and how it reads a source

```text
$ bulab check calc.bgsyn
grammar      calc.bgsyn
rules        4
node types   BinaryOp, Number
fields       op, lhs, rhs, value
identifiers  case-sensitive
newlines     skipped
directives   off
string       "..."  escapes
char         '...'  escapes
comment      /*...*/  nested
comment      //... end of line
```

* `rules` counts the rules reachable from `<start>`.
* `node types` and `fields` are every `CREATE` type and every `SET`/`SETNODE`
  field the grammar's snippets name. `none` means the grammar checks syntax
  and builds no tree.
* The rest is the lexer that will read a source: `bulab`'s defaults, or what
  the grammar's `#lexer` lines state instead (below).

### `parse` — check sources, show the tree

```text
$ bulab parse calc.bgsyn input.txt
BinaryOp  TK_EOF  1:15
├─ op = "+"
├─ lhs: Number  TK_NUMBER  1:1
│  └─ value = "1"
└─ rhs: BinaryOp  TK_EOF  1:15
   ├─ op = "*"
   ...
```

Each node line is the node's type, then the token the parser stood on when
the node was created — its name, and its text when the node carries it — and
that token's `line:column`. A scalar field prints as `name = "value"`, a child
as `name: <node>`. Fields print in the order the grammar's snippets set them
on that node. Field names are lowercase, because the AST kernel keys fields
case-insensitively.

A grammar whose snippets create no node is a syntax check, and a source it
accepts prints `<source>: syntax OK`.

Several sources are parsed in turn. In the text view each tree is preceded by
`-- <source> --`; a source that fails does not stop the others.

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

On a Windows console the text view is written as UTF-16, so the box-drawing
characters and any non-ASCII lexeme show correctly whatever the console code
page is. A pipe or a file receives UTF-8.

---

## The JSON view

`--tree json` takes exactly one source and writes one document:

```json
{
  "format": "bulab-tree/1",
  "source": "input.txt",
  "root": {
    "type": "BinaryOp",
    "token": "TK_EOF",
    "line": 1,
    "column": 9,
    "fields": [
      { "name": "op",  "value": "+" },
      { "name": "lhs", "node": { "type": "Number", "token": "TK_NUMBER", "line": 1, "column": 1, "fields": [ ... ] } }
    ]
  }
}
```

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
* `--tree svg` — the tree laid out by `bulab` itself, with a tidy-tree layout
  (Reingold and Tilford's, in the linear-time form of Buchheim, Jünger and
  Leipert): a parent is centred over its children and a subtree is drawn the
  same wherever it stands. It needs no script and no font beyond a monospace
  one; pointing at a node shows its token.
* `--tree html` — one offline page: the same picture, the source beside it,
  and a script that folds a subtree, reads out a node's token and source
  position, and highlights the source a node was built from. The page fetches
  nothing. Each source token states where it starts and where it ends, one past
  its last byte, as `data-line`, `data-col`, `data-end-line` and `data-end-col`,
  in the 1-based byte columns of the diagnostics; the `.bgsyn` extension for VS
  Code reads them to select a node's source in the editor.

**A highlight is derived.** A node records only the token the parser stood
on when it created the node, and that token's start. The page lexes the
source again for the tokens' ends, and gives each node a span: a node without
children covers its own token; a node created after its children - a binary
operator, created on the token after its right operand - covers its first
child up to the token before its own; a node created on its first token, before
or among its children, covers that token up to its last child.

---

## The grammar's own lexer: `#lexer`

Without a language manifest, `bulab` reads sources with C-like defaults:
case-sensitive identifiers; `"..."` strings and `'...'` characters, both with
escapes; nested `/* */` and `//` comments; no directives; newlines skipped.

A grammar states its own lexer with `#lexer` lines. Each is
`#lexer <key> <JSON value>`, where the key is one of a manifest's
`generator.lexer.spec` keys, or `delimiter`, which adds one element of
`delimiters`:

```text
#lexer identifiersCaseSensitive false
#lexer delimiter {"id":"TK_STRING","name":"TK_STRING","open":"'","close":"'"}
#lexer delimiter {"id":"TK_BLOCKTEXT","name":"TK_BLOCKCOMMENT","open":"(*","close":"*)","isComment":true,"allowNesting":true}
#lexer delimiter {"id":"TK_BLOCKTEXT","name":"TK_LINECOMMENT","open":"//","close":"\n","isComment":true}

<start> = 'writeln' '(' @ ')' ';' ;
```

| Key | Value |
| --- | --- |
| `identifiersCaseSensitive`, `skipCommentsToWhitespace`, `handleDirectives`, `emitNewline` | `true` or `false` |
| `includePaths` | an array of strings |
| `delimiters` | an array of delimiter objects |
| `delimiter` | one delimiter object; repeatable |

A delimiter object needs `id` (`TK_STRING`, `TK_CHARLIT`, `TK_BLOCKTEXT`, or
another builtin token), `open` and `close`, and may carry `name`, `isComment`,
`allowNesting`, `includeDelims` and `allowEscapes`. A `close` of `"\n"` ends
at the end of the line.

* A key the lines state replaces the default; a key stated twice is an error.
* If the lines state any delimiter, they replace the delimiter list as a whole,
  so a Pascal-like grammar does not inherit `/* */`.
* A line may stand anywhere in the grammar, including an `#include`d module.
* An unknown key, a value of the wrong type, or an unknown delimiter member is
  refused at its `file:line:column`.

The same lines are honoured by every reader of a grammar: `bucle gen`, and
`bucle lex`, `parse` and `compile` in dynamic mode. Where a language manifest
also states the lexer, the `#lexer` lines win, so the generated lexer and the
dynamic one agree.

---

## Exit codes

| Code | Meaning |
| --- | --- |
| `0` | every source was accepted |
| `1` | the `-o` file could not be written |
| `2` | usage: an unknown command or view, a missing argument, a view other than `text` with several sources, a picture view of a grammar that builds no tree, or `--copyright`/`--licence` outside `svg` and `html` |
| `3` | the grammar, or one of its `#lexer` lines, has an error |
| `4` | at least one source was refused; its diagnostic is on standard error |

---

## `version`

`bulab version` (also `--version`, `-V`) states the version, build number and
commit of the build, and the banner. `bulab` links no LLVM, so it states no
LLVM version.

---

## `licence`

`bulab licence` states what a redistributed `bulab` contains - this project's
lexer, grammar, parser and tree code, libc++, libunwind, the compiler-rt
builtins, the mingw-w64 runtime, nlohmann/json and cxxopts, and no LLVM or LLD
library - and that nothing it prints or draws places an obligation on its
user. It then reports which of the notice files that cover it are present
beside the executable: `licenses/` and the two LLVM-Project and mingw-w64
texts under `lib/targets/x86_64-windows-ucrt/`, where the BUCHAR installation
keeps them.

---

## See also

* [Learn grammars with `bulab`](../howto/learn_grammars_with_bulab.md) — a first grammar, the instructions that build a tree, reading it, and the starter grammars
