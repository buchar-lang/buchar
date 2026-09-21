<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Sem parametric opcode vocabulary — Phase F-2

Replaced all 10 Pascalli C++ semantic escape hooks with 7 shared parametric opcodes
in the BUCLE semantic interpreter. Field names are injected from JSON args; no
language-specific strings are hardcoded in the opcode handlers.

New opcodes added to `src/sem/interpreter.cpp` and `src/sem/validator.cpp`:
* `set_type_from_scalar_field` — reads a named scalar field, maps value to builtin type.
  Replaces `resolve_type_specification`.
* `infer_number_type_and_const` — reads a double field, classifies as integer/real,
  sets type and const value. Replaces `infer_number_literal_type`.
* `propagate_child_type_to_declaration` — copies type from a named TYPE child to the
  current node and propagates it to all symbol declarations in a named IDENTIFIERS
  sequence. Replaces both `resolve_parameter_declaration_item` and
  `resolve_variable_declaration_item`.
* `set_type_and_category_from_symbol` — reads the resolved symbol for the current node,
  sets its type and value category (LValue/RValue/Invalid). Replaces
  `resolve_identifier_type`.
* `propagate_const_value` — copies type and const value from a named VALUE child to
  the current node and its IDENT symbol. Replaces `propagate_const_declaration_value`.
* `build_routine_type` — builds a Procedure or Function type from parameter declarations
  (traversing paramBlock → items → identifiers via reflection), sets it on the node and
  IDENT symbol. Replaces both `build_procedure_type` and `build_function_type`.
* `set_type_from_callee_return_type` — extracts the return type from a resolved callee's
  declared function type. Replaces `resolve_function_call_type`.

The 10th hook (`assign_declared_type_to_identifier_sequence`) was declared but never
invoked from any JSON rule — deleted without replacement.

New helper added: `helpers::ensureRoutineType(sem, kind, params)` in
`include/bucle/sem/helpers.hpp` + `src/sem/helpers.cpp`.

Updated `languages/pascalli/sem/pascalli_sem.json`: all 9 `invoke_hook` steps replaced
with the new opcodes; all replaced hook declarations removed from the `hooks` table.

Cleaned up: `languages/pascalli/sem/src/json_hooks.cpp` is now an empty placeholder;
`json_hooks.hpp` declares nothing; `register_pascalli_semantic_json_hooks()` deleted;
its include and call removed from `pascalli_control_panel.cpp`.

Validated hook-by-hook: `run_sem.py` → OK (23 tests) after each replacement.
Final gate: zero-warning release build; `run_sem.py` → OK (23 tests, all modes).

---
