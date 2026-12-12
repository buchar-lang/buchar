<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1b - Let immutability (commit pending)

**Commit:** `3e8a38c6` (2026-06-02)
**Decision:** Keep `SymbolKind::Variable` with explicit `isMutable = false` for let
bindings. No new enum value introduced. `"symbolKind": "Let"` remains in the JSON as a
semantic label; `impl_sem_declare_symbol` enforces the mutability via a new optional
`overrideMutable` parameter.

**Root cause fixed:** `parse_symbol_kind("Let")` silently returned `SymbolKind::Variable`,
which set `isMutable = true`. Added `"mutable": {"kind":"literal","value":false}` to the
`declare_symbol` step for `LetValueDeclASTNode` in `buchar_sem.json`. The dynamic
interpreter and the hardcoded generated sem both now pass `&false` as `overrideMutable`.

**Files changed:**

- `include/bucle/compiler/sem/ops/sem_ops.hpp` — optional `overrideMutable` param on `impl_sem_declare_symbol`
- `src/compiler/sem/ops/sem_ops.cpp` — use `overrideMutable` when non-null
- `src/compiler/sem/interpreter.cpp` — read `"mutable"` from `declare_symbol` args
- `src/gen/emit_sem_passes.cpp` — emit `kMut_NAME` local + `&kMut_NAME` arg when `"mutable"` is in JSON
- `src/compiler/lowering/ops/lower_ops.cpp` — immutability guard in `impl_lower_assign`; `#include <iostream>`
- `languages/buchar/sem/buchar_sem.json` — `"mutable": false` on let declaration step
- `languages/buchar/sem/src/passes.cpp` — regenerated (via `bucle gen/submit --what sem`)
- `tests/buchar/sem/t09_let_immutable/` — test case with `harness.skip`

**Validated:** 12/12 existing cases still pass. Both hardcoded and dynamic modes exit
rc=4 (non-zero) on `n = 5` after `let n`, with the message:
`AST -> BIR lowering failed: error: assignment to immutable binding 'n'`.

**Error propagation wired (follow-up to initial 1b):**

- `LoweringContext::lowerError` (new field) — set by `impl_lower_assign` on violation.
- Dynamic: `LoweringInterpreter::execHook` propagates `lowerError` → `err_` → rc≠0.
- Hardcoded: `generated_lower_entry_checked` (new, returns `std::string`); wired through
  `ASTLoweringOptions::lowerErrorOut` (new field) → `run_hardcoded` returns false → rc≠0.
- Additional files: `lowering_engine.hpp`, `lowering_entrypoint.cpp`, `execution.cpp`,
  `context.hpp`, `ast_to_bir.hpp`.

**Example file note:** `examples/buchar/01_hello_world/main.bu` also uses
`print("n = ", n)` (two-argument print), which is not yet supported — `emit_call`
dispatches on the first argument only. This is a pre-existing gap, unrelated to 1b.

---
