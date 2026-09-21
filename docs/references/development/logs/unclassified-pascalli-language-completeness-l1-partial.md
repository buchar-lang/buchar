<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L1 (partial)

Three of the L1 immediate-gap items completed.

**L1-a — read / readln lowering**

- `lower_ops.hpp` / `lower_ops.cpp`: added `readFns` parameter to
  `impl_lower_call_stmt`; builtin-kind detection moved before
  `lowerExprCallback` so read/readln arguments are treated as lvalues
  (slots) rather than loaded values; per-argument dispatch calls
  `read_T()` and stores the result.
- `dyn-lower/interpreter.cpp`: `readFns` parsed from JSON args and
  passed through.
- `emit_lower_package.cpp`: `readFns` emitted in the generated call
  alongside `writeFns`.
- `pascalli_lower.json`: `readFns: {integer: read_i64, real: read_f64,
  string: read_line}` added to the `lower_call_stmt` step.
- Lowering engine regenerated and submitted.
- `llvm_runtime.cpp`:
  - `read_i64()`: `scanf("%lld")` — reads integer, returns i64.
  - `read_f64()`: `scanf("%lf")` — reads real, returns f64.
  - `read_line()` rewritten: replaced `fgets` + global `stdin`
    (undefined symbol on Windows CRT) with two `scanf` calls —
    `"%255[^\n]"` reads content without storing the newline,
    `"%*c"` drains the trailing newline. Fixes both the LLD linker
    error and the embedded-newline bug in string output.
  - `getOrCreateScanf()` shared helper added.
- `context.hpp` / `context.cpp`: `ensure_read_i64`, `ensure_read_f64`,
  `ensure_read_cstr` added to the `Hooks` struct.
- `bir_lowerer.cpp`: `read_value_into()` helper dispatches by declared
  type and stores the read result into the argument's slot;
  `ProcedureCallStatementASTNode::visit` restructured to check
  read/readln before calling `lowerExprTree`.
- `tests/harness/python/sem_common.py`: `run_cmd` accepts optional
  `stdin_input`; `collect_case_outputs` pipes `stdin.txt` (when present
  in the test directory) to the compiled executable.
- New test: `tests/pascalli/sem/readln_scalar` — reads integer and real
  from `stdin.txt` ("42\n3.14\n"), writes them back; output matches.

**L1-b — Bare no-arg procedure calls (`P;` without parentheses)**

- `pascalli_statements.bgsyn`: empty alternative appended to
  `<after_ident_statement_forking>`; creates `ProcedureCallStatementASTNode`
  with null ARGUMENTS when no `(`, `:=`, `[`, or `:` follows. Standard
  Pascal style — `P;` is idiomatic, `P()` is not.
- Parser regenerated and submitted.
- Side-effect: `writeln;` (blank line) and `readln;` (drain line) now
  parse.
- New test: `tests/pascalli/sem/proc_noarg_bare_call`.

**L1-c — Semantic guard: callee must be a procedure**

New opcode `validate_callee_is_procedure` wired through all layers:

- `sem_ops.hpp` / `sem_ops.cpp`: resolves the CALLEE child's symbol;
  accepts `Procedure`, `Function`, `Builtin`; emits
  `'X' is not a procedure` with positioned caret and sets the call
  node to error-typed for any other symbol kind.
- `interpreter.cpp`: dynamic dispatch case added.
- `validator.cpp`: added to `kActions`.
- `emit_sem_passes.cpp`: generator case added.
- `pascalli_sem.json`: `validate_callee_is_procedure` appended as the
  final step of the `procedure_call_statement_type` rule.
- Sem passes regenerated and submitted.

Validated across all three items: zero-warning release build;
`run_sem.py` → OK (36 tests, up from 34).

---
