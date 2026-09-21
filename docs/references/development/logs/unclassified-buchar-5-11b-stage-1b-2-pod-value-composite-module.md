<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11b Stage 1b-2 — POD value-composite module globals

**Commit:** (pending, 2026-07-12)

Extends cross-module variable export to **value composites**: a module can now export a
`array[T,n]` or POD `tuple[…]` global and importers read it. `module store; var grid:
array[int,3] = [10,20,30]; var pair: tuple[int,int] = (7,42)` → importer `grid[0]`=10,
`grid[2]`=30, `a,b = pair`→7,42. Full hardcoded == dynamic.

**Storage** (`lower_module_program`). `classify` returns a value-composite class (3) for
`StaticArray`/`Tuple`/`Record` when `!transitivelyOwnsArc`. The global is created with the
**inline** aggregate BIR type via `sem_to_bir_inline` — the trap: plain `sem_to_bir` decays a
top-level static array to a bare `ptr`, so the global was sized at 8 bytes and
`store_static_array_literal`'s 3×i64 writes overflowed into the adjacent global (observed as a
neighbour reading a wrong value). The deferred init dispatches: static array →
`store_static_array_literal`; address aggregate (record construct / tuple from id/call) →
`impl_copy_aggregate`; tuple *literal* (an SSA struct value that `impl_copy_aggregate` declines)
→ falls through to `store_ty`. POD leaves only, so no `<module>_final` release. `is_global_storable`
(sem gate) mirrors `classify`.

**Builder fixes** (`src/compiler/sem/helpers.cpp`). BUCHAR's `buchar_types_compatible` compares
by type **name** then params, so the materialized composite must name-match the in-file resolver:
`ensureTupleType` now names it `"tuple"` (was `"tuple<…>"`), and `ensureStaticArrayType` sets
`arraySize` = product of dims (the lowering reads it to size the buffer; 0 under-allocates).

**Tests.** t318_module_value_composite_global (static-array + tuple globals; hardcoded == dynamic,
prints 10/30/7/42). t315 repointed to a still-gated ARC-leaf aggregate global (`tuple[string,int]`).

**Still gated (recorded in `docs/todo.md`):** ARC-leaf aggregate globals (need a destroy-at-final
witness), dynarray globals (ARC pointer + default-alloc), record globals (blocked on module-level
`type` grammar, Stage 2). Full run_compile.py / run_sem.py / check_regen_idempotence.py green.
