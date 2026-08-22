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
 * changes that one header rather than every fragment.
 *
 * BUCLE/RUNTIME-7 (7-A) closed DG-RT-C's last exception. These kernels used to
 * be the one fragment that could not include its own generated header, because
 * the descriptions spelled every buffer `ptr` - LLVM pointers are opaque and
 * RUNTIME-0 harvested the signatures from emitted IR - so the generated C
 * prototypes said `void*` where the kernels take `double*` and
 * `const int64_t*`, which is an incompatible declaration in C rather than
 * merely a coarser one. buchar_abi.json now carries a typed `buf:` spelling and
 * every signature below is generated from it, so a drift between the two is a
 * compile error rather than a comment nobody reads.
 *
 * DG-RT-F fixes the aliasing contract per parameter, and `restrict` in a
 * signature below IS that contract. The elementwise kernels - scale, hadamard,
 * axpy, axpby, spscale - deliberately carry none, because the standard library
 * calls them with the destination aliasing a source: `scale_into(f, d, ref d)`
 * is how sparse.bu spells a Krylov direction update and how it clears a vector.
 * The reducing and structural kernels carry it on every buffer, because a
 * destination that aliased a source there would read values the same call has
 * already overwritten. Removing a `restrict` is always safe; adding one to an
 * elementwise kernel makes existing standard-library calls undefined.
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
 * allocate their own CSR buffers and hand them back through out parameters; the
 * caller wraps them in an ARC object and frees them through the ordinary sparse
 * destructor, which already calls free on exactly these three buffers.
 *
 * BUCLE/RUNTIME-7 (7-E) states that as a contract rather than leaving it as
 * precedent. Both kernels allocate through a bucle_rt_workspace, which owns the
 * bookkeeping and not the allocation policy: a request is sticky-failing so one
 * test replaces one null check per block, scratch and result are distinguished
 * at request time, and every exit runs through exactly one terminator - abort,
 * which frees the whole table so a failed kernel leaves its out parameters null
 * and nothing half-built, or commit, which drops the scratch and releases the
 * results as plain allocations the ARC destructor can free. The four
 * hand-written free lists that used to encode this are gone, and the byte-count
 * overflow the sizes were computed with is now the door's to check. See
 * bucle_rt_workspace.h.
 *
 * Dense storage is row-major throughout: A[i*n + j] for an m-by-n matrix.
 * CSR follows the 5-8a payload: row r occupies [rowptr[r], rowptr[r+1]), column
 * indices ascending within a row.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_workspace.h"
#include "buchar_rt_abi.h"

/* Exactly the generated header's index type, so a prototype and a definition
 * below are the same type rather than two spellings that happen to agree. */
typedef int64_t bu_i64;

/* ── dense kernels ──────────────────────────────────────────────────────── */

/* y[m] = A[m*n] * x[n] */
void buchar_linalg_matvec_f64(double* restrict y, const double* restrict a,
                              const double* restrict x, int64_t m, int64_t n) {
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
void buchar_linalg_matmul_f64(double* restrict c, const double* restrict a,
                              const double* restrict b, int64_t m, int64_t k,
                              int64_t n) {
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
                             double s, int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] + s * b[i];
}

/* out[n] = a[n] * s */
void buchar_linalg_scale_f64(double* out, const double* a, double s,
                             int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] * s;
}

/* Integer twins. `int` elements are admitted by semantics, and i64 and f64 are
 * both eight bytes, so the width cannot tell the two apart — the caller selects
 * the kernel from the element type it already knows. */
void buchar_linalg_matvec_i64(int64_t* restrict y, const int64_t* restrict a,
                              const int64_t* restrict x, int64_t m,
                              int64_t n) {
  for (bu_i64 i = 0; i < m; ++i) {
    bu_i64 acc = 0;
    const bu_i64* row = a + i * n;
    for (bu_i64 j = 0; j < n; ++j) acc += row[j] * x[j];
    y[i] = acc;
  }
}

void buchar_linalg_matmul_i64(int64_t* restrict c, const int64_t* restrict a,
                              const int64_t* restrict b, int64_t m, int64_t k,
                              int64_t n) {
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

void buchar_linalg_axpby_i64(int64_t* out, const int64_t* a, const int64_t* b,
                             int64_t s, int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] + s * b[i];
}

void buchar_linalg_scale_i64(int64_t* out, const int64_t* a, int64_t s,
                             int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] * s;
}

