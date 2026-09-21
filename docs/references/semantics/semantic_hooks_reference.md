<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic Hooks Reference

This document describes semantic hook mechanisms.

## Source Files

* `include/bucle/compiler/sem/hook_registry.hpp`
* `src/compiler/sem/hook_registry.cpp`
* `src/compiler/sem/interpreter.cpp`
* `src/gen/emit_sem_passes.cpp`
* `languages/pascalli/sem/include/bucle/langs/pascalli/sem/json_hooks.hpp`
* `languages/pascalli/sem/src/json_hooks.cpp`
* `src/gen/templates/init/sem_json_hooks_header.tpl`
* `src/gen/templates/init/sem_json_hooks_impl.tpl`

## Hook Kinds

There are two semantic hook APIs:

| Hook API | Used by | Key |
|---|---|---|
| `SemanticHookFn` | legacy `invoke_hook` opcode | hook name |
| `SemStateHookFn` | `hook_call` opcode and generated passes | `language:hookName` |

## Legacy `invoke_hook`

Signature:

```cpp
using SemanticHookFn =
  bool (*)(Context& sem,
           const ast::BaseASTNode& node,
           const nlohmann::json& package,
           std::string& err);
```

Registry functions:

* `registerSemanticHook`
* `findSemanticHook`

`invoke_hook` receives the raw package JSON.

## State Hooks

Signature:

```cpp
using SemStateHookFn = void(*)(SemOpState&);
```

Registry functions:

* `registerSemStateHook(language, name, fn)`
* `findSemStateHook(language, name)`

State hooks receive the same `SemOpState` used by regular semantic opcode
implementations:

* package
* context
* current node
* enclosing scope

## `hook_call`

`hook_call` is the preferred hook opcode for generated/native parity because it
uses `SemOpState`.

The interpreter looks up:

```text
package.language + ":" + hookName
```

If no hook is registered, dynamic execution fails with an unregistered hook
error.

## Pascalli Example

Pascalli semantic hooks live in:

```text
languages/pascalli/sem/src/json_hooks.cpp
```

They register state hooks for language `pascalli`.

## Guidance

Prefer shared `impl_sem_*` opcodes when the behavior is general.

Use hooks for language-specific logic or behavior that is not yet expressible
in the semantic instruction vocabulary.
