<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-2 - stage the sparse solver campaign

**Commit:** `0a21002a` (2026-08-20)

Completed the research and implementation planning for the former single sparse
solver phase, and split its open implementation into three dependency-ordered
successors. **7-2A** owns Jacobi preconditioning, PCG, MINRES, and TFQMR written
entirely in BUCHAR over the currently shipped kernels. **7-2B** owns the missing
sparse representation and native-kernel substrate: allocation-free transpose
application, pattern/value reuse, checked triangular solves, ILU(0)/IC(0),
permutation, and symbolic/numeric factorization contracts. **7-2C** owns the
advanced preconditioned and least-squares Krylov methods plus neutral
Cholesky/LDLT/LU/QR direct-solver surfaces.

The plan preserves the established policy/mechanism boundary: sparse storage
and representation-sensitive kernels remain runtime-backed builtins, while
iteration, stopping rules, and method selection stay readable BUCHAR standard
library source. General sparse direct solvers are not reimplemented casually in
the runtime. They sit behind an optional provider-neutral factorization ABI;
oneMKL PARDISO is the recommended first native-Windows adapter, sequential MUMPS
is feasible but lower priority for one-process use, and no external package is a
normal-build dependency.

Four implementation decisions remain deliberately open in the successor
phases: invalid Jacobi-diagonal behavior, public CSR-only versus CSR+CSC storage,
failure-atomic value replacement versus a borrowed mutable `values_view`, and
optional-provider discovery versus bundling or in-tree-only kernels. DG-5-D
continues to own keyword arguments/options; distinct checked solver names allow
7-2A to proceed without it. The shared phase specification remains because the
open 7-2A/B/C queue entries inherit it.

**Files changed** — `docs/references/phases/buchar-7-2.md` now carries the
three-stage specification, research findings, dependencies, acceptance tests,
provider assessment, and decision gates; `docs/todo.md` replaces the umbrella
queue item with capped 7-2A/B/C entries and extends the open-gate inventory;
this completion record closes the umbrella detailing phase.

**Generated files regenerated** —
`docs/references/development/phase_index.md` was regenerated with
`python tests/docs/generate_phase_index.py`.

**Validated** — `python tests/docs/validate_agent_docs.py` passed and
`git diff --check` passed. No compiler build or language harness was required
for documentation-only planning.

**Remaining risk** — no solver or sparse builtin was implemented. 7-2B remains
sequenced after BUCLE/RUNTIME-7; reusable opaque external factor resources also
need the neutral resource substrate. The four recorded decision gates require
explicit maintainer approval in their owning successor before implementation.
