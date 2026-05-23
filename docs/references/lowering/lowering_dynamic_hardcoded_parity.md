# Lowering Dynamic Hardcoded Parity

This document describes how dynamic and hardcoded AST -> BIR lowering remain
equivalent.

## Source Files

* `src/compiler/dyn-lower/validator.cpp`
* `src/compiler/dyn-lower/interpreter.cpp`
* `src/compiler/dyn-lower/execution.cpp`
* `src/gen/emit_lower_package.cpp`
* `include/bucle/compiler/lowering/ops/lower_ops.hpp`
* `src/compiler/lowering/ops/lower_ops.cpp`
* `languages/pascalli/lowering/pascalli_lower.json`
* `tests/harness/python/run_sem.py`

## Parity Principle

Dynamic and hardcoded lowering should produce identical BIR for supported
inputs.

The two paths differ in dispatch machinery:

| Path | Dispatch | Operation implementation |
|---|---|---|
| dynamic | `LoweringInterpreter` reads `LoweringPackage` at runtime | shared `impl_*` functions |
| hardcoded/generated | generated `GeneratedLowerer` C++ | shared `impl_*` functions |

## Shared Operation Layer

Both paths call:

```text
bucle::lower::ops::impl_*
```

This is the single source of truth for opcode behavior.

## Atomic Opcode Update Rule

Every new lowering opcode must be added to these definition sites together:

| Site | Purpose |
|---|---|
| `src/compiler/dyn-lower/validator.cpp` | declare opcode legal for `expr` or `stmt` mode |
| `src/compiler/dyn-lower/interpreter.cpp` | runtime JSON dispatch |
| `src/gen/emit_lower_package.cpp` | generated C++ dispatch |
| `include/bucle/compiler/lowering/ops/lower_ops.hpp` | shared opcode declaration |
| `src/compiler/lowering/ops/lower_ops.cpp` | shared opcode behavior |
| `languages/<lang>/lowering/<lang>_lower.json` | node-to-op mapping |

Missing any of these is a parity defect.

## Dynamic Package Selection

Dynamic lowering first checks for a registered prebuilt package. If present, it
uses that package and does not load JSON from disk.

If no prebuilt package is registered, it loads and validates
`LoweringExecutionOptions::loweringContractPath`.

## Null Semantic Context

Dynamic lowering normally requires a semantic context.

Languages without semantic analysis may set:

```text
allowNullSem = true
```

The dynamic path then uses an empty semantic context.

## Unit Compilation Rule

In EXE dynamic mode, the compile engine compiles imported unit files through the
hardcoded provider pipeline regardless of the outer mode.

Reason: unit files require C++ module-resolution behavior and language provider
wiring.

## Validation

The current parity harness compares:

* semantic dump
* BIR
* LLVM IR
* executable stdout

Because BIR is one of the compared artifacts, lowering differences are caught
by `tests/harness/python/run_sem.py` for covered Pascalli cases.
