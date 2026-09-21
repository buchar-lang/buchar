<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L6 complete (procedure variables and forward declarations)

All eight sub-phases delivered. Detailed per-phase records follow below.

| Phase | What was delivered |
| --- | --- |
| E6-0 | BIR `Op::FnAddr`, `Op::CallIndirect`; BIR builder API |
| E6-1 | Grammar + AST for procedure/function type specs and proc-var declarations |
| E6-2 | Sem: proc/func type building, call validation, proc-var assignment types |
| E6-3 | Lowering: `bir_type` for Procedure/Function, `FnAddr`, `CallIndirect` emission |
| E6-4 | Sem: `Symbol::isForward` flag; forward-declaration parameter-match check |
| E6-5a | Golden tests: `proc_var_basic`, `proc_var_reassign`, `func_var_basic`, `proc_var_param` |
| E6-5b | Golden tests: `forward_proc_basic`, `forward_func_basic` |
| E6-5c | Type-directed argument evaluation; `is_fnptr_param`; writeln dispatch fallback |
| E6-6 | Eliminated spurious indirect call; per-arg eval in `collect_call_args` |

Final state: release build clean; `run_sem.py` → OK (72 tests).

---
