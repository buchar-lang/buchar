<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-10 - an `expect_heap_balance` marker can pass vacuously

**Commit:** `6f4ef84c` (2026-09-03)

A marked case that allocates nothing passed, because a balanced program and one
that never touched the heap printed the same nothing. `HARN-5` opened the hole
and called it unclosable from the harness; `1-22` and
`DYNARRAYVALUEINIT-B3b-(2)` each inherited it and each answered it by hand,
reading emitted IR for an allocating call site. It was closable, and
mechanically: the report already held the allocation count and never printed it.

## The census

Both `--heaptrc` reports - the synthesized balance one in `llvm_runtime.cpp` and
the native trace one in `bucle_heaptrc_rt.cpp` - now open with one unconditional
line:

```text
HEAPTRC-CENSUS: allocs=7 frees=7 live=0
```

Two decisions are carried in that line and both are load-bearing.

**It is not a `HEAPTRC:` line.** The lane's strongest property is that it
asserts the *absence* of the finding prefix rather than comparing recorded
findings, so a finding nobody has written yet fails a case instead of passing
quietly. A benign line under that prefix would have spent exactly that property.
The census wears its own prefix, and `_findings` keeps matching `HEAPTRC:`
unchanged.

**It is unconditional.** A conditional census answers the question only in the
cases that did not need asking. This also follows the sibling regime: FAULTALLOC
has always printed its count on every run.

Trace mode gained the two counters it lacked - it tracked a live population,
which is what is still held, never a history of what was taken - so both regimes
answer the same question. On the two probe programs they agree exactly, which is
a free cross-check of two independently written accountings.

## What the lane does with it

`heap.py` parses the census and adds two failures below the existing finding
check, ranked so a leaking case is still told it leaks:

* **a marker that proves nothing** - observed, clean, `allocs=0`;
* **a report that did not run** - no census line at all.

The second replaces an inference with evidence. Observation used to be argued
from exit status 0, since the report is emitted before every `return` in `main`.
It is now read off the output.

## A second vacuous shape, found by the phase's own sweep

An expected-compile-error case returns from `_validate_mode` before the marker
lanes run, so `expect_heap_balance` and `expect_alloc_fault` sat on such a case
inert - a vacuous pass reached by placement rather than by a program that
allocates nothing. Three PASCALLI cases demonstrated it live under the sweep.
Both lanes are now asked in that arm as well, and each already had the right
complaint to make: *was not observed*. No case in the corpus combines the
markers today, so this closes a latent hole rather than fixing a red.

## The sweep, and what it measured

The census makes "which cases can carry this marker" a one-command query: mark
every case, run the suite, read the verdicts. Run on Dev, `--strategy hardcoded
--execution exe --jobs auto`, 2026-09-03.

| Language | allocate and balance | allocate nothing | leak | unobservable |
| --- | --- | --- | --- | --- |
| BUCHAR | 418 | 233 | 0 | 327 |
| PASCALLI | 4 | 68 | 24 | 2 |
| BUBAS | 0 | 9 | 7 | 1 |

Three things in it are worth keeping.

**BUCHAR's 96 markers were all sound**, and the corpus no longer leaks anywhere,
which is `1-20` and `1-21` measured rather than asserted.

**PASCALLI's single marker was the vacuous one.** `uses_record` is a record of
two integers and allocates nothing at all. The marker moved to `ptr_basic`,
`ptr_alias`, `ptr_nil` and `ptr_param`, which `new`/`dispose` a heap block and
balance - so PASCALLI now has real heap coverage where it had the appearance of
some. This also retires `HARN-5`'s "no balanced PASCALLI case allocates at all",
which was true of the string cases it scanned and not of the pointer ones.

**BUBAS still has no candidate**: every case that allocates is one of the seven
string leaks, and every balanced one is numeric.

## The default-on question, answered

`RUNTIME-9` found six defects by sweeping every non-error case under
`--heaptrc`, not from any red marked case, which is the argument for defaulting
the marker on with exceptions marked. Measured, the cost is not the obstacle it
was assumed to be: the BUCHAR exe lane goes 94s to 126s with every case
observed, +34%, because 327 cases are unobservable and skip the probe entirely.

