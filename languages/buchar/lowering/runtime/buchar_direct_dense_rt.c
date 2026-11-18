/* =============================================
 * File: languages\buchar\lowering\runtime\buchar_direct_dense_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR language implementation
 *
 * Derivation: original. The dense LU with partial pivoting, block-pivoted
 * LDLT and QR from their textbook descriptions, written over this runtime's
 * own storage; no other implementation was a source.
 *
 * BUCHAR/7-2B2's dense reference backend, unchanged in its arithmetic and moved
 * into a fragment of its own by BUCHAR/7-2C2.
 *
 * Its role narrowed rather than ended when the native solvers arrived. It is
 * the differential oracle they are checked against at small sizes - a
 * right-looking dense elimination against a left-looking sparse one, so
 * agreement is evidence rather than a tautology; it is the declared
 * implementation of `dfc_qr`, which nothing in this campaign supplies sparsely
 * and PARDISO does not either; and it is an explicitly selected debugging
 * backend.
 *
 * It is never a fallback. Densifying a system the caller did not ask to densify
 * turns a packaging or policy mistake into an out-of-memory or a run that does
 * not end, which is the same failure the provider policy refuses from the other
 * direction.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_status.h"
#include "bucle_rt_workspace.h"
#include "buchar_rt_shared.h"
#include "buchar_rt_abi.h"

#include <stdint.h>

static void csr_to_dense(double* dense, const int64_t* rowptr,
                         const int64_t* colidx, const double* values,
                         int64_t rows, int64_t cols) {
  bucle_rt_zero(dense, (size_t)(rows * cols) * sizeof(double));
  for (int64_t row = 0; row < rows; ++row)
    for (int64_t at = rowptr[row]; at < rowptr[row + 1]; ++at)
      dense[row * cols + colidx[at]] = values[at];
}

static bucle_rt_status factor_llt(double* a, int64_t n) {
  for (int64_t row = 0; row < n; ++row) {
    for (int64_t col = 0; col <= row; ++col) {
      double value = a[row * n + col];
      for (int64_t k = 0; k < col; ++k)
        value -= a[row * n + k] * a[col * n + k];
      if (row == col) {
        if (!(value > 0.0))
          return bucle_rt_status_at(
              BUCLE_RT_STATUS_NOT_POSITIVE_DEFINITE, row);
        a[row * n + col] = bucle_rt_sqrt(value);
      } else {
        a[row * n + col] = value / a[col * n + col];
      }
    }
    for (int64_t col = row + 1; col < n; ++col)
      a[row * n + col] = 0.0;
  }
  return bucle_rt_status_ok();
}

static void symmetric_swap(double* a, int64_t n, int64_t left,
                           int64_t right, int64_t* permutation) {
  if (left == right) return;
  for (int64_t col = 0; col < n; ++col) {
    const double value = a[left * n + col];
    a[left * n + col] = a[right * n + col];
    a[right * n + col] = value;
  }
  for (int64_t row = 0; row < n; ++row) {
    const double value = a[row * n + left];
    a[row * n + left] = a[row * n + right];
    a[row * n + right] = value;
  }
  const int64_t index = permutation[left];
  permutation[left] = permutation[right];
  permutation[right] = index;
}

/* Deterministic block LDLT. A negative encoded permutation entry marks the
 * first row of a 2x2 D block; the off-diagonal D value lives in the otherwise
 * unused upper-triangle slot a[k,k+1]. */
