# Pascalli Semantic Hooks Reference

## Sources of Truth

* `languages/pascalli/sem/src/json_hooks.cpp`
* `languages/pascalli/sem/include/bucle/langs/pascalli/sem/json_hooks.hpp`
* `languages/pascalli/sem/src/passes.cpp`
* `languages/pascalli/sem/pascalli_sem.json`

Pascalli hooks are handwritten extensions to the generated semantic pass body.
They are registered as semantic-state hooks for language key `pascalli`.

## Registered Hooks

| Hook | Used by | Purpose |
| --- | --- | --- |
| `hook_resolve_set_type_for_decl` | parameter and variable declaration typing | Resolve set type specs when declaration propagation needs their concrete type. |
| `hook_resolve_binary_operator_type` | binary operator typing | Handle set-specific binary operations, then fall back to normal binary operator typing. |

## `hook_resolve_set_type_for_decl`

This hook resolves declaration child types when the declared type is a
`SetTypeSpecASTNode` or set-like type spec. It handles element types from:

* already resolved child types;
* builtin scalar type names;
* ordinal-compatible element types such as char, boolean, byte, enum, and
  subrange types.

The hook creates an interned set type with a low/high ordinal range and then
updates the declaration identifiers' symbols with the resolved type.

## `hook_resolve_binary_operator_type`

This hook handles set operators that need more than a simple builtin operator
table row. It recognizes set participation for operations such as membership and
set arithmetic/intersection-style operators, resolves the resulting type, and
uses the generic binary operator typing implementation when the operation is not
set-specific.

## Package Note

`pascalli_sem.json` still contains a legacy hook entry named
`pascalli.assign_declared_type_to_identifier_sequence`. The active C++ hook
registrar registers the two `hook_resolve_*` functions listed above. Treat the
C++ hook registrar and the generated pass calls as the operational source of
truth until the JSON hook metadata is normalized.

## When to Add a Hook

Add a hook only when declarative semantic ops are insufficient. A new hook should
include all of these updates:

* a declaration in `json_hooks.hpp`;
* an implementation and registrar entry in `json_hooks.cpp`;
* a generated or handwritten pass call site;
* dynamic/hardcoded parity verification for the semantic behavior that uses it.
