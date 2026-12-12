<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/DEEP-GOLDENS-2 - re-record the stale deep goldens

**Commit:** `d26cc10d` (2026-11-22)

**Kind:** other-maintenance

The deep compile suites failed 22 BUCHAR, 2 PASCALLI and 2 BUBAS cases on
`expected.ll`, and BUCHAR `t1382_libm_fold_equals_run` on `expected.bir` too.
The non-deep suites do not compare these observations, so nothing reported
them. The measurement at the start of this phase matched the queue entry
exactly. Each golden was re-recorded only after its drift was traced to a
phase that intended it. Every drift was explained, and none hides a lost fold
or merge.

## Audit

The raw `.ll` diffs are dominated by renumbering: private strings
(`@.str.4.24` becoming `@.str.4.25`), `!tbaa` nodes and attribute groups. The
audit compared each new emission with its golden after normalising those
names. It listed defined and declared functions added or removed, compared
global initialisers by content, and diffed the remaining function bodies.

- **`bucle_libm_tan` (21 BUCHAR cases).** `BUCHAR/1-94` rewrote
  `buchar_complex_tan` in Kahan's form, which calls `bucle_rt_tan`. Every
  program that links the complex fragment now also defines `bucle_libm_tan`,
  with its two constant tables and two LLVM libc helpers in their own
  `bucle_libm_rt_tan` namespace. Apart from that, these cases differ only by
  renaming. Every global initialiser outside `tan`'s tables is
  byte-identical, and no `main` or user function changed.
- **`t916_complex_elementary`.** It also carries the 1-94 bodies:
  `buchar_complex_{sin,cos,exp}` gain the sign-of-zero selects of
  `zero_exact_mul`, and `buchar_complex_tan` takes the Kahan path with the
  `|im| > 22` arm. The one constant folded into `main`, the imaginary part
  of `tan(complex(0., 1.))`, moved from `0x3FE85EFAB514F395` to
  `0x3FE85EFAB514F394`. The new value is tanh(1) correctly rounded (error
  3.7e-17 against 7.4e-17), so this is an accuracy gain. The printed
  `0.761594` is unchanged.
- **`t1382_libm_fold_equals_run`.** Its `.ll` carries the same complex
  bodies, plus one renamed SSA value (`%.0.i` becomes `%.09.i`) in `check`,
  whose instructions are otherwise unchanged. The BIR change is
  `BUCHAR/1-96`'s short-circuit `and`/`or` (DG-1-96-A): the operands of
  `isnan(x) or (x == x and y == y)` are now evaluated inside `or.rhs` and
  `and.rhs` instead of eagerly before the branch. Optimised, the two forms
  reach the same LLVM.
- **PASCALLI `clocks`, BUBAS `t21_clocks`.** `BUCHAR/1-95` added
  `bucle_time_local_iso` to `bucle_time_rt`, and it calls the language's
  `bucle_string_arc_from_bytes` adapter. Linking the clocks fragment now keeps
  that adapter, and in BUBAS the string type descriptor and destructor it
  registers. `main` is unchanged.
- **PASCALLI `command_line_arguments`, BUBAS `t22_command_line_arguments`.**
  These are renumbering only. Every string's content is identical, and each
  name's suffix moved by one or two.

No `main` or user function lost a fold or a merge. The only changes inside
user code are the one `t916` constant above and the `t1382` value name.

The `tan` and clocks drifts are one mechanism: a symbol in
`interFragmentSymbols` is never internalized, so it survives global DCE once
its only callers are gone. This is pre-existing: the old goldens already
carried eight unused libm entry points in dynarray cases. It reaches the
executable too, since `t1185`'s `main.exe` defines nine libm entry points it
never calls. It is queued in `docs/todo.md` as `BUCLE/RUNTIME-17` rather than
being absorbed into this phase.

## Files changed

- `tests/buchar/cases/compile/*/expected.ll` - 22 cases re-recorded:
  `t585`, `t746`, `t764`, `t916`, `t925`, `t929`, `t951`, `t956`, `t957`,
  `t1185`, `t1264`, `t1279`, `t1280`, `t1281`, `t1283`, `t1286`, `t1294`,
  `t1297`, `t1298`, `t1323`, `t1327`, `t1382`.
- `tests/buchar/cases/compile/t1382_libm_fold_equals_run/expected.bir`.
- `tests/pascalli/cases/compile/{clocks,command_line_arguments}/expected.ll`.
- `tests/bubas/cases/compile/{t21_clocks,t22_command_line_arguments}/expected.ll`.
- `docs/todo.md` - removed this phase; queued `BUCLE/RUNTIME-17`.
- `docs/references/development/logs/bucle-deep-goldens-2.md` - this log.

The goldens were written by the parity-gated
`test.py update <lang> compile --deep --force --case ...`, which rewrites
every golden of a case. Its other 77 files reproduced byte for byte once their
line endings were restored, so only the 27 audited observations changed. Each
new golden is identical to the emission the audit read.

## Generated files regenerated

- BUCHAR, PASCALLI and BUBAS Dev products under `out/generated/languages/`,
  before the first Dev build; untracked, not submitted.
- `out/docs/phase_index.md` and `out/docs/decision_index.md`.

## Validated

- Dev build after regeneration: up to date, no warnings.
- Before the update, `run <lang> compile --strategy parity --deep` on Dev
  gave BUCHAR 1890 passed and 23 failed, PASCALLI 377 and 2, BUBAS 150 and 2.
  The 22 BUCHAR failures are the measured set. The 23rd,
  `t1024_bud_walked_shapes_refused`, hit its 5 s heap-probe timeout under
  parallel load and passed alone.
- The deep golden update passed its parity gate for all 26 cases.
- After the update, under `--strategy parity --deep` on Dev, all three suites
  passed with no failure: BUCHAR 1913, PASCALLI 379, BUBAS 152.
- The 26 cases under `--strategy parity --deep` on Stable: all passed.
- `validate_agent_docs.py`, `generate_phase_index.py` and `git diff --check`:
  clean.

## Remaining risk

- The deep goldens of every program that links the complex or clocks
  fragment now record the unused runtime retention described above. When
  `BUCLE/RUNTIME-17` lands, they move again, by removal only.
