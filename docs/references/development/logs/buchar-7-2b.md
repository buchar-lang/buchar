<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-2B - sparse representation and native-kernel substrate

**Commit:** `f9c56ab6` (2026-08-26)

BUCHAR's finalised sparse matrix remains one opaque, ARC-owned canonical CSR
value. The phase extended that existing representation vertically through
semantics, lowering, C17 runtime fragments, generated ABI descriptions, and
dynamic/hardcoded parity; it introduced neither public CSC storage nor a second
sparse owner.

## Transpose and reusable numerical values

`transpose(a)` now materialises a canonical CSR transpose for both `float` and
`int`. `spmv_transpose_into(a, x, ref y)` traverses the original CSR directly,
so transpose-requiring solvers need not allocate a sparse transpose per
iteration. The destination form performs an exact strided-address overlap check
before crossing the runtime kernel's `restrict` boundary.

`sparsematrix.replace_values(values)` replaces the complete numerical payload
while preserving dimensions, row offsets, column indices, storage kind, and
`nnz`. It accepts rank-1 vectors and views and checks the live value count before
the first write, making an extent failure atomic without exposing stored CSR
order through a mutable values view.

## Checked triangular and incomplete-factor kernels

Eight allocation-free `float` triangular applications cover lower, unit-lower,
diagonal, upper, and their transpose forms. `ilu0_into` and `ic0_into` construct
ordinary CSR factors over the input pattern; `ilu0_apply_into` and
`ic0_apply_into` reuse them. Factor construction adopts new workspace-owned CSR
buffers only on success, so singularity, invalid structure, or loss of positive
definiteness leaves the caller's previous factor unchanged.

Native factor and triangular calls return `{category, position}` as
`tuple[int, int]`. `sparse_status_from_native` maps it to
`sparse_status(status: numerical_status, position: int)`: numerical and
structural failures remain recoverable, while allocation failure retains the
language's established positioned trap.

## Permutation and scaling convention

Separate value-returning `permute_rows`, `permute_columns`,
`inverse_permutation`, `scale_rows`, and `scale_columns` operations implement
DG-7-2-B-D. A permutation maps an old index to its destination:
`result[p[i], ..] = source[i, ..]`, `result[.., p[j]] = source[.., j]`, and
`inverse[p[i]] = i`. These equations define behavior only and add no sparse
slice-assignment grammar. Column permutation restores ascending CSR order after
mapping; duplicate, missing, or out-of-range destinations trap before a result
is exposed. Sparse permutation and scaling have `float` and `int` kernels and
accept strided rank-1 views.

All allocating kernels reuse `buchar_linalg_sparse_kernel`, the shared
workspace status/out-buffer protocol, and `buchar_sparsematrix_adopt`. The
runtime fragment registration and `buchar_abi.json` were extended atomically;
the harvested runtime baseline grew from 311 to 320 used symbols.

**Files changed.** Core builtin mapping in
`include/bucle/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp`, and
`src/compiler/sem/ops/sem_ops.cpp`; BUCHAR semantic, lowering, runtime, ABI, and
standard-library sources under `languages/buchar/`; phase/design records; the
runtime ABI baseline; and parity cases `t870` through `t884`.

**Generated files regenerated.** All 66 indexed BUCHAR products were generated
and submitted. The canonical generated semantic package changed, generation is
idempotent, and generated output matches the stable tree. The phase index was
regenerated after splitting the resource-dependent residue into BUCHAR/7-2B2.

**Validated.** Development and stable LLVM-MinGW release builds passed. BUCHAR
compile parity passed 865/865, including heap-balance, semantic-error, runtime
extent, overlap, invalid-permutation, factor-failure, and numerical success
coverage. Aggregate diagnostics also passed PASCALLI frontend 36/36 and compile
101/101, BUBAS frontend 15/15 and compile 17/17, and BUCHAR frontend 2/2.
Runtime ABI, fragment, ownership, documentation, diff, and regeneration
idempotence checks passed with no final failures.

**Remaining risk.** Persistent symbolic/numeric direct-factor resources require
`TypeKind::Resource` from BUCHAR/1-18 and now belong to BUCHAR/7-2B2. Executed
allocation-failure coverage still depends on BUCLE/HARN-7; the failure paths are
implemented and ABI-audited but cannot yet be forced by the harness.
