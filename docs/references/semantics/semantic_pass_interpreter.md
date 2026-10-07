<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic Pass Interpreter

This document describes the dynamic semantic package interpreter.

## Source Files

* `include/bucle/compiler/sem/interpreter.hpp`
* `src/compiler/sem/interpreter.cpp`
* `src/compiler/sem/execution.cpp`
* `src/compiler/sem/validator.cpp`
* `include/bucle/compiler/sem/ops/sem_op_state.hpp`
* `include/bucle/compiler/sem/ops/sem_ops.hpp`
* `src/compiler/sem/ops/sem_ops.cpp`

## Entry Points

The interpreter API exposes:

* `prepareSemanticContextForPackage`
* `executeSemanticPassOrder`
* `interpretSemanticPackage`

Dynamic execution normally enters through:

```text
runSemanticPipeline
-> run_dynamic_pipeline
-> interpretSemanticPackage
```

## Execution Flow

```text
load SemanticPackage
-> validate package
-> resolve execution order
-> run bridge pre-passes
-> interpretSemanticPackage
-> prepareSemanticContextForPackage
-> executeSemanticPassOrder
-> walk each pass over AST
-> match rules
-> execute instruction steps
-> mutate sem::Context
```

## Context Reset and Bridge Restore

`interpretSemanticPackage` resets the context before interpreting JSON passes:

```text
sem = {}
```

Before the reset it saves bridge-populated fields:

* owned scopes
* owned symbols
* unit scopes
* unit file paths
* unit init names
* unit final names
* unit init/final sets
* source file path

After the reset, it restores owned objects first and raw-pointer containers
afterward.

This preserves unit metadata populated by C++ bridge passes such as
`resolve-uses`.

## Context Preparation

`prepareSemanticContextForPackage`:

* sets `sem.languageKey`
* materializes package `builtinTypes` into the context

Builtin types are created through semantic helper functions.

## Traversal

Only `strategy = "walk"` is currently supported by validation.

For each pass:

* `preorder` executes matching rules before child traversal
* `postorder` executes matching rules after child traversal

A postorder pass may reorder named child fields of a matching node:
`deferChildFieldsUntilAfterProcess` walks them right after the node's rules run,
and `deferChildFieldsUntilAfterWalk` queues them and walks the queue, first
queued first, once the walk from the root completes. See the
[Semantic Package Reference](semantic_package_reference.md#traversal-model).

Children are collected from AST field descriptors whose role is `Child` or
whose role is `Auto` with a child getter.

The interpreter propagates enclosing scope while walking. If an enclosing scope
exists and the current node has no `owningScope`, the current node inherits that
scope in `sem.owningScope`.

## Rule Matching

Rules use `match` clauses:

| Clause | Meaning |
|---|---|
| `all` | every predicate must match |
| `any` | at least one predicate must match |
| `none` | no predicate may match |

Supported predicates:

* `match_node_type`
* `match_identifier_role`
* `if_bound`
* `if_unbound`

## Rule Control

After a rule executes:

* `continue` allows later rules for the same node to run
* `break_node_rules` stops evaluating later rules for that node

## Instruction Dispatch

The interpreter resolves JSON operands at runtime, then calls shared opcode
implementations:

```text
SemanticInstruction JSON
-> runtime operand extraction
-> SemOpState
-> impl_sem_* function
```

`SemOpState` contains:

* package
* context
* current AST node
* enclosing scope

## Operand Resolution

Important operand forms:

| Operand kind | Interpreter behavior |
|---|---|
| `currentNode` | current AST node |
| `field` | child field of current AST node |
| `fact` | lookup in AST-keyed context table |
| `enclosingScope` | current traversal enclosing scope |
| `literal` | literal JSON value |
| `builtinType` | builtin type name |
| `table` | semantic package table name |

`fact_exists` supports:

* `owningScope`
* `resolvedSymbol`
* `resolvedType`
* `constValue`
* `resolvedCall`
* `valueCategory`

## Hooks

The interpreter supports two hook mechanisms:

* `invoke_hook` uses legacy `SemanticHookFn`
* `hook_call` uses language-keyed `SemStateHookFn`

`hook_call` is also used by generated native passes and receives the same
`SemOpState` shape as regular opcodes.
