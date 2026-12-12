<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/PU-H + BUCLE/AST - Infrastructure fix: getField<double> precision via getterAny

**Commit:** `0dc37250` (2026-06-15)

**Summary:** Resolved the structural root cause of the `getField<double>` /
`std::to_string` precision issue in `ast_kernel.hpp`. Both `getField<double>`
and `setField<double>` now bypass the string round-trip entirely by using the
`getterAny` / `setterAny` lambdas in `FieldDescriptor`, which operate directly
on the stored `double` value. The fix is guarded by `FieldRole::Scalar` (rules
out child-node fields). No template changes and no regeneration are required;
the fix applies to all AST nodes in all languages immediately.

Previously, `getField<double>` called `getFieldStr` → the generated getter →
`std::to_string(double_val)` → "%.6f" format → at most 6 decimal places, which
loses significant digits for small values (e.g. `3.33564095e-3` →
`"0.003336"` → only 4 significant digits after round-trip).

**Changes:**

- `include/bucle/compiler/frontend/ast/ast_kernel.hpp` — In `getField<T>`:
  for `T == double` with `FieldRole::Scalar`, call `f.getterAny` and
  dereference the returned `double*` directly; fall through to the string path
  only if `getterAny` is unavailable or the role is not Scalar. In `setField<T>`:
  symmetric fix using `f.setterAny`.

**Generated files regenerated:** None required.

**Validated:** `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` —
155/155 targets built (header is included broadly; full rebuild triggered).
`python tests/buchar/harness/run_compile.py` → 171 passed, 0 failed.
`python tests/harness/python/run_sem.py` → all PASCALLI/BUBAS cases OK.

**Remaining risk:** None. The `getterStr` string serializer was also fixed at
the generator level — see `BUCLE/GEN — double field string serializer` entry
above.

---
