<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-56 - `input()` reads the whole line, however long

**Commit:** `ab68801a` (2026-10-10)

`let seq: string = input();` on a 5 000 000-byte line returned 4095 bytes and
said nothing. `buchar_input` scanned into a fixed 4096-byte buffer and returned
that buffer as the line.

The defect was worse than the entry recorded. The newline skip after the scan
consumed byte 4096 of the line, not the newline, so the line's tail stayed in the
stream and the next `input()` returned it as the next line. A 4096-byte line read
as 4095 bytes, and the line after it read as empty, because the real newline was
the next character. Every later read was out of step.

**DG-1-56-A, resolved by the maintainer: the result grows.** The other options
were a runtime trap, which keeps a hard limit no long data line can pass, and a
status the program tests, which is language surface in classes H and L. The
record is in `design_visions_and_plans.md`, *Reading a line*.

`buchar_input` now reads in 4095-byte chunks through the same scan-set door. A
chunk that fills the buffer stopped short of the newline, so it is appended to
the result and the scan repeats. A short chunk means the newline or the end of
input, and both are left unread for the skip. Growth goes through
`buchar_string_reserve` and its checked `realloc`, doubling the capacity, so a
long line costs time linear in its length. A line that fits one chunk is built
exactly as before: one scan, one `buchar_string_from_literal`. The function's
signature is unchanged, so its ABI is too.

## Files changed

- `languages/buchar/runtime/buchar_string_rt.c` - `buchar_input` loops over
  chunks; new unprefixed helper `input_read_chunk`; the buffer width is
  `INPUT_CHUNK`. The file header no longer lists `input` among the retained
  looseness it attributed to 1-18's successor.
- `languages/buchar/runtime/buchar_abi.json` - `buchar_input`'s `doc`.
- `tests/buchar/cases/compile/t1222_input_long_lines/` - new, heap-balanced
  case: lines of 4095, 4096, 8190 and 10000 bytes, an empty line, a short line,
  and a 5000-byte last line with no trailing newline, each checked by its length
  and two end characters.
- `docs/languages/buchar/design_visions_and_plans.md` - *Reading a line -
  DG-1-56-A*.
- `docs/todo.md` - the `1-56` entry, its class-S membership, its wave-1 gate and
  its wave-2 slot removed; the "gate decides two classes" bullet keeps only
  `6-8`.
- `docs/references/development/logs/buchar-1-56.md` - this log.

## Generated files regenerated

`bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build, per
policy. The phase changes no canonical grammar or language JSON. The fragment
is compiled from `languages/buchar/runtime/` by both trees, and `buchar_rt_abi.h`
is regenerated from `buchar_abi.json` by the build.

## Validated

- Dev and Stable built clean; neither build log carries a warning.
- Reproduction, `local/playground/buchar/1-56/lines.bu` over the same lines as
  `t1222`: the Dev tree built before the change returns `4095` for the
  4096-byte line, then `0` for the 8190-byte one, and stays one line out of
  step. After it, every length and both end characters are right at `-O 0` and
  `-O 2`; under `--heaptrc`, 14 allocations and 14 frees. The original
  `benchmark2/d5.bu` at `-O 2` reads a 5 000 000-byte line whole in 0.05 s.
- `t1222` golden written by `test.py update --write-missing`, parity-gated. The
  same case fails on the Stable tree built before the change, with the truncated
  and shifted lengths.
- BUCHAR compile parity: 1301/1301 on Dev and 1301/1301 on Stable.
- `check_runtime_fragments.py`, `check_runtime_ownership.py`,
  `check_vocabulary_agreement.py`: clean. `check_runtime_abi.py`: 544 described
  symbols agree with the 540-symbol baseline. `harvest_runtime_abi.py
  --check-baseline`: matches, 540 symbols - the new helper is unprefixed and
  stays out of it. No `.buex` was left in the repository root.
- `validate_agent_docs.py` and `git diff --check`: clean.
- Not run: the BUCHAR frontend and the PASCALLI and BUBAS suites. The phase
  changes one BUCHAR runtime fragment, which neither sibling links, and no
  frontend source.

## Remaining risk

- A NUL byte inside a line still ends the chunk's measured length, as it ended
  the line before: `bucle_rt_length` stops at it. A line that fits one chunk is
  cut at the NUL and stays in step, as before. A longer line whose full chunk
  holds a NUL looks short, so the loop stops and the rest of the line is read
  as the next one - the old desynchronisation, now reachable only through a NUL
  in a line longer than 4095 bytes. Fixing it needs a counted scan (`%n`),
  which the platform door does not offer. Not examined further.
- `input()` still cannot tell the program it reached the end of input; a line
  read at EOF is empty, as it was.