/* ── named kernels behind the builtins (DG-5-Z) ─────────────────────────── */

/* Inner product. Also reachable as `a * b`; both spellings lower to this. */
double buchar_linalg_dot_f64(const double* a, const double* b, int64_t n) {
  double acc = 0.0;
  for (bu_i64 i = 0; i < n; ++i) acc += a[i] * b[i];
  return acc;
}

bu_i64 buchar_linalg_dot_i64(const int64_t* a, const int64_t* b, int64_t n) {
  bu_i64 acc = 0;
  for (bu_i64 i = 0; i < n; ++i) acc += a[i] * b[i];
  return acc;
}

/* Euclidean 2-norm. Computed without an explicit sqrt of a possibly huge sum:
 * scaling by the running maximum keeps `norm(v)` finite when the squares would
 * overflow, which is the difference between a working and a useless norm in an
 * iterative solver's stopping test. */
double buchar_linalg_norm_f64(const double* a, int64_t n) {
  /* BUCLE/RUNTIME-7 (7-D): non-finite operands are settled before the scaled
   * recurrence runs, because the recurrence cannot represent either answer and
   * got both wrong in ways that read as success:
   *
   *   all NaN    ->  0.0    every comparison against a NaN is false, so the
   *                         running maximum never fired, `scale` stayed 0, and
   *                         the "nothing but zeros" arm answered 0. A solver
   *                         testing this residual against a tolerance saw
   *                         convergence and returned ns_success on a NaN answer.
   *   two Inf    ->  NaN    the second infinity took the `else` arm, where
   *                         Inf/Inf is NaN and poisoned the running sum.
   *
   * One infinity was already right, and a NaN mixed with finite values was too,
   * which is what let both defects survive: they need a whole vector of one
   * kind to show.
   *
   * The tests are arithmetic rather than <math.h> classifiers, which a fragment
   * has no door to: `v != v` holds only for NaN, and for a non-zero x,
   * `x * 0.5 == x` holds only for an infinity. Both are measured to survive -O2
   * here - clang may not fold them without -ffinite-math-only, which this
   * fragment is not built with.
   *
   * Each returns the observed value rather than a synthesized one, so a NaN
   * keeps its payload and no infinity constant is needed. */
  double scale = 0.0, ssq = 1.0, infinite = 0.0;
  int sawInfinite = 0;
  for (bu_i64 i = 0; i < n; ++i) {
    const double v = a[i];
    if (v != v) return v;                    /* NaN dominates everything */
    const double x = v < 0.0 ? -v : v;
    if (x == 0.0) continue;
    if (x * 0.5 == x) {                      /* infinite; keep scanning for a
                                              * NaN, which would outrank it */
      sawInfinite = 1;
      infinite = x;
      continue;
    }
    if (scale < x) {
      const double r = scale / x;
      ssq = 1.0 + ssq * r * r;
      scale = x;
    } else {
      const double r = x / scale;
      ssq += r * r;
    }
  }
  if (sawInfinite) return infinite;
  if (scale == 0.0) return 0.0;
  /* sqrt without <math.h>: the platform wrapper defers to the compiler's
   * builtin, which lowers to sqrtsd rather than a libm call. */
  return scale * bucle_rt_sqrt(ssq);
}

/* BUCLE/RUNTIME-7 (7-D): set and copy, as themselves rather than as arithmetic.
 *
 * The standard library spelled both through `scale_into`, and one of the two
 * was wrong for it. Clearing was `scale_into(0., d, ref d)`, and multiplying by
 * zero does not clear: 0 * Inf and 0 * NaN are both NaN, so a workspace vector
 * that had gone non-finite stayed non-finite through the clear that was meant
 * to reset it, and the next iteration started from poison. Copying was
 * `scale_into(1., s, ref d)`, which is numerically correct - 1 * x is x for
 * every x including NaN and -0.0 - but spends a multiply per element on a move
 * the compiler would otherwise turn into memcpy.
 *
 * Neither reads the destination, so both are correct under exact overlap and
 * neither destination carries `restrict`. */
void buchar_linalg_fill_f64(double* d, double value, int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) d[i] = value;
}

void buchar_linalg_fill_i64(int64_t* d, int64_t value, int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) d[i] = value;
}

void buchar_linalg_copy_f64(double* d, const double* a, int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) d[i] = a[i];
}

void buchar_linalg_copy_i64(int64_t* d, const int64_t* a, int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) d[i] = a[i];
}

