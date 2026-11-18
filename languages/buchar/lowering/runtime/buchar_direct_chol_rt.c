/* =============================================
 * File: languages\buchar\lowering\runtime\buchar_direct_chol_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR language implementation
 *
 * Derivation: original. Up-looking Cholesky and LDL', the elimination tree
 * and its row patterns, rewritten from their published descriptions (Davis
 * 2006; Davis, ACM TOMS Algorithm 849; Liu 1986) under DG-LICENCE-C, as the
 * comment below records; no implementation was a source.
 *
 * BUCHAR/7-2C2 - the native sparse Cholesky: LLT, and pivot-free LDLT.
 *
 * -- why this is a backend of its own rather than a factor class of the LU ----
 *
 * Because it takes no value-dependent pivots, and that single difference moves
 * the whole factorization from the numeric phase into the structural one.
 *
 * The LU cannot size its factor before building it: the fill depends on the
 * pivots and the pivots depend on the values, so its L and U grow during the
 * numeric pass and its row permutation belongs to the factor. Cholesky's fill
 * follows from the pattern alone. So the elimination tree and the column counts
 * of L are computed once in structural analysis, survive every change of values,
 * and the numeric pass fills a factor whose exact size was already known.
 *
 * Sharing a vtable entry would have meant one `analyze`, one `factor` and one
 * `solve` each opening with a three-way branch on the factor class, over two
 * algorithms with no line in common below the shared pattern. `supports` is the
 * discriminator the seam already has; using it costs one table entry.
 *
 * SPD systems are also where a sparse direct solver pays best - the
 * finite-element and Poisson-shaped workloads this language targets are mostly
 * symmetric - and the elimination tree and column counts are exactly what a
 * supernodal Generation 2 needs. This is on the path rather than beside it.
 *
 * -- the two algorithms, and where they come from ------------------------------
 *
 * Both are UP-LOOKING: row k of L is computed as a sparse triangular solve
 * against the columns of L already built, and the pattern of that row is the
 * reach of row k of A in the ELIMINATION TREE, which is a walk up parent
 * pointers rather than a graph search. That is what makes the up-looking form
 * the cheap one for the simplicial case: no depth-first search, no stack of
 * visited edges, one path per input entry.
 *
 * The two differ in three lines. LLT divides by L(i,i) and subtracts
 * L(k,i)^2 from the pivot; LDLT keeps L unit and divides by D(i), subtracting
 * L(k,i) * y(i). LLT rejects a non-positive pivot as NOT_POSITIVE_DEFINITE;
 * LDLT rejects only an exactly zero one, as SINGULAR.
 *
 * The method and the two structures it rests on are published results, and what
 * this file follows is their published DESCRIPTIONS:
 *
 *   - the up-looking simplicial factorization, and the argument that the row
 *     pattern is a reach in the elimination tree: T. A. Davis, *Direct Methods
 *     for Sparse Linear Systems*, SIAM, 2006, chapter 4;
 *   - the LDL' form of the same loop: T. A. Davis, "Algorithm 849: A concise
 *     sparse Cholesky factorization package", ACM TOMS 31(4), 2005;
 *   - the elimination tree and its path-compressed construction: J. W. H. Liu,
 *     "The role of elimination trees in sparse factorization", SIAM J. Matrix
 *     Anal. Appl. 11(1), 1990.
 *
 * Mathematics is not the protected part - expression is - so the shape of the
 * code carries more of this than the citation does. `chol_row_pattern` walks
 * each tree path twice rather than buffering it and reversing it, and needs no
 * buffer of its own; `chol_etree_root` is a plain union-find whose search and
 * link steps are written out separately; the visited test is an epoch
 * comparison against the row number; and the allocation and failure model is
 * this project's workspace-and-status discipline throughout.
 *
 * That shape is deliberate and the reason is worth recording rather than
 * hiding. An earlier revision of this header named two LGPL-2.1+ source
 * packages as though acknowledging them, no record survived of how that
 * revision had been written, and a licence grant cannot rest on a claim nobody
 * can check. The two routines the naming implicated were therefore rewritten
 * from the descriptions above. OTHER/LICENCE-3 carries the decision.
 *
 * -- what pivot-free means, stated rather than implied -------------------------
 *
 * LDLT here takes the diagonal in the order the ordering gave it. That is exact
 * for a positive definite matrix and for a diagonally dominant one, and it is
 * NOT a general symmetric-indefinite solver: a matrix needing a 2x2 block pivot
 * - [[0,1],[1,0]] is the smallest - reports SINGULAR at the column where the
 * zero pivot appears. The dense reference implements block-pivoted LDLT and
 * remains reachable by name for exactly that case. Choosing pivoting here would
 * make the fill value-dependent and would cost the property the previous
 * paragraph is built on; the spec's word for this backend is "pivot-free", and
 * this comment is where that word is cashed.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_status.h"
#include "bucle_rt_workspace.h"
#include "buchar_rt_shared.h"
#include "buchar_rt_abi.h"

#include <stdint.h>

/* The pattern of row k of L, in topological order, in `row[top..n-1]`.
 *
 * For each nonzero B(i,k) with i < k, walk up the elimination tree from i until
 * a node already reached in this row is met. Every node on that path is a
 * nonzero of row k, and the path read downwards from i is already an order in
 * which each column is finished before any column that depends on it, because
 * a node's parent is always the later of the two.
 *
 * So each path is walked TWICE and never buffered: once to measure it, which
 * reserves the block it will occupy, and once to fill that block front to back
 * while marking as it goes. The second walk needs no stopping test of its own -
 * it takes exactly the number of steps the first one counted - and nothing
 * marks between the two, so both see the same path. The cost is one extra
 * traversal of parent pointers that are already in cache; what it buys is that
 * the output is the only array this function touches.
 *
 * `mark[i] == k` is the epoch test - comparing against the row number instead of
 * clearing a boolean array per row is what keeps a row proportional to its own
 * length rather than to n.
 *
 * The `>= 0` guard in the measuring walk is insurance rather than logic. A
 * root's parent is -1, and the walk cannot reach one: k is an ancestor of every
 * i with B(i,k) nonzero, and k is marked first. The guard costs one predictable
 * branch and means a pattern that somehow disagreed with its own tree would
 * terminate rather than read off the front of the array. */
