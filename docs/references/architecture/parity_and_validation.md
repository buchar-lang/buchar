# Parity and Validation

This document describes the dynamic == hardcoded parity contract and the
validation paths used to prove it.

## Source Files

* `tests/harness/python/run_sem.py`
* `tests/harness/python/sem_common.py`
* `tests/harness/python/update_golden_sem.py`
* `tests/pascalli/sem/`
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

## Current Harness

`tests/harness/python/run_sem.py` is the current semantic and lowering parity
harness for Pascalli semantic cases.

It discovers cases under:

```text
tests/pascalli/sem/
```

Each discovered case contains:

```text
main.pas
```

Optional marker:

```text
harness.skip
```

`harness.skip` excludes a case from discovery.

## Compared Outputs

For each case, the harness compiles both modes and compares:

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