static bucle_rt_status factor_ldlt(double* a, double* diagonal,
                                   int64_t* permutation, int64_t n) {
  for (int64_t i = 0; i < n; ++i) permutation[i] = i;
  for (int64_t k = 0; k < n;) {
    int64_t diagonal_pivot = k;
    double diagonal_size = bucle_rt_abs_f64(a[k * n + k]);
    for (int64_t i = k + 1; i < n; ++i) {
      const double candidate = bucle_rt_abs_f64(a[i * n + i]);
      if (candidate > diagonal_size) {
        diagonal_pivot = i;
        diagonal_size = candidate;
      }
    }

    if (diagonal_size != 0.0) {
      symmetric_swap(a, n, k, diagonal_pivot, permutation);
      const double d = a[k * n + k];
      diagonal[k] = d;
      a[k * n + k] = 1.0;
      for (int64_t row = k + 1; row < n; ++row)
        a[row * n + k] /= d;
      for (int64_t row = k + 1; row < n; ++row)
        for (int64_t col = row; col < n; ++col) {
          const double value = a[col * n + row]
              - a[row * n + k] * d * a[col * n + k];
          a[col * n + row] = value;
          a[row * n + col] = value;
        }
      ++k;
      continue;
    }

    int64_t pivot_row = -1;
    int64_t pivot_col = -1;
    double off_diagonal_size = 0.0;
    for (int64_t row = k; row < n; ++row)
      for (int64_t col = row + 1; col < n; ++col) {
        const double candidate = bucle_rt_abs_f64(a[col * n + row]);
        if (candidate > off_diagonal_size) {
          pivot_row = row;
          pivot_col = col;
          off_diagonal_size = candidate;
        }
      }
    if (pivot_row < 0 || k + 1 >= n)
      return bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, k);

    symmetric_swap(a, n, k, pivot_row, permutation);
    if (pivot_col == k) pivot_col = pivot_row;
    symmetric_swap(a, n, k + 1, pivot_col, permutation);
    const double d11 = a[k * n + k];
    const double d12 = a[(k + 1) * n + k];
    const double d22 = a[(k + 1) * n + (k + 1)];
    const double determinant = d11 * d22 - d12 * d12;
    if (determinant == 0.0)
      return bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, k);
    diagonal[k] = d11;
    diagonal[k + 1] = d22;
    a[k * n + k] = 1.0;
    a[(k + 1) * n + (k + 1)] = 1.0;
    a[k * n + (k + 1)] = d12;
    a[(k + 1) * n + k] = 0.0;
    permutation[k] = ~permutation[k];
    for (int64_t row = k + 2; row < n; ++row) {
      const double x = a[row * n + k];
      const double y = a[row * n + (k + 1)];
      a[row * n + k] = (x * d22 - y * d12) / determinant;
      a[row * n + (k + 1)] = (y * d11 - x * d12) / determinant;
    }
    for (int64_t row = k + 2; row < n; ++row)
      for (int64_t col = row; col < n; ++col) {
        const double l1r = a[row * n + k];
        const double l2r = a[row * n + (k + 1)];
        const double l1c = a[col * n + k];
        const double l2c = a[col * n + (k + 1)];
        const double update = l1r * (d11 * l1c + d12 * l2c)
            + l2r * (d12 * l1c + d22 * l2c);
        const double value = a[col * n + row] - update;
        a[col * n + row] = value;
        a[row * n + col] = value;
      }
    k += 2;
  }
  return bucle_rt_status_ok();
}

static bucle_rt_status factor_lu(double* a, int64_t* pivots, int64_t n) {
  for (int64_t col = 0; col < n; ++col) {
    int64_t pivot = col;
    double magnitude = bucle_rt_abs_f64(a[col * n + col]);
    for (int64_t row = col + 1; row < n; ++row) {
      const double candidate = bucle_rt_abs_f64(a[row * n + col]);
      if (candidate > magnitude) {
        pivot = row;
        magnitude = candidate;
      }
    }
    if (magnitude == 0.0)
      return bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, col);
    pivots[col] = pivot;
    if (pivot != col) {
      for (int64_t j = 0; j < n; ++j) {
        const double swap = a[col * n + j];
        a[col * n + j] = a[pivot * n + j];
        a[pivot * n + j] = swap;
      }
    }
    for (int64_t row = col + 1; row < n; ++row) {
      a[row * n + col] /= a[col * n + col];
      for (int64_t j = col + 1; j < n; ++j)
        a[row * n + j] -= a[row * n + col] * a[col * n + j];
    }
  }
  return bucle_rt_status_ok();
}

static bucle_rt_status factor_qr(double* a, double* tau,
                                 int64_t rows, int64_t cols) {
  for (int64_t col = 0; col < cols; ++col) {
    double norm2 = 0.0;
    for (int64_t row = col; row < rows; ++row) {
      const double value = a[row * cols + col];
      norm2 += value * value;
    }
    const double norm = bucle_rt_sqrt(norm2);
    if (norm == 0.0)
      return bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, col);
    const double first = a[col * cols + col];
    const double beta = first >= 0.0 ? -norm : norm;
    tau[col] = (beta - first) / beta;
    const double scale = first - beta;
    a[col * cols + col] = beta;
    for (int64_t row = col + 1; row < rows; ++row)
      a[row * cols + col] /= scale;
    for (int64_t j = col + 1; j < cols; ++j) {
      double dot = a[col * cols + j];
      for (int64_t row = col + 1; row < rows; ++row)
        dot += a[row * cols + col] * a[row * cols + j];
      dot *= tau[col];
      a[col * cols + j] -= dot;
      for (int64_t row = col + 1; row < rows; ++row)
        a[row * cols + j] -= a[row * cols + col] * dot;
    }
  }
  return bucle_rt_status_ok();
}

