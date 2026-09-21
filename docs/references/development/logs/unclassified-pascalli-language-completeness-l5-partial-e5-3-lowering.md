<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L5 partial: E5-3 (lowering)

`src/compiler/lowering/ops/lower_ops.cpp`:

- `bir_type()` switch: `TypeKind::Subrange` → `bir_type(C, ty->subrangeBase)` (recursive
  delegation; integer-based subranges resolve to `typeI64()` via the base type).
- `impl_lower_call_stmt`: Enum name-based fallback extended to also cover `Subrange`
  (user-defined subrange type names such as `"Digits"` are not pre-listable in the JSON
  `writeFns` table; both kinds lower to `write_i64`).

`languages/pascalli/lowering/pascalli_lower.json`: `"subrange"` → `"write_i64"` added to
`writeFns` (covers the fixed name `"subrange"` that `createSubrangeType` sets).

`gen` + `submit --what lowering` (no `--clean`): `lowering_engine.cpp` and `package.cpp`
regenerated and submitted; canonical lowering files untouched.

Note: `--clean` on a full submit erases canonical lowering source files not in the generated
output (context.cpp, bir_lowerer.cpp, lower_hooks.cpp, dynamic_lowerer.cpp and headers).
Use `--what lowering` (no `--clean`) for lowering-only submits.

Validated: release build clean; `run_sem.py` → OK (54 tests).

---
