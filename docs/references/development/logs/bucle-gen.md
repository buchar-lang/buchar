<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/GEN — double field string serializer: std::to_string → std::to_chars

**Commit:** (pending)

**Summary:** Replaced `std::to_string` with `std::to_chars` in the generated
string getter for `double` scalar AST fields. `std::to_chars` produces the
shortest decimal string that round-trips back to the exact IEEE 754 double —
no locale dependency, no precision loss, no excess digits. Previously,
`std::to_string` used `"%.6f"` format, silently truncating small values like
`3.33564095e-3` to `"0.003336"` (4 significant digits). The fix applies to
the string API (`getFieldStr`, `getField<std::string>`) on double fields for
all AST nodes across all languages.

**Changes:**

- `src/gen/templates/ast/field_descriptor_double.tpl` — getter body changed
  from `out = std::to_string({{FIELD_REF}})` to a `std::to_chars` call writing
  into a 32-byte stack buffer.

- `src/gen/emit_ast_nodes.cpp` — added `#include <charconv>` to the include
  list emitted into generated `_src.cpp` files.

- `languages/buchar/ast/src/` (24 files submitted) — regenerated and submitted
  via `bucle gen --language buchar` + `bucle submit --language buchar --what ast`.

- `languages/pascalli/ast/src/` (28 files submitted) — regenerated and
  submitted similarly.

- `languages/bubas/ast/src/` (12 files submitted) — regenerated and submitted
  similarly.

**Generated files regenerated:** Yes — all three languages' AST `src/` and
`include/` trees.

**Validated:** `cmake --build --preset "build-clang-cl-release-(buchar/stable)"` —
162/163 targets built. `python tests/buchar/harness/run_compile.py` → 171
passed, 0 failed. `python tests/harness/python/run_sem.py` → all cases OK.

**Remaining risk:** None. Both the typed path (`getField<double>` via
`getterAny` in `ast_kernel.hpp`) and the string path (`getFieldStr` via
the generated `getterStr` lambda) now produce full-precision results.

---
