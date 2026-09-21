<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/PASCALLI: SubscriptASTNode type propagation + PASCALLI scope-kind golden fix

**Commit:** pending

## BUCHAR — `SubscriptASTNode` type propagation

Added `hook_buchar_resolve_subscript_type` to the BUCHAR sem layer. In
postorder, after the `OBJECT` identifier's type is resolved to a
`TypeKind::StaticArray`, the hook writes `params[0]` (the element type) into
`resolvedType[SubscriptASTNode]` and marks the value category as `LValue`. This
enables the print dispatch and all other type-driven code paths to see the
correct element type without going through an intermediate typed variable.

Three definition sites updated, as required for any new sem rule:

| Site | Change |
|---|---|
| `languages/buchar/sem/src/passes.cpp` | Added `if (nmatch(node, "SubscriptASTNode"))` case in `buchar_resolve_types_process` — the hardcoded pass driver actually executed by `buchar.exe` |
| `languages/buchar/sem/src/package.cpp` | Added `subscript_type` rule in `build_package()` + inserted rule JSON in `package.raw` — used by the interpreter path |
| `languages/buchar/sem/buchar_sem.json` | Added `subscript_type` rule in `resolve_types` pass — source of truth for dynamic mode |

Also added the declaration to `json_hooks.hpp` and registered the hook in
`registerBucharSemExtensions`.

Tests t61 and t63 rewritten to use `print(M[0, 0])` / `print(a[0])` directly
(no intermediate typed variable), demonstrating that subscript type now reaches
the print dispatch. Goldens updated accordingly.

## PASCALLI — `ScopeKind::Unit` scope-kind golden fix

**Root cause:** `ScopeKind::Unit` was added to the enum in commit `e19b5e4` but
was not yet in `scope_kind_name()`. The `uses_basic` and `uses_transitive`
golden files were captured in that window, recording `kind=Unknown`. A later
commit (`990333a`) added `case ScopeKind::Unit: return "Unit"` to the printer,
making the printer correct but the goldens stale.

Additionally `parse_scope_kind()` in `interpreter.cpp` had no entry for `"Unit"`,
so any future dynamic-mode scope creation from a JSON rule using `"Unit"` would
have silently fallen back to `ScopeKind::Block`.

Two fixes applied:
- Added `if (text == "Unit") return ScopeKind::Unit;` to `parse_scope_kind()`.
- Updated `uses_basic` and `uses_transitive` expected sem goldens:
  `kind=Unknown` → `kind=Unit`.

**Validation:** `python tests/buchar/harness/run_compile.py` — 56/56 BUCHAR OK.
`python tests/harness/python/run_sem.py` — all passes, including
`uses_basic`/`uses_transitive` now passing for the first time since
`990333a`.

---
