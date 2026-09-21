<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Manifest-driven identifier case policy

Identifier case-sensitivity was hardcoded in the lowering layer
(`kPascalliIdentifiersCaseSensitive = true` in `bir_lowerer.cpp`). The semantic
layer was already correct — all `helpers::` functions go through
`canonical_name(package, name)` which reads `package.namePolicy.caseSensitive`
from the language's sem JSON. The fix threads that same policy into the lowering.

- `include/bucle/compiler/sem/context.hpp`: added `bool identifiersCaseSensitive = true`
  to `sem::Context`. This field travels with the semantic fact tables so anything
  that holds a `const sem::Context*` can read the policy without new parameters.
- `src/compiler/sem/execution.cpp`:
  - Dynamic path: `result.sem.identifiersCaseSensitive = package.namePolicy.caseSensitive`
    after the interpreter run (package is already in memory).
  - Hardcoded path: loads the sem JSON package briefly (one parse, once per
    compilation) to read `namePolicy.caseSensitive`.
- `include/bucle/compiler/lowering/context.hpp`: added `identifiersCaseSensitive()`
  helper — reads `S->identifiersCaseSensitive` when S is non-null, defaults to `true`.
- `languages/pascalli/lowering/src/bir_lowerer.cpp`: removed
  `kPascalliIdentifiersCaseSensitive` constant; `canonical_identifier` now takes
  `const Context& C` and calls `C.identifiersCaseSensitive()`. All 7 call sites
  updated.
- `src/compiler/lowering/ops/lower_ops.cpp` (`impl_lower_routine_decl`): function
  name extracted from the identifier field is now canonicalized with
  `canonicalize_name(fnName, C.identifiersCaseSensitive())`.

Single source of truth: `namePolicy.caseSensitive` in each language's sem JSON.
Any future language setting `"caseSensitive": false` works end-to-end with no
further code changes.

Validated: zero-warning build; `run_sem.py` → OK (40 tests, behavior unchanged
for Pascalli since `caseSensitive: true`).

---
