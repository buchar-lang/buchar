/* =============================================
 * File: languages\buchar\lowering\runtime\buchar_linalg_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
 * BUCHAR's Universal Computational Hammer for Analysis and Research
 *
 * BUCHAR/5-8b — linear-algebra compute kernels (DG-5-Y, DG-5-Z).
 *
 * A BUCLE/RUNTIME-2 runtime fragment: compiled to LLVM bitcode by the build
 * (bucle_add_runtime_fragment in CMakeLists.txt), embedded into the compiler as
 * a byte array, and linked into a module that has declared one of the kernels.
 * Nothing extra ships: the bitcode lives inside the compiler executable.
 *
 * The CRT is reached only through bucle_rt_platform.h, so BUCLE/TOOLCHAIN
 * changes that one header rather than every fragment. These kernels do not
 * include the generated buchar_rt_abi.h: their descriptions spell every buffer
 * `ptr`, because LLVM pointers are opaque and the descriptions were harvested
 * from emitted IR, so the generated C prototypes would say `void*` where the
 * kernels take `double*` and `const bu_i64*`. Giving the description a typed
 * pointer spelling belongs with RUNTIME-7, which owns the kernel ABI contract.
 *
 * Deliberate boundary — these kernels know nothing about ARC or about the
 * BucharDynArray / BucharSparseMatrix payload structs. They take raw buffers
 * and extents; the lowering side extracts those from the payloads, where the
 * layout is already defined, and owns every allocation that ARC must track.
 * That keeps the struct layout stated in exactly one place and keeps every
 * reference-counting decision in the lowering, not here.
 *
 * The two exceptions are the sparse-times-sparse product and the sparse sum,
 * whose result nonzero count is not known before the computation runs. Those
 * allocate their own CSR buffers with malloc and hand them back through out
 * parameters; the caller wraps them in an ARC object and frees them through the
 * ordinary sparse destructor, which already calls free on exactly these three
 * buffers.
 *
 * Dense storage is row-major throughout: A[i*n + j] for an m-by-n matrix.
 * CSR follows the 5-8a payload: row r occupies [rowptr[r], rowptr[r+1]), column
 * indices ascending within a row.
 */

#include "bucle_rt_platform.h"

typedef long long bu_i64;

/* ── dense kernels ──────────────────────────────────────────────────────── */

/* y[m] = A[m*n] * x[n] */
void buchar_linalg_matvec_f64(double* y, const double* a, const double* x,
                              bu_i64 m, bu_i64 n) {
  for (bu_i64 i = 0; i < m; ++i) {
    double acc = 0.0;
    const double* row = a + i * n;
    for (bu_i64 j = 0; j < n; ++j) acc += row[j] * x[j];
    y[i] = acc;
  }
}

/* c[m*n] = a[m*k] * b[k*n].
 * Loop order i-k-j rather than the textbook i-j-k: the inner loop then walks
 * both b and c contiguously, which is the difference between streaming and
 * striding for any matrix that does not fit in cache. */
void buchar_linalg_matmul_f64(double* c, const double* a, const double* b,
                              bu_i64 m, bu_i64 k, bu_i64 n) {
  bucle_rt_zero(c, (size_t)(m * n) * sizeof(double));
  for (bu_i64 i = 0; i < m; ++i) {
    double* crow = c + i * n;
    const double* arow = a + i * k;
    for (bu_i64 p = 0; p < k; ++p) {
      const double aip = arow[p];
      if (aip == 0.0) continue;
      const double* brow = b + p * n;
      for (bu_i64 j = 0; j < n; ++j) crow[j] += aip * brow[j];
    }
  }
}

/* out[n] = a[n] + s*b[n]; s is -1.0 for subtraction and 1.0 for addition. */
void buchar_linalg_axpby_f64(double* out, const double* a, const double* b,
                             double s, bu_i64 n) {
  for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] + s * b[i];
}

/* out[n] = a[n] * s */
void buchar_linalg_scale_f64(double* out, const double* a, double s, bu_i64 n) {
  for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] * s;
}

/* Integer twins. `int` elements are admitted by semantics, and i64 and f64 are
 * both eight bytes, so the width cannot tell the two apart — the caller selects
 * the kernel from the element type it already knows. */
void buchar_linalg_matvec_i64(bu_i64* y, const bu_i64* a, const bu_i64* x,
                              bu_i64 m, bu_i64 n) {
  for (bu_i64 i = 0; i < m; ++i) {
    bu_i64 acc = 0;
    const bu_i64* row = a + i * n;
    for (bu_i64 j = 0; j < n; ++j) acc += row[j] * x[j];
    y[i] = acc;
  }
}

