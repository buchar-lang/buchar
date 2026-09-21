<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L2 partial: R2-3

**R2-3 — Semantic passes**

Two new semantic opcodes wired through all five layers (ops, interpreter, validator,
emitter, JSON):

- `resolve_record_type_spec(fieldsField)` — runs post-order on
  `RecordTypeSpecificationASTNode`. Walks the FIELDS `SequenceItemASTNode` chain,
  reads each `FieldDeclarationItemASTNode`'s IDENT text and TYPE resolved type,
  calls `helpers::createRecordType` to build a `TypeKind::Record` semantic type, and
  stores it in `resolvedType[currentNode]`.
- `resolve_field_access_type(recordVarField, fieldNameField, roleField)` — runs
  post-order on `FieldAccessASTNode`. Looks up the record type from
  `resolvedSymbol[RECORD_VAR]->declaredType` (symbol path) or falls back to
  `resolvedType[RECORD_VAR]` (chained access path, mirrors array nested fallback).
  Calls `helpers::getRecordFieldType` to resolve the field type by name. Sets
  `LValue` for `field_assignment_lhs`, `RValue` otherwise.

`pascalli_sem.json` changes:

- `declarationRoles`: added `"field_name_declaration"` and `"field_name"`.
- `resolve_names` `bind_identifier_uses` `none` list: added both roles, preventing
  scope binding of field declaration identifiers and field access name identifiers.
- `resolve_types` pass: added `record_type_specification` and `field_access_type` rules.

`src/compiler/sem/printer.cpp`: added `TypeKind::Record → "Record"` to keep the
switch exhaustive.

Files changed:

- `include/bucle/compiler/sem/ops/sem_ops.hpp`
- `src/compiler/sem/ops/sem_ops.cpp`
- `src/compiler/sem/interpreter.cpp`
- `src/compiler/sem/validator.cpp`
- `src/gen/emit_sem_passes.cpp`
- `src/compiler/sem/printer.cpp`
- `languages/pascalli/sem/pascalli_sem.json`

Generated and submitted: sem passes.

Validated: zero-warning release build; `run_sem.py` → OK (40 tests, unchanged);
`--print-sem` confirms `RecordTypeSpecificationASTNode → kind=Record`;
`FieldAccessASTNode(p.x) → t=integer, LValue`.

---
