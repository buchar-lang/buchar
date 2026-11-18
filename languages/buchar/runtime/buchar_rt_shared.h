/* =============================================
 * File: languages\buchar\runtime\buchar_rt_shared.h
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR language implementation
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * DG-LA4-A - the one header BUCHAR's own runtime fragments may share.
 *
 * LA4's purpose is negative: a fragment restates neither a CRT declaration, nor
 * an ARC layout, nor a string layout, nor an allocation convention of its own.
 * Its implementation was an allowlist of includes, which is cheap to check and
 * was correct for every case its author had. BUCHAR/7-2C found the case they did
 * not have - two fragments of one language needing to agree on that language's
 * own struct, about which no BUCLE header has any opinion - and paid for it in
 * process debt rather than in code: it kept one 1300-line fragment and wrote a
 * worktree scheduling rule into the roadmap to keep two future phases apart.
 *
 * So the allowlist grows by exactly one category, scoped to a single language's
 * own fragments, and `tests/runtime/check_runtime_fragments.py` now ENFORCES the
 * three limits that category has, where the original rule only trusted them:
 *
 *   1. this header includes only BUCLE-owned fragment headers and freestanding
 *      C headers - never buchar_rt_abi.h, never another language's anything;
 *   2. it declares no CRT symbol and no `bucle_*` symbol, so the platform door
 *      and the ARC/workspace/status conventions still have exactly one spelling;
 *   3. it defines no type name a BUCLE-owned header already defines.
 *
 * What belongs here is what two of BUCHAR's own fragments must agree on and core
 * has no opinion about: a resource payload struct, and a backend vtable. What
 * does not belong here is anything a third party could need - that is an ABI
 * symbol with a description in buchar_abi.json, not a shared header - and
 * anything only one fragment reads, which stays private to that fragment.
 *
 * A fragment of another language must never include this file. Nothing about
 * BUCHAR's direct-solver resources is portable, and cross-language sharing is a
 * coupling hazard the audit rejects by name rather than by convention.
 */

#ifndef BUCHAR_RT_SHARED_H
#define BUCHAR_RT_SHARED_H

#include <stdint.h>

#include "bucle_rt_status.h"
#include "bucle_rt_workspace.h"

/* -- BUCHAR/7-2B2, 7-2C, 7-2C2: the direct-solver resources and backend seam --
 *
 * `buchar_direct_analyze`, `buchar_direct_factor` and `buchar_direct_solve` are
 * three fixed ABI symbols that dispatch over a table of backends. The table is
 * the architectural seam: a new implementation - the native LU, the sparse
 * Cholesky beside it, 7-2D's loaded external providers - is C behind this table
 * rather than a compiler change, a BUCHAR-product regeneration and a parity run.
 *
 * The vtable is NOT the external ABI. It is private to BUCHAR's own fragments
 * and free to change in any phase; 7-2D's provider header is a frozen deployment
 * contract derived from two independent implementations, not from this one.
 *
 * An analysis records the backend that built it and every later operation reads
 * it from there, so "an analysis created by one backend is never factored by
 * another" is structural rather than a rule checked at each call. */

/* The one overflow guard every direct-solver fragment needs, stated once. An
 * extent product that wraps is an INVALID_INPUT the caller can see, never a
 * negative byte count the workspace would have to catch a step later.
 *
 * `static inline` rather than `static`: a fragment that does not multiply two
 * extents still includes this header, and an unused `static` is a warning while
 * an unused `static inline` is nothing at all. */
static inline int buchar_checked_product(int64_t a, int64_t b,
                                         int64_t* result) {
  if (a < 0 || b < 0) return 0;
  if (a != 0 && b > INT64_MAX / a) return 0;
  *result = a * b;
  return 1;
}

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

/* Backends, in table order. One entry is one implementation of one family of
 * factor classes, which is why the native solver is two: the sparse LU and the
 * sparse Cholesky share a structural analysis and no numeric code at all, and
 * `supports` is what separates them.
 *
 * BUCHAR/7-2D appends ONE entry for every loaded external provider rather than
 * one per provider, and that is the whole shape of the registry. A provider is
 * discovered at run time, so it cannot have a compile-time table slot; what it
 * has instead is a record hanging off the resource, and the single external
 * entry is a backend whose mathematics is "call through whatever record this
 * resource carries". Two consequences worth naming: the table stays a fixed
 * array with no growth path to get wrong, and `supports` cannot answer for the
 * external entry - capability matching happens during acquisition, against the
 * provider's own advertised bits, which is the only place the answer exists. */
enum {
  BUCHAR_BACKEND_DENSE       = 0,
  BUCHAR_BACKEND_NATIVE_LU   = 1,
  BUCHAR_BACKEND_NATIVE_CHOL = 2,
  BUCHAR_BACKEND_EXTERNAL    = 3,
  BUCHAR_BACKEND_COUNT       = 4
};

