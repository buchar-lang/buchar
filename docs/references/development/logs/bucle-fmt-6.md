<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/FMT-6 - a comment stays where it was written

**Commit:** `87a2a920` (2026-11-02)

Found by `CLI/BANNER-1`: `pascalli fmt` and `bubas fmt` moved every comment to
the end of the file, and the three languages' fmt harnesses failed every case
because `OTHER/LICENCE-4` stamped a banner into the fmt sources and not into
their goldens.

## Outcome

PASCALLI and BUBAS place comments from their own `<lang>_fmt.json`, as BUCHAR
already did; no opcode, generator or `FmtContext` change was needed, so no gate
opened. A comment comes out on its own line before the declaration, statement
or numbered line it preceded, at that construct's indentation. A banner stays
first. The three fmt harnesses pass again, 17 cases.

## Decisions

- **Which hooks place comments.** `emit_comments_before` emits every pending
  comment that precedes the node's own token, so it may only lead a hook whose
  token stands on the construct's first line. The parse trees were read for each
  candidate rather than inferred from the grammar, because many PASCALLI nodes
  carry a trailing token: `VarDeclarationItemASTNode` its `;`,
  `ProcedureCallStatementASTNode` its `(`, `InterfaceSectionASTNode` the
  `implementation` keyword. PASCALLI places comments from 26 hooks: the 16
  with a leading keyword (program, unit, the four declaration blocks, procedure,
  function, `begin`, `if`, `case`, `while`, `repeat`, `for`, `goto`,
  `break`/`continue`) and the 10 whose token lies beside the start (uses
  clause, const, type alias, field and var items, assignment, procedure call,
  label entry, `new`, `dispose`). The unit sections and `CaseStatementItemASTNode`
  place none: their tokens trail their bodies, so they would lift every comment
  inside them above them. That rule is now R8 in the formatter reference.
- **BUBAS places comments from `LineNumberASTNode`, not `ProgramLineASTNode`.**
  A program line's token is the newline that ends it, which is after any comment
  on the line; the line number's token is the line's first. The same node is a
  `GOTO`/`GOSUB` target, where it finds nothing pending, because the line's own
  number already emitted everything before it and a `REM` cannot precede a
  target on its line.

## What was found on the way

- The `<lang>_fmt` OBJECT libraries compile from the submitted
  `languages/<lang>/fmt/` tree in both presets; no Dev selector reaches
  `out/generated/`. A fmt change is visible only after `bucle submit`.
- Three PASCALLI positions keep a misplaced comment, each with order kept and
  output that reparses: after a block's last statement (it moves past the
  `end`), before a case item (after its selector), before `interface` (after
  the keyword). No node carries a token there; queued in `docs/todo.md` with
  its gate open.
- `pascalli fmt` writes `procedure hello();` for a parameterless procedure,
  which PASCALLI refuses. It predates this phase; queued in `docs/todo.md`.
- BUBAS accepts `REM` only as a whole line: `10 PRINT 1 REM x` and
  `10 PRINT 1 : REM x` fail to parse. The BUBAS guide promises no trailing
  remark, so it is recorded here rather than queued.

## What changed

- `languages/pascalli/fmt/pascalli_fmt.json`: `emit_comments_before` leads 26
  hooks. `languages/bubas/fmt/bubas_fmt.json`: it leads `LineNumberASTNode`.
- Regenerated all three languages and submitted PASCALLI and BUBAS: of the 127
  indexed files promoted, only `pascalli_formatter.cpp` and
  `bubas_formatter.cpp` changed. BUCHAR's fmt products did not move.
- Goldens: the 11 existing `.fmt.golden` files gain their source's seven-line
  banner and nothing else - asserted for each before it was written. New cases
  `tests/pascalli/fmt/comments.pas` and `tests/bubas/fmt/comments.bas` place
  line and block comments between declarations, statements, nested blocks and
  numbered lines.
- `docs/references/architecture/fmt_system_reference.md`: rule R8.

## Validation

- The three languages generated with the Dev `bucle.exe`, which no generator
  change postdated; Dev built, then Stable after the submit, both without
  warnings. `test.py idempotence --build dev`: 76, 51 and 66 indexed files
  match the Stable tree for PASCALLI, BUBAS and BUCHAR.
- `tests/<lang>/fmt/run_fmt.py` under `BUCLE_BUILD=dev` and `stable`: PASCALLI
  4, BUBAS 5, BUCHAR 8 (`bucle` and `buchar` each over four sources), all
  passing; they failed 3, 4 and 8 before. `pascalli fmt` and `bubas fmt` print
  what `bucle fmt` prints for every case.
- Probes over every PASCALLI statement and declaration kind, a unit, and BUBAS
  numbered lines with leading and trailing remarks: each comment before the
  construct it preceded, apart from the three positions above; formatting the
  output again reproduces it byte for byte, and it reparses.
- `--strategy parity --build dev`: PASCALLI frontend 80, PASCALLI compile 272,
  BUBAS frontend 30, BUBAS compile 147 - all passing, no golden changed.
  BUCHAR's suites were not run: nothing on its paths changed.

## Remaining risk

- A PASCALLI hook anchored on a token beside the start still lifts comments
  from a construct that spans lines before that token: a var item with an
  inline multi-line `record` type, a parameterless procedure call that ends a
  block (its token is the following `end`), a `uses` list broken across lines.
- A comment in a position R8 excludes, such as inside an expression, moves to
  the next placing hook rather than the end of the file.