static void solve_llt(const BucharDirectFactor* factor, double* work,
                      int64_t rhs_count) {
  const int64_t n = factor->rows;
  const double* l = factor->data;
  for (int64_t rhs = 0; rhs < rhs_count; ++rhs) {
    for (int64_t row = 0; row < n; ++row) {
      double value = work[row * rhs_count + rhs];
      for (int64_t col = 0; col < row; ++col)
        value -= l[row * n + col] * work[col * rhs_count + rhs];
      work[row * rhs_count + rhs] = value / l[row * n + row];
    }
    for (int64_t row = n; row-- > 0;) {
      double value = work[row * rhs_count + rhs];
      for (int64_t col = row + 1; col < n; ++col)
        value -= l[col * n + row] * work[col * rhs_count + rhs];
      work[row * rhs_count + rhs] = value / l[row * n + row];
    }
  }
}

static void solve_ldlt(const BucharDirectFactor* factor, double* work,
                       double* scratch, int64_t rhs_count) {
  const int64_t n = factor->rows;
  const double* l = factor->data;
  for (int64_t row = 0; row < n; ++row)
    for (int64_t rhs = 0; rhs < rhs_count; ++rhs)
      scratch[row * rhs_count + rhs] =
          work[(factor->pivots[row] < 0 ? ~factor->pivots[row]
                                       : factor->pivots[row])
               * rhs_count + rhs];
  for (int64_t rhs = 0; rhs < rhs_count; ++rhs) {
    for (int64_t row = 0; row < n; ++row) {
      double value = scratch[row * rhs_count + rhs];
      for (int64_t col = 0; col < row; ++col)
        value -= l[row * n + col] * scratch[col * rhs_count + rhs];
      scratch[row * rhs_count + rhs] = value;
    }
    for (int64_t row = 0; row < n;) {
      if (factor->pivots[row] >= 0) {
        scratch[row * rhs_count + rhs] /= factor->aux[row];
        ++row;
      } else {
        const double d11 = factor->aux[row];
        const double d12 = factor->data[row * n + (row + 1)];
        const double d22 = factor->aux[row + 1];
        const double determinant = d11 * d22 - d12 * d12;
        const double first = scratch[row * rhs_count + rhs];
        const double second = scratch[(row + 1) * rhs_count + rhs];
        scratch[row * rhs_count + rhs] =
            (first * d22 - second * d12) / determinant;
        scratch[(row + 1) * rhs_count + rhs] =
            (second * d11 - first * d12) / determinant;
        row += 2;
      }
    }
    for (int64_t row = n; row-- > 0;) {
      double value = scratch[row * rhs_count + rhs];
      for (int64_t col = row + 1; col < n; ++col)
        value -= l[col * n + row] * scratch[col * rhs_count + rhs];
      scratch[row * rhs_count + rhs] = value;
    }
  }
  for (int64_t row = 0; row < n; ++row)
    for (int64_t rhs = 0; rhs < rhs_count; ++rhs)
      work[(factor->pivots[row] < 0 ? ~factor->pivots[row]
                                   : factor->pivots[row])
           * rhs_count + rhs] =
          scratch[row * rhs_count + rhs];
}

static void solve_lu(const BucharDirectFactor* factor, double* work,
                     int64_t rhs_count) {
  const int64_t n = factor->rows;
  const double* lu = factor->data;
  for (int64_t col = 0; col < n; ++col) {
    const int64_t pivot = factor->pivots[col];
    if (pivot != col) {
      for (int64_t rhs = 0; rhs < rhs_count; ++rhs) {
        const double swap = work[col * rhs_count + rhs];
        work[col * rhs_count + rhs] = work[pivot * rhs_count + rhs];
        work[pivot * rhs_count + rhs] = swap;
      }
    }
  }
  for (int64_t rhs = 0; rhs < rhs_count; ++rhs) {
    for (int64_t row = 0; row < n; ++row)
      for (int64_t col = 0; col < row; ++col)
        work[row * rhs_count + rhs] -=
            lu[row * n + col] * work[col * rhs_count + rhs];
    for (int64_t row = n; row-- > 0;) {
      for (int64_t col = row + 1; col < n; ++col)
        work[row * rhs_count + rhs] -=
            lu[row * n + col] * work[col * rhs_count + rhs];
      work[row * rhs_count + rhs] /= lu[row * n + row];
    }
  }
}

static void solve_qr(const BucharDirectFactor* factor, double* work,
                     int64_t rhs_count) {
  const int64_t rows = factor->rows;
  const int64_t cols = factor->cols;
  const double* qr = factor->data;
  for (int64_t col = 0; col < cols; ++col) {
    for (int64_t rhs = 0; rhs < rhs_count; ++rhs) {
      double dot = work[col * rhs_count + rhs];
      for (int64_t row = col + 1; row < rows; ++row)
        dot += qr[row * cols + col] * work[row * rhs_count + rhs];
      dot *= factor->aux[col];
      work[col * rhs_count + rhs] -= dot;
      for (int64_t row = col + 1; row < rows; ++row)
        work[row * rhs_count + rhs] -= qr[row * cols + col] * dot;
    }
  }
  for (int64_t rhs = 0; rhs < rhs_count; ++rhs)
    for (int64_t row = cols; row-- > 0;) {
      for (int64_t col = row + 1; col < cols; ++col)
        work[row * rhs_count + rhs] -=
            qr[row * cols + col] * work[col * rhs_count + rhs];
      work[row * rhs_count + rhs] /= qr[row * cols + row];
    }
}

