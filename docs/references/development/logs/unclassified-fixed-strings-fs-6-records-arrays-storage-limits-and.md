<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Fixed strings FS-6 — Records, arrays, storage limits, and inline globals

**Commit:** (pending)

**Summary:**

Completed inline fixed strings inside aggregates and at module scope, bulk-memory
aggregate copy, and a per-frame storage-limit guard. Decision gates were resolved
with the developer before implementation (recorded in `docs/todo.md` FS-6
execution plan): DG-FS6-A trait-driven `MemCopy`, DG-FS6-B source-positioned
semantic frame-limit pass, DG-FS6-C constant-folded literal global initializer.

**Changes:**

- **Generic BIR `SizeOf(Type) -> i64` instruction** (DataLayout-exact byte size;
  the queried type rides on `sourceTy`, result type is `i64`). Added across all
  five canonical BIR sites — enum (`instruction.hpp`), builder
  (`builder.{hpp,cpp}`), printer, verifier, and BIR→LLVM lowering
  (`getTypeAllocSize`). Supplies the exact copy length for bulk copies (and a
  future dynamic-array element stride).
- **DG-FS6-A — trait-driven aggregate bulk copy.** New shared
  `impl_copy_aggregate` (`src/compiler/lowering/ops/lower_ops.cpp`): a
  trivially-copyable inline aggregate (`Record`/`Tuple`/`StaticArray`) copies via
  a single `MemCopy` from the source's storage instead of a whole-aggregate SSA
  load/store. Wired into shared `impl_lower_assign` and BUCHAR
  declaration/grouped-declaration init; BUCHAR record-construct now exposes an
  address-only result (no multi-megabyte SSA value for fixed-string records).
- **FS-6(a) — checked fixed-string fields and elements.** Record construction
  (defaults and named/positional args), static-array literal initialisation, and
  member/subscript mutation now route fixed-string fields/elements through the
  FS-4 checked init (length + payload + terminator) rather than a struct store.
  BUCHAR member-expression lowering generalised to nested objects so
  `arrayOfRecords[i].field` resolves through nested GEP.
- **FS-6(c) — ARC-free aggregate copy.** Arrays of records embedding fixed
  strings, and fixed-string-containing record copies, copy as one bulk-memory
  intrinsic (O(total bytes), no ARC traversal); copy independence verified.
- **DG-FS6-C — inline static fixed-string globals.** New
  `GlobalInitKind::FixedString` folds a string-literal module global into an
  inline `{ i32 length, [N+1 x i8] data }` static initializer (no runtime init
  code); non-literal initialisers fall back to a `<module>_init` checked-init
  thunk. BUCHAR module-global `classify` extended; fixed strings are never
  ARC-registered or finalised.
- **DG-FS6-B — frame storage limit.** New source-positioned semantic pass
  `hook_buchar_check_frame_storage` (BUCHAR `json_hooks.cpp`, attached to
  `ProgramASTNode` and `DefFunctionDeclASTNode` rules in the `resolve_types` pass
  of `buchar_sem.json`): conservatively sums a frame's inline local storage from
  resolved semantic types and rejects, with an SG1 diagnostic before lowering,
  any frame above the 8 MiB supported target limit. Nested function bodies are
  separate frames. The hardcoded pass plan needs no change — the limit check is a
  rule inside the existing `resolve-types` pass, not a new pass.
- Item (d), fixed-string elements inside dynamic arrays, is **deferred** (the
  dynamic-array runtime is unimplemented — BUCHAR-5 / 5-3).
- Tests: `t230` (record field), `t231` (array element), `t232` (record-copy
  independence), `t233` (array of records), `t234` (module global — folded
  literal + deferred non-literal + module-local mutation), `t235` (frame-limit
  expected-error).

**Generated files regenerated:** Yes — the BUCHAR sem package was regenerated
(`bucle gen --language buchar`) and submitted (`bucle submit --language buchar
--what sem`, 6 files) because `buchar_sem.json` gained the frame-limit rules. No
op-contract/JSON change for DG-A/SizeOf (BIR instruction + helper, not a lowering
opcode) — no lowering regeneration.

**Validated:**

- Release dev and stable presets configured and built successfully.
- Full BUCHAR compile parity harness passed (dynamic == hardcoded; t230–t235).
- PASCALLI semantic harness passed (shared `impl_copy_aggregate` introduced no
  regression).
- Regeneration idempotence (two cycles) and dev/stable equivalence passed for all
  three languages (BUCHAR 59 indexed files match the stable tree).
- New cases re-validated directly against the stable binary.

**Remaining risk / follow-up:**

- Fixed strings crossing an `import` boundary (variable read, function parameter,
  function return) are subject to the **pre-existing 5-11 cross-module
  composite-type-propagation gap** (not introduced here): the importer sees the
  symbol as `Error`/scalar and mishandles it. FS-6 fixed-string globals are
  validated module-locally; cross-module access works only through accessor
  functions with non-fixed-string signatures. A separately confirmed pre-existing
  issue — a module with only folded globals and no explicit lifecycle block omits
  `<module>_init`/`_final` — also reproduces with a plain scalar global and is out
  of FS-6 scope.
- The frame-limit pass counts local value declarations (the dominant fixed-string
  storage); parameters and type-inferred grouped declarations are conservatively
  approximated.

---
