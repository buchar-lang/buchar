<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/LOWER-FIX-7 - a string's character is passed as a `var` argument

**Commit:** `f94ab742` (2026-11-09)

With `procedure SetC(var c: char)`, `SetC(s[1])` failed `argument 1 must be a
variable ('var' parameter)`, though Pascal passes a string's character as a
variable. `PASCALLI/LOWER-FIX-6` kept the refusal because a `char` lowers to
`i64` and the character is a byte, so there is no storage of the parameter's
width to pass. The character now goes through a temporary that is stored back
after the call (DG-LOWER-FIX-7-A, in
`docs/languages/pascalli/design_visions_and_plans.md`).

| Argument | Before | Now |
| --- | --- | --- |
| `s[1]`, `s[Pick]`, `f[2]` of a `string[4]`, to `var` or `out` | refused | copied in, stored back after the call |
| `r.s[1]`, `sa[2][3]`, `ps^[4]` | refused | the same, into the field, element or target |
| `u[2]` of a `var` parameter; `u[1]` of a value parameter; from a nested routine | refused | passed; a value parameter's copy is the one written |
| through a procedure variable and a function variable, and in a function call | refused | passed, stored back after that call |
| `GetStr[1]`, `cs[1]` of a `const` parameter, `OwnS[1]` inside `function OwnS: string` | refused | refused, as the string alone is |
| `s[1]` to a `var integer` | refused as no variable | type mismatch: `'char' cannot be passed as 'integer'` |

## How

- **Semantics.** `selector_names_variable` no longer refuses a link whose base
  is a string. A `char` takes no selector, so that link is only ever the
  argument itself, and the walk below it still requires a mutable variable
  root, refuses a call, and accepts a dereference.
- **Lowering, copy-in.** `collect_call_args` recognises a by-reference argument
  that `impl_lower_array_access` recorded in `stringIndexTargets`. The read the
  access already emitted is stored into a hoisted `i64` temporary, whose address
  is the argument, and the temporary and its target go into a write-back list.
- **Lowering, copy-out.** Each of the four `collect_call_args` callers - direct
  and indirect, statement and expression - calls `write_back_char_args` after
  emitting its call, on the hidden-destination path too. It stores each
  temporary through `store_string_index`, which `s[i] := c` and `Read(s[i])`
  already use: an ARC payload is made unique first and a fixed string written
  in place, at the index evaluated before the call.
- **No language input moved.** Both modes run the same core functions, so no
  JSON, generator or generated product changed. BUCHAR names none of the
  selector fields and never reaches the walk.

## Files changed

- `src/compiler/sem/ops/sem_ops.cpp`: the string-base refusal removed from
  `selector_names_variable`, and its comment.
- `include/bucle/compiler/sem/ops/sem_ops.hpp`: the
  `impl_sem_validate_call_arguments` contract.
- `src/compiler/lowering/ops/lower_ops.cpp`: `CharArgWriteBack`,
  `write_back_char_args`, the copy-in in `collect_call_args`, and the
  write-back at its four callers.
- `tests/pascalli/cases/compile/var_argument_string_char_balanced`: new
  heap-balanced case covering every accepted row.
- `tests/pascalli/cases/compile/var_argument_selector_error`: `SetC(s[1])`
  replaced by the refused string-character rows and the `char`-as-`integer`
  mismatch; `expected.error.txt` regenerated, every earlier diagnostic kept.
- `tests/pascalli/cases/compile/var_argument_selector_balanced/expected.ll`:
  re-recorded, as the maintainer asked. `PASCALLI/LOWER-FIX-6` recorded it
  before `BUCLE/ARC-UPGRADE-1`'s allocator merged beside it, so it failed
  `--deep` on the baseline. Audited per function before the refresh: the two
  program functions differ only where `free`, `malloc` and `calloc` became the
  pool's, plus the zeroing of `new(p)`'s string field that `calloc` used to do;
  every runtime body is identical to the one in each PASCALLI golden that
  `BUCLE/ARC-UPGRADE-1` recorded. Its sem, BIR and stdout goldens did not move.
- `docs/languages/pascalli/design_visions_and_plans.md`: DG-LOWER-FIX-7-A.
- `docs/todo.md`: the entry removed.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build. No canonical
  input changed, so nothing was submitted.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Reproduced on the unchanged Dev compiler first: `SetC(s[1])` failed
  `argument 1 must be a variable`.
- The new case by hand in hardcoded and dynamic mode with `--heaptrc`: the same
  output, each value checked against the source, `Pick` called once, the shared
  copy unchanged, and the heap balanced. The error case gives the same ten
  diagnostics in both modes. The BIR shows the read, the call on the
  temporary, then `bucle_string_arc_unique` and the store at the same index.
- Dev and Stable builds: passed, warning-free.
- `--strategy parity` on Dev: PASCALLI compile 363, PASCALLI frontend 87,
  BUBAS frontend 32, BUBAS compile 150, BUCHAR frontend 203, BUCHAR compile
  1830. No failure.
- `--strategy parity --deep` PASCALLI compile on Dev: 362 passed, 1 failed -
  `var_argument_selector_balanced`, on its hardcoded `expected.ll` only. It
  passed on a Stable binary built before the allocator merged. After the audited
  refresh above: 363 passed, no failure.
- `test.py diagnose --build dev`: all six suites and regeneration idempotence
  passed.
- `--strategy parity` on Stable: PASCALLI compile 363, PASCALLI frontend 87. No
  failure.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: OK.

## Remaining risk

- **The callee does not alias the string.** Reaching the same string by another
  path during the call, as `P(s[1], s)` with `var t: string` can, sees the old
  character until the call returns, and a string shortened that way fails the
  stored-back index's range check at run time. Free Pascal passes the byte's
  address instead; DG-LOWER-FIX-7-A records why that was rejected.
- **The copy-in reads the character for `out` too.** An index out of range
  therefore fails before an `out` call rather than at the store, as it would
  for `var`.
