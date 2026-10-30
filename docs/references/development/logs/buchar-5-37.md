<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-37 - an `array` bounds check reports out of line

**Commit:** `a5682785` (2026-10-30)

An `array` subscript's check now reports through a cold function of its own,
as a `dynarray`'s and a `list`'s do. The message and exit status are
unchanged. No gate was needed: the shape is the one `buchar_dynarray_oob` and
`buchar_list_oob` already have.

## Cause

`BUCHAR/5-36`'s `buchar_array_index` printed its diagnostic in its own body.
Above `-O 0` the inlinable copy (`BUCLE/RUNTIME-14`) is small enough to inline
whole, so every check no fact removes carried four `printf`s, a `puts` and the
`exit`. A `dynarray`'s check calls `buchar_dynarray_oob`, and LLVM keeps a call
to a function that never returns cold and out of line, so the program holds
one reporter and each failing branch is one call.

The question was whether the `dynarray` speed-ups of `BUCHAR/5` and `6` were
missing for `array`. They are not, measured with the Dev compiler at `-O 2`:

- `6-3`'s header hoisting and `6-6`'s extent facts have nothing to act on: an
  `array` has no header, and lowering passes each extent as a constant.
- `6-6`'s range proof in lowering is redundant above `-O 0`, because LLVM proves
  an index bounded by a loop against a constant extent itself.
- `6-8`'s IRCE and `BUCLE/OPT-5`'s triangular split apply to whichever door
  emits the check. A probe saw IRCE split a sum bounded by a run-time `n` and a
  `range(k + 1, n)` nest over `array`, and a five-point stencil over
  `array[float, 64, 64]` vectorized.
- A gather `a[idx[i]]` and a schoolbook `z[i + j] += x[i] * y[j]`, whose checks
  must stay, ran within noise of the same loops over `dynarray`.

What differed was code size, which costs a caller its inlining budget, and
inlining is what exposes hoisting, IRCE and vectorization across a call.

## What changed

- `languages/buchar/runtime/buchar_rt.c`: `buchar_array_oob(index, bound)`
  prints `array index <i> out of range [0, <bound>)` and exits 1;
  `buchar_array_index` keeps only the comparison and calls it. It stays in the
  scalar fragment, so a program indexing only an `array` still links no
  collection runtime.
- `languages/buchar/runtime/buchar_abi.json`: `array_oob`, domain `scalar`,
  `visibility: internal`, state `crt`.
- `languages/buchar/lowering/src/buchar_runtime.cpp`: the symbol joins the
  scalar fragment's `provides`, which lets the fragment link internalize it.
- `tests/runtime/runtime_abi_baseline.json`: the one new row, re-recorded with
  `harvest_runtime_abi.py --write-baseline` after `--check-baseline` showed it
  as the only difference.

Lowering is unchanged. No canonical grammar, language JSON or generator input
changed, so nothing was submitted.

In the gather probe the six failure paths that had carried the inlined report
became six calls of `buchar_array_oob`, now `internal fastcc` and `cold
noreturn`, and `main` lost its five `exit` calls.

## Goldens re-recorded

Five deep `.ll` goldens, the static-array cases `t584`, `t585`, `t761`, `t925`
and `t951`, with `test.py update --deep --force` after the diff of each was
classified: the reporter's definition added, the inlined report replaced by
one call, and attribute-group and block numbering shifted. No `stdout`,
semantic or BIR golden moved. `5-36` expected every deep `.ll` golden to move
with the next body added to an always-linked fragment; this one did not,
because the reporter reaches only a module that calls `buchar_array_index`.

## Validation

Dev regenerated for all three languages before the first build; Dev and Stable
built without warnings. BUCHAR compile on Dev: 1812 passed, 0 failed under
`--strategy parity`, and 1812 passed under `--deep` hardcoded after the five
goldens, against 1807 passed and those 5 failed before them. BUCHAR compile
hardcoded on Stable: 1812 passed. BUCHAR frontend parity: 201 passed.
`check_runtime_fragments.py`, `check_runtime_abi.py`,
`check_runtime_ownership.py` and `harvest_runtime_abi.py --check-baseline`
pass.
