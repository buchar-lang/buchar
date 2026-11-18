/* =============================================
 * File: languages\buchar\lowering\runtime\buchar_direct_structure_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR language implementation
 *
 * Derivation: original. The ordering is reverse Cuthill-McKee from its
 * published description (Cuthill and McKee, 1969); no other implementation
 * was a source.
 *
 * BUCHAR/7-2C  - structural analysis for the native sparse solvers.
 * BUCHAR/7-2C2 - lifted out of the LU when a second native backend arrived.
 *
 * Structural analysis is the concept document's name for what the literature
 * calls symbolic factorization, because `symbolic` already means the Symbolic VM
 * in this language.
 *
 * What lives here is the part BOTH native backends need and neither owns: the
 * private column-oriented pattern of the caller's CSR, the CSR-entry to
 * CSC-entry position map that turns a refactorization into a value scatter
 * instead of a second conversion, and the fill-reducing ordering. The LU's
 * depth-first reach and the Cholesky's elimination tree are each built on top of
 * this, in their own fragments, from their own mathematics.
 *
 * It is a fragment of its own rather than three functions in the dispatcher on
 * DG-RT-B's rule: a program that asks for the dense reference by name links no
 * ordering pass to say so.
 *
 * Everything here is a property of the PATTERN alone, which is what makes the
 * analysis reusable across a change of values - and equally why the value-
 * dependent parts of a factorization (the LU's row permutation and realized L/U
 * patterns) are not here and cannot be.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_status.h"
#include "bucle_rt_workspace.h"
#include "buchar_rt_shared.h"
#include "buchar_rt_abi.h"

#include <stdint.h>

/* CSR to a private CSC of the same matrix, plus the entry-position map.
 *
 * A counting sort, so linear. Rows are visited in increasing order and each
 * column therefore receives its row indices already ascending - which the LU's
 * search does not require, but which the Cholesky's structural symmetry test
 * does: it compares row r's column list against column r's row list position by
 * position, and that is only a comparison if both are sorted. */
static void structure_build_csc(const int64_t* rowptr, const int64_t* colidx,
                                int64_t rows, int64_t cols, int64_t nnz,
                                int64_t* cscptr, int64_t* cscidx,
                                int64_t* csr_to_csc, int64_t* next) {
  for (int64_t col = 0; col <= cols; ++col) cscptr[col] = 0;
  for (int64_t at = 0; at < nnz; ++at) ++cscptr[colidx[at] + 1];
  for (int64_t col = 0; col < cols; ++col) cscptr[col + 1] += cscptr[col];
  for (int64_t col = 0; col < cols; ++col) next[col] = cscptr[col];
  for (int64_t row = 0; row < rows; ++row)
    for (int64_t at = rowptr[row]; at < rowptr[row + 1]; ++at) {
      const int64_t position = next[colidx[at]]++;
      cscidx[position] = row;
      csr_to_csc[at] = position;
    }
}

/* Reverse Cuthill-McKee over the symmetric pattern of A, without materialising
 * it: a node's neighbours are its CSR row and its CSC column together.
 *
 * Deliberately a placeholder, and deliberately not apologised for. RCM reduces
 * profile rather than fill, which on the mesh-shaped matrices this language is
 * aimed at is a real if modest win, and it is a breadth-first search rather than
 * a quotient-graph elimination. A genuine fill-reducing ordering (AMD, or COLAMD
 * for the unsymmetric case) is the largest remaining quality lever here and is a
 * named follow-up. It can be swapped in without touching anything else, because
 * the ordering is chosen inside structural analysis and is invisible at the API
 * - which is the property that makes deferring it safe rather than merely
 * convenient.
 *
 * It serves the Cholesky better than it serves the LU, and that is not an
 * accident: a symmetric permutation that reduces profile bounds the fill of a
 * band Cholesky directly, while the LU applies it to columns only. */