static int64_t chol_row_pattern(int64_t k, const int64_t* bptr,
                                const int64_t* bidx, const int64_t* parent,
                                int64_t* mark, int64_t* row, int64_t n) {
  int64_t top = n;
  mark[k] = k;
  for (int64_t p = bptr[k]; p < bptr[k + 1]; ++p) {
    const int64_t start = bidx[p];
    if (start >= k) continue;

    int64_t length = 0;
    for (int64_t i = start; i >= 0 && mark[i] != k; i = parent[i]) ++length;

    top -= length;
    int64_t at = top;
    for (int64_t i = start; length > 0; --length) {
      row[at++] = i;
      mark[i] = k;
      i = parent[i];
    }
  }
  return top;
}

/* The representative of the set node `i` belongs to: the highest node above it
 * whose parent in the elimination tree is not yet known.
 *
 * Two passes and no recursion. The first follows `ancestor` links to the end of
 * the chain; the second repoints every link on that chain straight at it, which
 * is full path compression and is what keeps the tree construction near-linear.
 * A node with `ancestor[i] < 0` is its own representative and both passes
 * degenerate to nothing, which is the common case. */
static int64_t chol_etree_root(int64_t i, int64_t* ancestor) {
  int64_t root = i;
  while (ancestor[root] >= 0) root = ancestor[root];
  for (int64_t node = i; ancestor[node] >= 0;) {
    const int64_t next = ancestor[node];
    ancestor[node] = root;
    node = next;
  }
  return root;
}

