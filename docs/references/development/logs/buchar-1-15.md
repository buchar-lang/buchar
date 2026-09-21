<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-15 - sparse stored-entry iteration

**Commit:** `af9a66dd` (2026-08-18)

Finalised `sparsematrix` values now support
`for value at row, col in matrix`, visiting only stored CSR entries in
deterministic row-major order. Both coordinates are mandatory `int` bindings;
the element is copied, mutable `for ref` traversal is rejected, and COO
`sparsearray` assembly remains deliberately non-iterable. The private runtime
entry accessor copies a value and returns its stored coordinates without a
dense-coordinate scan. `stdlib/linalg.bu::to_dense` now zero-initialises its
dense result and assigns only those visited entries.

The phase also resolved BUCHAR/1-17's locator prerequisite. Neutral
`IterationInfo` now carries collection-supplied locator types, and lowering
allocates locator slots from their declared BIR types rather than assuming
`i64`. Existing dense/list/string/set foreach behavior remains unchanged, while
a future `assoc[K,T]` can supply a locator of type `K` through the same contract.

**Files changed** — neutral semantic iteration context; BUCHAR foreach semantic
hooks, Tier-C lowering and language runtime; `stdlib/linalg.bu`; four active
compile cases and diagnostic/stdout goldens; BUCHAR language contract, AI guide,
design rationale, and the dependent BUCHAR/1-17 specification; `docs/todo.md`,
this completion record, and the generated phase index. The closed phase
specification was removed.

**Generated files regenerated** — BUCHAR generated products were regenerated
and submitted with no tracked product delta; regeneration idempotence and
Dev/Stable indexed-file equivalence passed. The phase index was regenerated.

**Validated** — BUCHAR Dev and Stable release builds passed without warnings;
the complete Dev BUCHAR compile parity suite passed 726/726; the focused Stable
parity campaign passed `t712` and `t742`–`t745`; the full foreach-focused Dev
campaign passed 19/19. BUCHAR regeneration idempotence, documentation validation,
and `git diff --check` passed.

**Remaining risk** — the opaque-runtime implementation performs a binary search
of CSR row offsets for each stored entry, so traversal is
`O(nnz log rows)` rather than the transparent-GEP successor's possible
`O(nnz + rows)`. It still eliminates the dense `rows * cols` scan and sparse
lookup per coordinate. COO contribution traversal and mutable aliases remain
explicitly outside this phase.
