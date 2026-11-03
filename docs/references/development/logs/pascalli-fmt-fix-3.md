<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/FMT-FIX-3 - no formatter writes a whitespace-only line

**Commit:** `99014545` (2026-11-03)

Found by `PASCALLI/FMT-FIX-2`: a `type`, `const` or `var` block and an empty
`begin end` body ended with a line holding only indentation, twelve in the
PASCALLI fmt goldens, and neither `program x;` nor the last declaration before
the main `begin` was followed by a blank line.

## Outcome

No formatter output holds a whitespace-only line, in any language. A PASCALLI
program prints one blank line after its header and after each declaration;
a block ends at its last `;`; an empty body prints `begin` / `end`; a record's
`end` stands at the record's own depth (`  tpair = record` / `  end;`), not at
its fields'.

## Decisions

- **DG-FMT-FIX-3-A, both a core guarantee and an opcode** (`docs/visions.md`).
  `FmtContext::emit_newline` keeps the indentation of the depth it fires at and
  writes it before the line's first text; a newline or text opening with one
  drops it. Every other line keeps its bytes, which is why the BUCHAR and BUBAS
  goldens did not move. The new `emit_newline_if_child` opens an empty body's
  line only when it has statements; lazy indentation alone would still print a
  blank line there.
- **Layout stays in the package.** A `type`, `const`, `var` or record block is
  a `separator` sequence followed by `emit_token_if_child ";"`, so it no longer
  ends on a fresh line. The program's declarations become a `"\n"`
  `terminator` sequence after a blank line under the header. A routine opens
  its body's line with `emit_newline_if_child`, so an interface header no
  longer ends on a line of its own. The interface section therefore adds the
  blank line after its last declaration itself, and two interface headers are
  now one blank line apart rather than two.
- **The record's `end`** has the blocks' cause, so it was fixed here, by the
  maintainer's choice at the gate.

## What was found on the way

- `buchar fmt` splices a trailing comment into the next statement's
  expression (`@simplify(a * ` / `# 1` / ...), in 15 corpus sources. Queued as
  `BUCHAR/FMT-FIX-1`.
- A unit's last implementation declaration has no blank line before
  `initialization`, `finalization` or `end.`, and a comment before a section
  keyword stands one blank line above it. Queued as `PASCALLI/FMT-FIX-4`.

## What changed

- `src/fmt/fmt_context.cpp`, `include/bucle/fmt/fmt_context.hpp`: pending
  indentation, written through the previously undefined `write_raw`; the three
  comment splicers go through it too.
- `emit_newline_if_child` at its six sites: `fmt_opcode.hpp`,
  `fmt_opcode.cpp`, `fmt_package.cpp`, `fmt_validator.cpp`,
  `emit_fmt_package.cpp`, and the table and R1 in `fmt_system_reference.md`.
- `languages/pascalli/fmt/pascalli_fmt.json`: the blocks, record, program,
  interface section, both routine kinds and the compound statement.
- Regenerated all three languages with the Stable `bucle.exe` and submitted
  PASCALLI: of 76 indexed products, only `pascalli_formatter.cpp` changed.
- New fmt cases `blank_lines.pas` (every block kind, a record, a routine with a
  local `var`, empty bodies at depth 0 and 1) and `unit_layout.pas` (`const`
  and `var` in an interface, two headers), with goldens. Seven goldens changed,
  each only by a removed whitespace-only line, an added blank line or the
  record's `end`: `closers`, `comments`, `control_flow`, `lists`, `parameters`,
  `routines`, `var_decl`.

## Validation

- Stable built, generated, submitted, Dev and Stable built; no warnings.
  `test.py idempotence --build dev`: PASCALLI, BUCHAR and BUBAS idempotent.
- `run_fmt.py`: PASCALLI 11 under Dev and Stable, BUCHAR 16 and BUBAS 6 under
  Dev, all passing, with the BUCHAR and BUBAS goldens unchanged.
- `check_fmt_roundtrip.py --build dev` and `--build stable`: PASCALLI 375,
  BUCHAR 2,200, BUBAS 142 round-trip, none failed.
- Formatting every corpus source: no whitespace-only line in any language.
  Trailing whitespace remains only in the 15 BUCHAR sources of
  `BUCHAR/FMT-FIX-1`, none in PASCALLI or BUBAS.
- Every changed or new case formats to itself and is identical from `bucle fmt`
  and `pascalli fmt` and from both trees; each runnable one (all but `lists`,
  which uses an absent `SysUtils`, and the unit) runs to the same output before
  and after formatting.
- `--strategy parity --build dev`: PASCALLI frontend 80, PASCALLI compile 272,
  all passing.

## Remaining risk

- BUCHAR and BUBAS output could differ from before only in a whitespace-only
  line, and the corpus scan found none left; no pre-change binary was kept to
  diff the whole corpus byte for byte.
- The BUCHAR and BUBAS language suites were not run: neither language's
  generated products moved, which idempotence confirms, and no compile path
  reads the formatter.
