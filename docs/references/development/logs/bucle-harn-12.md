<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-12 - make allocation-fault sweeps compile once

**Commit:** `ce07f079` (2026-09-05)

Allocation-fault instrumentation now separates compile-time enablement from the
run-time injection point. `--fault-alloc N` remains the standalone default, but
an instrumented program reads `BUCLE_FAULT_ALLOC` once before user code and all
allocator wrappers and the exit report read the resulting shared selector. The
BUCHAR executable harness compiles once under `--fault-alloc 0`, then executes
that binary in a fresh working directory for every selector from 0 through N.
JIT sweeps keep their existing one-`bucle run` shape because that command owns
compilation and execution together.

DG-HARN-A was resolved as option (c): land the run-time fault selector first,
retain heap probes in both modes under parity, and defer timing-based scheduling.
The compiler unit-object cache is recorded separately as `BUCLE/HARN-12B`, with
its cache-key and invalidation correctness boundary kept out of this phase.

**Files changed:** the generic LLVM runtime fault-injection implementation and
public contract; harness process environment support, fault sweep, BUCHAR and
shared behavioral adapters, and fault self-tests; compile/run CLI and harness
documentation; the cross-cutting decision record and work tracking. The closed
HARN-12 specification was removed and the HARN-12B specification was added.

**Generated files regenerated:** all Dev products for BUCHAR, PASCALLI, and
BUBAS were regenerated before the Dev build. They are untracked diagnostic
products; no canonical generated or Stable product changed.

**Validated:** all 66 harness self-tests pass, including synthetic crash, leak,
and vacuous-sweep failures plus the new one-compile selector assertion. Both
Dev and Stable LLVM-MinGW release builds pass, and the Stable `t11` fault lane
passes. A manual emitted `t11` probe counted seven balanced allocations under
selector 0 and trapped at selector 1 from the same binary. The five
allocation-fault cases pass full executable parity with their goldens
byte-identical; together their fault lane took 7.809 seconds across both modes.
`t11` also passes JIT parity. Full BUCHAR compile parity passes all 989 cases in
140.870 seconds with 192 heap probes and 11.069 seconds of fault sweeps. The
same 989 cases pass hardcoded in 64.472 seconds, down from the phase's
92.2-second 980-case baseline, with all 96 heap probes retained and 5.431
seconds in fault sweeps. Every required direct-provider lane passes; the two
optional SuperLU lanes skip visibly because no adapter is installed. The
runtime-fragment audit resolves all 60 fragment externals under JIT and passes
its CRT, platform, baseline, contraction, and program-surface checks. The
documentation validator and `git diff --check` pass after index regeneration.
The first self-test run after widening the sweep builder result failed 13 of 22
tests because their fixtures still returned the old three-item tuple; updating
those fixtures to carry the run environment resolved every error.

**Remaining risk:** emitted executable sweeps are fixed, but JIT sweeps still
compile once per injection point by construction. Repeated imported-unit
compilation remains and is owned by HARN-12B. No phase-specific correctness or
golden drift is known.
