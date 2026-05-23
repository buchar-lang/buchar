# BUBAS Lowering Hooks Reference

## Sources of Truth

* `languages/bubas/lowering/src/lower_hooks.cpp`
* `languages/bubas/lowering/src/package.cpp`
* `src/compiler/lowering/ops/lower_ops.cpp`

## Current State

BUBAS has no active lowering hook registry behavior. `lower_hooks.cpp` is
intentionally empty and notes that lowering hooks were replaced by parametric
opcodes in the shared lowering interpreter.

## What Looks Like a Hook

The BUBAS `Context::Hooks` struct is not a package hook mechanism. It is a
hardcoded visitor convenience for declaring runtime helper functions in the BIR
module. Dynamic lowering creates equivalent declarations through shared lowering
ops.

Runtime helper declaration methods include:

* print helpers;
* string allocation/concat/conversion/comparison helpers;
* `CHR$`, `STR$`, `CODE`, and `VAL` helpers.

## Preferred Extension Path

For new BUBAS lowering behavior, add or reuse a parametric opcode. A complete
change must update the package, shared op implementation, dynamic interpreter,
validator, hardcoded package emitter, and hardcoded visitor when the visitor path
is still active.