void buchar_linalg_matmul_i64(bu_i64* c, const bu_i64* a, const bu_i64* b,
                              bu_i64 m, bu_i64 k, bu_i64 n) {
  bucle_rt_zero(c, (size_t)(m * n) * sizeof(bu_i64));
  for (bu_i64 i = 0; i < m; ++i) {
    bu_i64* crow = c + i * n;
    const bu_i64* arow = a + i * k;
    for (bu_i64 p = 0; p < k; ++p) {
      const bu_i64 aip = arow[p];
      if (aip == 0) continue;
      const bu_i64* brow = b + p * n;
      for (bu_i64 j = 0; j < n; ++j) crow[j] += aip * brow[j];
    }
  }
}

void buchar_linalg_axpby_i64(bu_i64* out, const bu_i64* a, const bu_i64* b,
                             bu_i64 s, bu_i64 n) {
  for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] + s * b[i];
}

void buchar_linalg_scale_i64(bu_i64* out, const bu_i64* a, bu_i64 s, bu_i64 n) {
  for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] * s;
}

/* ── named kernels behind the builtins (DG-5-Z) ─────────────────────────── */

/* Inner product. Also reachable as `a * b`; both spellings lower to this. */
double buchar_linalg_dot_f64(const double* a, const double* b, bu_i64 n) {
  double acc = 0.0;
  for (bu_i64 i = 0; i < n; ++i) acc += a[i] * b[i];
  return acc;
}

bu_i64 buchar_linalg_dot_i64(const bu_i64* a, const bu_i64* b, bu_i64 n) {
  bu_i64 acc = 0;
  for (bu_i64 i = 0; i < n; ++i) acc += a[i] * b[i];
  return acc;
}

/* Euclidean 2-norm. Computed without an explicit sqrt of a possibly huge sum:
 * scaling by the running maximum keeps `norm(v)` finite when the squares would
 * overflow, which is the difference between a working and a useless norm in an
 * iterative solver's stopping test. */
double buchar_linalg_norm_f64(const double* a, bu_i64 n) {
  double scale = 0.0, ssq = 1.0;
  for (bu_i64 i = 0; i < n; ++i) {
    const double x = a[i] < 0.0 ? -a[i] : a[i];
    if (x == 0.0) continue;
    if (scale < x) {
      const double r = scale / x;
      ssq = 1.0 + ssq * r * r;
      scale = x;
    } else {
      const double r = x / scale;
      ssq += r * r;
    }
  }
  if (scale == 0.0) return 0.0;
  /* sqrt without <math.h>: the platform wrapper defers to the compiler's
   * builtin, which lowers to sqrtsd rather than a libm call. */
  return scale * bucle_rt_sqrt(ssq);
}

/* Integer twin. Returns double, not an integer: a 2-norm is a square root, and
 * rounding it to an integer would be a silently wrong answer rather than a
 * cheaper one. Semantics types `norm(vector[int])` as `float` to match. */
double buchar_linalg_norm_i64(const bu_i64* a, bu_i64 n) {
  double ssq = 0.0;
  for (bu_i64 i = 0; i < n; ++i) {
    const double x = (double)a[i];
    ssq += x * x;
  }
  return bucle_rt_sqrt(ssq);
}

/* c[m*n] = a[m] (x) b[n] — the outer product, rank 1 + rank 1 -> rank 2. */
void buchar_linalg_outer_f64(double* c, const double* a, const double* b,
                             bu_i64 m, bu_i64 n) {
  for (bu_i64 i = 0; i < m; ++i) {
    const double ai = a[i];
    double* row = c + i * n;
    for (bu_i64 j = 0; j < n; ++j) row[j] = ai * b[j];
  }
}

void buchar_linalg_outer_i64(bu_i64* c, const bu_i64* a, const bu_i64* b,
                             bu_i64 m, bu_i64 n) {
  for (bu_i64 i = 0; i < m; ++i) {
    const bu_i64 ai = a[i];
    bu_i64* row = c + i * n;
    for (bu_i64 j = 0; j < n; ++j) row[j] = ai * b[j];
  }
}

/* c[n*m] = transpose of a[m*n]. Writes contiguously and reads with a stride:
 * the opposite choice reads contiguously and scatters, and scattered stores are
 * the more expensive half on every machine this targets. */
void buchar_linalg_transpose_f64(double* c, const double* a, bu_i64 m, bu_i64 n) {
  for (bu_i64 j = 0; j < n; ++j) {
    double* row = c + j * m;
    for (bu_i64 i = 0; i < m; ++i) row[i] = a[i * n + j];
  }
}

void buchar_linalg_transpose_i64(bu_i64* c, const bu_i64* a, bu_i64 m, bu_i64 n) {
  for (bu_i64 j = 0; j < n; ++j) {
    bu_i64* row = c + j * m;
    for (bu_i64 i = 0; i < m; ++i) row[i] = a[i * n + j];
  }
}

