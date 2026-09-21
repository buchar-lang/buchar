<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# SEP-3b — Lower Ops: PASCALLI Tier B Parameterisation (commit pending)

**Goal:** Remove all `pascal_*` hardcoded function names from core `lower_ops.cpp` by
extending the `writeFns`/`readFns`/`inputFns` parameterisation pattern to every op that
still hardcoded PASCALLI runtime function names. After this phase no language name appears
in BUCLE core lowering infrastructure; all function names live in language JSON contracts.

**What was built:**

- `include/bucle/compiler/lowering/ops/lower_ops.hpp`: Updated 8 function signatures
  — `impl_emit_const_cstr` (+`stringFromLiteralFn`), `impl_emit_binary_op` (+`stringEqFn`),
  `impl_emit_call` (+`builtinFns`), `impl_lower_assign` (+`setFillRangeFn`),
  `impl_lower_call_stmt` (+`builtinFns`), `impl_lower_set_literal` (+`setFillRangeFn`),
  `impl_lower_program` (+`runtimeInitFns`), `impl_lower_unit` (+`runtimeInitFns`).
  Updated `ensure_slot` String-branch comment from "PascalString*" to ARC-generic wording.
- `src/compiler/lowering/ops/lower_ops.cpp`: Replaced all 18 `pascal_*` string literals
  with parametrised lookup. `impl_emit_const_cstr` emits raw `const_cstr` when
  `stringFromLiteralFn` is empty. `emit_std_function` uses a `getFn` lambda over the
  `builtinFns` vector; missing keys are silently skipped. `impl_lower_assign` and
  `impl_lower_set_literal` skip range elements when `setFillRangeFn` is empty.
  `impl_lower_program` and `impl_lower_unit` loop over `runtimeInitFns`.
- `src/compiler/dyn-lower/interpreter.cpp`: Updated 8 op dispatch cases to read new
  JSON args fields (`stringFromLiteralFn`, `stringEqFn`, `builtinFns`, `setFillRangeFn`,
  `runtimeInitFns`) and pass them to the op functions.
- `src/gen/emit_lower_package.cpp`: Updated 8 op emitters to read and emit the new
  args at code-gen time — same pattern as existing `writeFns`/`readFns` emission.
- `languages/pascalli/lowering/pascalli_lower.json`: Added new args fields to 8 node
  hooks: `StringASTNode` (`stringFromLiteralFn`), `BinaryOperatorASTNode` (`stringEqFn`),
  `FunctionCallASTNode` (`builtinFns` map with 12 entries), `AssignmentStatementASTNode`
  (`setFillRangeFn`), `ProcedureCallStatementASTNode` (`builtinFns` for Insert/Delete),
  `ProgramDeclarationASTNode` (`runtimeInitFns`), `UnitDeclarationASTNode`
  (`runtimeInitFns`), `SetLiteralASTNode` (`setFillRangeFn`).
- `languages/pascalli/lowering/src/lowering_engine.cpp` *(stable generated)*: Updated
  8 call sites to pass language-specific names as inline literals.
  Regenerated via `bucle gen --language pascalli --lower on` then
  `bucle submit --language pascalli --what lowering`.

**Note:** The to-do table listed 5 ops; implementation required 8 because `lower_assign`
(inline set-literal fallback), `lower_call_stmt` (Insert/Delete procedures), and
`lower_unit` (unit-init runtime calls) also contained `pascal_*` strings per the stated
goal of "replace all `pascal_*` hardcoded string literals".

**Validated:** Release build clean; `python tests/harness/python/run_sem.py` → OK.

**Parity impact:** Both dynamic and hardcoded paths now read all function names from the
JSON contract. Identical LLVM IR guaranteed by the same parametrised `impl_*` functions
receiving the same names from both paths.

---
