<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS-6 BIR-1 — Simple statements (LET, PRINT, STOP) — complete

**What was built:**

*Hardcoded path:*

- `context.hpp` — `Hooks` struct (4 print function declarations); `isStr` per-node type flag
- `context.cpp` — 4 hook implementations (`bubas_print_number/string/newline/tab`)
- `bir_lowerer.hpp/cpp` — BIR-1 visit() overrides: `NumberASTNode`, `StringASTNode`, `IdentifierASTNode`, `UnaryOperatorASTNode`, `BinaryOperatorASTNode` (arithmetic + logical/relational), `AssignmentASTNode`, `PrintStatementASTNode`, `StopStatementASTNode`, `ProgramBlockASTNode`, `ProgramLineASTNode`; helpers: `lowerExprTree`, `lowerStatement`, `ensureMain`, `ensureVarSlot`, `forEachSequenceItem`
- `lowering_engine.cpp` — root dispatch wired (`root.accept(visitor)`)

*Runtime (LLVM-materialized, language-tree materializers):*

- `languages/bubas/runtime/bubas_runtime.cpp` — `extern "C"`: `bubas_print_number(%g)`, `bubas_print_string(%s)`, `bubas_print_newline`, `bubas_print_tab`, `bubas_pow` (plain C, used for external linking in future scenarios)
- `src/compiler/backend/runtime/llvm_runtime.cpp` — 5 `defineBubasXxxBodyIfNeeded` LLVM materializers (both paths materialize identical LLVM function bodies)
- `languages/bubas/cmake/bubas_init.cmake` — runtime .cpp included in build

*Dynamic path:*

- `package.cpp` — 10 BIR-1 node→op mappings
- `emit_raw_cstr` — new P3 op (5 files) for raw i8* string constants (bypasses `pascal_string_from_literal` which is PASCALLI-specific)
- `CMakeLists.txt` — BUBAS provider linked into `bucle.exe`
- `languages/bubas/sem/bubas_sem.json` — minimal sem contract (empty passes)
- `languages/bubas/manifest.json` — `sem` section added
- `src/compiler/sem/validator.cpp` — empty passes array now accepted (no-sem languages)
- `src/compiler/sem/interpreter.cpp` — empty execution order now a no-op
- `src/compiler/dyn-lower/execution.hpp/cpp` — `allowNullSem` flag for null-sem dynamic pipeline

*Execution harness:*

- `tests/bubas/harness/run_compile.py` — drives both hardcoded and dynamic modes via `bucle compile`; compares mode parity + golden; `harness.skip` file convention
- `tests/bubas/compile_golden/t01_let_print.txt` — golden captured
- `tests/bubas/programs/t09_string_ops.skip` — deferred to BIR-6

**Validated:** build clean; `run_sem.py` OK; `run_parse.py` 10/10;
`run_compile.py` t01 [OK], t02-t08/t10 [SKIP no-golden], t09 skipped (BIR-6).
Both hardcoded and dynamic produce identical output for t01.

---
