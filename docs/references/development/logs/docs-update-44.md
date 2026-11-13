<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-44 - schedule the first downstream feedback reports as three BUCHAR phases

**Commit:** `0885bb86` (2026-11-13)

**Kind:** other-maintenance

**Features:** none

An unscheduled phase. A downstream project filed seven reports in
`buchar-feedback` on 2026-11-13. Each was reproduced at `e7cbe59f8` with the
Stable build, at `-O 0` and `-O 2` where the report names both, and all seven
hold. The maintainer asked for few phases, so the reports were bundled by the
layer they write rather than one phase per report.

- **`BUCHAR/1-94`** (fix, no class) takes the three wrong outputs. Complex
  `tan` at a pole, `fmt_sci`/`fmt_fixed` last digits, and an unterminated `'\'`
  reported at the wrong line. The last is a core lexer defect: a quote
  delimiter runs across a newline, and a lexer error token is printed as a
  lexeme. Gates DG-1-94-A, -B.
- **`BUCHAR/1-95`** (feature-implementation, classes A, I, H) takes the
  filesystem and environment surface a run-writing program needs, together
  with the table reader's delimiter and comment prefix. It also covers
  `exists`, which is an open-for-read probe by design and so answers false for
  a directory. Gates DG-1-95-A..D.
- **`BUCHAR/1-96`** (feature-implementation, classes K, L, H) takes the
  newcomer friction. `and`/`or` evaluate both operands in core, so a bounds
  guard does not guard. It also takes `range` without a step, `char` to
  `string` widening, and `at` and the rank-only `dynarray`, both of which are
  documented unless their gate takes the grammar. Gates DG-1-96-A..C.
- **`CLI/HELP-FIX-1`** is widened rather than given a sibling. The cut CLIs
  lack `-I`/`--module-path`, which DG-7-4-B names as the first module root,
  and the CLI pages contradict each other about it. The fix edits the same
  templates and regenerates the same `tools` products.

The three new specifications are in `docs/references/phases/buchar-1-94.md`,
`-1-95.md` and `-1-96.md`. Their classes and gates are entered in the
`docs/todo.md` tables. 1-96 shares K, L and H with `BUCLE/VARIANT-1`, and 1-95
shares H with it, so neither can sit in that phase's package.

The branch was opened as `claude/DOCS/UPDATE-43`, a code that `34e91167c` had
already used on 2026-11-11. The maintainer assigned `UPDATE-44` for this
record.
