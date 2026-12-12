<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/FMT-FIX-2 - `pascalli fmt` keeps every inline list on one line

**Commit:** `1ed62acc` (2026-11-02)

Found by `PASCALLI/FMT-FIX-1`: `procedure Show(a, b: integer; var c: integer);`
formatted as `procedure show( a,` / `b : integer;` / `var c : integer);`.
`BUCLE/FMT-8` left it in place; its log lists the sibling call-argument layout
as remaining risk.

## Outcome

Every PASCALLI inline list formats on one line with `, ` (or `; ` between
parameter groups), and a parameter group without a mode opens without a space:
`procedure show(a, b : integer; var c : integer)`, `writeln('x', r, twice(r))`,
`color = (red, green, blue)`, `[1, 2, 3]`, `i, j, k : integer`, `1, 2: ...`,
and `uses` / `label` blocks as `uses` / `  sysutils, math;`. An empty argument
list prints `later()` instead of `later(`, a blank line and `)`.

## Decisions

- **The package broke its own reference rule; the vocabulary did not change.**
  R2 of the formatter reference already prescribes `visit_inline_sequence` for
  comma-separated lists. Ten PASCALLI hooks used the newline-emitting
  `visit_sequence` instead: parameter identifiers and groups, procedure and
  function call arguments, `uses`, `label`, enumeration values, set literals,
  `var` identifiers and case selectors. All ten now use the inline op, so
  `visit_sequence` and the other two languages are untouched. Fixing only the
  parameter list the entry named would have left the same defect in nine
  sibling lists.
- **The mode space is conditional.** `emit_token_if_nonempty_scalar` on `mode`
  replaces the unconditional `emit_space`.
- **Block layouts kept.** `uses` and `label` keep their indented block form;
  only their item list is inline.

## What changed

- `languages/pascalli/fmt/pascalli_fmt.json`: the ten list hooks and the mode
  space.
- Regenerated all three languages with the Dev `bucle.exe` and submitted
  PASCALLI: of 76 indexed products, only `pascalli_formatter.cpp` changed.
- New fmt case `tests/pascalli/fmt/lists.pas` and its golden: all ten list
  kinds, parameter groups with and without a mode, and an empty argument list.
  Seven goldens changed, each only where a list now prints on one line:
  `comments`, `control_flow`, `hello`, `parameters`, `routines`,
  `unit_closers`, `var_decl`.

## Validation

- Dev generated, submitted and rebuilt; Stable built; no warnings.
  `test.py idempotence --language pascalli --build dev`: idempotent.
- `tests/pascalli/fmt/run_fmt.py` under `BUCLE_BUILD=dev` and `stable`: 9, all
  passing. BUCHAR 16 and BUBAS 6 under Dev, all passing.
- `check_fmt_roundtrip.py --build dev` and `--build stable`: PASCALLI 375,
  BUCHAR 2,200, BUBAS 142 round-trip, none failed.
- The new case formats to itself and is identical from `bucle fmt` and
  `pascalli fmt`; `parameters`, `var_decl`, `control_flow` and a probe with
  `writeln;` run to the same output before and after formatting.
- `--strategy parity --build dev`: PASCALLI frontend 80, PASCALLI compile 272,
  all passing.

## Remaining risk

- `writeln;` formats as `writeln()`. The AST does not record whether the
  parentheses were written; both forms parse to it and run alike.
- Layout this phase did not touch: a `type` or `var` block, and an empty
  `begin end` body, end with a line holding only indentation, because a
  `terminator` sequence emits a newline and its indentation after the last item
  before the hook pops the indent; `program x;` is not followed by a blank line,
  and neither is the last routine before the main `begin`. Queued as
  `PASCALLI/FMT-FIX-3`.
