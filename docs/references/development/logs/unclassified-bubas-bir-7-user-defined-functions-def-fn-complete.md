<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS BIR-7 — User-defined functions (DEF FN) — complete

**Commit:** pending

**What was built:**

User-defined numeric functions via `DEF FN`. Each `DEF FN` declaration emits a
separate BIR function named `"bubas_fn_" + fnName`. All parameters are typed f64.
FN calls compile to a direct `call_v` instruction. String FN support is wired
(TYPE child `StringTypeASTNode` → `i8*` return type) though no string-returning
FN test case exists yet.

Key design decisions:

- Context save/restore (5 fields: `currentFn`, `B.BB`, `allocaBlock`, `namedSlots`,
  `strSlots`) isolates the FN body from the surrounding state-machine body.
- **Context save must precede any `createBlock` call** — `createBlock` mutates `C.B.BB`;
  saving after the call would capture the wrong block pointer, leaving the caller's
  line block (`sm_lineN`) without a terminator.
- A `function_callee` role guard in `visit(IdentifierASTNode)` and
  `impl_lower_bubas_identifier` prevents the callee identifier from creating a
  spurious f64 variable slot.
- Forward-declaration stubs created by `FunctionCallASTNode` processing are replaced
  when the actual `FunctionDeclarationASTNode` is lowered (idempotence guard on non-empty
  block list).

P3 compliance: 2 new ops (`lower_bubas_def_fn` stmt, `lower_bubas_fn_call` expr)
added to all three definition sites simultaneously.

**Files changed (canonical):**

- `include/bucle/compiler/lowering/ops/lower_ops.hpp` — 2 new declarations
- `src/compiler/lowering/ops/lower_ops.cpp` — `impl_lower_bubas_def_fn`, `impl_lower_bubas_fn_call`; `impl_lower_bubas_identifier` guard; context-save-before-createBlock fix
- `src/compiler/dyn-lower/validator.cpp` — `lower_bubas_def_fn`, `lower_bubas_fn_call` whitelisted
- `src/compiler/dyn-lower/interpreter.cpp` — 2 dispatch cases
- `src/gen/emit_lower_package.cpp` — 2 emit cases
- `languages/bubas/lowering/include/bucle/langs/bubas/lowering/bir_lowerer.hpp` — 2 new visit overrides
- `languages/bubas/lowering/src/bir_lowerer.cpp` — `visit(FunctionDeclarationASTNode)`, `visit(FunctionCallASTNode)`; `visit(IdentifierASTNode)` guard; context-save-before-createBlock fix
- `languages/bubas/lowering/src/package.cpp` — 2 new hook entries

**Generated files regenerated:** No (BIR-7 uses only canonical sources)

**Validated:**

- Release build clean: `cmake --build out/build/clang-release-win -- -j 1`
- `tests/bubas/compile/t08_def_fn` passes both hardcoded and dynamic pipelines: `16\n5\n27`
- Full BUBAS compile harness: 12/12 OK
- PASCALLI semantic harness: OK (no regressions)

**Remaining risk:** String-returning DEF FN untested (no test case covers `def fn f$(...)`).

---
