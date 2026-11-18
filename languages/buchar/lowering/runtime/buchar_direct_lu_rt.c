/* =============================================
 * File: languages\buchar\lowering\runtime\buchar_direct_lu_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR language implementation
 *
 * Derivation: original. Left-looking LU from its published description
 * (Gilbert and Peierls, 1988). The 2026-09 licence audit read it against
 * CSparse's cs_lu and found it independent in every respect an independent
 * implementation would be.
 *
 * BUCHAR/7-2C's native sparse LU, moved into a fragment of its own by 7-2C2.
 *
 * Simplicial left-looking LU with threshold partial pivoting - Gilbert and
 * Peierls, whose result is that the factorization can be made to cost time
 * proportional to its own arithmetic, which a right-looking method over a sparse
 * container cannot promise because it must maintain a mutable trailing
 * submatrix.
 *
 * The whole algorithm rests on one observation. Factor column k is obtained by
 * solving L y = A(:,Q[k]) with the L built so far, and the nonzero pattern of y
 * is the set of nodes REACHABLE in L's directed graph from the nonzeros of that
 * input column. So a depth-first search over already-built columns of L gives
 * both which positions can become nonzero and a topological order to process
 * them in - and the numeric loop then touches nothing else.
 *
 * Structural analysis keeps only what a change of values cannot invalidate: the
 * column order, the private CSC pattern, and the map from CSR entry to CSC entry
 * that makes refactorization a value scatter. It is shared with the Cholesky and
 * lives in buchar_direct_structure_rt.c. Under partial pivoting the row
 * permutation and the realized L and U patterns depend on the values, which is
 * why they belong to the factor - and why the factor's size is not known before
 * it is built, which is what `bucle_rt_ws_grow` is for.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_status.h"
#include "bucle_rt_workspace.h"
#include "buchar_rt_shared.h"
#include "buchar_rt_abi.h"

#include <stdint.h>

#define BUCHAR_GP_PIVOT_TOLERANCE 1.0

static bucle_rt_status lu_analyze(bucle_rt_workspace* ws,
                                  BucharDirectAnalysis* analysis) {
  return buchar_direct_structure_pattern(ws, analysis);
}

/* One depth-first search step of the reach computation.
 *
 * Iterative rather than recursive: the recursion depth is the length of a path
 * in L, which is O(n), and a runtime fragment does not get to decide how much
 * stack the program it was linked into has left.
 *
 * `mark[i] == epoch` means row i has already been reached in this column.
 * Comparing against an epoch instead of clearing a boolean array is what keeps a
 * column proportional to its own work rather than to n. */
static int64_t gp_reach_dfs(int64_t start, const int64_t* lptr,
                            const int64_t* lidx, const int64_t* row_perm_inv,
                            int64_t* mark, int64_t epoch, int64_t* stack_node,
                            int64_t* stack_pos, int64_t* out, int64_t top) {
  int64_t head = 0;
  stack_node[0] = start;
  while (head >= 0) {
    const int64_t node = stack_node[head];
    const int64_t column = row_perm_inv[node];
    if (mark[node] != epoch) {
      mark[node] = epoch;
      stack_pos[head] = column < 0 ? 0 : lptr[column];
    }
    const int64_t end = column < 0 ? 0 : lptr[column + 1];
    int64_t done = 1;
    for (int64_t p = stack_pos[head]; p < end; ++p) {
      const int64_t next = lidx[p];
      if (mark[next] == epoch) continue;
      stack_pos[head] = p + 1;
      stack_node[++head] = next;
      done = 0;
      break;
    }
    if (done) {
      --head;
      out[--top] = node;
    }
  }
  return top;
}

