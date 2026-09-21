<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L4 partial: E4-3 (lowering)

`src/compiler/backend/runtime/llvm_runtime.cpp`:

- New `defineWriteCharI64BodyIfNeeded`: takes `i64`, truncates to `i32` via
  `CreateTrunc`, calls `printf("%c", x32)`. Wired into `materializeBuiltinRuntime`.
  Only `char` gets this treatment; all sub-integer numeric types reuse `write_i64`.

`src/compiler/lowering/ops/lower_ops.cpp`:

- `case Bk::Chr: C.val[&node] = argV;` added to `emit_std_function`.
  `chr(n)` is an identity operation at the BIR level since `char` maps to `i64`.

`languages/pascalli/lowering/pascalli_lower.json`:

- `writeFns` extended: `"char" → "write_char_i64"`;
  `"byte"/"shortint"/"word"/"longword"/"cardinal" → "write_i64"`.

Lowering artifact regenerated and submitted.

Validated IR for `char_smoke.pas`:

- `c := chr(65)` → `store i64 65` (identity) ✓
- `writeln(c)` → `call void @write_char_i64(i64 %val)` ✓
- `write_char_i64` body: `trunc i64 → i32` + `printf("%c", x32)` ✓
- `writeln(ord(c))` → `load i64` passthrough + `call void @write_i64` ✓
- `writeln(b)` (byte := 200) → `write_i64` ✓

`run_sem.py` → OK (48 tests, no regressions).

---