/* Structural analysis.
 *
 * Five steps, and the workspace budget is what shapes them: ten result blocks
 * and two scratch blocks out of the sixteen a workspace tracks, which is why the
 * four O(n) integer arrays this pass needs are one block sliced in four rather
 * than four blocks.
 *
 * 1. the shared pattern pass - private CSC, position map, ordering;
 * 2. the structural symmetry test;
 * 3. B = P A P^T, upper triangle, in CSC with a reserved diagonal;
 * 4. the elimination tree of B;
 * 5. the column counts of L, and from them L's column pointers. */
static bucle_rt_status chol_analyze(bucle_rt_workspace* ws,
                                    BucharDirectAnalysis* analysis) {
  const int64_t n = analysis->rows;
  const int64_t nnz = analysis->nnz;
  if (n != analysis->cols)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  if (nnz > INT64_MAX - n)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  bucle_rt_status status = buchar_direct_structure_pattern(ws, analysis);
  if (status.category != BUCLE_RT_STATUS_OK) return status;

  const int64_t* rowptr = analysis->rowptr;
  const int64_t* colidx = analysis->colidx;
  const int64_t* cscptr = analysis->cscptr;
  const int64_t* cscidx = analysis->cscidx;
  const int64_t* qinv = analysis->column_order_inv;

  /* Structural symmetry, in one linear pass and without a search.
   *
   * Row r of the CSR is sorted ascending by column, and the shared pass builds
   * each CSC column by scanning rows in ascending order, so column r of the CSC
   * is sorted ascending by row. Two sorted lists of the same length are equal
   * exactly when they agree position by position - so the test that would
   * otherwise be a binary search per entry is a comparison per entry.
   *
   * It belongs here rather than in the numeric pass because it is a property of
   * the pattern, and a caller who passes a structurally unsymmetric matrix to a
   * Cholesky has made a mistake this analysis can name once instead of on every
   * refactorization. */
  for (int64_t r = 0; r < n; ++r) {
    const int64_t length = rowptr[r + 1] - rowptr[r];
    if (length != cscptr[r + 1] - cscptr[r])
      return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, r);
    for (int64_t t = 0; t < length; ++t)
      if (colidx[rowptr[r] + t] != cscidx[cscptr[r] + t])
        return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, r);
  }

  int64_t* bptr = (int64_t*)bucle_rt_ws_result(ws, n + 1, sizeof(int64_t));
  int64_t* bmap = (int64_t*)bucle_rt_ws_result(ws, nnz, sizeof(int64_t));
  int64_t* parent = (int64_t*)bucle_rt_ws_result(ws, n, sizeof(int64_t));
  int64_t* lptr = (int64_t*)bucle_rt_ws_result(ws, n + 1, sizeof(int64_t));

  int64_t block_count = 0;
  if (!buchar_checked_product(4, n, &block_count))
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  int64_t* block =
      (int64_t*)bucle_rt_ws_scratch(ws, block_count, sizeof(int64_t));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);

  int64_t* mark = block;
  int64_t* row = block + n;
  int64_t* next = block + 2 * n;
  int64_t* ancestor = block + 3 * n;

  /* B(i,j) = A(Q[i],Q[j]). Only the upper triangle is stored, and each column
   * reserves its diagonal slot LAST whether or not A holds that entry - so a
   * structurally absent diagonal is a zero pivot the factorization reports,
   * rather than a position the numeric pass would have to test for. */
  for (int64_t j = 0; j < n; ++j) next[j] = 0;
  for (int64_t r = 0; r < n; ++r) {
    const int64_t i = qinv[r];
    for (int64_t at = rowptr[r]; at < rowptr[r + 1]; ++at)
      if (i < qinv[colidx[at]]) ++next[qinv[colidx[at]]];
  }
  bptr[0] = 0;
  for (int64_t j = 0; j < n; ++j) bptr[j + 1] = bptr[j] + next[j] + 1;
  const int64_t bnz = bptr[n];

  int64_t* bidx = (int64_t*)bucle_rt_ws_result(ws, bnz, sizeof(int64_t));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);

  for (int64_t j = 0; j < n; ++j) next[j] = bptr[j];
  for (int64_t r = 0; r < n; ++r) {
    const int64_t i = qinv[r];
    for (int64_t at = rowptr[r]; at < rowptr[r + 1]; ++at) {
      const int64_t j = qinv[colidx[at]];
      if (i < j) {
        const int64_t p = next[j]++;
        bidx[p] = i;
        bmap[at] = p;
      } else if (i == j) {
        bmap[at] = bptr[j + 1] - 1;      /* the reserved diagonal slot */
      } else {
        bmap[at] = -1;                   /* strict lower: read via its mirror */
      }
    }
  }
  for (int64_t j = 0; j < n; ++j) bidx[bptr[j + 1] - 1] = j;

  /* The elimination tree of B. `parent[i]` is the smallest k > i with L(k,i)
   * nonzero, and the loop is the union-find the published description states it
   * as: each already-processed node belongs to a set whose representative is
   * the highest node above it whose parent is not yet known, `chol_etree_root`
   * finds that representative, and an entry B(i,k) links the representative of
   * i under k. Path compression in the search is what makes the total work over
   * the whole loop near-linear rather than a path per entry.
   *
   * `ancestor` is a fourth slice of the same block rather than a reuse of
   * `mark`, so that the set structure and the epoch marking below are separate
   * things with separate names. One extra O(n) slice of a block already
   * allocated is the whole cost. */
  for (int64_t k = 0; k < n; ++k) {
    parent[k] = -1;
    ancestor[k] = -1;
    for (int64_t p = bptr[k]; p < bptr[k + 1]; ++p) {
      const int64_t i = bidx[p];
      if (i >= k) continue;
      const int64_t root = chol_etree_root(i, ancestor);
      if (root == k) continue;          /* already linked under k this column */
      parent[root] = k;
      ancestor[root] = k;
    }
  }

  /* The column counts of L, by running the same reach the numeric pass will run
   * and tallying where each entry lands. Not the near-linear column-count
   * algorithm with its skeleton matrix and leaf detection: this is O(|L|)
   * rather than O(|A| log n), and it is the identical code path the numeric
   * pass takes, so the count and the fill cannot disagree. A pattern of this
   * size is analysed once and factored many times, which is what makes that
   * trade the right one here and would make it the wrong one in a package
   * analysed per solve. */
  for (int64_t j = 0; j < n; ++j) {
    mark[j] = -1;
    next[j] = 1;                         /* L's own diagonal, always stored */
  }
  for (int64_t k = 0; k < n; ++k) {
    const int64_t top = chol_row_pattern(k, bptr, bidx, parent, mark, row, n);
    for (int64_t p = top; p < n; ++p) ++next[row[p]];
  }
  lptr[0] = 0;
  for (int64_t j = 0; j < n; ++j) {
    if (lptr[j] > INT64_MAX - next[j])
      return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);
    lptr[j + 1] = lptr[j] + next[j];
  }

  analysis->chol_bptr = bptr;
  analysis->chol_bidx = bidx;
  analysis->chol_bmap = bmap;
  analysis->chol_parent = parent;
  analysis->chol_lptr = lptr;
  return bucle_rt_status_ok();
}