static bucle_rt_status lu_factor(bucle_rt_workspace* ws,
                                 BucharDirectFactor* factor,
                                 const BucharDirectAnalysis* analysis,
                                 const double* values) {
  const int64_t n = analysis->rows;
  const int64_t nnz = analysis->nnz;
  if (n != analysis->cols)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  if (!analysis->cscptr || !analysis->column_order)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  /* Fill is not known before the factorization runs, and under partial pivoting
   * it cannot be: the pivots depend on the values. So L and U start at a guess
   * and grow. `bucle_rt_ws_grow` keeps them inside the workspace, so a growth
   * failure is still one sticky flag and one abort, and a partially built factor
   * is freed exactly once by the same path that frees a failed allocation. */
  int64_t capacity = nnz > 0 ? nnz : 1;
  if (capacity < n) capacity = n;

  int64_t* lptr = (int64_t*)bucle_rt_ws_result(ws, n + 1, sizeof(int64_t));
  int64_t* uptr = (int64_t*)bucle_rt_ws_result(ws, n + 1, sizeof(int64_t));
  int64_t* row_perm = (int64_t*)bucle_rt_ws_result(ws, n, sizeof(int64_t));
  int64_t* row_perm_inv = (int64_t*)bucle_rt_ws_result(ws, n, sizeof(int64_t));
  int64_t* column_order = (int64_t*)bucle_rt_ws_result(ws, n, sizeof(int64_t));
  int64_t* lidx = (int64_t*)bucle_rt_ws_result(ws, capacity, sizeof(int64_t));
  double*  lval = (double*)bucle_rt_ws_result(ws, capacity, sizeof(double));
  int64_t* uidx = (int64_t*)bucle_rt_ws_result(ws, capacity, sizeof(int64_t));
  double*  uval = (double*)bucle_rt_ws_result(ws, capacity, sizeof(double));

  /* The sparse accumulator: one dense numeric workspace, one epoch-marked
   * visited array, and one integer block sliced into the reach output and the
   * two depth-first search stacks. Only touched positions are written and
   * cleared, which is the other half of the linear-in-arithmetic property. */
  int64_t block_count = 0;
  if (!buchar_checked_product(3, n, &block_count))
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  double*  x = (double*)bucle_rt_ws_scratch(ws, n, sizeof(double));
  int64_t* mark = (int64_t*)bucle_rt_ws_scratch(ws, n, sizeof(int64_t));
  int64_t* block =
      (int64_t*)bucle_rt_ws_scratch(ws, block_count, sizeof(int64_t));
  double*  cscval = (double*)bucle_rt_ws_scratch(ws, nnz, sizeof(double));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);

  int64_t* reach = block;
  int64_t* stack_node = block + n;
  int64_t* stack_pos = block + 2 * n;

  const int64_t* cscptr = analysis->cscptr;
  const int64_t* cscidx = analysis->cscidx;
  /* Refactorization is a value scatter through the position map built once in
   * structural analysis - never a second conversion. */
  for (int64_t at = 0; at < nnz; ++at)
    cscval[analysis->csr_to_csc[at]] = values[at];

  for (int64_t i = 0; i < n; ++i) {
    x[i] = 0.0;
    mark[i] = -1;
    row_perm_inv[i] = -1;
    row_perm[i] = i;
    column_order[i] = analysis->column_order[i];
  }

  int64_t lnz = 0;
  int64_t unz = 0;
  for (int64_t k = 0; k < n; ++k) {
    lptr[k] = lnz;
    uptr[k] = unz;

    /* One column can add at most n entries to each of L and U. Testing for the
     * whole worst case once per column costs one comparison and removes every
     * bounds test from the inner loops.
     *
     * A single doubling always suffices and the loop this replaced was a latent
     * hang: `lnz <= capacity` holds on entry (the previous pass guaranteed
     * capacity >= lnz + n before writing at most n entries), so
     * 2 * capacity + n >= capacity + n >= lnz + n. The old `while` form would
     * have spun forever once 2 * grown + n overflowed to a negative, because a
     * negative capacity satisfies its own loop condition. */
    if (lnz + n > capacity || unz + n > capacity) {
      if (capacity > (INT64_MAX - n) / 2)
        return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);
      const int64_t grown = 2 * capacity + n;
      lidx = (int64_t*)bucle_rt_ws_grow(ws, lidx, grown, sizeof(int64_t));
      lval = (double*)bucle_rt_ws_grow(ws, lval, grown, sizeof(double));
      uidx = (int64_t*)bucle_rt_ws_grow(ws, uidx, grown, sizeof(int64_t));
      uval = (double*)bucle_rt_ws_grow(ws, uval, grown, sizeof(double));
      if (bucle_rt_ws_failed(ws))
        return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);
      capacity = grown;
    }

    const int64_t column = column_order[k];

    /* The reach of column k's nonzeros in L, in topological order. */
    int64_t top = n;
    for (int64_t p = cscptr[column]; p < cscptr[column + 1]; ++p) {
      const int64_t row = cscidx[p];
      if (mark[row] != k)
        top = gp_reach_dfs(row, lptr, lidx, row_perm_inv, mark, k,
                           stack_node, stack_pos, reach, top);
    }

    /* Scatter the input column into the accumulator, over the reach alone. */
    for (int64_t p = top; p < n; ++p) x[reach[p]] = 0.0;
    for (int64_t p = cscptr[column]; p < cscptr[column + 1]; ++p)
      x[cscidx[p]] = cscval[p];

    /* Sparse triangular solve x = L \ x, visiting only the reach and only the
     * already-built columns of L, in the order the search produced. */
    for (int64_t p = top; p < n; ++p) {
      const int64_t row = reach[p];
      const int64_t solved = row_perm_inv[row];
      if (solved < 0) continue;               /* column not yet in L */
      const double value = x[row];
      for (int64_t q = lptr[solved] + 1; q < lptr[solved + 1]; ++q)
        x[lidx[q]] -= lval[q] * value;
    }

    /* Threshold partial pivoting. Every reached row already pivotal is a U
     * entry; every one not yet pivotal is a pivot candidate. */
    int64_t pivot_row = -1;
    double best = -1.0;
    for (int64_t p = top; p < n; ++p) {
      const int64_t row = reach[p];
      if (row_perm_inv[row] >= 0) continue;
      const double magnitude = bucle_rt_abs_f64(x[row]);
      if (magnitude > best) {
        best = magnitude;
        pivot_row = row;
      }
    }
    /* Report the MATRIX column, not the factor column. `k` is a position in an
     * ordering this backend chose and the caller has never seen, so naming it
     * would be a diagnostic about our own bookkeeping. */
    if (pivot_row < 0 || !(best > 0.0))
      return bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, column);
    /* Prefer the diagonal when it is within tolerance of the largest candidate:
     * at tolerance 1 that is exact partial pivoting, and the test is what a
     * later threshold policy would relax to trade stability for fill. */
    if (row_perm_inv[column] < 0
        && bucle_rt_abs_f64(x[column]) >= best * BUCHAR_GP_PIVOT_TOLERANCE)
      pivot_row = column;

    const double pivot = x[pivot_row];

    for (int64_t p = top; p < n; ++p) {
      const int64_t row = reach[p];
      if (row_perm_inv[row] >= 0) {
        uidx[unz] = row_perm_inv[row];
        uval[unz] = x[row];
        ++unz;
      }
    }
    /* U's diagonal is written last in the column, and every reader below relies
     * on finding it at uptr[k+1]-1. */
    uidx[unz] = k;
    uval[unz] = pivot;
    ++unz;

    row_perm_inv[pivot_row] = k;
    row_perm[k] = pivot_row;

    /* L's unit diagonal is stored explicitly and first, which lets the solve
     * and the search below index a column without a special case. */
    lidx[lnz] = pivot_row;
    lval[lnz] = 1.0;
    ++lnz;
    for (int64_t p = top; p < n; ++p) {
      const int64_t row = reach[p];
      if (row_perm_inv[row] < 0) {
        lidx[lnz] = row;
        lval[lnz] = x[row] / pivot;
        ++lnz;
      }
      x[row] = 0.0;
    }
  }
  lptr[n] = lnz;
  uptr[n] = unz;

  /* L carried original row indices while it was being built, because that is
   * what the search needed. Now that every row is pivotal, rewrite it once into
   * factor numbering so the solve is an ordinary triangular sweep. */
  for (int64_t p = 0; p < lnz; ++p) lidx[p] = row_perm_inv[lidx[p]];

  factor->lptr = lptr;
  factor->lidx = lidx;
  factor->lval = lval;
  factor->uptr = uptr;
  factor->uidx = uidx;
  factor->uval = uval;
  factor->row_perm = row_perm;
  factor->row_perm_inv = row_perm_inv;
  factor->column_order = column_order;
  return bucle_rt_status_ok();
}

