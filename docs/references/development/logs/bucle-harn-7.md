<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-7 - allocation fault injection

**Commit:** `7a6e37e5` (2026-08-27)

`RUNTIME-7C` and `7-E` added the failure paths that make a kernel survivable -
the `ALLOCATION_FAILED` status, and the `bucle_rt_ws_abort` that gives every
block back so a failed kernel is atomic - and nothing could execute either of
them, because nothing could make an allocation fail. They were argued from the
code. This phase makes them run.

`bucle compile --fault-alloc N` and `bucle run --fault-alloc N` make the Nth
heap allocation, and only that one, return NULL without reaching the CRT. `0`
installs the counting wrappers and reports the program's total allocation count
without failing any, which is how a caller discovers the range to sweep. Omitted,
the regime is absent and emission is byte-identical: `--fault-alloc` is a
compile-time constant baked into a synthesized wrapper, so the release path never
sees it.

It is HEAPTRC's mechanism, not a second one. `installAllocationFaultInjection`
is the same name-keyed module pass, and it reaches runtime-fragment bitcode for
the reason `bucle_rt_platform.h` already documents: `bucle_rt_alloc` is
`always_inline`, so a kernel's allocation call site still literally reads
`malloc`. Nothing in the runtime, in a fragment, or in the ABI moved. When both
regimes are on, fault injection installs after HEAPTRC, which makes the chain
heaptrc -> faultalloc -> CRT, so an injected NULL reaches
`bucle_heaptrc_malloc`'s own non-null test and a failed allocation is not
counted as a live block.

The contract is "fail the Nth, and only the Nth". A sticky failure would poison
the reporting path with the failure it is trying to report - `bucle_rt_ws_abort`
still has frees to perform and `buchar_linalg_status_error` still has to print -
and the runtime is already sticky where it matters, because one NULL from
`bucle_rt_ws_take` sets `ws->failed` and every later request in that kernel
returns NULL without allocating. Injecting once exercises the whole abort path.

## What the sweep found

`t649_linalg_sparse_ops` performs 34 allocations, the same count under Dev and
Stable and under both compilation modes. Of those, the 8 that land inside a
kernel workspace behave exactly as 7-C and 7-E argued: the workspace aborts,
nothing leaks, the kernel returns `ALLOCATION_FAILED`, and the program reports
`runtime error: '+' ran out of memory building the result at 3` with the correct
operator and position, exiting 1. That is the gap this phase existed to close,
and it is now closed by execution rather than by argument.

The other 26 crash with an access violation. The allocator is not at fault:
`bucle_arc_alloc` returns NULL exactly as its ABI promises and as `BUCHAR/7-2B2`
hardened it to. Its callers store the NULL into a local and dereference it. The
hole is therefore in what lowering emits around the allocator, and closing it
chooses a language contract - `let s = a + b;` has nowhere to put a failure, and
`DG-5-D` is still open - so it is recorded as `DG-RT-L` against `BUCLE/RUNTIME`
rather than decided here.

## The harness lane

A case marked `expect_alloc_fault` is swept in both compilation modes and the
whole classification recorded in `expected.alloc_fault.txt`: each N is `ok`,
`trapped` (nonzero exit carrying a `runtime error:` diagnostic), or `crash`
(nonzero exit carrying none).

A recorded classification rather than a bare property, because the property does
not hold everywhere yet. Asserting it outright would make the lane red and hide
the mechanism; asserting nothing would let the eight working paths regress
unseen. The record states which allocations are already survivable, and a slice
that makes one more of them survivable changes the file visibly. Two properties
are asserted on top of the golden, because a golden alone cannot tell a working
sweep from a vacuous one: at least one run must be `trapped`, or the case reaches
no failure path and proves nothing, and no run may leak, which is the 7-E
atomicity claim itself.

Exe execution only. An access violation inside the JIT does not reach the
harness as a nonzero status, so an in-memory sweep would score every crash as a
clean exit - the failure mode that makes a lane worse than no lane. A marked case
run under `--execution jit` fails the marker rather than passing silently.

The lane spawns two orders of magnitude more processes than any other case, and
under `--jobs auto` an occasional execution stalled past the 5s an ordinary run
is allowed - twice, non-reproducibly, in six full-suite runs. A swept program is
not slow: a crashing one returns in 0.07s with sixteen running at once. So the
per-run timeout is 30s and one stall is retried, because a stall is machine state
rather than compiler behaviour. A second is not retried, because an injection
point that reliably hangs instead of crashing is a real observation about an
unguarded allocation failure. A retry is reported even when it succeeds, so
intermittency stays visible without entering the golden.

## Validated

Both LLVM-MinGW Release Dev and Stable presets configure and build. BUCHAR
compile parity passes 886/886 on Dev and 886/886 on Stable, each confirmed by a
second full run, and BUCHAR frontend parity 2/2. PASCALLI compile parity passes
101/101; BUBAS passes 17/17 compile and 15/15 frontend. Harness self-tests pass
48/48, 19 of them new for this lane. `expected.alloc_fault.txt` is identical
under Dev and Stable and under both compilation modes, which was the phase's main
golden-stability risk. Generation is idempotent for all three languages. The
runtime fragment, ABI, and ownership audits pass, with 345 described symbols
agreeing with the baseline - the regime adds no ABI surface. With the flag
absent, an emitted module contains zero `faultalloc` symbols; with
`--fault-alloc 5` it contains 298. Deliberately negative checks: corrupting one
golden line is reported as exactly that line, and the 19 self-tests cover leak
detection, the vacuity guard, JIT refusal, the allocation cap, retry, and
double-stall failure.

**Files changed.** Core `llvm_runtime.cpp`/`.hpp` (the wrappers, the shared
counter, the redirect pass, the exit report), `compile_engine.cpp` at both
materialization sites, `compile_engine.hpp` and `run_engine.hpp`/`.cpp` for the
option, `compile_command.cpp` and `run_command.cpp` for the flag; new harness
module `tests/harness/bucle_harness/fault.py` and its wiring into both the BUCHAR
and shared behavioral adapters; new `tests/harness/selftest/test_fault.py`;
`t649_linalg_sparse_ops` gains a marker and a golden; `docs/cli/compile.md`,
`docs/cli/run.md`, `tests/harness/README.md`, and phase tracking.

**Generated files regenerated.** `bucle gen` for buchar, pascalli, and bubas
before the first Dev build, per the stale-`out/generated` rule. No canonical
language input changed, so no `bucle submit` was required and no generated
product moved.

**Remaining risk.** The golden records 26 crashes as expected behavior. That is
deliberate and reviewed, but it means the file will need rewriting - not merely
extending - by whatever resolves `DG-RT-L`, and until then the case documents a
defect it does not fail on. The flag is a compile-time constant, so a sweep costs
one compilation per allocation; a case with a large allocation count is refused
above 200 rather than being allowed to stall the suite. Only `t649` carries the
marker, so only the sparse kernels' failure paths are under standing observation;
the direct-factor kernels `BUCHAR/7-2B2` added have the same workspace shape and
no lane. The two observed stalls remain unexplained rather than diagnosed - the
retry is a mitigation, and if a `[NOTE] ... retried` line becomes common it is
evidence for a real intermittent hang rather than for raising the timeout again.
`docs/cli/compile.md` documents `--fault-alloc` while still not documenting
`--heaptrc`, a pre-existing gap left alone under the no-opportunistic-cleanup
rule.
