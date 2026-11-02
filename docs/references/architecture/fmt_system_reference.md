<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Source Formatter System Reference

The BUCLE source formatter is a language-agnostic infrastructure that produces formatted
source text from a parsed AST. Each language provides a `<lang>_fmt.json` file describing
how every AST node type should be rendered; the generator (`emit_fmt_package`) compiles
that description into a `Generated<Lang>Formatter` C++ class.

---

## Component map

| Component | Location | Role |
|---|---|---|
| `bucle_fmt` library | `src/fmt/` | Core engine: opcodes, validator, context, registry |
| `emit_fmt_package` | `src/gen/emit_fmt_package.cpp` | Generator: `<lang>_fmt.json` → C++ formatter class |
| `bucle fmt` command | `src/tools/bucle/commands/fmt_command.cpp` | `bucle fmt --language <lang>` entry point |
| `<lang> fmt` command | `languages/<lang>/tools/<lang>/commands/fmt_command.cpp` | Cut CLI entry point (language hardcoded) |
| `<lang>_fmt.json` | `languages/<lang>/fmt/` | Canonical description — source of truth |
| Generated formatter | `languages/<lang>/fmt/src/<lang>_formatter.cpp` | Compiled-in implementation |
| Defaults | `languages/<lang>/fmt/src/<lang>_fmt_defaults.cpp` | `get<Lang>FmtDefaults()` |
| Init file | `languages/<lang>/fmt/src/<lang>_fmt_init.cpp` | Static registration at startup |

---

## Opcode vocabulary

`include/bucle/fmt/fmt_opcode.hpp` owns membership. Obtain the live enum and
accepted JSON spellings with:

```powershell
rg -n "enum class FmtOpcode|^[ ]+[A-Z][A-Za-z]+,|name == " `
  include/bucle/fmt/fmt_opcode.hpp src/fmt/fmt_opcode.cpp
