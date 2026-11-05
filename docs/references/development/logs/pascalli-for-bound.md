<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/FOR-BOUND - a `for` loop evaluates its bounds once, and checks a subrange control variable at entry

**Commit:** `d13d6567` (2026-11-05)

Core `impl_lower_for` lowered the final value in the loop header, so it was
evaluated before every iteration, side effects included, in both modes and at
every `-O` level. `n := 10; for i := 1 to n do n := n - 1` ran 5 times where
Pascal runs 10, a function bound was called once per iteration, and
`i := 2; for i := 5 to i + 1` never ended, because the bound read the control
variable after the initial value had been stored into it.

## The bounds

The initial and final values are now lowered once, in that order, in the
statement's own block. The final value is stored into a hoisted slot of the
control variable's type, and only then is the initial value stored into the
control variable. The header compares the variable with the slot. This is
Pascal's `temp1 := e1; temp2 := e2` order: the bound never sees the
variable's new value. Because the bound is no longer lowered in the header,
its temporaries are released at the statement boundary, as the initial
value's always were, rather than at the expression root.

## The subrange check

With the final value in hand at entry, a subrange control variable is checked
there, where Pascal states the rule, instead of at the top of the body as
`PASCALLI/ARRAY-BOUNDS` placed it. A `for.check` block guarded by the loop's
own entry comparison checks each value that `proven_inside_subrange` cannot
prove, so an empty loop is not checked and two proven values emit no block.
The program now stops before the first iteration: `for d := 7 to n` with
`n = 12` and `d: 0..9` reports `subrange value 12 out of range [0, 9]` instead
of printing 7, 8 and 9 and then failing on 10. Recorded in the PASCALLI design
document, which replaces the paragraph that justified the body placement.

## Files changed

- `src/compiler/lowering/ops/lower_ops.cpp`: `impl_lower_for`.
- New PASCALLI compile cases `for_bound_evaluated_once` (count unchanged by
  the body, a side-effecting bound called once, a bound naming the control
  variable, both directions) and `subrange_for_initial_runtime_error` (an
  initial value outside the range, `down to`).
- `subrange_for_control_runtime_error`: its comment, and its
  `expected.runtime_error.txt`, which loses the three iterations.
- `expected.bir` of 17 PASCALLI compile cases and `expected.ll` of 9 of them:
  see *Validated*.
- `docs/languages/pascalli/design_visions_and_plans.md`; `docs/todo.md`.

## Generated files regenerated

- `bucle gen` for all three languages before the first Dev build.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- The defect reproduced on the unchanged Dev compiler, hardcoded, at `-O 0`:
  5 iterations, `down to` likewise, 4 calls of a function bound, and an
  endless `to i + 1`.
- Dev and Stable builds after the change: passed, warning-free.
- The moved set was predicted before any golden was written: the 17 PASCALLI
  compile cases with a `for` statement and deep goldens. The `--deep` run
  failed on exactly those 17, on `expected.bir` in all 17, on `expected.ll` in
  9, and on `expected.runtime_error.txt` in `subrange_for_control_runtime_error`
  alone; hardcoded and dynamic agreed throughout.
- Each moved golden was backed up and audited after it was written. With
  value numbers normalised, every BIR delta is one `alloca`, one `store` and
  one `load` per `for`; in the two subrange cases the body's load and range
  call moved into a `for.check` block behind one entry `icmp`. At `-O 2`, six
  LLVM goldens only renumbered, `command_line_arguments` and
  `string_index_read_write_balanced` now call `ParamCount` and `Length` once
  per loop rather than once per iteration, and `subrange_for_control_runtime_error`
  folds `main` to its entry error.
- Complete `--strategy parity --deep --build dev`: PASCALLI compile 315
  passed; PASCALLI frontend 85; BUBAS frontend 32; BUBAS compile 149; BUCHAR
  frontend 203; BUCHAR compile 1789 passed and 24 failed, the 24 stale cases
  of `BUCLE/LIBM-FOLD`, each on `expected.ll` alone. Only PASCALLI's lowering
  JSON maps `lower_for`, so no BUCHAR or BUBAS golden moved.
- `test.py diagnose --build dev`: OK. `test.py idempotence --build dev` for
  PASCALLI, BUCHAR and BUBAS: OK.
- `--strategy parity --build stable`: PASCALLI compile 315 and BUBAS compile
  149 passed.
- The three changed and new cases by hand under the JIT, hardcoded and
  dynamic, at `-O 0` and `-O 2`, under `--heaptrc`: 12 runs, each reproducing
  its golden, the stdout case balanced.

## Remaining risk

- **The step past the largest integer still wraps.** The loop increments and
  then compares, so `for i := top - 1 to top` with `top` the largest `integer`
  wraps and keeps running, at `-O 0` and `-O 2`. Pascal's formulation compares
  with the final value before stepping. Reported for a `todo.md` entry.
- **A body may still assign the control variable.** Pascal forbids it;
  semantics accepts it, so `for i := 1 to 10 do begin i := i + 1; ... end`
  runs 5 times. The bound is fixed, but the variable is not protected.
  Reported for a `todo.md` entry.
