<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS-6 BIR-infra — Dynamic pipeline bootstrap — complete

**What was built:**

8 new BUCLE parametric lowering ops added as P3 changes across all five definition sites
(`lower_ops.hpp/cpp`, `validator.cpp`, `interpreter.cpp`, `emit_lower_package.cpp`):

| Op | Mode | Purpose |
| --- | --- | --- |
| `emit_f64_const` | expr | f64 constant from scalar field (no sem) |
| `emit_f64_unary` | expr | f64 +/- and NOT (0.0/1.0) |
| `emit_f64_binary` | expr | f64 arithmetic, relational (0.0/1.0), logical, ^ via `bubas_pow` |
| `load_f64_var` | expr | name-based f64 alloca/load/addr using `C.namedSlots` |
| `lower_f64_assign` | stmt | eval RHS+LHS (addr), store f64 |
| `lower_basic_stop` | stmt | ret i32 0 |
| `lower_basic_print` | stmt | PRINT sequence with number/string/tab/newline dispatch |
| `lower_basic_program` | stmt | create main(), iterate line sequence, ret i32 0 |

Supporting changes:

- `include/bucle/compiler/lowering/context.hpp` — added `namedSlots` field
- `languages/bubas/lowering/include/.../package.hpp` — new header
- `languages/bubas/lowering/src/package.cpp` — BUBAS lowering package skeleton registered
  via `registerPrebuiltLoweringPackage("bubas", ...)`

**Validated:** release build clean; `run_sem.py` OK; `run_parse.py` 10/10.

---
