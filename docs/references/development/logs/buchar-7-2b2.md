<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-2B2 - persistent direct-factor resource substrate

**Commit:** `ffa940ba` (2026-08-27)

Resolved DG-7-2-B2-A with one provider-neutral lifecycle. BUCHAR now declares
nominal `direct_analysis` and `direct_factor` resources, the closed
`direct_factor_class` LLT/LDLT/LU/QR enum, failure-atomic analyze/factor/solve
operations returning the established structured native status, and explicit
release that clears its caller's handle. Ordinary resource ARC remains the
exactly-once cleanup backstop.

The normal build embeds a deterministic C17 dense reference backend for small
contract systems. Analysis copies and validates one canonical CSR pattern;
numeric factorization requires that exact pattern and supports Cholesky LLT,
block-pivoted symmetric-indefinite LDLT, partial-pivoted LU, and Householder QR.
Solve accepts one or several right-hand sides and completes scratch work before
writing caller storage. Provider discovery, ordering/fill policy, and optional
vendor adapters remain 7-2C work behind the same opaque ABI.

The shared ARC allocator now honors its documented contract: invalid type ids,
unregistered descriptors, and allocation failure return null instead of being
dereferenced. Runtime ABI description/generation, fragment architecture audit,
the harvested ABI baseline, and ownership checks cover the new fragment and its
two internal type-id caches.

Five compile cases cover fixed-pattern analysis reuse across two value sets,
all four factor families, a pivoted zero-diagonal LDLT system, rectangular QR,
multiple right-hand sides, analyze/factor/solve failure atomicity, deterministic
heap-balanced cleanup, and source-located type diagnostics.

## Validated

Both LLVM-MinGW Release Dev and Stable presets configure and build. BUCHAR
compile parity passes 886/886 and frontend parity 2/2; PASCALLI compile parity
passes 101/101 with frontend parity 36/36, and BUBAS compile parity passes 17/17
with frontend parity 15/15. The focused Stable hardcoded and dynamic executables
agree, and the focused direct-resource JIT parity campaign passes 7/7 with
heap-balanced execution. Runtime fragment, ABI, and ownership audits pass;
the ABI baseline contains 343 harvested symbols, and nine converted ARC caches
have explicit internal-linkage coverage. BUCHAR generation is idempotent and
all 66 indexed Dev products match Stable.

**Files changed.** Core checked ARC allocation and builtin recognition; BUCHAR
semantic declarations/hooks, direct lowering, runtime registration, C fragment,
runtime ABI, generated semantic products, five compile cases, runtime audits,
language/design/status documentation, and phase tracking.

**Generated files regenerated.** `bucle gen --language buchar` and
`bucle submit --language buchar --what all`; Stable `package.cpp` and
`passes.cpp` carry the two new semantic hooks.

**Remaining risk.** Allocation-failure execution awaits BUCLE/HARN-7 fault
injection; checked null propagation and workspace abort are implemented but that
specific runtime branch is not yet forced by a harness case. The dense reference
backend is deliberately for small deterministic contract systems, not a
production sparse solver; provider selection and delivery remain 7-2C.
