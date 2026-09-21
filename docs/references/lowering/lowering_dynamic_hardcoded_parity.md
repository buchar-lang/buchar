<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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
* `languages/bubas/lowering/bubas_lower.json`
* `languages/bubas/lowering/src/dynamic_lowerer.cpp`
* `languages/bubas/lowering/src/bubas_lower_ops.cpp`
* `tests/harness/bucle_harness/deep.py`

## Parity Principle

Dynamic and hardcoded lowering should produce identical BIR for supported
inputs.

The two paths differ in dispatch machinery:

| Path | Dispatch | Operation implementation |
|---|---|---|
| dynamic | `LoweringInterpreter` reads `LoweringPackage` at runtime | shared `impl_*` functions, then optional language dispatcher |
| hardcoded/generated | generated `GeneratedLowerer` C++ | shared `impl_*` functions or emitted language-owned calls |

## Operation Ownership

Tier A and Tier B ops call:

```text
bucle::lower::ops::impl_*
```

Tier C ops call language-owned implementations such as:

```text
bucle::langs::bubas::lowering::ops::impl_*
```

Tier C dynamic dispatch is registered with `registerLanguageOpcodes` and
`registerLangOpcodeDispatcher`. Generated hardcoded dispatch is emitted by the
language supplement in `emit_lower_package.cpp`.

## Atomic Opcode Update Rule

For Tier A shared ops, update these definition sites together:

| Site | Purpose |
|---|---|
| `src/compiler/dyn-lower/validator.cpp` | declare opcode legal for `expr` or `stmt` mode |
| `src/compiler/dyn-lower/interpreter.cpp` | runtime JSON dispatch |
| `src/gen/emit_lower_package.cpp` | generated C++ dispatch |
| `include/bucle/compiler/lowering/ops/lower_ops.hpp` | shared opcode declaration |
| `src/compiler/lowering/ops/lower_ops.cpp` | shared opcode behavior |
| `languages/<lang>/lowering/<lang>_lower.json` | node-to-op mapping |

Missing any of these is a parity defect.

For Tier B parameterized shared ops, put language runtime names in JSON args
instead of hardcoding them in core.

For Tier C language-specific ops, update these sites together:

| Site | Purpose |
|---|---|
| `languages/<lang>/lowering/<lang>_lower.json` | node-to-op mapping |
| language op header/source | declaration and implementation |
| language `dynamic_lowerer.cpp` | validator allowlist and dynamic dispatcher |
| `src/gen/emit_lower_package.cpp` language supplement | generated hardcoded call |

See
[`Semantic and Lowering Wiring`](../architecture/semantic_and_lowering_wiring.md)
for the complete registrar and CMake map.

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
by the unified compile harness with `--strategy parity --deep`.