static bucle_rt_status chol_factor(bucle_rt_workspace* ws,
                                   BucharDirectFactor* factor,
                                   const BucharDirectAnalysis* analysis,
                                   const double* values) {
  const int64_t n = analysis->rows;
  const int64_t nnz = analysis->nnz;
  const int is_llt = analysis->factor_class == BUCHAR_DIRECT_LLT;
  if (n != analysis->cols || !analysis->chol_bptr || !analysis->chol_lptr)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  const int64_t* bptr = analysis->chol_bptr;
  const int64_t* bidx = analysis->chol_bidx;
  const int64_t* bmap = analysis->chol_bmap;
  const int64_t* parent = analysis->chol_parent;
  const int64_t bnz = bptr[n];
  const int64_t lnz = analysis->chol_lptr[n];

  int64_t* lptr = (int64_t*)bucle_rt_ws_result(ws, n + 1, sizeof(int64_t));
  int64_t* lidx = (int64_t*)bucle_rt_ws_result(ws, lnz, sizeof(int64_t));
  double*  lval = (double*)bucle_rt_ws_result(ws, lnz, sizeof(double));
  int64_t* column_order = (int64_t*)bucle_rt_ws_result(ws, n, sizeof(int64_t));
  double*  diagonal = is_llt
      ? 0 : (double*)bucle_rt_ws_result(ws, n, sizeof(double));

  int64_t block_count = 0;
  if (!buchar_checked_product(3, n, &block_count))
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  double*  x = (double*)bucle_rt_ws_scratch(ws, n, sizeof(double));
  double*  bval = (double*)bucle_rt_ws_scratch(ws, bnz, sizeof(double));
  int64_t* block =
      (int64_t*)bucle_rt_ws_scratch(ws, block_count, sizeof(int64_t));
  int64_t* csc_to_csr = (int64_t*)bucle_rt_ws_scratch(ws, nnz, sizeof(int64_t));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);

  int64_t* mark = block;
  int64_t* row = block + n;
  int64_t* fill = block + 2 * n;         /* next free slot per column of L */

  /* Numeric symmetry, against the same two sorted lists structural analysis
   * compared for shape. The dense reference refuses an unsymmetric matrix for
   * LLT and LDLT, and a backend that silently read one triangle instead would
   * make the two disagree on an input rather than on an algorithm.
   *
   * Inverting the CSR-to-CSC position map is what makes it a linear pass: the
   * CSC entry at cscptr[r] + t is A(c, r), and its value lives at CSR index
   * csc_to_csr[cscptr[r] + t]. */
  for (int64_t at = 0; at < nnz; ++at)
    csc_to_csr[analysis->csr_to_csc[at]] = at;
  for (int64_t r = 0; r < n; ++r) {
    const int64_t length = analysis->rowptr[r + 1] - analysis->rowptr[r];
    for (int64_t t = 0; t < length; ++t)
      if (values[analysis->rowptr[r] + t]
          != values[csc_to_csr[analysis->cscptr[r] + t]])
        return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, r);
  }

  /* Refactorization is a value scatter through the position map built once in
   * structural analysis. The zeroing is what gives a structurally absent
   * diagonal the zero it needs; the strict lower triangle maps to -1 and is
   * dropped, its values having just been proved equal to their mirrors. */
  for (int64_t p = 0; p < bnz; ++p) bval[p] = 0.0;
  for (int64_t at = 0; at < nnz; ++at) {
    const int64_t p = bmap[at];
    if (p >= 0) bval[p] = values[at];
  }

  for (int64_t i = 0; i < n; ++i) {
    x[i] = 0.0;
    mark[i] = -1;
    column_order[i] = analysis->column_order[i];
  }
  for (int64_t j = 0; j <= n; ++j) lptr[j] = analysis->chol_lptr[j];

  /* The diagonal index of every column is placed first and up front, so the
   * solve and the update loops below index a column without a special case. LLT
   * writes its value at the end of its own row; LDLT's is the unit it stays. */
  for (int64_t j = 0; j < n; ++j) {
    lidx[lptr[j]] = j;
    lval[lptr[j]] = is_llt ? 0.0 : 1.0;
    fill[j] = lptr[j] + 1;
  }

  for (int64_t k = 0; k < n; ++k) {
    const int64_t top = chol_row_pattern(k, bptr, bidx, parent, mark, row, n);

    /* x is zero on entry and is left zero on exit: every position this row
     * touches is in the reach, and the loop below clears each as it consumes
     * it. That is the invariant that makes the accumulator cost a row rather
     * than n. */
    for (int64_t p = bptr[k]; p < bptr[k + 1]; ++p) x[bidx[p]] = bval[p];
    double pivot = x[k];
    x[k] = 0.0;

    for (int64_t p = top; p < n; ++p) {
      const int64_t i = row[p];
      const double y = x[i];
      x[i] = 0.0;
      double lki;
      if (is_llt) {
        lki = y / lval[lptr[i]];
        for (int64_t q = lptr[i] + 1; q < fill[i]; ++q)
          x[lidx[q]] -= lval[q] * lki;
        pivot -= lki * lki;
      } else {
        for (int64_t q = lptr[i] + 1; q < fill[i]; ++q)
          x[lidx[q]] -= lval[q] * y;
        lki = y / diagonal[i];
        pivot -= lki * y;
      }
      lidx[fill[i]] = k;
      lval[fill[i]] = lki;
      ++fill[i];
    }

    /* Report the MATRIX column, not the factor column. `k` is a position in an
     * ordering this backend chose and the caller has never seen. */
    if (is_llt) {
      if (!(pivot > 0.0))
        return bucle_rt_status_at(BUCLE_RT_STATUS_NOT_POSITIVE_DEFINITE,
                                  column_order[k]);
      lval[lptr[k]] = bucle_rt_sqrt(pivot);
    } else {
      if (pivot == 0.0)
        return bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, column_order[k]);
      diagonal[k] = pivot;
    }
  }

  factor->lptr = lptr;
  factor->lidx = lidx;
  factor->lval = lval;
  factor->column_order = column_order;
  factor->chol_diag = diagonal;
  return bucle_rt_status_ok();
}

