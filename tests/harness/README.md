<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Unified Language Test Harness

`tests/harness/test.py` is the control panel for PASCALLI, BUBAS, and BUCHAR.
It owns frontend snapshots, behavioral compile checks, dynamic/hardcoded
parity, focused campaign runs, parallel scheduling, golden updates, timing
diagnostics, and scoped regeneration idempotence.

Executable compilation passes `--unit-cache-dir` naming a harness-owned scratch
cache under `local/tmp/unified_harness/unit_object_cache/`. The selected
compiler path chooses the cache directory, so Dev, Stable, and explicitly named
binaries do not share lifecycle state. Distinct cases and their heap/fault
probe builds share that directory; the compiler's content key separates
different instrumentation and decides whether a dependency object is valid.
The harness never copies or validates an object itself.

## What a verdict means

**A `[FAIL]` names a defect that must be fixed.** That is the whole contract,
and every observation in every lane is bound by it. Six outcomes exist:

| Outcome | Verdict |
| --- | --- |
| Runs and produces the expected data | `[OK]` |
| Runs and produces wrong data | `[FAIL]` |
| Compile or runtime error the case expects | `[OK]` |
| Compile or runtime error the case does not expect | `[FAIL]` |
| Leaks memory | `[FAIL]`, always |
| Segfaults, under `--emit exe` or under the JIT alike | `[FAIL]`, always |

There is no seventh. In particular, **a lane that cannot run is not a failure**
- there is nothing to fix - and reporting it as one trains a reader to ignore
red. A case the harness declines to observe is `[SKIP]`, with the reason
printed, which is what `exe_only` does under `--execution jit`.

The one thing a `[SKIP]` must never be is silent, because an unobserved lane
that looks green is worse than no lane. So a marker whose observation could not
be made says so on the line, and a marker applied to a case that cannot satisfy
it - `expect_heap_balance` on a program that never reaches a normal exit or that
never touches the heap, `expect_alloc_fault` on one that allocates without bound -
stays a `[FAIL]`: that is a real defect too, in the case rather than in the
compiler, and it is fixed the same way, by changing something.

## Case layout

Every language uses the same directory shape:

```text
tests/<language>/cases/
  frontend/
    smoke/
    errors/
  compile/
```

Frontend cases can assert tokens, AST, full diagnostics, offending lexeme, and
source location. A frontend parity run also compares, between the two modes
only, the grammar snippets each parser ran (`bucle parse --trace-snippets`);
`check_snippet_trace_parity.py` does the same over every compile source.
Compile cases can assert compile success or diagnostics,
runtime success or diagnostics, stdout, stdin-driven behavior, and
compile-only behavior. BUCHAR additionally supports compile-log and saved-file
goldens.

Add an empty `expect_heap_balance` marker to a case whose heap discipline is
part of what it asserts. The harness then compiles and runs that case a second
time under `--heaptrc`, in both compilation modes and in whichever execution
mode is selected, and fails it on any finding the runtime reports: a leak - it
still holds a block when `main` returns - or an over-release, a program giving
up an ARC block it had already given up. The second is not a leak and is not
visible to balance accounting, because a double release leaves allocs equal to
frees; the runtime quarantines the block and stamps its header so the second
release is named. The lane fails on any `HEAPTRC:` line, so a finding it has
never heard of fails the case rather than passing quietly.

There is no golden: what a program did to its heap is a property of the
program, while a leak backtrace is a property of the machine and the
optimizer. A case that
cannot reach a normal exit - `compile_only`, `expect_runtime_error`, an expected
compile error, or one that times out - cannot be observed at all and fails the
marker rather than passing silently.

Such a failure names the run that failed first. The probe is a second build and
a second execution, so it starts only once the ordinary run has reached a normal
exit; when that run exited nonzero or timed out there is no probe to have a
finding, and reporting the marker's own silence instead was what made a
`--jobs auto` failure unreadable. The lane now reports the status or the budget
that stopped the case, and keeps the marker contract inside the same sentence.

Nor does a marked case pass by allocating nothing. Every `--heaptrc` report now
opens with an unconditional `HEAPTRC-CENSUS: allocs=.. frees=.. live=..` line,
which is deliberately not a `HEAPTRC:` line so the finding rule above keeps its
whole prefix, and a marked case whose allocation count is zero fails as a marker
that proves nothing. Mark cases that exercise the lifetime in question - and the
census answers which those are, since running the suite with the marker on every
case reports each one as balanced, leaking, or allocating nothing.

Add an empty `expect_alloc_fault` marker to a case whose allocation-failure
behavior is part of what it asserts. The harness compiles it once under
`--fault-alloc 0`, which installs the counting wrappers and the run-time
selector. That executable first counts the program's allocations, then runs
once per allocation with `BUCLE_FAULT_ALLOC=N`, classifying each run as `ok`,
`trapped` (a nonzero exit carrying a `runtime error:` diagnostic), or `crash`
(a nonzero exit carrying none). The whole sweep is recorded in
`expected.alloc_fault.txt`.

Three properties are asserted on top of the golden:

- **no run may be classified `crash`.** An allocation failure is a diagnostic;
  a nonzero exit carrying none is an access violation by another name, and the
  table above admits no exception for one.
- **at least one run must be `trapped`**, or the case reaches no failure path
  and proves nothing.
- **no run may leak**, whatever else it did.

The golden then records which language-level operation each allocation belongs
to - `N=21 trapped runtime error: '+' ran out of memory building the result at
3` - so a reviewer can see the sweep is reaching the code it means to, and a
slice that moves an allocation changes the file visibly.

