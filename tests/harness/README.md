# Unified Language Test Harness

`tests/harness/test.py` is the control panel for PASCALLI, BUBAS, and BUCHAR.
It owns frontend snapshots, behavioral compile checks, dynamic/hardcoded
parity, focused campaign runs, parallel scheduling, golden updates, timing
diagnostics, and scoped regeneration idempotence.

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
source location. Compile cases can assert compile success or diagnostics,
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
cannot reach a normal exit - `compile_only`, `expect_runtime_error`, or one that
times out - cannot be observed at all and fails the marker rather than passing
silently, and a marked case that allocates nothing passes vacuously, so mark
cases that exercise the lifetime in question.

Add an empty `expect_alloc_fault` marker to a case whose allocation-failure
behavior is part of what it asserts. The harness compiles it once under
`--fault-alloc 0`, which counts the program's allocations without failing any,
and then once per allocation under `--fault-alloc N --heaptrc`, classifying each
run as `ok`, `trapped` (a nonzero exit carrying a `runtime error:` diagnostic),
or `crash` (a nonzero exit carrying none). The whole sweep is recorded in
`expected.alloc_fault.txt`.

It is a recorded classification rather than a bare property because the property
does not hold everywhere yet: a failure inside a kernel workspace is reported and
leaks nothing, while most other injection points still crash on an unchecked
`bucle_arc_alloc` result. The record states which is which, and a future guard
changes it visibly. Two properties are asserted on top of the golden - at least
one run must be `trapped`, or the case reaches no failure path and proves
nothing, and no run may leak, which is the atomicity claim itself.

Exe execution only: a JIT access violation does not reach the harness as a
nonzero status, so an in-memory sweep would score every crash as a clean exit. A
marked case run under `--execution jit` fails the marker rather than passing
silently. The sweep costs one compile and one run per allocation in each mode,
so mark a case with a bounded allocation count; beyond 200 the harness refuses
rather than stalling the suite.

BUCHAR runtime input files belong under a case-local `fixtures/` directory.
The harness copies that directory into each mode's isolated output tree before
running the emitted executable, whose working directory is the output tree.
Programs therefore open fixtures through relative paths such as
`fixtures/input.bud` and write relative outputs without touching the source
tree. Add an empty `exe_only` marker to cases that require this executable
filesystem contract; `--execution jit` reports those cases as skipped because
the compiler and program share one repository-root process in that mode.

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
