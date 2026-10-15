<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Semantic Overview

This page is the reference for the BUCHAR semantic layer. For exact runtime
behavior, always prefer the source files listed below over this document.

## Sources of Truth

| File | Role | Editable by hand? |
| --- | --- | --- |
| `languages/buchar/sem/buchar_sem.json` | Canonical declarative package for pass order, matches, and hook dispatch | Yes — this is the input |
| `languages/buchar/sem/src/json_hooks.cpp` | Handwritten hook implementations and registrar | Yes — hooks live here permanently |
| `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` | Hook declarations (included by generated files) | Yes |
| `languages/buchar/sem/src/passes.cpp` | **Generated** hardcoded pass driver used by `buchar.exe` | No — regenerate from JSON |
| `languages/buchar/sem/src/package.cpp` | **Generated** C++ package struct used by the dynamic interpreter | No — regenerate from JSON |
| `languages/buchar/sem/src/semantic_registry.generated.cpp` | **Generated** hook registrar glue | No — regenerate from JSON |

`passes.cpp` and `package.cpp` are declared as `generatedBuildFiles` in
`manifest.json`. They must be regenerated from `buchar_sem.json` whenever the
JSON changes. Editing them by hand is a temporary diagnostic workaround only.

For a `hook_call`, `buchar_sem.json` is canonical for when the hook runs and
`json_hooks.cpp` is canonical for the behavior of the handwritten hook body.

## Execution Architecture

```text
buchar_sem.json          (canonical source)
   │
   └─► bucle gen --language buchar
            │
            ├─► out/generated/.../passes.cpp   ─► bucle submit ─► languages/.../passes.cpp
            │                                        (stable)
            └─► out/generated/.../package.cpp  ─► bucle submit ─► languages/.../package.cpp
                                                     (stable)
```

BUCHAR has two sem execution paths that must remain identical:

| Path | Files used | When |
| --- | --- | --- |
| **Hardcoded** (`buchar.exe`, `bucle compile`) | `passes.cpp` — a compiled C++ if-dispatch function per pass | every compilation |
| **Dynamic** (`bucle compile --mode dynamic`) | `package.cpp` `package.raw` field — re-parsed by the JSON interpreter | explicit dynamic mode |

`passes.cpp` is the file that actually runs during normal BUCHAR compilation.
It is a transpilation of the JSON rules into direct C++ calls. The interpreter
(`package.raw`) is the dynamic-mode path and must be kept in sync.

The current hook surface includes collection type/constructor resolution,
static/dynamic-array validation, member and subscript typing, fixed-string and
aggregate assignment/call checks, record/string binary operations, source-unit
propagation, module facts, and frame-storage validation in addition to the
physical-dimension and core typing behavior described below.

## Pass Plan

BUCHAR runs eight passes in this order:

1. `build_scopes` — pre-order scope creation
2. `collect_decls` — pre-order symbol declaration
3. `validate_reserved_names` — pre-order reserved-name validation
4. `resolve_names` — pre-order identifier binding
5. `check_forward_refs` — pre-order use-before-declaration/self-reference validation
6. `resolve_builtins` — pre-order call binding
7. `resolve_types` — **post-order** type and category resolution
8. `fixup_recursive_call_types` - **post-order** recursive call return-type fixup

Most type and category work belongs in `resolve_types`; recursive call return
types are repaired afterward by `fixup_recursive_call_types`. Rules run in
declared order; all matching rules fire for each node (`control: "continue"`).

`FixedStringTypeASTNode` is resolved by
`hook_buchar_resolve_fixed_string_type`. It evaluates the capacity as a
compile-time integer expression, interns the generic `FixedString` semantic
type, and emits positioned diagnostics for nonconstant or out-of-range values.
BUCHAR compatibility hooks treat ARC and fixed strings as string-like while
checking literal overflow at declarations, assignments, returns, calls, record
fields, and static-array elements.

## Pass Ordering Constraints

The eight passes run in a fixed order and each pass can only rely on facts
produced by earlier passes. Several invariants follow directly from this order;
violating them causes silent incorrect behavior rather than a build error.

