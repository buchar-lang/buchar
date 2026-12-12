<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/JIT-HEAP-PARALLEL - the JIT heap-balance probe is unreliable under `--jobs auto`

**Commit:** `3c2557d1` (2026-09-05)

Two defects, one symptom. `test.py run buchar compile --strategy hardcoded
--execution jit --jobs auto` failed heap-marked solver cases as `heap balance
was not observed` with nothing after the colon, and the same cases passed under
`--case`. Neither half of that was a heap finding.

The empty diagnostic was an arm that never entered `heap.probe`. The probe is a
second build and a second execution, so both adapters start it only once the
ordinary run has reached a normal exit; when that run failed, the marked case
carried its untouched `HeapResult(requested=True)` into `validate`, which then
fell back to restating the marker contract. Every failure arm inside `probe`
names itself - this one had no arm to name. `heap.not_probed` is now that arm:
it reports the status the case's own run exited with and its output, or the
budget it timed out against, and keeps the marker contract inside the same
sentence. The lane's verdict is unchanged; only its silence is.

The timeouts underneath were a budget, not an ordering defect, and the two
execution lanes were sharing one number for different work. `--emit exe`
compiles in a separate process with no bound at all, so its budget covers
`main.exe` alone; `bucle run` compiles, generates code and executes in one
process, so the same number has to cover all three. Measured on the heaviest
case in the corpus, `t982_direct_native_lu`: 2.54 s compiling and 0.13 s
running, which is a 38x margin under `--emit exe` and 1.9x under the JIT -
and 16-way `--jobs auto` erases the second. A separate `JIT_TIMEOUT` of 30 s
now bounds the JIT lane's ordinary run and its probe, sized like
`fault.RUN_TIMEOUT` and for the same reason: the exe lane bounds its compile
not at all, so any finite JIT budget is already the stricter of the two, and
this one is reached only by a genuine hang.

Serialising the probe was the other option the phase offered and was not taken.
It would have paid for a diagnostic with the suite's most expensive lane, while
`BUCLE/HARN-12` is open on that lane's cost being compilation in the first
place.

**Files changed:** `tests/harness/bucle_harness/heap.py` (the new `not_probed`,
and the module narrative that had claimed this case already said so);
`tests/harness/bucle_harness/languages/buchar.py` and
`.../languages/behavior.py` (`JIT_TIMEOUT` / `BehaviorConfig.jit_timeout` on
both JIT sites, the probe guard's missing `else`, and the `exe not found` early
return, which skipped the probe block entirely and had the same silence);
`tests/harness/selftest/test_heap.py` and `.../test_buchar_adapter.py` (five new
cases); `tests/harness/README.md`; `docs/todo.md`; `docs/done.md`.

**Generated files regenerated:** `phase_index.md`. No compiler product changed.
All three languages were regenerated and both presets rebuilt as the mandated
pre-work step, which was required here: the Dev `bucle.exe` in this worktree
predated `BUBAS/CLOCKS` and its generator refused `lower_bubas_msec`, so Stable
was built first and generation run from it.

**Validated:** harness selftests 70/70, up from 65; the two new adapter cases
were run against the pre-fix adapters in a scratch tree and fail there, one of
them reproducing the reported message verbatim. BUCHAR compile JIT hardcoded
`--jobs auto` reproduced the defect first (`t982_direct_native_lu`, `--heaptrc
execution timed out`) and then passed 983/983 three consecutive times. BUCHAR
compile exe hardcoded 989/989; BUCHAR compile parity 989/989 and JIT parity
983/983; BUCHAR frontend parity 2/2. PASCALLI compile parity 102/102 and
frontend parity 36/36; BUBAS compile parity 18/18 and frontend parity 16/16.
PASCALLI and BUBAS compile hardcoded pass in both execution lanes. Agent
documentation validation and `git diff --check` pass.

**Remaining risk:** the failure was load-dependent, so three clean `--jobs auto`
JIT runs are evidence rather than proof; a machine slower or busier than this
one can still reach 30 s, and the lane will now say so.

A timeout means two things in one suite, and this phase did not change that. An
ordinary run that times out is forgiven - `_validate_mode` returns before the
stdout golden - while a heap-marked case that times out fails, which is the
documented rule and the reason the empty diagnostic was visible at all. Whether
those should agree is a question for whoever owns the marker contract.

The heap probe still has no retry, where the allocation sweep retries a stall
once before recording it. That asymmetry is deliberate here - a retry would
double the cost of the corpus's most expensive lane - and is the cheaper of the
two remaining answers if 30 s proves insufficient.
