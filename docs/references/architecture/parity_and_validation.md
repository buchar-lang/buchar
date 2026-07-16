# Parity and Validation

This document describes the dynamic == hardcoded parity contract and the
validation paths used to prove it.

## Source Files

* `tests/harness/python/run_sem.py`
* `tests/harness/python/sem_common.py`
* `tests/harness/python/update_golden_sem.py`
* `tests/harness/python/bubas_frontend.py`
* `tests/harness/python/bubas_compile.py`
* `tests/buchar/harness/run_compile.py`
* `tests/pascalli/sem/`
* `tests/bubas/compile/`
* `tests/buchar/sem/`
* `docs/cli/compile.md`
* `src/compiler/sem/execution.cpp`
* `src/compiler/dyn-lower/execution.cpp`
* `CMakePresets.json`

## Contract

For supported parity cases, dynamic and hardcoded compilation must produce
identical results across the observable pipeline:

```text
AST + semantic analysis
-> semantic dump
-> BIR
-> LLVM IR
-> executable stdout
```

The implementation path may differ, but the compiler meaning and generated
artifacts must match.

## Current Harnesses

| Language | Primary command | Compared observations |
| --- | --- | --- |
| PASCALLI | `python tests/harness/python/test.py pascalli sem` | semantic dump, BIR, LLVM IR, executable stdout |
| BUBAS | `python tests/harness/python/test.py bubas compile` | compilation in both modes and executable stdout; `compile_only` skips execution |
| BUCHAR | `python tests/buchar/harness/run_compile.py` | compile success/diagnostics, runtime exit/log diagnostics, executable stdout |

PASCALLI discovers 93 directories under `tests/pascalli/sem/`: 91 active
four-artifact cases and 2 `harness.skip` cases. BUBAS has 18 compile directories:
14 stdout cases, 1 compile-only case, and 3 skipped cases. BUCHAR has 335 case
directories: 331 active and 4 skipped; active cases are classified as 226 stdout,
96 compile-error, 4 runtime-error, and 5 compile-only cases.

`harness.skip` excludes a directory from discovery. Other marker meanings are
language-specific and documented in each language's validation reference.

## PASCALLI Compared Outputs

For each active PASCALLI case, the harness compiles both modes and compares:

```text
tests/pascalli/sem/
```

| Tag | Source |
|---|---|
| `sem` | `bucle compile --print-sem --emit ll` stdout section |
| `bir` | emitted `.bir` file |
| `ll` | emitted `.ll` file |
| `stdout` | stdout from the emitted executable |

Expected files:

```text
expected.sem.txt
expected.bir
expected.ll
expected.stdout.txt
```

If dynamic and hardcoded outputs differ, mismatch files are written under the
case-local `_mismatch_sem` directory.

## Harness Commands

The harness internally runs commands equivalent to:

```text
bucle compile --mode dynamic --language pascalli --syntax languages/pascalli/grammar/pascalli.bgsyn --emit ll --print-sem --output-dir <tmp> main.pas
bucle compile --mode dynamic --language pascalli --syntax languages/pascalli/grammar/pascalli.bgsyn --emit bir --output-dir <tmp> main.pas
bucle compile --mode dynamic --language pascalli --syntax languages/pascalli/grammar/pascalli.bgsyn --emit exe --output-dir <tmp> main.pas

bucle compile --mode hardcoded --language pascalli --emit ll --print-sem --output-dir <tmp> main.pas
bucle compile --mode hardcoded --language pascalli --emit bir --output-dir <tmp> main.pas
bucle compile --mode hardcoded --language pascalli --emit exe --output-dir <tmp> main.pas
```

The actual executable path is discovered by `sem_common.py`. It can also be
overridden with environment variables such as `BUCLE` or `BUCLE_EXE`.

BUBAS and BUCHAR do not currently compare semantic, BIR, or LLVM IR golden
files. Their harnesses prove the observations listed in the table above; do not
generalize PASCALLI's four-artifact coverage to those languages.

## Build Validation

Preferred development build path:

```text
cmake --preset "clang-cl-release (buchar/dev)"
cmake --build --preset "build-clang-cl-release-(buchar/dev)"
```

Stable validation path:

```text
cmake --preset "clang-cl-release (buchar/stable)"
cmake --build --preset "build-clang-cl-release-(buchar/stable)"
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