```

| Opcode | arg0 | arg1 | Behaviour |
|---|---|---|---|
| `emit_keyword` | keyword text | — | Emit the literal text, case-transformed by `style.keyword_case` |
| `emit_token` | token text | — | Emit the literal text verbatim |
| `emit_space` | — | — | Emit a single space |
| `emit_newline` | — | — | Emit a newline, then indent at current depth |
| `push_indent` | — | — | Increase indent depth by one level |
| `pop_indent` | — | — | Decrease indent depth by one level |
| `visit_child` | field name | — | Recurse into the named child node |
| `visit_child_expr` | field name | — | Recurse into the named child, using operator-precedence context |
| `visit_child_guarded` | field name | keyword prefix | If the field is present: emit keyword prefix + recurse |
| `visit_node_sequence_guarded` | field name | keyword prefix | If the field is present: emit keyword prefix + walk its direct `NEXT` chain as a block |
| `visit_sequence` | field name | separator | Walk a `SequenceItemASTNode` chain; emit newline + separator between items |
| `visit_inline_sequence` | field name | separator token | Walk a `SequenceItemASTNode` chain; emit separator between items, **no newlines** |
| `visit_node_sequence` | field name | separator, role | Walk a direct node chain through `NEXT`; otherwise matches `visit_sequence` |
| `visit_inline_node_sequence` | field name | separator token | Walk a direct node chain through `NEXT`; emit separators without newlines |
| `visit_inline_sequence_as` | field name | separator, variant | Walk a `SequenceItemASTNode` chain using a named context-specific hook |
| `visit_node_sequence_indented` | field name | — | If a direct `NEXT` chain exists, format it as an indented newline-prefixed block |
| `emit_identifier` | field name | — | Emit the scalar value of the named field as an identifier |
| `emit_scalar` | field name | — | Emit the raw scalar value of the named field |
| `emit_string` | field name | — | Emit the scalar value of the named field as a quoted string |
| `emit_comments_before` | — | — | Emit any comments attached before this node |
| `emit_comments_before_child` | field name | — | Emit the comments before the named child's token |
| `emit_comments_before_end` | field name (optional) | — | Emit the comments before the node's closing keyword, or the named child's |
| `emit_token_if_child` | field name | token text | If the field is present: emit the token text |
| `emit_token_if_no_child` | field name | token text | If the field is absent: emit the token text |
| `emit_token_if_scalar` | field name | expected value, token text | If the scalar equals the expected value: emit the token text |
| `emit_token_if_nonempty_scalar` | field name | token text | If the scalar is non-empty: emit the token text |
| `emit_keyword_if_scalar` | field name | expected value, keyword text | If the scalar equals the expected value: emit the case-normalized keyword text |
| `emit_child_terminator` | field name | — | Emit the named child's declarative hook terminator, if any |
| `emit_token_if_no_child_and_scalar` | child field | scalar field, expected value, token | Emit a token when the child is absent and the scalar matches |
| `emit_token_if_children` | first child field | second child field, token | Emit a token when both children are present |

---

## Design rules

**R1 — `push_indent` must precede `emit_newline` in block/sequence nodes.**
The indent is emitted by `emit_newline` at the depth active when it fires. A `push_indent`
that comes after the first `emit_newline` in a block produces under-indented output for the
first line of the block body.

**R2 — Use `visit_inline_sequence` for comma-separated argument lists and similar inline constructs.**
`visit_sequence` emits a newline between every item; `visit_inline_sequence` emits only the
separator token. Use `visit_inline_sequence` whenever the BASIC/Pascal syntax does not permit
or benefit from newlines between list items (function arguments, array indices, DIM dimensions,
FOR/PRINT inline sequences).

**R3 — No `--language` flag on cut CLI `fmt` commands.**
`buchar fmt`, `pascalli fmt`, and `bubas fmt` have the language hardcoded. The `bucle fmt --language <lang>`
path is the multi-language entry point. Cut CLI `fmt` commands must never expose `--mode`
or `--language` flags.

**R4 — Scalar-dependent spelling stays declarative.** Use
`emit_token_if_scalar` for punctuation and `emit_keyword_if_scalar` for
keywords whose presence depends on source-shaped scalar metadata. Their JSON
form is `{ "op": "...", "field": "...", "equals": "...", "value": "..." }`.
This keeps language policy in `<lang>_fmt.json` instead of adding
language-specific branches to the generator.

Use `emit_token_if_nonempty_scalar` when the scalar's presence, rather than one
particular value, controls punctuation. Its JSON form is
`{ "op": "emit_token_if_nonempty_scalar", "field": "...", "value": "..." }`.

Node hooks may declare a `"terminator"` string. Sequence instructions with
`"role": "hook_terminator"` emit each item's declared terminator before the
newline; `emit_child_terminator` provides the same behavior for wrapper nodes.
This models mixed block/simple statement lists without teaching core which
language node types self-terminate.

When one AST class has more than one source role, declare named hooks under the
top-level `variants` object and select one with `visit_inline_sequence_as`.
Variants are formatting context, not AST types, and keep reused-node spelling
out of the generator.

**R5 — Declare the expression operator field.** `operatorField` defaults to
`"oper"` for existing packages. A language whose binary/unary nodes use a
different scalar name declares it at package top level so `visit_child_expr`
can preserve precedence. Set `parenthesizeEqualPrecedence` to `true` when a
source-shaped AST does not retain explicit grouping; this conservatively wraps
equal-precedence children so formatting cannot change associativity.
`nodePrecedenceOverrides` supplies node-type ranks when one spelling has more
than one fixity, such as unary and binary minus. A key `Node:op` ranks one
operator of that node kind and is tested before the plain `Node` key, so a node
kind whose operators bind at different levels - BUCHAR's prefix `not` below the
comparisons, its unary minus above `*` - states each one.

**R6 — Keep string quoting declarative.** `stringDelimiter` selects the primary
quote, `alternateStringDelimiter` permits a quote that avoids escaping, and
`stringEscape` selects `none` or `backslash`. Existing packages retain the
single-quote/no-escape behavior when these fields are absent.

**R7 — Identifier casing is a language contract.** By default,
`emit_identifier` follows `keywordCase` for compatibility with
case-insensitive languages. Case-sensitive languages set
`preserveIdentifierCase` to `true` so generated hooks emit identifier scalars
verbatim.

**R8 — Place comments from statement and declaration hooks.** A comment is
emitted only by `emit_comments_before`; the formatter appends whatever none
of them placed after the root, at the end of the file. The opcode emits, on
lines of their own, every pending comment that stands before the node's own
token, so it goes first in a hook whose token lies on the construct's first
line: a leading keyword (`begin`, `var`), or a token beside it (`:=`, a line
number). A node whose token trails its body - a PASCALLI case item carries its
closing `;`, a unit section the next section's keyword - would lift every
comment inside it above it, so it places none, and a comment then moves to the
next hook that does. An expression hook places none either.

Such a node places its comments from a child whose token does stand on the
first line, with `emit_comments_before_child`: a PASCALLI case item from its
`SELECTORS`, BUCHAR `if` and `while` from their `COND`.

A closing keyword (`end`, `until`, `else`, `::`) is no node, so the grammar
records where it stands with `ENDTOKEN<Reg>` on the node it closes, and
`emit_comments_before_end` places what was written before it. It goes after
the body and before the `pop_indent`, so the comment keeps the body's
indentation; given a `field`, it reads that child's closer, for a construct
with more than one body (a BUCHAR `if` and its `else` arm, a PASCALLI `case`
and its `otherwise`). The opcode keeps the line state it found - mid-line, each
comment opens a line and the hook's own `emit_newline` still ends it; at a line
start, each ends with a newline - so a hook emits the same text with no comment
pending as before. A grammar records a closer only where the keyword belongs to
the node: a PASCALLI `if` without `else` records none, because the token after
it closes something else.

---

## Style defaults mechanism

Each language declares compiled-in defaults in `manifest.json` under the `fmt.defaults` key.
`emit_fmt_package` compiles these into `get<Lang>FmtDefaults()` (returns `FmtOptions`) and
registers the function via `registerLanguageFormatterDefaults` at static-init time.

Both `bucle fmt` and `<lang> fmt` start from `getLanguageFormatterDefaults(lang)` before
applying CLI overrides. This ensures that language-specific defaults (e.g. `keywordCase:
upper` for BUBAS, `trailingNewline: false` for Pascalli) are honoured without requiring the
user to pass explicit flags.

---

## Adding a formatter for a new language

1. Create `languages/<lang>/fmt/<lang>_fmt.json` with a `nodes` object (one key per AST node
   type), an `operatorPrecedence` object, and a `defaults` object.
2. Run `bucle gen --language <lang> --fmt on` to generate the formatter C++ files.
3. Run `bucle submit --language <lang> --what fmt` to copy generated files into the stable tree.
4. Add the `fmt` OBJECT library to `CMakeLists.txt` (copy the `pascalli_fmt` block, substitute
   the language name).
5. Add `target_sources(bucle PRIVATE $<TARGET_OBJECTS:<lang>_fmt>)` and
   `target_sources(<lang> PRIVATE $<TARGET_OBJECTS:<lang>_fmt>)` in `CMakeLists.txt`.
6. Add `fmt_command.hpp/cpp` under `languages/<lang>/tools/<lang>/commands/` and register
   `"fmt"` in the cut CLI `main.cpp`.
7. Create `tests/<lang>/fmt/` with a `run_fmt.py` harness and at least one golden pair.

See `languages/bubas/fmt/bubas_fmt.json` and
`languages/pascalli/fmt/pascalli_fmt.json` for worked examples. Verify coverage
against the live vocabulary command above.

---

## See also

* [`fmt.md`](../../cli/fmt.md) — `bucle fmt` CLI reference
* [`pascalli.md`](../../cli/pascalli.md) — `pascalli fmt` CLI reference
* [`bubas.md`](../../cli/bubas.md) — `bubas fmt` CLI reference
* [`language_manifest_reference.md`](../language-integration/language_manifest_reference.md) — `fmt` section of `manifest.json`