/* Both payloads carry every backend's state. A few null pointers per resource
 * cost nothing beside a factorization, and the alternative - a union, or an
 * untyped buffer table - buys those bytes back by making the destructor unable
 * to say what it is freeing. Every pointer here is owned by the resource, and
 * the destructor frees each unconditionally: bucle_rt_free(0) is free(0). */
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

  /* Shared sparse structural analysis (buchar_direct_structure_rt.c). The
   * private column-oriented pattern, the position map from CSR entry to CSC
   * entry, and the fill-reducing column order.
   *
   * These are exactly what a change of VALUES cannot invalidate, which is what
   * makes the reuse contract sound. Under partial pivoting the row permutation
   * and the realized L/U patterns depend on the values and live on the factor
   * instead - the same fact that stops the LU factor being sized here. */
  int64_t* cscptr;
  int64_t* cscidx;
  int64_t* csr_to_csc;
  int64_t* column_order;      /* Q: factor column k is matrix column Q[k] */
  int64_t* column_order_inv;  /* Qinv[Q[k]] == k */

  /* Sparse Cholesky structural analysis (buchar_direct_chol_rt.c).
   *
   * Cholesky, unlike LU, can size its factor before building it: it takes no
   * value-dependent pivots, so the elimination tree and the column counts of L
   * follow from the pattern alone. That is the whole reason this phase exists as
   * a separate backend rather than as a factor class of the LU one.
   *
   * `chol_bptr`/`chol_bidx` are the UPPER triangle of B = P A P^T in CSC, where
   * B(i,j) = A(Q[i],Q[j]), with each column's diagonal slot reserved last -
   * present whether or not A stores that diagonal entry, so a structurally
   * absent diagonal is a zero pivot rather than a missing position.
   * `chol_bmap` sends each CSR entry to its slot there, or to -1 when it falls
   * in the strict lower triangle and is therefore read through its mirror.
   * `chol_parent` is the elimination tree, `chol_lptr` the column pointers of L,
   * and their sizes are the structures a supernodal Generation 2 needs. */
  int64_t* chol_bptr;
  int64_t* chol_bidx;
  int64_t* chol_bmap;
  int64_t* chol_parent;
  int64_t* chol_lptr;

  /* External provider backend (buchar_direct_provider_rt.c).
   *
   * `provider` is a BucharDirectProvider - the loaded module reference, the
   * negotiated function table, and the options this resource was created with.
   * It is a plain block the dispatcher frees like any other, which is what puts
   * it in this list rather than behind an accessor; what it POINTS AT is not,
   * and the backend's release hook is what closes the module and hands the
   * provider its own handle back.
   *
   * ONE PROVIDER RECORD PER RESOURCE, each holding its own module reference,
   * which is the ownership rule the phase asks for stated as a data structure:
   * a module stays mapped while any resource derived from it is alive, and
   * there is no global count for a caller to get wrong. A factor takes a second
   * reference rather than borrowing the analysis's, so releasing an analysis
   * cannot unmap a module a live factor still calls into. */
  void* provider;
  void* provider_analysis;  /* the provider's own opaque handle */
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

  /* Native backends. `lptr`/`lidx`/`lval` are a lower-triangular factor in CSC
   * with the diagonal stored FIRST in each column, which both native backends
   * share: the LU writes a unit diagonal there and the Cholesky writes its own,
   * and either way a solve indexes a column without a special case.
   *
   * The LU adds U and the row permutation partial pivoting chose. The Cholesky
   * takes no row permutation - that is what pivot-free means - and adds D, which
   * is null for LLT and the block diagonal for LDLT. */
  int64_t* lptr;
  int64_t* lidx;
  double*  lval;
  int64_t* uptr;
  int64_t* uidx;
  double*  uval;
  int64_t* row_perm;      /* factor row i is matrix row row_perm[i] */
  int64_t* row_perm_inv;
  int64_t* column_order;  /* Q, copied so solve reads only the factor */
  double*  chol_diag;     /* D of L D L^T; null for LLT */

  /* External provider backend. Its own module reference and its own provider
   * handle; see the matching fields on the analysis. */
  void* provider;
  void* provider_factor;
} BucharDirectFactor;

/* One backend. The dispatcher owns everything common - argument validation, the
 * pattern copy, the ARC allocation, and the workspace whose single abort frees a
 * failed attempt entirely - so a backend implements only its own mathematics and
 * requests its own memory from the workspace it is handed. */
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
  /* Non-zero when this backend implements that factor class. Answered from a
   * compile-time fact, so the external backend returns zero for every class:
   * what an external provider serves is known only once one has been loaded and
   * queried, and acquisition matches capabilities there. */
  int (*supports)(int32_t factor_class);

  /* BUCHAR/7-2D. Release what the DISPATCHER cannot see, and only that.
   *
   * Null for the three built-in backends, whose whole state is the plain
   * buffers on the two payloads - the dispatcher frees those and always did.
   * The external backend is the case that needed a hook: a provider handle is
   * freed by the provider that minted it and by nothing else, and a module
   * reference is dropped through the loader, neither of which is a
   * `bucle_rt_free`.
   *
   * Called exactly once per resource, from the ARC destructor, and once more on
   * the STAGED copy when a create fails - the same hook on both paths, which is
   * what makes failure atomicity one mechanism instead of two. It must
   * therefore leave what it released null, and must not free the plain blocks
   * the dispatcher owns. */
  void (*release_analysis)(BucharDirectAnalysis* analysis);
  void (*release_factor)(BucharDirectFactor* factor);
} BucharDirectBackend;

#endif /* BUCHAR_RT_SHARED_H */
