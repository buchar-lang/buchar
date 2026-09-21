<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Lowering Hooks Reference

## Sources of Truth

* `languages/pascalli/lowering/pascalli_lower.json`
* `languages/pascalli/lowering/src/lower_hooks.cpp`
* `languages/pascalli/lowering/src/package.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`

## Current State

Pascalli has no active package-level lowering hooks. The `hooks` object in
`pascalli_lower.json` is empty, and `lower_hooks.cpp` is intentionally empty.

The file comment states that lowering hooks were replaced by parametric opcodes
in the shared `BUCLE LoweringInterpreter`.

## Replacement Mechanism

Behavior that used to require an escape hook is now represented by:

* a named parametric opcode in the lowering package;
* an implementation in shared lowering ops;
* an interpreter dispatch case;
* a hardcoded package-emitter case.

This makes dynamic and hardcoded lowering share the same operational behavior.

## When a Hook Would Be Justified

A new Pascalli lowering hook should be treated as exceptional. Prefer adding a
shared parametric op if the behavior can be expressed generically or will matter
to another language. If a hook is unavoidable, document why, register it in both
paths, and add parity tests before relying on it.
