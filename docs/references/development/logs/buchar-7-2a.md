<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-2A - allocation-aware sparse solver family and source culture

**Commit:** `f85e27f4` (2026-08-20)

Established the BUCHAR source-style contract and implemented the first sparse
solver stage around caller-owned storage. All iterative solvers now share
`(a, b, ref solution, options) -> numerical_status`; enum outcomes use the
approved `ns_` type-derived prefix, and no numerical value doubles as an error
sentinel. The existing CG, Jacobi, BiCGSTAB, GMRES, and default dispatcher were
migrated without compatibility wrappers, while Jacobi preconditioning, Jacobi-
PCG, MINRES, and TFQMR complete the 7-2A method set.

Hot recurrence loops reuse work vectors. New `scale_into`, `hadamard_into`, and
`spmv_into` builtins pass caller-owned buffers to the already-shipped raw
kernels, and `axpy` now requires an explicit `ref` destination. CG, PCG,
BiCGSTAB, MINRES, and TFQMR allocate their vector workspace once per solve;
Jacobi now performs one SpMV per sweep instead of one per component. The unified
API also exposed and repaired cross-module `ref` signature materialisation,
rank-compatible `ref[dynarray]` checking, and writable dynarray member/subscript
lowering through reference parameters.

The normative style contract uses lowercase `snake_case`, `type`/`let`/`var`
as declaration-category signals, leading `_` only for module privacy,
`UPPER_SNAKE_CASE` only for true module constants, explicit `ref` mutation, and
type-derived enum prefixes. It is linked from the language documentation and
the session bootstrap router.

**Files changed** — Added
`docs/languages/buchar/buchar_style_contract.md`; updated BUCHAR overview,
contract, AI guide, design rationale, phase specification, bootstrap routing,
and work tracking. Extended the generic builtin-kind vocabulary and BUCHAR
semantic/lowering hooks, repaired BUCHAR reference handling, rewrote
`languages/buchar/stdlib/sparse.bu`, migrated existing numerical cases, and
added `t794` through `t799` for destination kernels, explicit mutation,
preconditioning, PCG, MINRES, and TFQMR.

**Generated files regenerated** — Regenerated and submitted the indexed BUCHAR
products from canonical inputs. `languages/buchar/sem/src/package.cpp` changed
for the new builtin table; scoped two-cycle idempotence and Dev/Stable
equivalence passed.

**Validated** — Both release presets built. Focused hardcoded/dynamic parity
passed for the changed builtins, existing solver cases, and `t794`-`t799`. The
complete BUCHAR compile parity suite passed: 780 cases, 0 failures. Documentation
validation, generation idempotence, and `git diff --check` passed. Intermediate
build attempts exposed stale generated glue and an old generator executable;
regenerating all development language products with the rebuilt stable
generator resolved them. Intermediate solver diagnostics exposed the three
reference defects described above; their fixes pass the full reference suite.

**Remaining risk** — Numerical coverage uses small deterministic systems and
does not constitute a performance benchmark or a large ill-conditioned-system
study. GMRES still copies contiguous basis rows through BUCHAR element access;
strided/view-aware kernels and mutable sparse-value reuse remain correctly
deferred to 7-2B. No 7-2A specification requirement remains open.
