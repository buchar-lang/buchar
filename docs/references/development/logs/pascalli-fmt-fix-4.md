<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/FMT-FIX-4 - a unit's last sections stand a blank line apart

**Commit:** `b11c8562` (2026-11-03)

Found by `PASCALLI/FMT-FIX-3`: a unit's last implementation declaration ran
straight into `initialization`, `finalization` or `end.`, and a comment before
`initialization` or `finalization` stood one blank line above its keyword.

## Outcome

A unit prints one blank line before `initialization`, `finalization` and
`end.`, and a comment before any of them stands directly above it, under the
blank line. An empty implementation prints `implementation`, a blank line, then
its next section, as an empty interface already did.

## Decisions

- **DG-FMT-FIX-4-A, an `emit_keyword_if_child` opcode** (`docs/visions.md`).
  `visit_child_guarded` breaks the line and writes its keyword in one step, so
  no package can put a comment between the two. The unit now builds each
  optional section from primitives: two `emit_newline_if_child`,
  `emit_comments_before_child`, `emit_keyword_if_child`, then the indented
  block. No other package uses the opcode, so no other output moved.
- **The implementation section opens its own line** with
  `emit_newline_if_child`, so the unit's tail always starts mid-line, whether
  or not the section has declarations. `end.` then follows two `emit_newline`
  and `emit_comments_before_end`, with no new opcode.

## What changed

- `emit_keyword_if_child` at its six sites: `fmt_opcode.hpp`,
  `fmt_opcode.cpp`, `fmt_package.cpp`, `fmt_validator.cpp`,
  `emit_fmt_package.cpp`, and the table in `fmt_system_reference.md`.
- `languages/pascalli/fmt/pascalli_fmt.json`: the unit and the implementation
  section.
- Regenerated all three languages with the Stable `bucle.exe` and submitted
  PASCALLI: of 76 indexed products, only `pascalli_formatter.cpp` changed.
- New fmt case `unit_sections.pas` (an empty implementation followed by
  `initialization` alone, with no comments), with its golden. Two goldens
  changed: `unit_closers`, where the three comments move below their blank
  lines and `end.` gains one, and `unit_layout`, where `end.` gains one.

## Validation

- Stable built, generated, submitted, Dev and Stable built; no warnings.
  `test.py idempotence --build dev`: PASCALLI, BUCHAR and BUBAS idempotent;
  the BUCHAR and BUBAS generated formatters are byte-identical to their
  submitted ones.
- `run_fmt.py`: PASCALLI 12 under Dev and Stable, BUCHAR 16 and BUBAS 6 under
  Dev, all passing, with the BUCHAR and BUBAS goldens unchanged.
- `check_fmt_roundtrip.py --build dev` and `--build stable`: PASCALLI 378,
  BUCHAR 2,200, BUBAS 142 round-trip, none failed.
- Formatting every PASCALLI corpus source: 32 units, each `initialization`,
  `finalization` and `end.` one blank line below the text before it, comments
  included; no whitespace-only line.
- Every changed or new case formats to itself and is identical from `bucle fmt`
  and `pascalli fmt` and from both trees. `--keyword-case upper` cases both
  section keywords.
- `--strategy parity --build dev`: PASCALLI frontend 80, PASCALLI compile 272,
  all passing.

## Remaining risk

- A unit holding only `finalization`, or both sections with no comments, is
  covered by a playground run, not by a golden.
- The BUCHAR and BUBAS language suites were not run: neither language's
  generated products moved, and no compile path reads the formatter.