static void structure_order_rcm(const int64_t* rowptr, const int64_t* colidx,
                                const int64_t* cscptr, const int64_t* cscidx,
                                int64_t n, int64_t* order, int64_t* order_inv,
                                int64_t* degree, int64_t* queue) {
  for (int64_t i = 0; i < n; ++i) {
    degree[i] = (rowptr[i + 1] - rowptr[i]) + (cscptr[i + 1] - cscptr[i]);
    order_inv[i] = -1;
  }

  int64_t placed = 0;
  while (placed < n) {
    /* Each connected component starts at a minimum-degree unvisited node. */
    int64_t root = -1;
    for (int64_t i = 0; i < n; ++i)
      if (order_inv[i] < 0 && (root < 0 || degree[i] < degree[root])) root = i;
    if (root < 0) break;

    int64_t head = placed;
    int64_t tail = placed;
    queue[tail++] = root;
    order_inv[root] = 0;
    while (head < tail) {
      const int64_t node = queue[head++];
      const int64_t first = tail;
      for (int64_t at = rowptr[node]; at < rowptr[node + 1]; ++at) {
        const int64_t next = colidx[at];
        if (order_inv[next] < 0) { order_inv[next] = 0; queue[tail++] = next; }
      }
      for (int64_t at = cscptr[node]; at < cscptr[node + 1]; ++at) {
        const int64_t next = cscidx[at];
        if (order_inv[next] < 0) { order_inv[next] = 0; queue[tail++] = next; }
      }
      /* Insertion sort this level by ascending degree. A level is short, and
       * the sort is what makes the result Cuthill-McKee rather than plain BFS. */
      for (int64_t i = first + 1; i < tail; ++i) {
        const int64_t value = queue[i];
        int64_t j = i;
        while (j > first && degree[queue[j - 1]] > degree[value]) {
          queue[j] = queue[j - 1];
          --j;
        }
        queue[j] = value;
      }
    }
    placed = tail;
  }

  /* Reversing the Cuthill-McKee sequence is what reduces the profile. */
  for (int64_t k = 0; k < n; ++k) order[k] = queue[n - 1 - k];
  for (int64_t k = 0; k < n; ++k) order_inv[order[k]] = k;
}

/* The whole of the shared analysis, in one call.
 *
 * `analysis` is the dispatcher's staged resource: its extents and its copied
 * CSR pattern are filled, and the five buffers below are not. Every one is a
 * ws_result, so a failure anywhere leaves the caller's workspace to free the lot
 * on one abort and the staged resource never becomes a live ARC object.
 *
 * Declared through buchar_rt_abi.h with void* parameters for the reason the ARC
 * destructors are: an inter-fragment symbol is described in buchar_abi.json, the
 * generated header spells a described pointer `void*`, and a cast at one call
 * site is cheaper than teaching the description a language-private struct name. */
bucle_rt_status buchar_direct_structure_pattern(void* workspace,
                                                void* analysis_handle) {
  bucle_rt_workspace* ws = (bucle_rt_workspace*)workspace;
  BucharDirectAnalysis* analysis = (BucharDirectAnalysis*)analysis_handle;

  const int64_t rows = analysis->rows;
  const int64_t cols = analysis->cols;
  const int64_t nnz = analysis->nnz;
  if (rows != cols) return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  int64_t* cscptr = (int64_t*)bucle_rt_ws_result(ws, cols + 1, sizeof(int64_t));
  int64_t* cscidx = (int64_t*)bucle_rt_ws_result(ws, nnz, sizeof(int64_t));
  int64_t* csr_to_csc = (int64_t*)bucle_rt_ws_result(ws, nnz, sizeof(int64_t));
  int64_t* order = (int64_t*)bucle_rt_ws_result(ws, cols, sizeof(int64_t));
  int64_t* order_inv = (int64_t*)bucle_rt_ws_result(ws, cols, sizeof(int64_t));

  /* One scratch block sliced in two rather than two blocks. The workspace holds
   * sixteen slots and a Cholesky analysis wants ten of them for results, so the
   * shared pass spends one. */
  int64_t scratch_count = 0;
  if (!buchar_checked_product(2, cols, &scratch_count))
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  int64_t* scratch =
      (int64_t*)bucle_rt_ws_scratch(ws, scratch_count, sizeof(int64_t));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);

  int64_t* degree = scratch;
  int64_t* queue = scratch + cols;

  structure_build_csc(analysis->rowptr, analysis->colidx, rows, cols, nnz,
                      cscptr, cscidx, csr_to_csc, degree);
  structure_order_rcm(analysis->rowptr, analysis->colidx, cscptr, cscidx, cols,
                      order, order_inv, degree, queue);

  analysis->cscptr = cscptr;
  analysis->cscidx = cscidx;
  analysis->csr_to_csc = csr_to_csc;
  analysis->column_order = order;
  analysis->column_order_inv = order_inv;
  return bucle_rt_status_ok();
}
