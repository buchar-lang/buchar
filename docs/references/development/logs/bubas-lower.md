<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/LOWER — isStrVar fix and parse golden refresh (commit pending)

**Goal:** Fix two pre-existing BUBAS compile failures introduced during the BUBAS/5b
phase where `StringTypeASTNode` and `NumericTypeASTNode` were added with empty field
lists, rendering the `getFieldStr("kind", ...)` type-check always false.

**What was built:**

- `languages/bubas/lowering/src/bubas_lower_ops.cpp`: Added
  `#include <bucle/langs/bubas/ast/bubas_values.hpp>`. Replaced two
  `typeChild->getFieldStr("kind", typeKind) && typeKind == "string"` checks with
  `typeChild->nodeTypeId() == StringTypeASTNode::staticTypeId()` — a direct
  runtime-type comparison that does not depend on any scalar field.
  Affected functions: `impl_lower_bubas_identifier` (used by t12_string_var
  and t16_input) and `impl_lower_bubas_def_fn` (string-returning DEF FN).
- `tests/bubas/cases/smoke/t*/expected.{ast,tokens}.txt` (30 files): Refreshed
  all 15 parse golden pairs. The FMT-3 commit added `text` to `LineNumberASTNode`
  in the AST JSON; the `kind` field on `NumericTypeASTNode` was removed at the same
  time. Both changes missed a golden refresh.

**Validated:**

- `python tests/bubas/harness/run_parse.py` → OK (all 15 cases).
- `python tests/bubas/harness/run_compile.py` → OK (all 18 cases, t12 and t16 fixed).
- `python tests/harness/python/run_sem.py` → OK (no PASCALLI regressions).

---
