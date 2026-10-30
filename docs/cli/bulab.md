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
bulab parse <grammar> <source>... [--tree text|json] [--flatten] [-o <file>]
bulab version
```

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

* `--tree text|json` — the view. Default: `text`.
* `--flatten` — show every chain of `item`/`next` cells as one list, written
  `name: [N]`. A chain at the root becomes the root's `items` list. It changes
  the view only, never the tree.
* `-o, --output <file>` — write the view to a file, byte for byte, instead of
  standard output.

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
| `2` | usage: an unknown command or view, a missing argument, or `--tree json` with several sources |
| `3` | the grammar, or one of its `#lexer` lines, has an error |
| `4` | at least one source was refused; its diagnostic is on standard error |

---

## `version`

`bulab version` (also `--version`, `-V`) states the version, build number and
commit of the build, and the banner. `bulab` links no LLVM, so it states no
LLVM version.

---

## See also

* [`parse.md`](./parse.md) — `bucle parse`, the same parser with language providers
* [`../howto/write_a_language_grammar.md`](../howto/write_a_language_grammar.md) — writing a grammar
* [`../howto/use_ast_assembler_in_syntax_description_files.md`](../howto/use_ast_assembler_in_syntax_description_files.md) — the assembler snippets that build nodes
