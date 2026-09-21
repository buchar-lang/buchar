<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# AST Node Factory and Registrar API

The AST node factory is the runtime construction table used by AST assembler
instructions, generated language registries, parser flows, and diagnostics that
need to map node ids back to registered names.

## Source Files

* `include/bucle/compiler/frontend/ast/ast_node_factory.hpp`
* `include/bucle/compiler/frontend/ast/ast_registry.hpp`
* `include/bucle/compiler/frontend/ast/lang_scoped.hpp`
* `src/compiler/frontend/ast/ast_node_factory.cpp`
* `src/compiler/frontend/ast/ast_computer.cpp`
* `src/gen/emit_ast_nodes.cpp`
* `languages/*/ast/src/registry.cpp`
* `languages/*/interface/src/provider_adapter.cpp`

## Pipeline Position

```text
language provider
-> register language AST nodes
-> parser / ASTComputer create nodes by qualified name
-> AST tree
-> semantic and lowering passes inspect registered node names
```

The factory is shared by dynamic and hardcoded frontend paths. Both paths must
register the same language-scoped AST node names before creating or traversing
language AST nodes.

## Core API

| API | Purpose |
| --- | --- |
| `ASTNodeFactory::registerNodeType(name, fn)` | Registers a factory function for a node name. |
| `ASTNodeFactory::create(name)` | Creates a node by name or throws if the name is unknown. |
| `ASTNodeFactory::createAndSeed(name, tok, mode)` | Creates a node and copies token data according to a `TokenSeedMode`. |
| `ASTNodeFactory::createAndAdopt(name, tok)` | Creates a node and moves the full token into it. |
| `ASTNodeFactory::tryGetTypeNameById(id, out)` | Returns the registered node name for a `nodeTypeId()`, when known. |
| `ASTNodeFactory::setCaseSensitive(enabled)` | Selects case-sensitive or case-insensitive lookup behavior. |

`ASTNodeFactory::Creator` is:

```cpp
std::function<std::unique_ptr<BaseASTNode>()>
```

## Registration Helpers

`ASTNodeTypeRegistry<T>` validates that `T` derives from `BaseASTNode` and is
default-constructible, then registers a factory function.

Macros:

| Macro | Effect |
| --- | --- |
| `BUCLE_AST_REGISTER_NODE(T)` | Registers `T` using `#T` as the name. |
| `BUCLE_AST_REGISTER_NODE_AS(T, NameLiteral)` | Registers `T` under an explicit name. |
| `AST_REGISTER_NODE(T)` | Back-compat alias for `BUCLE_AST_REGISTER_NODE(T)`. |

Generated language AST code normally does not use these macros directly. It
emits explicit batch registration functions such as `register_pascalli_nodes`.

## Language-Scoped Registration

`LangRegistrar` qualifies local node names with a language key:

```text
pascalli::BinaryExpression
buchar::SomeNode
bubas::Statement
```

Its main operations are:

| API | Effect |
| --- | --- |
| `LangRegistrar(lang_key)` | Stores the language prefix. |
| `add<T>(local_name)` | Registers `T` as `<lang>::<local_name>`. |
| `addFactory(local_name, fn)` | Registers a custom factory as `<lang>::<local_name>`. |
| `qualify(local_name)` | Returns the fully qualified node name. |

Language providers call their generated registry through
`Provider::register_ast_nodes`.

Example provider shape:

```cpp
void PascalliHardcodedProvider::register_ast_nodes(::bucle::ast::LangRegistrar& reg) const {
  ::bucle::langs::pascalli::ast::register_pascalli_nodes(&reg);
}
```

## Creation Flow

`ASTComputer` creates nodes using the language prefix configured on the
computer:

```text
ASTComputer::setLanguageKey("pascalli")
CREATE "BinaryExpression"
-> ASTNodeFactory::create("pascalli::BinaryExpression")
```

If the language key is missing, `ASTComputer` throws before attempting
creation. This prevents unqualified node names from accidentally resolving to a
different language's AST type.

## Token Seeding

`TokenSeedMode` controls how token data is transferred to a created node:

| Mode | Effect |
| --- | --- |
| `None` | Leaves the node unanchored. |
| `CopyFull` | Copies the full token, including lexeme. |
| `CopyLocOnly` | Copies token id, token kind, and source location only. |
| `AdoptFull` | Moves the full token when possible. |

`createAndSeed` receives a const token reference, so `AdoptFull` falls back to
copying there. `createAndAdopt` receives the token by value and performs the
move.

## Lookup and Case Sensitivity

Registration stores names in two maps:

* a case-sensitive map keyed by the original name
* a case-insensitive map keyed by a folded lowercase name

The global case-sensitivity flag selects which map `create` uses.

If two registrations differ only by case, the case-insensitive map keeps the
last registered factory for the folded key. This is intentional current policy.

## Node Id Name Mapping

During registration, the factory creates a temporary node and stores:

```text
nodeTypeId() -> registered name
```

This supports diagnostics and passes that need to recover an AST node name from
an existing node instance. Semantic and lowering interpreters use
`tryGetTypeNameById` to match runtime AST nodes against package hook type
names.

## Invariants

* Register language nodes before parsing or ASTComputer execution.
* Use language-scoped names for generated language AST nodes.
* Keep dynamic and hardcoded provider registration equivalent.
* Do not rely on unqualified names in multi-language `bucle` execution.
* Unknown node names throw from `ASTNodeFactory::create`.
