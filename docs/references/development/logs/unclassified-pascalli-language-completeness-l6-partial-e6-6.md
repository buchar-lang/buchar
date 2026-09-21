<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L6 partial: E6-6 (eliminate spurious indirect call for fnptr arguments)

`src/compiler/lowering/ops/lower_ops.cpp` — canonical, no JSON/submit needed:

- **`collect_call_args` — `bool evalPerArg = false` parameter added:** When `true`,
  the function drives argument evaluation per-position instead of relying on a prior
  bulk `lowerExprCallback(argsHead)` call. Function/procedure-pointer parameter positions
  are **never** evaluated through the callback regardless of `evalPerArg`; this prevents
  Change 1 in `impl_load_symbol_value` from emitting a spurious indirect call before the
  correct pointer is determined. All four fnptr argument shapes are handled directly from
  the resolved symbol (no C.val fallback), covering: named `Function` sym → `fn_addr`;
  named `Procedure` sym → `fn_addr`; `Variable`/`Parameter` with `Function` type → slot
  load; `Variable`/`Parameter` with `Procedure` type → slot load.

- **`impl_lower_call_stmt` — bulk eval removed; per-arg eval added:**
  The single `C.lowerExprCallback(argsHead)` call that evaluated all arguments before
  the write/call dispatch was removed. Write/writeln arguments are now evaluated
  individually inside the write loop (`C.lowerExprCallback(argNode)` per iteration)
  — Change 1 still fires correctly there, producing the indirect-call result used by
  the write dispatch. Both `collect_call_args` calls (indirect-call and user-defined-call
  paths) now pass `evalPerArg = true`, driving per-argument evaluation with fnptr-position
  bypass. BIR instruction ordering changes: write-call instructions now interleave with
  their argument expression instructions rather than following a batch of expression
  instructions; semantics are identical.

Four golden files refreshed: `func_arg_named` (spurious `call i64 @GetAnswer()` in
`main` removed — only `call void @Use(ptr @GetAnswer)` remains), `func_arg_var`
(spurious `call i64 %N()` in `main` removed — slot load + `call void @Use(ptr %N)`
remains), `multi_argument_mixed_output` and `typed_writeln_scalars` (BIR reordering
only; stdout unchanged).

Release build clean; `run_sem.py` → OK (70 tests, no regressions).

---
