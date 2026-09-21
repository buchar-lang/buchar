<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Parameter passing modes — P-series (P-0 through P-6)

Added full Pascal-style parameter modes (`var`, `const`, `out`, value) across all compiler layers.

**P-0 — Grammar + AST:** Added optional `'var' | 'const' | 'out'` prefix to `<param_declaration_item>` in
`pascalli_parameters.bgsyn`. New `MODE` scalar field added to `ParamDeclarationItemASTNode` in
`pascalli_ast.json`. `out` added as a new lexer keyword (`TK_OUT`). Lexer, parser, AST regenerated
and submitted. `bucle parse --print-ast` confirmed `mode=var/const/out` on respective nodes.

**P-1 — Semantic encoding:** Added `ParamMode` enum (`Value`, `Var`, `Const`, `Out`) to
`include/bucle/compiler/sem/type.hpp`. Added `paramMode` field to `sem::Symbol` (via
`include/bucle/compiler/sem/symbol.hpp` now including `type.hpp`). Added `paramModes:
std::vector<ParamMode>` to `sem::Type`. Updated `impl_sem_declare_symbols_from_sequence` to
read `MODE` from the parent node and stamp each created symbol; `isMutable` set to false for
`Const` params. Updated `impl_sem_build_routine_type` to populate `paramModes` in the resulting
type. Updated `helpers::ensureRoutineType` signature and implementation to match and store
`paramModes`.

**P-2 — Call-site validation:** New `impl_sem_validate_call_arguments` opcode checks that
arguments at `Var`/`Out` positions are `LValue`; emits `std::cerr` diagnostic and marks argument
as error-typed otherwise. New `validate_call_arguments` step added to `function_call_type` and
`procedure_call_statement_type` rules in `pascalli_sem.json`.

**P-3 — Callee lowering:** In `lower_subroutine_body`, `Var`/`Out` params create a BIR `arg` with
`Ptr(elemTy)` type and store the pointer directly in `C.slots[sym]` (no alloca+store). In
`impl_lower_routine_decl`, BIR function type uses `Ptr(elemTy)` for `Var`/`Out` param positions.
`load_symbol_value` and `lower_assign` work correctly without changes — both already treat
`C.slots[sym]` as an address to load/store through.

**P-4 — Caller lowering:** Added private helpers `is_ref_param` and `collect_call_args` to
`lower_ops.cpp`. For `Var`/`Out` positions, `collect_call_args` passes the symbol's slot (caller's
address) rather than the loaded value. Used in both `impl_emit_call` and `impl_lower_call_stmt`.

**P-5 — `const` write enforcement:** New `impl_sem_validate_assignment_lhs` opcode: checks
`LHS` field of an `AssignmentStatementASTNode`; if the resolved symbol has `paramMode == Const`
and is not `LValue`, emits a diagnostic and marks node as error-typed. New
`assignment_lhs_mutability` rule in `pascalli_sem.json` wires this for all assignments.

**P-6 — Tests:** Five new golden tests: `var_param_basic` (11), `var_param_multiple` (7/3),
`const_param_read` (10/42), `out_param_basic` (42), `value_param_isolation` (5).

Validated: zero-warning release build; `run_sem.py` → OK (34 tests, up from 29).

---
