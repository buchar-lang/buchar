<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS BIR-8 — INPUT, math functions, RND, runtime error guards — complete

**Commit:** pending

**What was built:**

Four sub-phases in one commit:

- **BIR-8a (INPUT):** `lower_bubas_input` (stmt). `impl_lower_bubas_input` lowers
  the TARGET identifier (ensuring slot allocation), then emits `bubas_input_number()`
  (f64 return, reads via `scanf "%lf"`) for numeric targets, or `arc_release` old +
  `bubas_read_string()` (reads via `scanf " %255s"`, returns ARC BubasString) for
  string targets.  t07_input_dim gains `stdin.txt`; new t16_input with numeric+string
  INPUT; golden `14\nHello`.

- **BIR-8b (math functions):** `lower_bubas_numeric_unary_fn` (expr). Maps BUBAS
  names → libm: ABS→fabs, ACS→acos, ASN→asin, ATN→atan, COS→cos, EXP→exp, INT→floor,
  LN→log, SIN→sin, SQR→sqrt, TAN→tan, SGN→bubas_sgn (inline select in runtime).
  New t17_math_funcs; golden `3\n5\n3\n0`.

- **BIR-8c (RND):** `lower_bubas_rnd` (expr). Emits `call bubas_rnd()`.
  `bubas_rnd()` → `rand() / 2147483648.0`; `bubas_rng_init()` → `srand(42)` called
  once at state-machine entry in `impl_lower_sm_program`. Deterministic output.
  New t18_rnd; golden two fixed-seed values.

- **BIR-8d (error guards):** `impl_lower_sm_return` — runtime check `gosubSp == 0`
  → conditional branch to `return.underflow` block → `call bubas_error(7); ret 1`.
  `impl_lower_sm_next` — compile-time: if `forLoops` map has no entry for the NEXT
  variable → `call bubas_error(1); ret 1`. `bubas_error(i64)` prints
  `"? Error N\n"` + `exit(1)`.

Key decisions:

- `bubas_input_number` returns f64 (not pass-by-pointer) to avoid BIR pointer-type
  complications; simpler runtime implementation.
- `defineBubasReadStringBodyIfNeeded` may declare `bubas_string_from_cstr` for
  programs that use string INPUT but no string literals. Re-running the
  from_cstr→alloc→init→destructor chain after the read-string body is idempotent.
- `srand(42)` seed gives reproducible test goldens.

P3 compliance: 3 new ops (`lower_bubas_input`, `lower_bubas_numeric_unary_fn`,
`lower_bubas_rnd`) added to `validator.cpp`, `interpreter.cpp`,
`emit_lower_package.cpp`, and `bubas_lower.json` simultaneously. Generator re-run
and submitted; `lowering_engine.cpp` has 3 new `exec_*` methods.

**Harness:** All 15 compile tests pass (`run_compile.py` OK).

---
