<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Fixed strings FS-3 — BUCHAR frontend and semantic contract

**Commit:** (pending)

**Summary:**

Added BUCHAR `string[N]` syntax and semantic validation on top of the generic
FS-1 type model. Inline storage and runtime operations remain scoped to FS-4.

**Changes:**

- Added a dedicated fixed-string capacity-expression grammar that preserves
  plain ARC `string` parsing and supports integer arithmetic in `string[N]`.
- Added generated `FixedStringTypeASTNode` with a `CAPACITY` child.
- Added semantic capacity evaluation, interning, and positioned diagnostics for
  zero, negative, nonconstant, and greater-than-`2^32 - 2` capacities.
- Reused the existing `TypeDeclASTNode` alias path and generalized BUCHAR type
  alias lookup so fixed strings work in records and static arrays.
- Added ARC/fixed and cross-capacity compatibility for declarations,
  assignments, returns, value arguments, record fields, and array elements.
- Added compile-time literal overflow diagnostics at every covered destination.
- Added cases `t198`–`t209` covering the positive type surface, compatibility,
  invalid capacities, type mismatch, and detectable overflow paths.

**Generated files regenerated:** Yes — BUCHAR AST, lexer, parser, and semantic
artifacts were generated and submitted from their canonical inputs.

**Validated:**

- Dev and stable BUCHAR release presets built successfully.
- Full BUCHAR compile harness passed with dynamic == hardcoded parity.
- Full PASCALLI semantic and BUBAS compile harnesses passed.
- Focused FS-3 cases passed against the stable-source `bucle.exe`.
- Regeneration validation completed two deterministic cycles; all 59 indexed
  BUCHAR files matched between generated and stable trees.
- `git diff --check` passed.

**Remaining follow-up:**

- FS-4 must map semantic fixed strings to the inline BIR representation and
  implement checked initialization, assignment, and ARC/fixed conversion.
- Runtime-dependent overflow remains a runtime/lowering responsibility.

---
