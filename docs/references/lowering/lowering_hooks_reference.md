<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lowering Hooks Reference

This document describes the current lowering hook state.

## Source Files

* `include/bucle/compiler/dyn-lower/package.hpp`
* `src/compiler/dyn-lower/validator.cpp`
* `src/compiler/dyn-lower/interpreter.cpp`
* `languages/pascalli/lowering/pascalli_lower.json`

## Package Fields

The lowering package model still contains hook-related fields:

```cpp
struct LoweringNodeHook {
  std::string mode;
  std::string hook;
  std::vector<LoweringInstruction> steps;
};

struct LoweringPackage {
  nlohmann::json hooksDecl;
  std::unordered_map<std::string, LoweringNodeHook> nodeHooks;
};
```

JSON packages may contain:

```json
{
  "hooks": {},
  "nodeHooks": {
    "SomeNode": {
      "mode": "stmt",
      "hook": "some_hook",
      "steps": []
    }
  }
}
```

## Current Interpreter Behavior

The shared interpreter executes step lists.

If a node hook has a non-empty `hook` field after its steps run, the interpreter
currently fails with:

```text
Lowering escape hook not available in shared interpreter: <hook>
```

Current practical lowering packages should therefore express behavior through
supported step opcodes.

## Current Validator Behavior

The validator checks that a non-empty node hook `hook` is declared in
`hooksDecl`.

It also contains validation code for an `invoke_hook` step, but `invoke_hook`
is not currently listed in the expression or statement opcode sets. A package
step using `invoke_hook` is rejected as an unsupported opcode before the
hook-specific validation branch can matter.

## Guidance

Prefer shared lowering opcodes in `lower_ops`.

If imperative escape hooks are reintroduced, they need explicit support in:

* validator opcode sets
* interpreter dispatch
* generated lower package emitter
* hook registration API
* parity validation