/* Elementwise (Hadamard) product — what `*` deliberately does not mean. */
void buchar_linalg_hadamard_f64(double* c, const double* a, const double* b,
                                bu_i64 n) {
  for (bu_i64 i = 0; i < n; ++i) c[i] = a[i] * b[i];
}

void buchar_linalg_hadamard_i64(bu_i64* c, const bu_i64* a, const bu_i64* b,
                                bu_i64 n) {
  for (bu_i64 i = 0; i < n; ++i) c[i] = a[i] * b[i];
}

/* y += s*x, in place. The one builtin that mutates rather than returning, which
 * is why it exists at all: the innermost update of every Krylov solver, where a
 * fresh vector per iteration is the allocation that dominates. */
void buchar_linalg_axpy_f64(double* y, const double* x, double s, bu_i64 n) {
  for (bu_i64 i = 0; i < n; ++i) y[i] += s * x[i];
}

void buchar_linalg_axpy_i64(bu_i64* y, const bu_i64* x, bu_i64 s, bu_i64 n) {
  for (bu_i64 i = 0; i < n; ++i) y[i] += s * x[i];
}

/* ── sparse kernels (CSR) ───────────────────────────────────────────────── */

/* y[m] = A * x[n], A in CSR with m rows. The result is dense: a sparse matrix
 * times a dense vector has no exploitable zero pattern. */
void buchar_linalg_spmv_f64(double* y, const bu_i64* rowptr,
                            const bu_i64* colidx, const double* vals,
                            const double* x, bu_i64 m) {
  for (bu_i64 i = 0; i < m; ++i) {
    double acc = 0.0;
    const bu_i64 end = rowptr[i + 1];
    for (bu_i64 p = rowptr[i]; p < end; ++p) acc += vals[p] * x[colidx[p]];
    y[i] = acc;
  }
}

void buchar_linalg_spmv_i64(bu_i64* y, const bu_i64* rowptr,
                            const bu_i64* colidx, const bu_i64* vals,
                            const bu_i64* x, bu_i64 m) {
  for (bu_i64 i = 0; i < m; ++i) {
    bu_i64 acc = 0;
    const bu_i64 end = rowptr[i + 1];
    for (bu_i64 p = rowptr[i]; p < end; ++p) acc += vals[p] * x[colidx[p]];
    y[i] = acc;
  }
}

/* C = A + s*B, all CSR, A and B both m-by-n. Row-parallel merge of two ascending
 * column runs; s is -1.0 for subtraction. Allocates the result buffers and
 * returns them through the out parameters — the caller wraps them in the ARC
 * object, whose destructor frees exactly these three. Returns 0 on allocation
 * failure, with every out parameter left null.
 *
 * An entry that cancels exactly is dropped, which keeps the invariant the
 * 5-8a finalisation established: a stored zero never exists, so nnz always
 * means what it says. */
int buchar_linalg_spadd_f64(bu_i64** outRowptr, bu_i64** outColidx,
                            double** outVals, bu_i64* outNnz,
                            const bu_i64* arp, const bu_i64* aci,
                            const double* av, const bu_i64* brp,
                            const bu_i64* bci, const double* bv, double s,
                            bu_i64 m) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;

  const bu_i64 upper = arp[m] + brp[m];   /* worst case: no column coincides */
  bu_i64* rp = (bu_i64*)bucle_rt_alloc((size_t)(m + 1) * sizeof(bu_i64));
  bu_i64* ci = (bu_i64*)bucle_rt_alloc((size_t)(upper > 0 ? upper : 1) * sizeof(bu_i64));
  double* vv = (double*)bucle_rt_alloc((size_t)(upper > 0 ? upper : 1) * sizeof(double));
  if (!rp || !ci || !vv) { bucle_rt_free(rp); bucle_rt_free(ci); bucle_rt_free(vv); return 0; }

  bu_i64 w = 0;
  for (bu_i64 i = 0; i < m; ++i) {
    rp[i] = w;
    bu_i64 pa = arp[i], pb = brp[i];
    const bu_i64 ea = arp[i + 1], eb = brp[i + 1];
    while (pa < ea && pb < eb) {
      if (aci[pa] < bci[pb]) {
        ci[w] = aci[pa]; vv[w] = av[pa]; ++w; ++pa;
      } else if (bci[pb] < aci[pa]) {
        ci[w] = bci[pb]; vv[w] = s * bv[pb]; ++w; ++pb;
      } else {
        const double sum = av[pa] + s * bv[pb];
        if (sum != 0.0) { ci[w] = aci[pa]; vv[w] = sum; ++w; }
        ++pa; ++pb;
      }
    }
    while (pa < ea) { ci[w] = aci[pa]; vv[w] = av[pa]; ++w; ++pa; }
    while (pb < eb) { ci[w] = bci[pb]; vv[w] = s * bv[pb]; ++w; ++pb; }
  }
  rp[m] = w;

  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = w;
  return 1;
}

