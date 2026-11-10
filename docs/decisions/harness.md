<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Harness and validation decisions

Resolved decision gates whose answer lives in the test harness and its checkers.
A record is appended and never rewritten; only its **Status** changes. How a
record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## Validation runs

### Repeated validation is an outer control-panel concern

**Governs:** `tests/harness/` · **Status:** in force

A nondeterministic compiler defect must be testable without changing language
cases or duplicating their validation rules. Stress repetition therefore wraps
the complete selected harness run: each iteration uses the ordinary strategy,
adapter, scheduler, artifact paths, and comparisons. Iterations are sequential
so they cannot race over those paths; case parallelism remains available inside
each iteration. An exact positive repetition count is preferable to named
presets because it makes both cost and reproduced failure frequency explicit.

## The formatter's round trip

### DG-FMT-8-A — how the formatter proves it preserves a program

**Governs:** `tests/harness/check_fmt_roundtrip.py` · **Status:** in force

**Resolved (BUCLE/FMT-8): an AST round-trip over every repository source.** The
fmt goldens checked 21 hand-picked sources, and `fmt` deleted every BUCHAR
`case type` arm, `is` and `as`, and changed the value of `-(a ^ 2)` and of
PASCALLI's `1.0 / (-1.0 * pz)`, with no golden noticing. Formatting a valid
source must yield the same program, and the corpus that exercises every
construct already exists.

- **(a) Parse, format, reparse, compare ASTs, then format again for identical
  bytes, chosen.** Everything after the parser reads only the AST, so an equal
  AST is the same program, including for expected-error cases. It runs in
  minutes over about 2,800 sources in three languages and needs no harness
  change. The token a node is anchored to and the case of a PASCALLI or BUBAS
  identifier are not compared: no pass reads a token kind, and the formatters
  normalize case.
- **(b) Format a copy of the corpus and run the harness against it.** End to
  end, but 609 of 1,815 BUCHAR compile goldens carry source locations that
  formatting moves, the harness has no alternate cases root, and a golden
  observes less than the AST: a value never printed can change unseen.
- **(c) Both, with (b) as an opt-in deep run.** It would catch only what the
  AST does not show, which no pass reads.

## Test verdicts

### What a test verdict means

**Governs:** `tests/harness/` · **Status:** in force

Resolved by the maintainer during `RUNTIME-8`, and binding on every harness lane
rather than on the one that raised it: **a `[FAIL]` names a defect that must be
fixed.** Six outcomes exist - expected data, wrong data, an expected error, an
unexpected error, a leak, a segfault - with a leak and a segfault never accepted,
under `--emit exe` or under the JIT alike.

There is no seventh. In particular a lane the harness cannot run is a `[SKIP]`
with its reason printed, never a `[FAIL]`: there is nothing to fix, and a red
line no fix can clear teaches a reader to ignore red. What a `[SKIP]` must never
be is silent, because an unobserved lane that looks green is worse than no lane.

The rule paid for itself immediately. `expect_alloc_fault` had been exe-only
since `BUCLE/HARN-7`, which believed a JIT access violation reached the harness
as exit 0; `BUCLE/HARN-9` measured `0xC0000005` in both modes and corrected
`docs/cli/run.md` but left the refusal standing, so a marked case scored `[FAIL]`
under `--execution jit` with no defect behind it. The sweep now runs in both
modes against one golden - the classification is a property of the emitted
program rather than of how it was executed, and a difference between them would
itself be a parity defect (P6).

The full statement lives in `tests/harness/README.md`, which is where a case
author reads it.

### DG-HARN-A - where compile-suite cost fixes belong

**Governs:** `tests/harness/` · **Status:** in force

Resolved for `BUCLE/HARN-12`: **make allocation-fault selection run-time state
first, and leave compiler unit-object caching to `BUCLE/HARN-12B`.** The fault
sweep's injection point changes which execution path is observed, not the
program being compiled. Burning that point into LLVM forced N+1 identical
compilations for N allocations. An instrumented executable now keeps the CLI
value as its default and reads `BUCLE_FAULT_ALLOC` once at startup, allowing the
harness to compile under `--fault-alloc 0` once and select 0..N across isolated
runs. This removes repeated work without removing a classification or golden.

The unit cache is separate because its key is a correctness boundary: a stale
unit object can make a test pass against source it did not compile. Its explicit
compiler-side contract, cache location, identity inputs, and invalidation test
belong to HARN-12B rather than to the mechanically independent fault selector.

Heap-balance probes continue in both modes under parity. They observe generated
program behavior, and a mode-specific ownership defect is itself a parity
failure. Longest-processing-time-first scheduling is deferred until the
remaining cost drivers are removed and a stable timing source exists; ordering
the old outliers before removing their repeated compilation would optimize the
wrong workload.

### DG-HARN-B - unit-object cache surface and lifecycle

**Governs:** `tests/harness/` · **Status:** in force

Resolved for `BUCLE/HARN-12B`: **the compiler accepts an explicit
`--unit-cache-dir`, and the harness owns a scratch directory per selected
build.** Cache validity is a compiler correctness decision, so an environment
variable understood only by the harness would hide the surface needed to
reproduce a hit. A persistent user cache would add eviction, versioning, and
user-state policy before measured developer workflows justify them.

The explicit directory keeps the feature opt-in: an ordinary compile creates
no persistent state. Harness cases, heap probes, and allocation-fault probes
share the selected build's scratch directory, while the compiler alone keys,
verifies, restores, and atomically publishes immutable entries. Persistence can
therefore be added later without changing what makes an object reusable.