/* P A P^T = L L^T (or L D L^T), so x = P^T (L^T \ (D \ (L \ (P b)))).
 *
 * The permutation is symmetric - which is what pivot-free buys - so one scratch
 * column suffices: the whole right-hand side is read out of `work` before any of
 * the solution is written back. */
static bucle_rt_status chol_solve(bucle_rt_workspace* ws,
                                  const BucharDirectFactor* factor,
                                  double* work, int64_t rhs_count) {
  const int64_t n = factor->rows;
  const int is_llt = factor->factor_class == BUCHAR_DIRECT_LLT;
  double* y = (double*)bucle_rt_ws_scratch(ws, n, sizeof(double));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);

  const int64_t* lptr = factor->lptr;
  const int64_t* lidx = factor->lidx;
  const double*  lval = factor->lval;
  const int64_t* order = factor->column_order;

  for (int64_t rhs = 0; rhs < rhs_count; ++rhs) {
    for (int64_t k = 0; k < n; ++k) y[k] = work[order[k] * rhs_count + rhs];

    /* L z = P b, L lower in CSC with its diagonal stored first. */
    for (int64_t j = 0; j < n; ++j) {
      const double value = is_llt ? y[j] / lval[lptr[j]] : y[j];
      y[j] = value;
      for (int64_t p = lptr[j] + 1; p < lptr[j + 1]; ++p)
        y[lidx[p]] -= lval[p] * value;
    }

    if (!is_llt)
      for (int64_t j = 0; j < n; ++j) y[j] /= factor->chol_diag[j];

    /* L^T y = z, a column of L^T being a column of L read the other way. */
    for (int64_t j = n; j-- > 0;) {
      double value = y[j];
      for (int64_t p = lptr[j] + 1; p < lptr[j + 1]; ++p)
        value -= lval[p] * y[lidx[p]];
      y[j] = is_llt ? value / lval[lptr[j]] : value;
    }

    for (int64_t k = 0; k < n; ++k) work[order[k] * rhs_count + rhs] = y[k];
  }
  return bucle_rt_status_ok();
}

static int chol_supports(int32_t factor_class) {
  return factor_class == BUCHAR_DIRECT_LLT
      || factor_class == BUCHAR_DIRECT_LDLT;
}

static const BucharDirectBackend kBucharDirectCholBackend = {
  chol_analyze, chol_factor, chol_solve, chol_supports,
  /* BUCHAR/7-2D's release hooks. Null here, and that is the built-in
   * backends' whole answer to them: every buffer this backend owns is a
   * plain block on the payload, which the dispatcher frees. */
  0, 0
};

/* The fragment's one exported symbol, and the key the fragment mechanism
 * selects on. */
void* buchar_direct_chol_backend(void) {
  return (void*)&kBucharDirectCholBackend;
}