/* C = A * B, all CSR; A is m-by-k, B is k-by-n. Gustavson's algorithm: one pass
 * per row of A, accumulating into a dense scratch row indexed by column, with a
 * marker array recording which columns this row has touched so the scratch never
 * has to be cleared in full.
 *
 * Two passes rather than one: the first counts each row's nonzeros so the exact
 * result size is known before anything is written, the second fills. The
 * alternative — growing the output geometrically — reallocates while holding
 * pointers the caller will own, and the counting pass is cheap next to the
 * multiply itself.
 *
 * Returns 0 on allocation failure, with every out parameter left null. */
int buchar_linalg_spmm_f64(bu_i64** outRowptr, bu_i64** outColidx,
                           double** outVals, bu_i64* outNnz,
                           const bu_i64* arp, const bu_i64* aci,
                           const double* av, const bu_i64* brp,
                           const bu_i64* bci, const double* bv,
                           bu_i64 m, bu_i64 n) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;

  bu_i64* rp = (bu_i64*)bucle_rt_alloc((size_t)(m + 1) * sizeof(bu_i64));
  bu_i64* mark = (bu_i64*)bucle_rt_alloc((size_t)(n > 0 ? n : 1) * sizeof(bu_i64));
  double* acc = (double*)bucle_rt_alloc((size_t)(n > 0 ? n : 1) * sizeof(double));
  if (!rp || !mark || !acc) { bucle_rt_free(rp); bucle_rt_free(mark); bucle_rt_free(acc); return 0; }
  for (bu_i64 j = 0; j < n; ++j) mark[j] = -1;

  /* Pass 1 — count. */
  bu_i64 total = 0;
  for (bu_i64 i = 0; i < m; ++i) {
    rp[i] = total;
    for (bu_i64 pa = arp[i]; pa < arp[i + 1]; ++pa) {
      const bu_i64 p = aci[pa];
      for (bu_i64 pb = brp[p]; pb < brp[p + 1]; ++pb) {
        const bu_i64 j = bci[pb];
        if (mark[j] != i) { mark[j] = i; ++total; }
      }
    }
  }
  rp[m] = total;

  bu_i64* ci = (bu_i64*)bucle_rt_alloc((size_t)(total > 0 ? total : 1) * sizeof(bu_i64));
  double* vv = (double*)bucle_rt_alloc((size_t)(total > 0 ? total : 1) * sizeof(double));
  if (!ci || !vv) { bucle_rt_free(rp); bucle_rt_free(mark); bucle_rt_free(acc); bucle_rt_free(ci); bucle_rt_free(vv); return 0; }
  for (bu_i64 j = 0; j < n; ++j) mark[j] = -1;

  /* Pass 2 — accumulate, then emit each touched column in ascending order.
   * Columns are gathered unordered by the scratch, so each row is sorted before
   * it is written: CSR requires ascending column indices within a row, and every
   * reader here (spadd's merge, spmv, finalisation) depends on that. */
  bu_i64 w = 0;
  for (bu_i64 i = 0; i < m; ++i) {
    const bu_i64 rowStart = w;
    for (bu_i64 pa = arp[i]; pa < arp[i + 1]; ++pa) {
      const bu_i64 p = aci[pa];
      const double aval = av[pa];
      for (bu_i64 pb = brp[p]; pb < brp[p + 1]; ++pb) {
        const bu_i64 j = bci[pb];
        if (mark[j] != i) { mark[j] = i; acc[j] = aval * bv[pb]; ci[w++] = j; }
        else acc[j] += aval * bv[pb];
      }
    }
    /* Insertion sort of this row's column indices: rows are short in the
     * assembled-FEM case this serves, which is the same trade 5-8a's
     * finalisation made for its within-row ordering. */
    for (bu_i64 x = rowStart + 1; x < w; ++x) {
      const bu_i64 key = ci[x];
      bu_i64 y = x - 1;
      while (y >= rowStart && ci[y] > key) { ci[y + 1] = ci[y]; --y; }
      ci[y + 1] = key;
    }
    for (bu_i64 x = rowStart; x < w; ++x) vv[x] = acc[ci[x]];
  }

  bucle_rt_free(mark);
  bucle_rt_free(acc);
  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = total;
  return 1;
}

/* Scale every stored value; the pattern is unchanged, so the caller reuses the
 * source's rowptr/colidx and only needs fresh values. */
void buchar_linalg_spscale_f64(double* out, const double* vals, double s,
                               bu_i64 nnz) {
  for (bu_i64 i = 0; i < nnz; ++i) out[i] = vals[i] * s;
}
