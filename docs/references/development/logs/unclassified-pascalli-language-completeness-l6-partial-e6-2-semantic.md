<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L6 partial: E6-2 (semantic passes)

`languages/pascalli/sem/pascalli_sem.json`: two new rules added to the `resolve_types`
pass, both using the existing `build_routine_type` opcode with `identField: ""`:

- `procedure_type_specification` — matches `ProcedureTypeSpecASTNode`; builds
  `TypeKind::Procedure` from the PARAMETERS child block, iterating each
  `ParamDeclarationItemASTNode` per identifier for type and mode. Sets
  `resolvedType[currentNode]` only (no symbol binding — this is a type spec, not a
  routine declaration).
- `function_type_specification` — same, with `routineKind: "Function"` and
  `returnTypeField: "RETURN_TYPE"`; `params[0]` = return type, `params[1..]` =
  parameter types (established convention in lower_ops.cpp).

No new C++ was required. `build_routine_type` already handles both kinds; the empty
`identField` skips the symbol-binding step. `ParamDeclarationItemASTNode` is already
resolved post-order before the type spec nodes, so `resolved_type_for_node` per item
returns the correct type when `build_routine_type` iterates.

`bucle gen --language pascalli` + `submit --what sem`. Release build clean;
`run_sem.py` → OK (60 tests, no regressions).

---
