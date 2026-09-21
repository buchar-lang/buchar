<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lowering Interpreter

This document describes `bucle::lower::LoweringInterpreter`, the dynamic
AST -> BIR lowering interpreter.

## Source Files

* `include/bucle/compiler/dyn-lower/interpreter.hpp`
* `src/compiler/dyn-lower/interpreter.cpp`
* `include/bucle/compiler/lowering/context.hpp`
* `include/bucle/compiler/lowering/ops/lower_ops.hpp`
* `src/compiler/lowering/ops/lower_ops.cpp`
* `languages/pascalli/lowering/src/dynamic_lowerer.cpp`
* `languages/bubas/lowering/src/dynamic_lowerer.cpp`

## Role

`LoweringInterpreter` drives AST -> BIR lowering from a `LoweringPackage`.

It is generic and contains no language-specific lowering policy. Language
frontends instantiate it with:

* `LoweringContext` or a language-owned subclass
* `LoweringPackage`

## Construction

The constructor installs traversal callbacks into `LoweringContext`:

```text
lowerExprCallback -> lowerExprTree
lowerStmtCallback -> lowerStatement
```

The destructor clears those callbacks.

Shared lowering ops use these callbacks when they need to explicitly lower
child expressions or statements.

## Entry Point

```cpp
bool lower(const ast::BaseASTNode& root, std::string& err);
```

The interpreter starts by treating the root as a statement:

```text
lowerStatement(root)
```

## Expression Mode

Expression lowering is post-order:

```text
collect subtree nodes in post-order
-> dispatch expr hook for each node
```

This guarantees child expression values are available in:

```text
LoweringContext::val
LoweringContext::addr
```

before the parent expression hook runs.

## Statement Mode

Statement lowering is explicit and pre-order.

`lowerStatement` dispatches the current statement hook. Statement opcodes are
responsible for lowering the child expressions or statements they need, in the
correct control-flow order.

If the current BIR block already has a terminator, the interpreter skips later
statements except `LabelEntryPointASTNode`. This allows labels to resume
emission after branch-terminated blocks.

## Node Dispatch

`findHook` resolves AST node type names through `ASTNodeFactory`.

It matches:

* full type name
* suffix after final `::`

This lets package keys use unqualified AST node names such as
`NumberASTNode`.

## Hook Execution

For a matching hook:

1. execute every step in order
2. fail on first unimplemented or errored step
3. if `hook.hook` is non-empty, report an error

Current interpreter behavior for escape hooks:

```text
Lowering escape hook not available in shared interpreter: <hook>
```

The current package model retains `hook`, but the shared interpreter expects
lowering behavior to be expressed through supported `steps`.

## Step Dispatch

Each step:

```text
LoweringInstruction JSON
-> extract field/literal arguments
-> call bucle::lower::ops::impl_*
```

Examples:

```text
emit_number_const -> impl_emit_number_const
lower_assign      -> impl_lower_assign
lower_if          -> impl_lower_if
```

After generic dispatch is exhausted, the interpreter tries the dispatcher
registered for `package.language` through `registerLangOpcodeDispatcher`.
BUBAS uses this path for Tier C state-machine and BASIC-specific ops.

## Shared Context Effects

Lowering ops mutate `LoweringContext`, especially:

| Field | Use |
|---|---|
| `M` | target BIR module |
| `B` | BIR builder |
| `S` | semantic context |
| `val` | expression result values by AST node |
| `addr` | lvalue addresses by AST node |
| `slots` | semantic symbol storage slots |
| `currentFn` | current BIR function |
| `loopStack` | break/continue targets |
| `symToFn` | symbol to BIR function mapping |
| `labelBlocks` | label to block mapping |

Generic `LoweringContext` does not carry language-specific slots or
state-machine fields. BUBAS stores those fields in
`bucle::langs::bubas::lowering::Context`.
