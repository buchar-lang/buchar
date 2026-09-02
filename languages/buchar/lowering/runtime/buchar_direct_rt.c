/* =============================================
 * File: languages\buchar\lowering\runtime\buchar_direct_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
 * BUCHAR language implementation
 *
 * BUCHAR/7-2B2 - persistent direct-factor resources.
 * BUCHAR/7-2C  - the in-house sparse LU, and the backend seam it arrives behind.
 *
 * 7-2B2 built one dense reference implementation behind an opaque resource, to
 * prove the analyze/factor/solve ownership and status contract rather than to
 * compete with a production sparse package. 7-2C keeps that contract exactly
 * and changes what sits under it.
 *
 * -- the seam, and why it is here rather than in the compiler ----------------
 *
 * `buchar_direct_analyze`, `buchar_direct_factor` and `buchar_direct_solve`
 * keep their names, their ABI descriptions and their call sites, and become
 * dispatchers over a table of backends. Lowering emits the same three calls it
 * always did and knows nothing about which implementation answers.
 *
 * That is the whole point. Had the backend been selected in the compiler, every
 * new implementation - the native solver here, the provider loader in 7-2D,
 * each vendor adapter after it - would have been a compiler change, a
 * BUCHAR-product regeneration and a parity run. Behind this table each is C in
 * this file.
 *
 * An analysis records the backend that built it and every later operation reads
 * it from there, so "an analysis created by one backend is never factored by
 * another" is structural rather than a rule checked at each call.
 *
 * -- one fragment, not three ------------------------------------------------
 *
 * 7-2C's plan said C0 would also split this file so later phases editing
 * different backends could not collide. That was declined on evidence: the
 * fragment boundary states that a fragment takes raw buffers and extents and
 * never shares a payload struct with another fragment - which is why
 * buchar_linalg_rt.c knows nothing of BucharSparseMatrix - and there is no
 * admitted header a language-private struct could live in. Splitting would
 * therefore mean making the analysis and factor state opaque to their own
 * backends and re-exporting nine symbols through the ABI to get it back.
 *
 * The vtable below is the architectural seam and carries the whole benefit; the
 * file split was only a merge-conflict convenience. 7-2D may revisit it with
 * the opaque-handle design, where an external provider has to be opaque anyway.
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

/* DG-7-2-C-C. Ordinals of BUCHAR's `direct_provider_policy`, which the semantic
 * hook interns and the shared enumerator path folds to its ordinal - so this
 * order and that one are the same list stated twice, and must stay so. */
enum {
  BUCHAR_DFP_NATIVE            = 0,
  BUCHAR_DFP_DENSE_REFERENCE   = 1,
  BUCHAR_DFP_AUTO              = 2,
  BUCHAR_DFP_EXTERNAL_REQUIRED = 3
};

/* Backends, in table order. 7-2D appends loaded external providers. */
enum {
  BUCHAR_BACKEND_DENSE  = 0,
  BUCHAR_BACKEND_NATIVE = 1,
  BUCHAR_BACKEND_COUNT  = 2
};

/* Both payloads carry every backend's state. A few null pointers per resource
 * cost nothing beside a factorization, and the alternative - a union, or an
 * untyped buffer table - buys those bytes back by making the destructor unable
 * to say what it is freeing. Every pointer here is owned, and the destructor
 * frees each unconditionally: bucle_rt_free(0) is free(0). */
typedef struct {
  int32_t  backend;
  int32_t  factor_class;
  int32_t  index_width;
  int64_t  rows;
  int64_t  cols;
  int64_t  nnz;

  /* The caller's pattern, copied. Every backend: it is what a refactorization
   * is checked against. */
  int64_t* rowptr;
  int64_t* colidx;

  /* Native backend (C1). The private column-oriented pattern, the position map
   * from CSR entry to CSC entry, and the fill-reducing column order.
   *
   * These are exactly what a change of VALUES cannot invalidate, which is what
   * makes the reuse contract sound. Under partial pivoting the row permutation
   * and the realized L/U patterns depend on the values and live on the factor
   * instead - the same fact that stops the factor being sized here. */
  int64_t* cscptr;
  int64_t* cscidx;
  int64_t* csr_to_csc;
  int64_t* column_order;      /* Q: factor column k is matrix column Q[k] */
  int64_t* column_order_inv;  /* Qinv[Q[k]] == k */
} BucharDirectAnalysis;