Both execution modes. The classification is a property of the emitted program
and not of how it was executed, so one golden serves `--emit exe` and the JIT
alike, and a difference between them is itself a parity defect. An exe sweep is
one instrumented compile plus one run per allocation; every run gets a fresh
working directory, so its fixtures and outputs remain isolated. A JIT sweep is
one `bucle run --fault-alloc N --heaptrc` per allocation, which compiles in
memory and executes in the same process. Mark a case with a bounded allocation
count; beyond 200 the harness refuses rather than stalling the suite.

BUCHAR runtime input files belong under a case-local `fixtures/` directory.
The harness copies that directory into each mode's isolated output tree before
running the emitted executable, whose working directory is the output tree.
Programs therefore open fixtures through relative paths such as
`fixtures/input.bud` and write relative outputs without touching the source
tree. Add an empty `exe_only` marker to cases that require this executable
filesystem contract; `--execution jit` reports those cases as skipped because
the compiler and program share one repository-root process in that mode.

Add an empty `run_serial` marker to a BUCHAR case whose execution the parallel
batch itself can stall. The case runs in the scheduler's serial lane, after
every parallel case, as cases sharing `local/tmp/buchar_save_sink` already do.
`t1429_fs_rename_listdir` carries it: its final directory rename blocked in
`MoveFileExW` for about a minute under `--jobs auto`, while the suite kept the
file system busy with fresh executables, and finishes in milliseconds alone.
Keep the marker for that cause; a slow program needs a fix, not a lane.

The two execution modes carry different budgets because they time different
work. Under `--emit exe` the compile is a separate process with no bound at all
and the budget applies to `main.exe` alone; under `--execution jit` one
`bucle run` compiles, generates code and executes, so its budget has to cover
all three. Sharing one number gave the heaviest case a 38x margin in the first
mode and 1.9x in the second, which `--jobs auto` erases - and a heap-marked case
then failed as an unobserved probe rather than as the timeout it was. The JIT
budget is therefore the larger of the two, sized like the allocation sweep's so
that only a genuine hang reaches it.

## Run strategies

Run the full hardcoded regression suite when only backward consistency is
needed:

```powershell
python tests/harness/test.py run buchar compile --strategy hardcoded --jobs auto
```

Require full parity for a language suite:

```powershell
python tests/harness/test.py run pascalli frontend --strategy parity --jobs auto
python tests/harness/test.py run bubas compile --strategy parity --jobs auto
python tests/harness/test.py run buchar compile --strategy parity --jobs auto
```

During a campaign, run every case in hardcoded mode and repeat only the new or
changed cases in dynamic mode:

```powershell
python tests/harness/test.py run buchar compile --strategy campaign `
  --parity-case t501_new_case --parity-case t502_changed_case --jobs auto
```

Focused checks accept repeatable exact `--case` selectors or substring
`--filter` selectors. `--fail-fast` stops scheduling after the first reported
failure. `--jobs` accepts a positive integer or `auto`; output remains in
deterministic discovery order.

Use `--stress-level N` to repeat the complete selected run sequentially. Each
iteration performs the ordinary strategy and golden checks, receives its own
label in the report, and finishes before the next iteration starts. Cases may
still run concurrently within an iteration through `--jobs`, but sequential
iterations prevent repeated cases from racing over their output directories:

```powershell
python tests/harness/test.py run buchar compile --strategy parity `
  --case t682_dimcheck_derivative_listing --stress-level 40 --jobs auto
```

The default stress level is 1 and preserves the normal single-run output.

## Live progress

Every control-panel command accepts `--show-progress`. It adds a refreshable
console line with a completion bar first, fixed-width completion and timing
fields, and the current test or check name last:

```powershell
python tests/harness/test.py run buchar compile --strategy parity `
  --jobs auto --show-progress
python tests/harness/test.py diagnose --show-progress
```

The estimate reads `--:--:--` until one item has completed. Parallel runs name
the most recently started case and report the active count in its fixed-width
field. Without the switch, console output is unchanged.

## Golden updates

Updates always run hardcoded and dynamic modes first. A parity failure prevents
the golden from being written.

```powershell
python tests/harness/test.py update pascalli frontend --case minimal --force
python tests/harness/test.py update bubas compile --case t01_let_print --force
python tests/harness/test.py update buchar compile --case t01_hello_int --force
```

Use `--write-missing` to create absent goldens without overwriting existing
ones. Use `--force` to overwrite existing goldens. Both selectors support
repeatable `--case` and `--filter` options.

## Timing diagnostics

Run all language suites and regeneration idempotence sequentially, with suite
and phase times reported in seconds:

```powershell
python tests/harness/test.py diagnose
```

Select individual rows when investigating a campaign:

```powershell
python tests/harness/test.py diagnose buchar-compile pascalli-compile
```

Direct runs also accept `--timings`; their table separates hardcoded
compilation, dynamic compilation, program execution, result/golden comparison,
and wall-clock elapsed time.

Use `--deep` on a compile run when semantic tables, BIR, and LLVM IR matter.
This optional layer compares all three artifacts between modes and checks any
corresponding goldens already present in the case.

Regeneration idempotence can be scoped by language:

```powershell
python tests/harness/test.py idempotence --language buchar
```

The idempotence command retains its existing mutation contract: it performs
generate-and-submit cycles and may synchronize indexed generated files into
the Stable language trees.

## Compatibility entry points

The former scripts under `tests/harness/python/` and
`tests/buchar/harness/run_compile.py` remain as thin forwarding shims. New
documentation and automation should call `tests/harness/test.py` directly.

Generator-specific regression scripts remain under `tests/harness/python/`;
they are not language-case runners and are outside the control-panel adapter
layer.
