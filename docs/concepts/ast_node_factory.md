<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AST Node Factory — Concepts & Design

**Purpose.** Provide dynamic creation of AST node types by string key.

## Registry Pattern

* `ASTNodeFactory::registerNodeType(name, Creator)` stores a creator functor in a static unordered\_map.
* `ASTNodeFactory::create(name)` looks up and invokes the creator, returning `unique_ptr<BaseASTNode>`.

## Registrar Helper

* `ASTNodeTypeRegistry<T>::registerType(name)` registers a lambda that performs `std::make_unique<T>()`.
* Higher‑level modules (e.g., Arithmetic) offer `registerArithmeticNodes()` to batch‑register concrete node types.

## Error Behavior

* `create(name)` throws `runtime_error` for unknown types.

## Best Practices

* Register all needed types at startup of your tool or before first use.
* Keep names stable and treat them as API; consider namespacing by domain (e.g., `arith.BinaryOperatorASTNode`).
* For plugins, expose a single `registerFooNodes()` entry point.