**Recorded decision: the marker stays opt-in.** Two reasons, neither of them
cost.

Default-on needs an exception marker for the 24 PASCALLI and 7 BUBAS leaking
cases, and that marker would convert unowned defects into sanctioned ones. The
opt-in design is deliberate on exactly this point: balance is a claim the case
author has to mean, and a case is marked when it is fixed rather than excused
when it is not.

And `BUCLE/JIT-HEAP-PARALLEL` is open. The JIT heap probe already degrades under
concurrent load at 96 markers; at 418 the JIT lane would report noise.

What replaces default-on is the sweep itself. It is a command now rather than a
research project, so coverage is auditable on demand, and the table above is
reproducible in about two minutes for BUCHAR and seconds for the others.

## Files changed

* `src/compiler/backend/runtime/llvm_runtime.cpp` - the census in the
  synthesized balance report.
* `src/compiler/backend/runtime/bucle_heaptrc_rt.cpp` - `g_allocs`/`g_frees`
  and the census in the native trace report.
* `include/bucle/compiler/backend/runtime/llvm_runtime.hpp` - the contract note.
* `tests/harness/bucle_harness/heap.py` - census parsing, the vacuous-marker
  failure, and the missing-report failure.
* `tests/harness/bucle_harness/languages/buchar.py`,
  `tests/harness/bucle_harness/languages/behavior.py` - the marker lanes now
  run in the expected-compile-error arm.
* `tests/harness/selftest/test_heap.py` - four new cases; the mocked reports
  carry a census.
* `tests/pascalli/cases/compile/uses_record/expect_heap_balance` removed; the
  same marker added to `ptr_basic`, `ptr_alias`, `ptr_nil`, `ptr_param`.
* `tests/harness/README.md`, `docs/cli/run.md`,
  `docs/references/architecture/parity_and_validation.md`, and the BUCHAR and
  BUBAS golden harness references.

## Generated files regenerated

`bucle gen --language buchar|pascalli|bubas` before the first Dev build, per
policy. No generated product changed as a consequence of this phase - it touches
core runtime emission and the harness, and no canonical language input.
`phase_index.md` regenerated.

## Validated

Dev tree, `--build dev`, 2026-09-03.

* harness selftests: 58 passed, 14 of them in `test_heap.py`.
* `buchar compile --strategy parity --jobs auto`: 978 passed, 0 failed.
* `pascalli compile --strategy parity`: 101 passed. `bubas`: 17 passed.
* `buchar compile --strategy hardcoded --execution jit --jobs auto`: 972
  passed, 6 skipped, 0 failed - `JIT-HEAP-PARALLEL`'s flakiness did not
  reproduce on this run. `pascalli` 101 and `bubas` 17 under JIT.
* `all frontend --strategy parity`: 2 passed.
* `check_runtime_fragments`, `check_runtime_abi` - 483 described symbols against
  the 476-symbol baseline - `check_runtime_ownership`, `check_dynamic_loader`:
  all pass.
* Both new failures proved end to end rather than only against mocks: a
  temporary marker on `t02_arithmetic` failed as *marker proves nothing*, and
  one on `divide_by_zero_constant` failed as *was not observed*. Both temporary
  markers were removed.
* Census agreement checked by hand across all four combinations - balance and
  trace, JIT and emitted executable - on an allocating and a non-allocating
  program.

## Remaining risk

The census is a printed line, so a program whose own stdout produced a line
matching `HEAPTRC-CENSUS: allocs=<n> frees=<n> live=<n>` exactly, anchored,
would be believed. The lane reads the last match, so a real report following
such a line wins; a program printing one after `main` returns could not.

`--heaptrc` and `--heaptrc-trace` now add a line to any program built with them.
Nothing goldens that output - the probe reads findings, and the FAULTALLOC sweep
records classifications - but a future consumer that diffs raw `--heaptrc`
stdout would see it.

`BUCLE/JIT-HEAP-PARALLEL` stays open and now carries one fact this phase
established: the diagnostic-free `observed = False` it describes is produced by
the probe never running at all, because both language adapters guard it with
`runtime_rc == 0`, not by any arm inside `heap.py`.