/* Integer twin. Returns double, not an integer: a 2-norm is a square root, and
 * rounding it to an integer would be a silently wrong answer rather than a
 * cheaper one. Semantics types `norm(vector[int])` as `float` to match. */
double buchar_linalg_norm_i64(const int64_t* a, int64_t n) {
  double ssq = 0.0;
  for (bu_i64 i = 0; i < n; ++i) {
    const double x = (double)a[i];
    ssq += x * x;
  }
  return bucle_rt_sqrt(ssq);
}

/* c[m*n] = a[m] (x) b[n] — the outer product, rank 1 + rank 1 -> rank 2. */
void buchar_linalg_outer_f64(double* restrict c, const double* restrict a,
                             const double* restrict b, int64_t m, int64_t n) {
  for (bu_i64 i = 0; i < m; ++i) {
    const double ai = a[i];
    double* row = c + i * n;
    for (bu_i64 j = 0; j < n; ++j) row[j] = ai * b[j];
  }
}

void buchar_linalg_outer_i64(int64_t* restrict c, const int64_t* restrict a,
                             const int64_t* restrict b, int64_t m, int64_t n) {
  for (bu_i64 i = 0; i < m; ++i) {
    const bu_i64 ai = a[i];
    bu_i64* row = c + i * n;
    for (bu_i64 j = 0; j < n; ++j) row[j] = ai * b[j];
  }
}

/* c[n*m] = transpose of a[m*n]. Writes contiguously and reads with a stride:
 * the opposite choice reads contiguously and scatters, and scattered stores are
 * the more expensive half on every machine this targets. */
void buchar_linalg_transpose_f64(double* restrict c, const double* restrict a,
                                 int64_t m, int64_t n) {
  for (bu_i64 j = 0; j < n; ++j) {
    double* row = c + j * m;
    for (bu_i64 i = 0; i < m; ++i) row[i] = a[i * n + j];
  }
}

void buchar_linalg_transpose_i64(int64_t* restrict c,
                                 const int64_t* restrict a, int64_t m,
                                 int64_t n) {
  for (bu_i64 j = 0; j < n; ++j) {
    bu_i64* row = c + j * m;
    for (bu_i64 i = 0; i < m; ++i) row[i] = a[i * n + j];
  }
}

/* Elementwise (Hadamard) product — what `*` deliberately does not mean. */
void buchar_linalg_hadamard_f64(double* c, const double* a, const double* b,
                                int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) c[i] = a[i] * b[i];
}

void buchar_linalg_hadamard_i64(int64_t* c, const int64_t* a, const int64_t* b,
                                int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) c[i] = a[i] * b[i];
}

/* y += s*x, in place. The one builtin that mutates rather than returning, which
 * is why it exists at all: the innermost update of every Krylov solver, where a
 * fresh vector per iteration is the allocation that dominates. */
void buchar_linalg_axpy_f64(double* y, const double* x, double s, int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) y[i] += s * x[i];
}

void buchar_linalg_axpy_i64(int64_t* y, const int64_t* x, int64_t s,
                            int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) y[i] += s * x[i];
}

/* ── sparse kernels (CSR) ───────────────────────────────────────────────── */

/* y[m] = A * x[n], A in CSR with m rows. The result is dense: a sparse matrix
 * times a dense vector has no exploitable zero pattern. */
void buchar_linalg_spmv_f64(double* restrict y, const int64_t* restrict rowptr,
                            const int64_t* restrict colidx,
                            const double* restrict vals,
                            const double* restrict x, int64_t m) {
  for (bu_i64 i = 0; i < m; ++i) {
    double acc = 0.0;
    const bu_i64 end = rowptr[i + 1];
    for (bu_i64 p = rowptr[i]; p < end; ++p) acc += vals[p] * x[colidx[p]];
    y[i] = acc;
  }
}

void buchar_linalg_spmv_i64(int64_t* restrict y,
                            const int64_t* restrict rowptr,
                            const int64_t* restrict colidx,
                            const int64_t* restrict vals,
                            const int64_t* restrict x, int64_t m) {
  for (bu_i64 i = 0; i < m; ++i) {
    bu_i64 acc = 0;
    const bu_i64 end = rowptr[i + 1];
    for (bu_i64 p = rowptr[i]; p < end; ++p) acc += vals[p] * x[colidx[p]];
    y[i] = acc;
  }
}

