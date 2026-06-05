# BUCHAR Semantic Overview

This page is the reference for the BUCHAR semantic layer. For exact runtime
behavior, always prefer the source files listed below over this document.

## Sources of Truth

| File | Role | Editable by hand? |
| --- | --- | --- |
| `languages/buchar/sem/buchar_sem.json` | Canonical declarative package — the single source of truth for all rules | Yes — this is the input |
| `languages/buchar/sem/src/json_hooks.cpp` | Handwritten hook implementations and registrar | Yes — hooks live here permanently |
| `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` | Hook declarations (included by generated files) | Yes |
| `languages/buchar/sem/src/passes.cpp` | **Generated** hardcoded pass driver used by `buchar.exe` | No — regenerate from JSON |
| `languages/buchar/sem/src/package.cpp` | **Generated** C++ package struct used by the dynamic interpreter | No — regenerate from JSON |
| `languages/buchar/sem/src/semantic_registry.generated.cpp` | **Generated** hook registrar glue | No — regenerate from JSON |

`passes.cpp` and `package.cpp` are declared as `generatedBuildFiles` in
`manifest.json`. They must be regenerated from `buchar_sem.json` whenever the
JSON changes. Editing them by hand is a temporary diagnostic workaround only.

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

## Pass Plan

BUCHAR runs four passes in this order:

1. `build_scopes` — pre-order scope creation
2. `collect_decls` — pre-order symbol declaration
3. `resolve_names` — pre-order identifier binding
4. `resolve_builtins` — pre-order call binding
5. `resolve_types` — **post-order** type and category resolution

All type and category work belongs in `resolve_types`. Rules run in declared
order; all matching rules fire for each node (`control: "continue"`).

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