/* P A Q = L U, so x = Q (U \ (L \ (P b))). */
static bucle_rt_status lu_solve(bucle_rt_workspace* ws,
                                const BucharDirectFactor* factor,
                                double* work, int64_t rhs_count) {
  const int64_t n = factor->rows;
  double* column = (double*)bucle_rt_ws_scratch(ws, n, sizeof(double));
  double* permuted = (double*)bucle_rt_ws_scratch(ws, n, sizeof(double));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);

  const int64_t* lptr = factor->lptr;
  const int64_t* lidx = factor->lidx;
  const double*  lval = factor->lval;
  const int64_t* uptr = factor->uptr;
  const int64_t* uidx = factor->uidx;
  const double*  uval = factor->uval;

  for (int64_t rhs = 0; rhs < rhs_count; ++rhs) {
    for (int64_t i = 0; i < n; ++i) column[i] = work[i * rhs_count + rhs];
    /* P b */
    for (int64_t i = 0; i < n; ++i) permuted[factor->row_perm_inv[i]] = column[i];
    /* L y = P b, L unit-lower in CSC with its diagonal stored first. */
    for (int64_t j = 0; j < n; ++j) {
      const double value = permuted[j] / lval[lptr[j]];
      permuted[j] = value;
      for (int64_t p = lptr[j] + 1; p < lptr[j + 1]; ++p)
        permuted[lidx[p]] -= lval[p] * value;
    }
    /* U z = y, U in CSC with its diagonal stored last. */
    for (int64_t j = n; j-- > 0;) {
      const double value = permuted[j] / uval[uptr[j + 1] - 1];
      permuted[j] = value;
      for (int64_t p = uptr[j]; p < uptr[j + 1] - 1; ++p)
        permuted[uidx[p]] -= uval[p] * value;
    }
    /* x = Q z */
    for (int64_t j = 0; j < n; ++j)
      work[factor->column_order[j] * rhs_count + rhs] = permuted[j];
  }
  return bucle_rt_status_ok();
}

/* This backend is the LU alone. `dfc_llt` and `dfc_ldlt` are the sparse
 * Cholesky beside it, and `dfc_qr` is nobody's in this campaign - PARDISO has no
 * sparse QR either, so least squares stays dense and says so. */
static int lu_supports(int32_t factor_class) {
  return factor_class == BUCHAR_DIRECT_LU;
}

static const BucharDirectBackend kBucharDirectLuBackend = {
  lu_analyze, lu_factor, lu_solve, lu_supports,
  /* BUCHAR/7-2D's release hooks. Null here, and that is the built-in
   * backends' whole answer to them: every buffer this backend owns is a
   * plain block on the payload, which the dispatcher frees. */
  0, 0
};

/* The fragment's one exported symbol, and the key the fragment mechanism
 * selects on. */
void* buchar_direct_lu_backend(void) {
  return (void*)&kBucharDirectLuBackend;
}
