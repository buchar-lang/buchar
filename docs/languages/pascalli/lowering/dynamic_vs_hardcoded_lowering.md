<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Dynamic vs Hardcoded Lowering

## Sources of Truth

* `languages/pascalli/lowering/pascalli_lower.json`
* `languages/pascalli/lowering/src/lowering_engine.cpp`
* `languages/pascalli/lowering/src/dynamic_lowerer.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`
* `tests/harness/test.py`

## Parity Design

Pascalli parity is based on shared parametric lowering operations:

* dynamic mode interprets the package and calls shared `impl_*` ops;
* hardcoded mode dispatches statically and calls the same shared `impl_*` ops;
* both use `bucle::lower::LoweringContext`.

The package is the contract. The interpreter and hardcoded emitter must agree on
every opcode in that package.

## Required Update Points

When adding a node mapping:

1. update `languages/pascalli/lowering/pascalli_lower.json`;
2. ensure the opcode exists in `validator.cpp`, `interpreter.cpp`, and
   `emit_lower_package.cpp`;
3. ensure the shared op exists in `lower_ops.hpp/.cpp`;
4. regenerate the lowering package;
5. validate dynamic and hardcoded output.

## Validation Standard

For Pascalli lowering changes, use the parity harness that compares semantic
dump, BIR, LLVM IR, executable output, and stdout between dynamic and hardcoded
modes. A change is not complete if it only works in one path.
