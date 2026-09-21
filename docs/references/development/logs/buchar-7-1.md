<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-1 - complete the linear algebra standard library

**Commit:** `1993a2b7` (2026-08-16)

Completed the float-monomorphic linear algebra helpers that remain source-level
policy after 5-8b established the type-directed builtin kernels. `zeros_matrix`
constructs rectangular zero storage, `diag` materialises a vector on a square
diagonal, and `to_dense` copies CSR coordinates into dense runtime-sized
storage. All three obtain or preserve runtime extents rather than trusting the
rank-marker extents in public signatures.

The residual API gate preserves `residual(A, x, b)` as the vector `b - A*x` and
`relresidual(A, x, b)` as the scale-free scalar norm. The vector retains the
information needed to inspect or compose a correction, while convergence checks
have an explicit scalar operation. The rationale is recorded with BUCHAR's
linear-algebra decisions. No solver algorithm changed; one GMRES comment was
updated because 5-20 made compound collection extents legal after the comment
was written.

**Files changed** — `languages/buchar/stdlib/linalg.bu` and `sparse.bu`;
BUCHAR's `design_visions_and_plans.md`; three compile cases for constructors,
sparse-to-dense conversion, and residual behavior; phase tracking.

**Generated files regenerated** — local BUCHAR Dev products under
`out/generated/` were refreshed after a stale hardcoded parser surfaced during
the complete suite. No tracked generated language product changed. The phase
index was regenerated.

**Validated** — parity-gated golden updates passed for all three new cases.
The BUCHAR/dev release build passed. The first complete parity run passed 691
cases and failed the unrelated t708-t710 narrow-integer cases because the local
Dev hardcoded parser predated their cast grammar; after BUCHAR regeneration and
rebuild, all ten narrow-integer cases passed and complete BUCHAR compile parity
passed 694/694. Scoped BUCHAR generation was idempotent across two cycles, and
all 66 indexed Dev/Stable files matched. Documentation validation and
`git diff --check` passed.

**Remaining risk** — `to_dense` performs the reference dense traversal through
sparse indexed reads, proportional to the dense result size plus lookup cost.
BUCHAR/1-15 now owns the missing sparse stored-entry iterator surface that could
replace those lookups with `nnz` visits. The current implementation is correct
and keeps this phase in BUCHAR source; no phase-specification deviation remains.