### `sym->declaredType` is a `resolve_types` product

`collect_decls` creates Variable and Parameter symbols with `declaredType = nullptr`.
`hook_buchar_propagate_name_type` (and related type-setting hooks) populate
`sym->declaredType` during `resolve_types`. Because `resolve_builtins` runs
**before** `resolve_types`, any rule in `resolve_builtins` that reads
`sym->declaredType` for a Variable or Parameter will always see `nullptr`.

**Rule:** never place a Variable/Parameter type-dependent validation in
`resolve_builtins`. Place it in `resolve_types` so the type is already known.

### Callability validation is deliberately split across two passes

`hook_buchar_validate_call` runs in `resolve_builtins`. It handles the cases
that do not depend on `declaredType`:

- callee has no `resolvedSymbol` entry (unresolved name) → the diagnostic a
  value-position use of the name gets (`buchar_unresolved_name_message`):
  private to an imported module, reachable only through an alias, or unknown;
  a value builtin or a dimension, unit or prefix name → not callable
- callee symbol is `Function` or `Procedure` kind → callable, return
- callee symbol is `TypeName` kind (record constructor) → callable, return
- callee symbol is `Variable` or `Parameter` with `declaredType = nullptr`
  → **deferred, no error emitted here**

The deferred case is picked up by `hook_buchar_validate_typed_call` in
`resolve_types`, where `declaredType` is already populated:

- `declaredType` is `TypeKind::Function` or `TypeKind::Procedure` → callable, return
- `declaredType` is any other kind → emit `'name' is not callable`

Value builtins (`pi`, `e`) are **not** affected by this split. They carry a
`resolvedCall` binding (set by `bind_builtin_identifier` in `resolve_builtins`)
but no `resolvedSymbol` entry. `hook_buchar_validate_call` reaches the
no-symbol fallthrough for them, finds them in the `valueBuiltins` table, and
emits `'pi' is not callable` immediately.

**Rule when adding a new non-callable type or kind:** if the type is determined
by `declaredType` (set during `resolve_types`), add the check to
`hook_buchar_validate_typed_call`, not to `hook_buchar_validate_call`. If the
new kind is structurally visible at `resolve_names` time (e.g. a new
`SymbolKind` that is never callable regardless of its declared type), add it to
`hook_buchar_validate_call` alongside the existing Function/Procedure/TypeName
guards.

### TypeName alias resolution requires `resolve_types` ordering

`hook_buchar_resolve_dim_type` handles `DimNameASTNode` nodes in type-annotation
position. When the name refers to a TypeName symbol (e.g. `type FloatFn = def(float) -> float`),
it reads `sym->declaredType` from the symbol. This works correctly only because:

1. `type FloatFn = ...` is an earlier statement than `let f: FloatFn = ...` in
   the source file.
2. `resolve_types` uses a **postorder** traversal, so all nodes in the
   `TypeDeclASTNode` for `FloatFn` — including its BODY (`DefTypeSpecASTNode`)
   and the TypeDeclASTNode itself (which calls `hook_buchar_resolve_type_decl`
   to set `sym->declaredType`) — are visited before any node in the `let f:`
   declaration.

If a TypeName alias is used before it is declared in the source, the symbol's
`declaredType` will be `nullptr` at resolution time and the alias will fail to
resolve. The forward-reference checker (`check_forward_refs`) catches this at
the Variable level but does not cover TypeName aliases; a dedicated error for
forward-referenced type aliases has not been implemented.

## Handwritten vs Generated Boundary

The generator cannot produce handwritten logic. Everything that cannot be
expressed as a pure declarative op in `buchar_sem.json` belongs in
`json_hooks.cpp` as a `hook_call` target:

```json
{ "op": "hook_call", "args": { "fn": "hook_buchar_my_rule" } }
```

The generator transpiles this as:

```cpp
// passes.cpp (generated)
if (nmatch(node, "MyASTNode")) {
    hook_buchar_my_rule(_s);
}
```

Everything else (symbol declaration, builtin binding, operator typing, scope
creation, value category assignment) can be expressed declaratively in the JSON
and handled by the shared `sem_ops` library.
