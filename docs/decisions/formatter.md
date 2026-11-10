<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Formatter decisions

Resolved decision gates whose answer lives in the source formatter. A record is
appended and never rewritten; only its **Status** changes. How a record is
routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## The formatter

### DG-FMT-A — optional scalar spelling

**Governs:** `src/fmt/` · **Status:** in force

When formatter output contains punctuation or a keyword only when a
source-shaped scalar is non-empty, the formatter vocabulary expresses that
condition directly. A generic non-empty-scalar token instruction was chosen
over adding a second boolean field to each affected language AST: the scalar's
presence already is the fact, and duplicating it would permit the canonical AST
and formatter condition to disagree. BUCHAR/3-10's optional `as <alias>` is the
first consumer.

### DG-FMT-8-B — when an operand of equal rank keeps its parentheses

**Governs:** `src/fmt/` · **Status:** in force

**Resolved (BUCLE/FMT-8): by the side it stands on and how its operator
groups.** No AST keeps source parentheses, so the formatter re-derives them,
and one package flag decided equal rank for every position: BUCHAR wrapped both
sides (`(a - b) - c`), PASCALLI and BUBAS neither, which lost the parentheses of
`a / (b * c)`. `.`, `[]` and calls took no part at all, so `(a + b)[0]` became
`a + b[0]`.

- **(a) Side-aware, chosen.** `visit_child_expr` names the operand's side; an
  operator groups left unless `operatorAssociativity` says `right` or `none`;
  equal rank keeps its parentheses except on the side its operator groups
  toward, and an unnamed side keeps them. Ranking `.`, `[]` and calls with
  their object on the left then leaves `a.b.c` bare. The gate offered a list
  of right-grouping operators; no grammar has one, and BUCHAR's comparisons and
  BUBAS's comparisons and `^` do not chain, so the list became a map whose
  `none` keeps both sides wrapped.
- **(b) The same rule as two opcodes**, `visit_child_expr_left` and `_right`:
  identical behaviour, a larger vocabulary.
- **(c) Wrap equal rank everywhere.** JSON only, but `(a + b) + c` everywhere,
  and a ranked `.` would print `(a.b).c`, so postfix needed a second mechanism.

Each rank restates the grammar, and three did not. BUCHAR ranked unary minus
below `^`, but its grammar binds unary minus more tightly. PASCALLI ranked `and`
and `or` below the comparisons, but its grammar puts them at the levels of `*`
and `+`. BUBAS ranked unary minus with binary minus, but its grammar binds it
more tightly than `*`.

### DG-FMT-FIX-3-A — how a formatter avoids whitespace-only lines

**Governs:** `src/fmt/` · **Status:** in force

**Resolved (PASCALLI/FMT-FIX-3): both a guarantee in `FmtContext` and a
conditional line break.** `emit_newline` wrote the indentation at once, so
any newline that met another newline, or a `pop_indent` before the line's
text, left a line of spaces. PASCALLI had twelve in its goldens: a `type`,
`const` or `var` block ended by a `terminator` sequence, and an empty
`begin end`, whose `STATEMENTS` is absent.

- **(a) An `emit_newline_if_child` opcode.** The empty body opens its line
  only when it has statements, so it prints `begin` / `end`. Only packages
  that use it change, but every other path to a whitespace-only line stays
  open.
- **(b) Lazy indentation in `FmtContext`.** `emit_newline` keeps the
  indentation of the depth it fires at and writes it before the line's first
  text; a newline before any text drops it, and so does text that opens with
  one, like the separator token `"\n"`. Every package loses its
  whitespace-only lines and no other line moves, but an empty body would still
  print a blank line.
- **(c) Both, chosen.** (b) is the guarantee for every language; (a) gives
  the empty body its layout. BUCHAR and BUBAS output did not change: neither
  had a whitespace-only line.
- **(d) Package JSON only.** It fixes the blocks and leaves the empty body.

The blocks and the missing blank lines are layout, not vocabulary, so they
are fixed in `pascalli_fmt.json`. A block lists its items as a `separator`
sequence followed by its last `;`, and a program ends each declaration
with a blank line.

### DG-FMT-FIX-4-A — how a comment reaches the line above an optional section keyword

**Governs:** `src/fmt/` · **Status:** in force

**Resolved (PASCALLI/FMT-FIX-4): an `emit_keyword_if_child` opcode.** A
unit's `initialization` and `finalization` were printed by
`visit_child_guarded`, which breaks the line and writes its keyword in one
step, so a comment spliced before it ended up above the blank line. The
blank lines alone were expressible in `pascalli_fmt.json`; the comment was
not. The comment splicers always end on a fresh line, the section's end
location is its block's own `end`, and a keyword written as a verbatim token
ignores `--keyword-case`.

- **(a) `emit_keyword_if_child`, chosen.** A conditional primitive beside
  `emit_token_if_child` and `emit_newline_if_child`. The unit builds each
  section from primitives - line break, blank line, comments, keyword,
  indented block - and no other package's output moves.
- **(b) A comment flag on `visit_child_guarded`.** Shorter JSON, but one
  opcode would carry a whole section layout behind a switch.
- **(c) `visit_child_guarded` always splices before its keyword.** A comment
  between `else` and its branch's first token would move above `else`.
- **(d) Package JSON only.** The blank lines are fixed and the comments stay
  misplaced.

### DG-FMT-FIX-1-A — how a comment stays out of an expression

**Governs:** `src/fmt/` · **Status:** in force

**Resolved (BUCHAR/FMT-FIX-1): the package and a guarantee in `FmtContext`.**
A BUCHAR `@` operator written as a statement placed no comments, so a call
inside it did, and `emit_comments_before` broke the line wherever that call
stood: `@simplify(a * ` / `# 1` / `sin(x) ...`. A call and a member access
place comments because each also stands as a statement, so the same splice
reached any call on a continuation line of a multi-line expression
(`let z := a +  # note` / `sin(a);`), which no corpus source showed.

- **(a) Package and core, chosen.** The `@` operator places its comments like
  a call, and `emit_comments_before` places nothing mid-line, so the comments
  wait for the next hook that opens a line. R8's "an expression hook places
  none" then holds by construction in every language. No PASCALLI or BUBAS
  output moved.
- **(b) Package JSON only.** It fixes every corpus source and leaves the
  continuation-line splice latent.
- **(c) Separate statement and expression hooks for calls and member access.**
  A statement-context variant chosen by item type, which `appliesTo`, one node
  type per variant, cannot express without a generator change, for the result
  of (a).