/* C = A + s*B, all CSR, A and B both m-by-n. Row-parallel merge of two ascending
 * column runs; s is -1.0 for subtraction. Allocates the result buffers through
 * a workspace and returns them through the out parameters — the caller wraps
 * them in the ARC object, whose destructor frees exactly these three. On
 * allocation failure the abort gives every block back, every out parameter is
 * left null, and the status carries BUCLE_RT_STATUS_ALLOCATION_FAILED.
 *
 * `upper` is a sum of two indices and each buffer's byte count is a product, so
 * both are now checked: the workspace rejects a negative extent, which is how an
 * overflowed sum arrives, and a byte count that would wrap size_t. It also
 * carries the `upper > 0 ? upper : 1` this used to spell at each call, so an
 * empty result still yields three distinct freeable buffers.
 *
 * An entry that cancels exactly is dropped, which keeps the invariant the
 * 5-8a finalisation established: a stored zero never exists, so nnz always
 * means what it says. */
bucle_rt_status buchar_linalg_spadd_f64(int64_t** restrict outRowptr,
                                        int64_t** restrict outColidx,
                                        double** restrict outVals,
                                        int64_t* restrict outNnz,
                                        const int64_t* restrict arp,
                                        const int64_t* restrict aci,
                                        const double* restrict av,
                                        const int64_t* restrict brp,
                                        const int64_t* restrict bci,
                                        const double* restrict bv, double s, int64_t m) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;

  bucle_rt_workspace ws = bucle_rt_ws_open();
  const bu_i64 upper = arp[m] + brp[m];   /* worst case: no column coincides */
  bu_i64* rp = (bu_i64*)bucle_rt_ws_result(&ws, m + 1, sizeof(bu_i64));
  bu_i64* ci = (bu_i64*)bucle_rt_ws_result(&ws, upper, sizeof(bu_i64));
  double* vv = (double*)bucle_rt_ws_result(&ws, upper, sizeof(double));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, m));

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

  bucle_rt_ws_commit(&ws);
  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = w;
  return bucle_rt_status_ok();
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
 * On allocation failure every out parameter is left null and the status
 * carries BUCLE_RT_STATUS_ALLOCATION_FAILED, whose position is the row the
 * failing pass had reached - the counting pass reports the row count itself,
 * since it had already sized the whole result.
 *
 * This is the kernel the workspace was designed against, because it is the one
 * that already had the shape a factorization has: it mixes scratch (mark, acc)
 * with result buffers (rowptr, colidx, vals), and it requests two of the results
 * *after* the counting pass has already filled a third. The second failure path
 * therefore had to free a five-pointer set naming both kinds, written out by
 * hand and correct only as long as nobody added a sixth. Abort now frees exactly
 * that set because it is the table, and commit frees exactly the scratch because
 * that is what the flags say. */
bucle_rt_status buchar_linalg_spmm_f64(int64_t** restrict outRowptr,
                                       int64_t** restrict outColidx,
                                       double** restrict outVals, int64_t* restrict outNnz,
                                       const int64_t* restrict arp,
                                       const int64_t* restrict aci,
                                       const double* restrict av,
                                       const int64_t* restrict brp,
                                       const int64_t* restrict bci,
                                       const double* restrict bv, int64_t m, int64_t n) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;

  bucle_rt_workspace ws = bucle_rt_ws_open();
  bu_i64* rp   = (bu_i64*)bucle_rt_ws_result(&ws, m + 1, sizeof(bu_i64));
  bu_i64* mark = (bu_i64*)bucle_rt_ws_scratch(&ws, n, sizeof(bu_i64));
  double* acc  = (double*)bucle_rt_ws_scratch(&ws, n, sizeof(double));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, 0));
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

  bu_i64* ci = (bu_i64*)bucle_rt_ws_result(&ws, total, sizeof(bu_i64));
  double* vv = (double*)bucle_rt_ws_result(&ws, total, sizeof(double));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, m));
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

  bucle_rt_ws_commit(&ws);   /* frees mark and acc; releases rp, ci, vv */
  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = total;
  return bucle_rt_status_ok();
}

/* Scale every stored value; the pattern is unchanged, so the caller reuses the
 * source's rowptr/colidx and only needs fresh values. */
void buchar_linalg_spscale_f64(double* out, const double* vals, double s,
                               int64_t nnz) {
  for (bu_i64 i = 0; i < nnz; ++i) out[i] = vals[i] * s;
}