typedef struct {
  int32_t  backend;
  int32_t  factor_class;
  int32_t  index_width;
  int64_t  rows;
  int64_t  cols;

  /* Dense reference backend. */
  double*  data;
  int64_t* pivots;
  double*  aux;

  /* Native backend (C2): L and U in CSC, and the row permutation partial
   * pivoting chose. L is unit-lower and its diagonal is implicit. */
  int64_t* lptr;
  int64_t* lidx;
  double*  lval;
  int64_t* uptr;
  int64_t* uidx;
  double*  uval;
  int64_t* row_perm;      /* factor row i is matrix row row_perm[i] */
  int64_t* row_perm_inv;
  int64_t* column_order;  /* Q, copied so solve reads only the factor */
} BucharDirectFactor;

/* One backend. The dispatcher owns everything common - argument validation, the
 * pattern copy, the ARC allocation, and the workspace whose single abort frees
 * a failed attempt entirely - so a backend implements only its own mathematics
 * and requests its own memory from the workspace it is handed. */
typedef struct {
  /* Build whatever structural state this backend keeps, into `analysis`, whose
   * rowptr/colidx/extents the dispatcher has already filled. */
  bucle_rt_status (*analyze)(bucle_rt_workspace* ws,
                             BucharDirectAnalysis* analysis);
  /* Build the numeric factor from values whose pattern matches `analysis`. */
  bucle_rt_status (*factor)(bucle_rt_workspace* ws, BucharDirectFactor* factor,
                            const BucharDirectAnalysis* analysis,
                            const double* values);
  /* Apply. `work` is rows x rhs_count, row-major, in place. */
  bucle_rt_status (*solve)(bucle_rt_workspace* ws,
                           const BucharDirectFactor* factor, double* work,
                           int64_t rhs_count);
  /* Non-zero when this backend implements that factor class. */
  int (*supports)(int32_t factor_class);
} BucharDirectBackend;

static uint32_t kBucharDirectAnalysisTypeId = BUCLE_RT_ARC_UNREGISTERED;
static uint32_t kBucharDirectFactorTypeId = BUCLE_RT_ARC_UNREGISTERED;

void buchar_direct_analysis_arc_destructor(void* payload) {
  BucharDirectAnalysis* analysis = (BucharDirectAnalysis*)payload;
  bucle_rt_free(analysis->rowptr);
  bucle_rt_free(analysis->colidx);
  bucle_rt_free(analysis->cscptr);
  bucle_rt_free(analysis->cscidx);
  bucle_rt_free(analysis->csr_to_csc);
  bucle_rt_free(analysis->column_order);
  bucle_rt_free(analysis->column_order_inv);
  analysis->rowptr = 0;
  analysis->colidx = 0;
  analysis->cscptr = 0;
  analysis->cscidx = 0;
  analysis->csr_to_csc = 0;
  analysis->column_order = 0;
  analysis->column_order_inv = 0;
}

