<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Array type — Phase E-2b: Pascalli array semantics

Two new semantic opcodes in `src/sem/interpreter.cpp` and transpiled in `src/core/cppgen/emit_sem_passes.cpp`:

- `resolve_array_type_spec(lowField, highField, elementTypeField)` — for `ArrayTypeSpecificationASTNode`;
  reads LOW/HIGH double values, reads ELEMENT_TYPE child's resolved type, calls
  `helpers::createArrayType(sem, elemTy, low, high)` and sets the result on the current node
- `resolve_array_access_type(arrayVarField, roleField)` — for `ArrayAccessASTNode`; reads
  ARRAY_VAR's resolved symbol's `declaredType`, extracts element type via `getArrayElementType`,
  sets it on the current node; sets LValue for `array_assignment_lhs`, RValue otherwise

Also: `src/sem/validator.cpp` — added both opcodes to `kActions`; `src/sem/printer.cpp` — added
`TypeKind::Array → "Array"` to the type kind printer.

Two new rules in `languages/pascalli/sem/pascalli_sem.json` in the `resolve_types` pass:
`array_type_specification` and `array_access_type`.

Generated and submitted: `sem` artifact (passes.cpp, package.cpp).
Validated: zero-warning build; `run_sem.py` → OK (28 tests); `--print-sem` shows:
`t6: kind=Array name=array`, `ArrayTypeSpecificationASTNode → t6`,
`ArrayAccessASTNode → t2` (element type integer).

---
