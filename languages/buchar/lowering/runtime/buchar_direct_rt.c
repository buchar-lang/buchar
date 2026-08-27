/* =============================================
 * File: languages\buchar\lowering\runtime\buchar_direct_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
 * BUCHAR language implementation
 *
 * BUCHAR/7-2B2 - persistent direct-factor resources.
 *
 * This is the deterministic in-tree reference boundary.  It deliberately uses
 * dense factors behind an opaque resource: its job is to prove the neutral
 * analyze/factor/solve ownership and status contract, not to compete with a
 * production sparse package.  A later optional provider may retain CSC,
 * ordering data, or vendor handles behind the same surface without exposing
 * any of them to BUCHAR.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "bucle_rt_status.h"
#include "bucle_rt_workspace.h"
#include "buchar_rt_abi.h"

#include <stdint.h>

enum {
  BUCHAR_DIRECT_LLT  = 0,
  BUCHAR_DIRECT_LDLT = 1,
  BUCHAR_DIRECT_LU   = 2,
  BUCHAR_DIRECT_QR   = 3
};

typedef struct {
  int32_t  factor_class;
  int32_t  index_width;
  int64_t  rows;
  int64_t  cols;
  int64_t  nnz;
  int64_t* rowptr;
  int64_t* colidx;
} BucharDirectAnalysis;

typedef struct {
  int32_t  factor_class;
  int32_t  index_width;
  int64_t  rows;
  int64_t  cols;
  double*  data;
  int64_t* pivots;
  double*  aux;
} BucharDirectFactor;

static uint32_t kBucharDirectAnalysisTypeId = BUCLE_RT_ARC_UNREGISTERED;
static uint32_t kBucharDirectFactorTypeId = BUCLE_RT_ARC_UNREGISTERED;

void buchar_direct_analysis_arc_destructor(void* payload) {
  BucharDirectAnalysis* analysis = (BucharDirectAnalysis*)payload;
  bucle_rt_free(analysis->rowptr);
  bucle_rt_free(analysis->colidx);
  analysis->rowptr = 0;
  analysis->colidx = 0;
}

void buchar_direct_factor_arc_destructor(void* payload) {
  BucharDirectFactor* factor = (BucharDirectFactor*)payload;
  bucle_rt_free(factor->data);
  bucle_rt_free(factor->pivots);
  bucle_rt_free(factor->aux);
  factor->data = 0;
  factor->pivots = 0;
  factor->aux = 0;
}

static const BucleArcTypeDesc kBucharDirectAnalysisDesc = {
  "direct_analysis", sizeof(BucharDirectAnalysis),
  buchar_direct_analysis_arc_destructor, 0, 0, 0
};

static const BucleArcTypeDesc kBucharDirectFactorDesc = {
  "direct_factor", sizeof(BucharDirectFactor),
  buchar_direct_factor_arc_destructor, 0, 0, 0
};

void buchar_direct_init(void) {
  if (kBucharDirectAnalysisTypeId == BUCLE_RT_ARC_UNREGISTERED)
    kBucharDirectAnalysisTypeId =
        bucle_arc_register_type((void*)&kBucharDirectAnalysisDesc);
  if (kBucharDirectFactorTypeId == BUCLE_RT_ARC_UNREGISTERED)
    kBucharDirectFactorTypeId =
        bucle_arc_register_type((void*)&kBucharDirectFactorDesc);
}

static int checked_product(int64_t a, int64_t b, int64_t* result) {
  if (a < 0 || b < 0) return 0;
  if (a != 0 && b > INT64_MAX / a) return 0;
  *result = a * b;
  return 1;
}

static bucle_rt_status validate_pattern(const int64_t* rowptr,
                                        const int64_t* colidx,
                                        int64_t rows, int64_t cols,
                                        int64_t nnz) {
  if (!rowptr || (nnz > 0 && !colidx) || rows < 0 || cols < 0 || nnz < 0)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  if (rowptr[0] != 0 || rowptr[rows] != nnz)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, rows);
  for (int64_t row = 0; row < rows; ++row) {
    if (rowptr[row] > rowptr[row + 1])
      return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, row);
    int64_t previous = -1;
    for (int64_t at = rowptr[row]; at < rowptr[row + 1]; ++at) {
      const int64_t col = colidx[at];
      if (col < 0 || col >= cols || col <= previous)
        return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, at);
      previous = col;
    }
  }
  return bucle_rt_status_ok();
}

static int same_pattern(const BucharDirectAnalysis* analysis,
                        const int64_t* rowptr, const int64_t* colidx,
                        int64_t rows, int64_t cols, int64_t nnz) {
  if (!analysis || !rowptr || (nnz > 0 && !colidx)
      || analysis->rows != rows || analysis->cols != cols
      || analysis->nnz != nnz)
    return 0;
  if (!bucle_rt_equal(analysis->rowptr, rowptr,
                      (size_t)(rows + 1) * sizeof(int64_t)))
    return 0;
  return nnz == 0 || bucle_rt_equal(
      analysis->colidx, colidx, (size_t)nnz * sizeof(int64_t));
}

bucle_rt_status buchar_direct_analyze(
    void** out_analysis, const int64_t* rowptr, const int64_t* colidx,
    int64_t rows, int64_t cols, int64_t nnz, int64_t factor_class,
    int64_t index_width) {
  if (!out_analysis)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  *out_analysis = 0;
  if (factor_class < BUCHAR_DIRECT_LLT || factor_class > BUCHAR_DIRECT_QR)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 1);
  if (index_width != 64)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 2);
  if (factor_class != BUCHAR_DIRECT_QR && rows != cols)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  if (factor_class == BUCHAR_DIRECT_QR && rows < cols)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  bucle_rt_status status = validate_pattern(rowptr, colidx, rows, cols, nnz);
  if (status.category != BUCLE_RT_STATUS_OK) return status;

  bucle_rt_workspace ws = bucle_rt_ws_open();
  int64_t* saved_rowptr = (int64_t*)bucle_rt_ws_result(
      &ws, rows + 1, sizeof(int64_t));
  int64_t* saved_colidx = (int64_t*)bucle_rt_ws_result(
      &ws, nnz, sizeof(int64_t));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));
  bucle_rt_copy(saved_rowptr, rowptr, (size_t)(rows + 1) * sizeof(int64_t));
  if (nnz > 0)
    bucle_rt_copy(saved_colidx, colidx, (size_t)nnz * sizeof(int64_t));

  buchar_direct_init();
  BucharDirectAnalysis* analysis =
      (BucharDirectAnalysis*)bucle_arc_alloc(kBucharDirectAnalysisTypeId);
  if (!analysis)
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));

  analysis->factor_class = (int32_t)factor_class;
  analysis->index_width = (int32_t)index_width;
  analysis->rows = rows;
  analysis->cols = cols;
  analysis->nnz = nnz;
  analysis->rowptr = saved_rowptr;
  analysis->colidx = saved_colidx;
  bucle_rt_ws_commit(&ws);
  *out_analysis = analysis;
  return bucle_rt_status_ok();
}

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

bucle_rt_status buchar_direct_factor(
    void** out_factor, void* analysis_handle, const int64_t* rowptr,
    const int64_t* colidx, const double* values, int64_t rows, int64_t cols,
    int64_t nnz) {
  if (!out_factor)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  *out_factor = 0;
  const BucharDirectAnalysis* analysis =
      (const BucharDirectAnalysis*)analysis_handle;
  if (!analysis || !values
      || !same_pattern(analysis, rowptr, colidx, rows, cols, nnz))
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  int64_t dense_count = 0;
  if (!checked_product(rows, cols, &dense_count))
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  bucle_rt_workspace ws = bucle_rt_ws_open();
  double* data = (double*)bucle_rt_ws_result(
      &ws, dense_count, sizeof(double));
  int64_t* pivots = 0;
  double* aux = 0;
  if (analysis->factor_class == BUCHAR_DIRECT_LDLT
      || analysis->factor_class == BUCHAR_DIRECT_LU)
    pivots = (int64_t*)bucle_rt_ws_result(&ws, cols, sizeof(int64_t));
  if (analysis->factor_class == BUCHAR_DIRECT_LDLT
      || analysis->factor_class == BUCHAR_DIRECT_QR)
    aux = (double*)bucle_rt_ws_result(&ws, cols, sizeof(double));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));

  csr_to_dense(data, rowptr, colidx, values, rows, cols);
  bucle_rt_status status = bucle_rt_status_ok();
  if (analysis->factor_class == BUCHAR_DIRECT_LLT
      || analysis->factor_class == BUCHAR_DIRECT_LDLT) {
    for (int64_t row = 0; row < rows; ++row)
      for (int64_t col = row + 1; col < cols; ++col)
        if (data[row * cols + col] != data[col * cols + row])
          return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
              BUCLE_RT_STATUS_INVALID_INPUT, row));
  }
  if (analysis->factor_class == BUCHAR_DIRECT_LLT)
    status = factor_llt(data, rows);
  else if (analysis->factor_class == BUCHAR_DIRECT_LDLT)
    status = factor_ldlt(data, aux, pivots, rows);
  else if (analysis->factor_class == BUCHAR_DIRECT_LU)
    status = factor_lu(data, pivots, rows);
  else
    status = factor_qr(data, aux, rows, cols);
  if (status.category != BUCLE_RT_STATUS_OK)
    return bucle_rt_ws_abort(&ws, status);

  buchar_direct_init();
  BucharDirectFactor* factor =
      (BucharDirectFactor*)bucle_arc_alloc(kBucharDirectFactorTypeId);
  if (!factor)
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));
  factor->factor_class = analysis->factor_class;
  factor->index_width = analysis->index_width;
  factor->rows = rows;
  factor->cols = cols;
  factor->data = data;
  factor->pivots = pivots;
  factor->aux = aux;
  bucle_rt_ws_commit(&ws);
  *out_factor = factor;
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

bucle_rt_status buchar_direct_solve(
    void* factor_handle, const double* right_hand_side,
    int64_t rhs_row_stride, int64_t rhs_column_stride, int64_t rhs_rows,
    int64_t rhs_count, double* solution, int64_t solution_row_stride,
    int64_t solution_column_stride, int64_t solution_rows) {
  const BucharDirectFactor* factor =
      (const BucharDirectFactor*)factor_handle;
  if (!factor || !right_hand_side || !solution || rhs_count < 1
      || rhs_rows != factor->rows || solution_rows != factor->cols
      || rhs_row_stride < 1 || solution_row_stride < 1
      || (rhs_count > 1 && (rhs_column_stride < 1
                            || solution_column_stride < 1)))
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  int64_t work_count = 0;
  if (!checked_product(factor->rows, rhs_count, &work_count))
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  bucle_rt_workspace ws = bucle_rt_ws_open();
  double* work = (double*)bucle_rt_ws_scratch(
      &ws, work_count, sizeof(double));
  double* ldlt_scratch = 0;
  if (factor->factor_class == BUCHAR_DIRECT_LDLT)
    ldlt_scratch = (double*)bucle_rt_ws_scratch(
        &ws, work_count, sizeof(double));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));

  for (int64_t row = 0; row < rhs_rows; ++row)
    for (int64_t rhs = 0; rhs < rhs_count; ++rhs)
      work[row * rhs_count + rhs] =
          right_hand_side[row * rhs_row_stride
                          + rhs * rhs_column_stride];

  if (factor->factor_class == BUCHAR_DIRECT_LLT)
    solve_llt(factor, work, rhs_count);
  else if (factor->factor_class == BUCHAR_DIRECT_LDLT)
    solve_ldlt(factor, work, ldlt_scratch, rhs_count);
  else if (factor->factor_class == BUCHAR_DIRECT_LU)
    solve_lu(factor, work, rhs_count);
  else
    solve_qr(factor, work, rhs_count);

  for (int64_t row = 0; row < solution_rows; ++row)
    for (int64_t rhs = 0; rhs < rhs_count; ++rhs)
      solution[row * solution_row_stride
               + rhs * solution_column_stride] =
          work[row * rhs_count + rhs];
  bucle_rt_ws_commit(&ws);
  return bucle_rt_status_ok();
}