static bucle_rt_status dense_analyze(bucle_rt_workspace* ws,
                                     BucharDirectAnalysis* analysis) {
  /* The copied pattern the dispatcher already made is the whole of this
   * backend's structural state - it densifies afresh on every factorization. */
  (void)ws;
  (void)analysis;
  return bucle_rt_status_ok();
}

static bucle_rt_status dense_factor(bucle_rt_workspace* ws,
                                    BucharDirectFactor* factor,
                                    const BucharDirectAnalysis* analysis,
                                    const double* values) {
  const int64_t rows = analysis->rows;
  const int64_t cols = analysis->cols;
  int64_t dense_count = 0;
  if (!buchar_checked_product(rows, cols, &dense_count))
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  double* data = (double*)bucle_rt_ws_result(ws, dense_count, sizeof(double));
  int64_t* pivots = 0;
  double* aux = 0;
  if (analysis->factor_class == BUCHAR_DIRECT_LDLT
      || analysis->factor_class == BUCHAR_DIRECT_LU)
    pivots = (int64_t*)bucle_rt_ws_result(ws, cols, sizeof(int64_t));
  if (analysis->factor_class == BUCHAR_DIRECT_LDLT
      || analysis->factor_class == BUCHAR_DIRECT_QR)
    aux = (double*)bucle_rt_ws_result(ws, cols, sizeof(double));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);

  csr_to_dense(data, analysis->rowptr, analysis->colidx, values, rows, cols);
  if (analysis->factor_class == BUCHAR_DIRECT_LLT
      || analysis->factor_class == BUCHAR_DIRECT_LDLT) {
    for (int64_t row = 0; row < rows; ++row)
      for (int64_t col = row + 1; col < cols; ++col)
        if (data[row * cols + col] != data[col * cols + row])
          return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, row);
  }

  bucle_rt_status status;
  if (analysis->factor_class == BUCHAR_DIRECT_LLT)
    status = factor_llt(data, rows);
  else if (analysis->factor_class == BUCHAR_DIRECT_LDLT)
    status = factor_ldlt(data, aux, pivots, rows);
  else if (analysis->factor_class == BUCHAR_DIRECT_LU)
    status = factor_lu(data, pivots, rows);
  else
    status = factor_qr(data, aux, rows, cols);
  if (status.category != BUCLE_RT_STATUS_OK) return status;

  factor->data = data;
  factor->pivots = pivots;
  factor->aux = aux;
  return bucle_rt_status_ok();
}

static bucle_rt_status dense_solve(bucle_rt_workspace* ws,
                                   const BucharDirectFactor* factor,
                                   double* work, int64_t rhs_count) {
  if (factor->factor_class == BUCHAR_DIRECT_LDLT) {
    int64_t work_count = 0;
    if (!buchar_checked_product(factor->rows, rhs_count, &work_count))
      return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
    double* scratch =
        (double*)bucle_rt_ws_scratch(ws, work_count, sizeof(double));
    if (bucle_rt_ws_failed(ws))
      return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);
    solve_ldlt(factor, work, scratch, rhs_count);
    return bucle_rt_status_ok();
  }
  if (factor->factor_class == BUCHAR_DIRECT_LLT)
    solve_llt(factor, work, rhs_count);
  else if (factor->factor_class == BUCHAR_DIRECT_LU)
    solve_lu(factor, work, rhs_count);
  else
    solve_qr(factor, work, rhs_count);
  return bucle_rt_status_ok();
}

static int dense_supports(int32_t factor_class) {
  return factor_class >= BUCHAR_DIRECT_LLT
      && factor_class <= BUCHAR_DIRECT_QR;
}

static const BucharDirectBackend kBucharDirectDenseBackend = {
  dense_analyze, dense_factor, dense_solve, dense_supports,
  /* BUCHAR/7-2D's release hooks. Null here, and that is the built-in
   * backends' whole answer to them: every buffer this backend owns is a
   * plain block on the payload, which the dispatcher frees. */
  0, 0
};

/* The fragment's one exported symbol, and the key the fragment mechanism
 * selects on. Returns void* because the description in buchar_abi.json spells a
 * pointer that way and the generated header is what both sides read. */
void* buchar_direct_dense_backend(void) {
  return (void*)&kBucharDirectDenseBackend;
}