void buchar_direct_factor_arc_destructor(void* payload) {
  BucharDirectFactor* factor = (BucharDirectFactor*)payload;
  bucle_rt_free(factor->data);
  bucle_rt_free(factor->pivots);
  bucle_rt_free(factor->aux);
  bucle_rt_free(factor->lptr);
  bucle_rt_free(factor->lidx);
  bucle_rt_free(factor->lval);
  bucle_rt_free(factor->uptr);
  bucle_rt_free(factor->uidx);
  bucle_rt_free(factor->uval);
  bucle_rt_free(factor->row_perm);
  bucle_rt_free(factor->row_perm_inv);
  bucle_rt_free(factor->column_order);
  factor->data = 0;
  factor->pivots = 0;
  factor->aux = 0;
  factor->lptr = 0;
  factor->lidx = 0;
  factor->lval = 0;
  factor->uptr = 0;
  factor->uidx = 0;
  factor->uval = 0;
  factor->row_perm = 0;
  factor->row_perm_inv = 0;
  factor->column_order = 0;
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

/* ── the dense reference backend ────────────────────────────────────────────
 *
 * 7-2B2's implementation, unchanged in its arithmetic and reachable now only
 * where it is asked for by name. Its role narrowed rather than ended: it is the
 * differential oracle the native solver is checked against at small sizes, the
 * declared implementation of `dfc_qr` (nothing in this campaign supplies sparse
 * QR, and PARDISO does not either), and an explicitly selected debugging
 * backend. It is never a fallback: densifying a system the caller did not ask
 * to densify turns a packaging or policy mistake into an out-of-memory or a run
 * that does not end, which is the same failure the provider policy refuses from
 * the other direction. */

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
  if (!checked_product(rows, cols, &dense_count))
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
    if (!checked_product(factor->rows, rhs_count, &work_count))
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

/* ── the native sparse backend ──────────────────────────────────────────────
 *
 * BUCHAR/7-2C. Simplicial left-looking LU with threshold partial pivoting -
 * Gilbert and Peierls, whose result is that the factorization can be made to
 * cost time proportional to its own arithmetic, which a right-looking method
 * over a sparse container cannot promise because it must maintain a mutable
 * trailing submatrix.
 *
 * The whole algorithm rests on one observation. Factor column k is obtained by
 * solving L y = A(:,Q[k]) with the L built so far, and the nonzero pattern of y
 * is the set of nodes REACHABLE in L's directed graph from the nonzeros of that
 * input column. So a depth-first search over already-built columns of L gives
 * both which positions can become nonzero and a topological order to process
 * them in - and the numeric loop then touches nothing else.
 *
 * Structural analysis (C1) keeps only what a change of values cannot
 * invalidate: the column order, the private CSC pattern, and the map from CSR
 * entry to CSC entry that makes refactorization a value scatter. Under partial
 * pivoting the row permutation and the realized L and U patterns depend on the
 * values, which is why they belong to the factor - and why the factor's size is
 * not known before it is built, which is what `bucle_rt_ws_grow` is for. */

#define BUCHAR_GP_PIVOT_TOLERANCE 1.0

/* CSR to a private CSC of the same matrix, plus the entry-position map.
 *
 * A counting sort, so linear. Rows are visited in increasing order and each
 * column therefore receives its row indices already ascending, which the DFS
 * below does not require but every later reader finds cheaper. */
static void gp_build_csc(const int64_t* rowptr, const int64_t* colidx,
                         int64_t rows, int64_t cols, int64_t nnz,
                         int64_t* cscptr, int64_t* cscidx, int64_t* csr_to_csc,
                         int64_t* next) {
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
 * convenient. */
static void gp_order_rcm(const int64_t* rowptr, const int64_t* colidx,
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

static bucle_rt_status native_analyze(bucle_rt_workspace* ws,
                                      BucharDirectAnalysis* analysis) {
  const int64_t rows = analysis->rows;
  const int64_t cols = analysis->cols;
  const int64_t nnz = analysis->nnz;
  if (rows != cols) return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  int64_t* cscptr = (int64_t*)bucle_rt_ws_result(ws, cols + 1, sizeof(int64_t));
  int64_t* cscidx = (int64_t*)bucle_rt_ws_result(ws, nnz, sizeof(int64_t));
  int64_t* csr_to_csc = (int64_t*)bucle_rt_ws_result(ws, nnz, sizeof(int64_t));
  int64_t* order = (int64_t*)bucle_rt_ws_result(ws, cols, sizeof(int64_t));
  int64_t* order_inv = (int64_t*)bucle_rt_ws_result(ws, cols, sizeof(int64_t));
  int64_t* degree = (int64_t*)bucle_rt_ws_scratch(ws, cols, sizeof(int64_t));
  int64_t* queue = (int64_t*)bucle_rt_ws_scratch(ws, cols, sizeof(int64_t));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);

  gp_build_csc(analysis->rowptr, analysis->colidx, rows, cols, nnz,
               cscptr, cscidx, csr_to_csc, degree);
  gp_order_rcm(analysis->rowptr, analysis->colidx, cscptr, cscidx, cols,
               order, order_inv, degree, queue);

  analysis->cscptr = cscptr;
  analysis->cscidx = cscidx;
  analysis->csr_to_csc = csr_to_csc;
  analysis->column_order = order;
  analysis->column_order_inv = order_inv;
  return bucle_rt_status_ok();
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

static bucle_rt_status native_factor(bucle_rt_workspace* ws,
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
  if (!checked_product(3, n, &block_count))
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
static bucle_rt_status native_solve(bucle_rt_workspace* ws,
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

/* Generation 1 is LU. `dfc_llt` and `dfc_ldlt` are 7-2C2's sparse Cholesky, and
 * `dfc_qr` is nobody's in this campaign - PARDISO has no sparse QR either. Until
 * then those classes report a missing capability under `dfp_native` rather than
 * quietly reaching the dense backend, because a silent densification is exactly
 * the failure the policy exists to prevent. */
static int native_supports(int32_t factor_class) {
  return factor_class == BUCHAR_DIRECT_LU;
}

static const BucharDirectBackend
kBucharDirectBackends[BUCHAR_BACKEND_COUNT] = {
  {dense_analyze, dense_factor, dense_solve, dense_supports},
  {native_analyze, native_factor, native_solve, native_supports}
};

/* Policy to backend. 7-2D changes exactly this function: `auto` gains a lookup
 * of the loaded providers before it settles for native, and `external_required`
 * stops being an unconditional refusal. Nothing else in the file moves. */
static int32_t buchar_direct_select_backend(int64_t policy,
                                            int32_t factor_class,
                                            bucle_rt_status* status) {
  *status = bucle_rt_status_ok();
  if (policy == BUCHAR_DFP_DENSE_REFERENCE) {
    if (kBucharDirectBackends[BUCHAR_BACKEND_DENSE].supports(factor_class))
      return BUCHAR_BACKEND_DENSE;
    *status = bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_CAPABILITY, -1);
    return -1;
  }
  if (policy == BUCHAR_DFP_NATIVE || policy == BUCHAR_DFP_AUTO) {
    /* `auto` settles for native, never for the dense reference: a caller who
     * did not ask to densify must not be given a dense factor because no
     * provider happened to be installed. */
    if (kBucharDirectBackends[BUCHAR_BACKEND_NATIVE].supports(factor_class))
      return BUCHAR_BACKEND_NATIVE;
    *status = bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_CAPABILITY, -1);
    return -1;
  }
  if (policy == BUCHAR_DFP_EXTERNAL_REQUIRED) {
    *status = bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE, -1);
    return -1;
  }
  *status = bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 1);
  return -1;
}

/* -- the dispatchers -------------------------------------------------------
 *
 * Everything common lives here: argument validation, the pattern copy, the ARC
 * allocation, and the one workspace whose single abort frees a failed attempt
 * entirely. A backend implements only its own mathematics.
 *
 * Each resource is staged on the stack and copied into the ARC object only once
 * every buffer it names exists. That is what makes failure atomic by
 * construction rather than by care: there is no window in which a live ARC
 * resource holds a half-built factor, so no failure path has to unwind one. */

bucle_rt_status buchar_direct_analyze(
    void** out_analysis, const int64_t* rowptr, const int64_t* colidx,
    int64_t rows, int64_t cols, int64_t nnz, int64_t factor_class,
    int64_t provider_policy, int64_t index_width) {
  if (!out_analysis)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  *out_analysis = 0;
  if (factor_class < BUCHAR_DIRECT_LLT || factor_class > BUCHAR_DIRECT_QR)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 1);
  if (index_width != 64)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 3);
  if (factor_class != BUCHAR_DIRECT_QR && rows != cols)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  if (factor_class == BUCHAR_DIRECT_QR && rows < cols)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  bucle_rt_status status = validate_pattern(rowptr, colidx, rows, cols, nnz);
  if (status.category != BUCLE_RT_STATUS_OK) return status;

  const int32_t backend = buchar_direct_select_backend(
      provider_policy, (int32_t)factor_class, &status);
  if (backend < 0) return status;

  BucharDirectAnalysis staged;
  bucle_rt_zero(&staged, sizeof(staged));
  staged.backend = backend;
  staged.factor_class = (int32_t)factor_class;
  staged.index_width = (int32_t)index_width;
  staged.rows = rows;
  staged.cols = cols;
  staged.nnz = nnz;

  bucle_rt_workspace ws = bucle_rt_ws_open();
  staged.rowptr = (int64_t*)bucle_rt_ws_result(&ws, rows + 1, sizeof(int64_t));
  staged.colidx = (int64_t*)bucle_rt_ws_result(&ws, nnz, sizeof(int64_t));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));
  bucle_rt_copy(staged.rowptr, rowptr, (size_t)(rows + 1) * sizeof(int64_t));
  if (nnz > 0)
    bucle_rt_copy(staged.colidx, colidx, (size_t)nnz * sizeof(int64_t));

  status = kBucharDirectBackends[backend].analyze(&ws, &staged);
  if (status.category != BUCLE_RT_STATUS_OK)
    return bucle_rt_ws_abort(&ws, status);

  buchar_direct_init();
  BucharDirectAnalysis* analysis =
      (BucharDirectAnalysis*)bucle_arc_alloc(kBucharDirectAnalysisTypeId);
  if (!analysis)
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));
  *analysis = staged;
  bucle_rt_ws_commit(&ws);
  *out_analysis = analysis;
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
      || !same_pattern(analysis, rowptr, colidx, rows, cols, nnz)
      || analysis->backend < 0 || analysis->backend >= BUCHAR_BACKEND_COUNT)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  BucharDirectFactor staged;
  bucle_rt_zero(&staged, sizeof(staged));
  staged.backend = analysis->backend;
  staged.factor_class = analysis->factor_class;
  staged.index_width = analysis->index_width;
  staged.rows = rows;
  staged.cols = cols;

  bucle_rt_workspace ws = bucle_rt_ws_open();
  bucle_rt_status status = kBucharDirectBackends[analysis->backend].factor(
      &ws, &staged, analysis, values);
  if (status.category != BUCLE_RT_STATUS_OK)
    return bucle_rt_ws_abort(&ws, status);

  buchar_direct_init();
  BucharDirectFactor* factor =
      (BucharDirectFactor*)bucle_arc_alloc(kBucharDirectFactorTypeId);
  if (!factor)
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));
  *factor = staged;
  bucle_rt_ws_commit(&ws);
  *out_factor = factor;
  return bucle_rt_status_ok();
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
                            || solution_column_stride < 1))
      || factor->backend < 0 || factor->backend >= BUCHAR_BACKEND_COUNT)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  int64_t work_count = 0;
  if (!checked_product(factor->rows, rhs_count, &work_count))
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  bucle_rt_workspace ws = bucle_rt_ws_open();
  double* work = (double*)bucle_rt_ws_scratch(
      &ws, work_count, sizeof(double));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));

  for (int64_t row = 0; row < rhs_rows; ++row)
    for (int64_t rhs = 0; rhs < rhs_count; ++rhs)
      work[row * rhs_count + rhs] =
          right_hand_side[row * rhs_row_stride
                          + rhs * rhs_column_stride];

  const bucle_rt_status status = kBucharDirectBackends[factor->backend].solve(
      &ws, factor, work, rhs_count);
  if (status.category != BUCLE_RT_STATUS_OK)
    return bucle_rt_ws_abort(&ws, status);

  for (int64_t row = 0; row < solution_rows; ++row)
    for (int64_t rhs = 0; rhs < rhs_count; ++rhs)
      solution[row * solution_row_stride
               + rhs * solution_column_stride] =
          work[row * rhs_count + rhs];
  bucle_rt_ws_commit(&ws);
  return bucle_rt_status_ok();
}
