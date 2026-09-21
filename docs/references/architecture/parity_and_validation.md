<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Parity and Validation

This document describes the dynamic == hardcoded parity contract and the
validation paths used to prove it.

## Source Files

* `tests/harness/test.py`
* `tests/harness/bucle_harness/`
* `tests/pascalli/cases/compile/`
* `tests/bubas/cases/compile/`
* `tests/buchar/cases/compile/`
* `docs/cli/compile.md`
* `src/compiler/sem/execution.cpp`
* `src/compiler/dyn-lower/execution.cpp`
* `CMakePresets.json`

## Contract

For supported parity cases, dynamic and hardcoded compilation must produce
identical results across the observations selected by the harness. The common
behavioral baseline is:

```text
frontend tokens / AST / diagnostics
-> compile outcome / diagnostics
-> runtime outcome / diagnostics
-> executable stdout and declared side effects
```

The implementation path may differ, but the compiler meaning and generated
artifacts must match.

## Current Harnesses

| Language | Primary command | Compared observations |
| --- | --- | --- |
| PASCALLI | `python tests/harness/test.py run pascalli compile --strategy parity --build dev` | compile/runtime outcome and executable stdout |
| BUBAS | `python tests/harness/test.py run bubas compile --strategy parity --build dev` | compile/runtime outcome and executable stdout |
| BUCHAR | `python tests/harness/test.py run buchar compile --strategy parity --build dev` | compile/runtime outcome, compile log, saved files, and executable stdout |

Add `--execution jit` to perform runtime observations through `bucle run` and
LLVM ORC/LLJIT instead of launching the emitted executable. Artifact compilation
and optional deep observations remain active; only the execution backend changes.

Query live totals, marker classes, skips, and numbered-suite high-water marks
with [Live Repository Inventory](../development/live_repository_inventory.md).

`harness.skip` excludes a directory from discovery. The shared markers are
`compile_only`, `expect_error`, `expect_runtime_error`, and
`expect_heap_balance`.

## Heap Balance

A case is stdout-or-error otherwise, so a runtime leak is invisible to the
harness. `expect_heap_balance` opts one case into a second compilation and a
second execution under `--heaptrc`: the program must reach exit having freed
every heap block it allocated. It is observed in both compilation modes and
under both `--execution exe` and `--execution jit`, because a leak visible under
only one of those is exactly the divergence the channel exists to catch.

Balance only, never a trace. `allocs == frees` is a property of the program,
while a backtrace is a property of the machine and the optimizer.

The exit report is emitted before every `return` in `main`, so a case that
cannot reach a normal exit cannot be observed: the marker on a `compile_only`,
`expect_runtime_error`, expected-compile-error, or timing-out case fails rather
than passing silently.

Nor does the marker pass by proving nothing. The report opens with an
unconditional `HEAPTRC-CENSUS: allocs=.. frees=.. live=..` line - not a
`HEAPTRC:` line, so findings keep that prefix to themselves - and a marked case
whose allocation count is zero fails as a vacuous marker. Mark cases that
exercise the lifetime in question; running a suite with the marker on every case
reports which those are.

## Optional Deep Outputs

Add `--deep` to a compile command to compare semantic, BIR, and LLVM artifacts
in addition to the behavioral baseline:

```text
python tests/harness/test.py run pascalli compile --strategy parity --deep --build dev
```

| Tag | Source |
|---|---|
| `sem` | `bucle compile --print-sem --emit ll` stdout section |
| `bir` | `--print-bir` stdout section |
| `ll` | emitted `.ll` file |
| `stdout` | stdout from the emitted executable |

Expected files:

```text
expected.sem.txt
expected.bir
expected.ll
expected.stdout.txt
```

Existing deep goldens are checked when present. Without a golden, the deep
artifacts are still compared between hardcoded and dynamic modes. Deep golden
updates use `python tests/harness/test.py update <language> compile --deep --force --build dev` and
retain the rule that parity must pass before any golden is written.

## Harness Commands

The harness internally runs commands equivalent to:

```text
bucle compile --mode dynamic --language pascalli --syntax languages/pascalli/grammar/pascalli.bgsyn --emit ll --print-sem --print-bir --output-dir <tmp> main.pas
bucle compile --mode dynamic --language pascalli --syntax languages/pascalli/grammar/pascalli.bgsyn --emit exe --output-dir <tmp> main.pas

bucle compile --mode hardcoded --language pascalli --emit ll --print-sem --print-bir --output-dir <tmp> main.pas
bucle compile --mode hardcoded --language pascalli --emit exe --output-dir <tmp> main.pas
```

The actual executable path is discovered by the shared process helper. It can also be
overridden with environment variables such as `BUCLE` or `BUCLE_EXE`.

Use `--strategy hardcoded` for the complete backward-consistency pass during a
campaign. Use `--strategy campaign --parity-case <case>` to run every case in
hardcoded mode and repeat only selected new or changed cases in dynamic mode.
Every newly supported case still requires parity before its golden is accepted.

## Build Validation

Preferred development build path:

```text
cmake --preset llvm-mingw-release-dev
cmake --build --preset build-llvm-mingw-release-dev
```

Stable validation path:

```text
cmake --preset llvm-mingw-release-stable
cmake --build --preset build-llvm-mingw-release-stable
```

Use the narrowest relevant build and execution path first, then broaden only
when the change touches shared infrastructure.

## Parity-Critical Areas

| Area | Required parity provision |
|---|---|
| C++ semantic AST passes | bridge into dynamic semantic execution when they populate `sem::Context` |
| New `sem::Context` fields | preserve fields across `interpretSemanticPackage` reset/restore when needed |
| New lowering opcodes | update validator, interpreter, generated emitter, and language lowering JSON together |
| Unit files | compile unit files through the hardcoded provider pipeline |
| Runtime helpers in unit modules | use internal linkage for defined non-exported runtime helpers |
| New tests | pass dynamic and hardcoded comparison from the start |

## Documentation Validation

Documentation-only changes do not require a compiler rebuild.

For reference restructuring, validate:

* local Markdown links resolve
* old moved paths are updated
* indexes include new files

For references that describe concrete behavior, include source files and the
narrowest command or harness that can verify the claim.
