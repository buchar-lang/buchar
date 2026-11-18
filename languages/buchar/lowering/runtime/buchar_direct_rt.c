/* =============================================
 * File: languages\buchar\lowering\runtime\buchar_direct_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR language implementation
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCHAR/7-2B2 - persistent direct-factor resources.
 * BUCHAR/7-2C  - the in-house sparse LU, and the backend seam it arrives behind.
 * BUCHAR/7-2C2 - sparse Cholesky, and the fragment split DG-LA4-A unblocked.
 * BUCHAR/7-2D  - the external provider registry, behind the same table.
 *
 * -- the seam, and why it is here rather than in the compiler ----------------
 *
 * `buchar_direct_analyze`, `buchar_direct_factor` and `buchar_direct_solve`
 * keep their names, their ABI descriptions and their call sites, and are
 * dispatchers over a table of backends. Lowering emits the same three calls it
 * always did and knows nothing about which implementation answers.
 *
 * That is the whole point. Had the backend been selected in the compiler, every
 * new implementation - the native solvers here, the provider loader in 7-2D,
 * each vendor adapter after it - would have been a compiler change, a
 * BUCHAR-product regeneration and a parity run. Behind this table each is C.
 *
 * -- one fragment per backend, since DG-LA4-A ---------------------------------
 *
 * 7-2C planned this split and declined it on evidence: LA4 admitted no header a
 * language-private struct could live in, so splitting would have meant making
 * the analysis and factor state opaque to their own backends and re-exporting
 * nine symbols through the ABI to get it back. It kept one file and wrote a
 * worktree scheduling rule into the roadmap instead - process debt accreting
 * around a rule that was not aimed at this case.
 *
 * DG-LA4-A removed the obstacle rather than the goal: `buchar_rt_shared.h` is
 * one audited header private to BUCHAR's own fragments, and it carries the two
 * payload structs and the vtable. So this file is now the dispatcher and the
 * resources alone, and each backend is a fragment of its own:
 *
 *   buchar_direct_structure_rt.c  shared sparse structural analysis
 *   buchar_direct_dense_rt.c      the dense reference backend
 *   buchar_direct_lu_rt.c         the native sparse LU
 *   buchar_direct_chol_rt.c       the native sparse Cholesky
 *   buchar_direct_provider_rt.c   the external provider registry (7-2D)
 *
 * Each backend fragment exports one symbol per job, and every one of them
 * exports an accessor for its vtable, which is what the fragment mechanism
 * selects on: `provides` is the selection key, so that accessor is the smallest
 * surface that still links. The dispatcher references all five in
 * buchar_direct_init, which is what puts their declarations into the module and
 * pulls each fragment in.
 *
 * 7-2D proved the claim this file made about itself in 7-2C. Adding a whole
 * provider loader - discovery, ABI negotiation, capability matching, module
 * lifetime - changed three things here: one line in buchar_direct_init, the
 * external arm of select_backend, and the release hook the two destructors now
 * call. Everything else was a new file behind the table.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "bucle_rt_status.h"
#include "bucle_rt_workspace.h"
#include "buchar_rt_shared.h"
#include "buchar_rt_abi.h"

#include <stdint.h>

static uint32_t kBucharDirectAnalysisTypeId = BUCLE_RT_ARC_UNREGISTERED;
static uint32_t kBucharDirectFactorTypeId = BUCLE_RT_ARC_UNREGISTERED;

/* Filled once by buchar_direct_init from the four backend fragments. A table of
 * pointers rather than a static initializer, because a static initializer over
 * symbols defined in other fragments would have to name each function
 * individually - four ABI symbols per backend instead of one accessor. */
static const BucharDirectBackend* kBucharDirectBackends[BUCHAR_BACKEND_COUNT];
static int kBucharDirectBackendsReady = 0;

/* BUCHAR/7-2D. Whatever the backend owns and the dispatcher cannot see - a
 * provider's opaque handle, a module reference - goes back FIRST, while the code
 * that frees it is still mapped. Then the plain blocks, as always.
 *
 * Guarded on the ready flag rather than on the backend index alone: a resource
 * cannot exist without analyze having run, and analyze calls buchar_direct_init,
 * so the table is filled - but a destructor is the last place to rely on an
 * argument like that, and the check costs a load. */
static void release_backend_analysis(BucharDirectAnalysis* analysis) {
  if (!kBucharDirectBackendsReady) return;
  if (analysis->backend < 0 || analysis->backend >= BUCHAR_BACKEND_COUNT)
    return;
  const BucharDirectBackend* backend = kBucharDirectBackends[analysis->backend];
  if (backend && backend->release_analysis) backend->release_analysis(analysis);
}

static void release_backend_factor(BucharDirectFactor* factor) {
  if (!kBucharDirectBackendsReady) return;
  if (factor->backend < 0 || factor->backend >= BUCHAR_BACKEND_COUNT) return;
  const BucharDirectBackend* backend = kBucharDirectBackends[factor->backend];
  if (backend && backend->release_factor) backend->release_factor(factor);
}

void buchar_direct_analysis_arc_destructor(void* payload) {
  BucharDirectAnalysis* analysis = (BucharDirectAnalysis*)payload;
  release_backend_analysis(analysis);
  bucle_rt_free(analysis->provider);
  analysis->provider = 0;
  analysis->provider_analysis = 0;
  bucle_rt_free(analysis->rowptr);
  bucle_rt_free(analysis->colidx);
  bucle_rt_free(analysis->cscptr);
  bucle_rt_free(analysis->cscidx);
  bucle_rt_free(analysis->csr_to_csc);
  bucle_rt_free(analysis->column_order);
  bucle_rt_free(analysis->column_order_inv);
  bucle_rt_free(analysis->chol_bptr);
  bucle_rt_free(analysis->chol_bidx);
  bucle_rt_free(analysis->chol_bmap);
  bucle_rt_free(analysis->chol_parent);
  bucle_rt_free(analysis->chol_lptr);
  analysis->rowptr = 0;
  analysis->colidx = 0;
  analysis->cscptr = 0;
  analysis->cscidx = 0;
  analysis->csr_to_csc = 0;
  analysis->column_order = 0;
  analysis->column_order_inv = 0;
  analysis->chol_bptr = 0;
  analysis->chol_bidx = 0;
  analysis->chol_bmap = 0;
  analysis->chol_parent = 0;
  analysis->chol_lptr = 0;
}

void buchar_direct_factor_arc_destructor(void* payload) {
  BucharDirectFactor* factor = (BucharDirectFactor*)payload;
  release_backend_factor(factor);
  bucle_rt_free(factor->provider);
  factor->provider = 0;
  factor->provider_factor = 0;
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
  bucle_rt_free(factor->chol_diag);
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
  factor->chol_diag = 0;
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
  if (!kBucharDirectBackendsReady) {
    kBucharDirectBackends[BUCHAR_BACKEND_DENSE] =
        (const BucharDirectBackend*)buchar_direct_dense_backend();
    kBucharDirectBackends[BUCHAR_BACKEND_NATIVE_LU] =
        (const BucharDirectBackend*)buchar_direct_lu_backend();
    kBucharDirectBackends[BUCHAR_BACKEND_NATIVE_CHOL] =
        (const BucharDirectBackend*)buchar_direct_chol_backend();
    kBucharDirectBackends[BUCHAR_BACKEND_EXTERNAL] =
        (const BucharDirectBackend*)buchar_direct_provider_backend();
    kBucharDirectBackendsReady = 1;
  }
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

/* Policy to backend. BUCHAR/7-2D is the change this comment predicted: `auto`
 * now tries to acquire a provider before it settles for a native backend, and
 * `external_required` is no longer an unconditional refusal.
 *
 * Acquisition happens HERE rather than inside the external backend's analyze,
 * and that is forced by `auto`: whether a provider exists is exactly what `auto`
 * has to know in order to decide, so the answer must be in hand before a backend
 * is chosen. The provider record it fills is a workspace result on the analysis
 * being staged, so a policy that acquires and then fails somewhere later unwinds
 * through the same single abort as everything else.
 *
 * The native backends are tried in table order, so a factor class no native
 * backend serves reports a missing capability rather than quietly reaching the
 * dense one: a silent densification turns a packaging or policy mistake into an
 * out-of-memory or a run that never ends, which is the failure the whole
 * provider policy exists to prevent.
 *
 * Unprefixed, like `validate_pattern` and `same_pattern` beside it: the
 * `buchar_` prefix marks a symbol with linkage, and every fragment-private
 * helper here is bare. It mattered once the vtable became a table filled at
 * init - `static const` initializers let the optimizer fold this away, and a
 * prefixed static that survives -O2 arrives in the harvested runtime ABI as a
 * symbol needing a description it should never have. */
static int32_t select_native(int32_t factor_class, bucle_rt_status* status) {
  /* Native backends in table order, and the external entry is deliberately
   * outside the loop: its `supports` answers zero for every class, because what
   * a provider serves is a run-time fact acquisition alone can establish. */
  for (int32_t backend = BUCHAR_BACKEND_NATIVE_LU;
       backend <= BUCHAR_BACKEND_NATIVE_CHOL; ++backend)
    if (kBucharDirectBackends[backend]->supports(factor_class))
      return backend;
  *status = bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_CAPABILITY, -1);
  return -1;
}

static int32_t select_backend(int64_t policy, int32_t factor_class,
                              void* provider_record,
                              bucle_rt_status* status) {
  *status = bucle_rt_status_ok();
  if (policy == BUCHAR_DFP_DENSE_REFERENCE) {
    if (kBucharDirectBackends[BUCHAR_BACKEND_DENSE]->supports(factor_class))
      return BUCHAR_BACKEND_DENSE;
    *status = bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_CAPABILITY, -1);
    return -1;
  }
  /* `native` never reaches a provider. That is what makes the default
   * deterministic: the same program on the same input gives the same answer
   * whichever optional libraries happen to be installed beside it. */
  if (policy == BUCHAR_DFP_NATIVE) return select_native(factor_class, status);

  if (policy == BUCHAR_DFP_AUTO) {
    const int32_t acquired = (int32_t)buchar_direct_provider_acquire(
        factor_class, provider_record);
    if (acquired == BUCLE_RT_STATUS_OK) return BUCHAR_BACKEND_EXTERNAL;
    /* And otherwise a native backend, never the dense reference: a caller who
     * did not ask to densify must not be given a dense factor because no
     * provider happened to be installed. The acquisition's own reason is
     * discarded here on purpose - under `auto` the absence of a provider is not
     * an error, and reporting one would make an ordinary machine look broken. */
    return select_native(factor_class, status);
  }

  if (policy == BUCHAR_DFP_EXTERNAL_REQUIRED) {
    const int32_t acquired = (int32_t)buchar_direct_provider_acquire(
        factor_class, provider_record);
    if (acquired == BUCLE_RT_STATUS_OK) return BUCHAR_BACKEND_EXTERNAL;
    /* Never a fallback, and the three categories stay distinct: nothing is
     * installed, something is installed and unusable, and something is
     * installed and does not do this. An operator can act on each. */
    *status = bucle_rt_status_at(acquired, -1);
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

  /* Before selection rather than after it: the table the selector reads is
   * filled here, and so is the ARC registration the commit below needs. */
  buchar_direct_init();

  BucharDirectAnalysis staged;
  bucle_rt_zero(&staged, sizeof(staged));

  /* BUCHAR/7-2D opens the workspace BEFORE selection, which 7-2C did after.
   * Selection may now acquire an external provider, and the record holding its
   * module reference has to live somewhere the one abort below can reach.
   *
   * SCRATCH, not result, and the distinction is the whole reason there are two
   * blocks here. `dfp_auto` asks for a provider and then settles for a native
   * backend when there is none, so at the point selection runs nobody yet knows
   * whether this record belongs to the resource - and a `keep` block the
   * resource does not adopt is one that commit hands to nobody, which is a leak
   * rather than an error. So selection writes into scratch, and the record is
   * copied into a result only once an external backend has actually been
   * chosen. Sixteen bytes copied on the one path that has a provider at all.
   *
   * The record's size comes from the provider fragment rather than a constant
   * restated here: the layout is that fragment's alone, and a number stated
   * twice is a layout stated twice. */
  bucle_rt_workspace ws = bucle_rt_ws_open();
  const size_t record_bytes = (size_t)buchar_direct_provider_record_bytes();
  void* probe = bucle_rt_ws_scratch(&ws, 1, record_bytes);
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));

  const int32_t backend = select_backend(
      provider_policy, (int32_t)factor_class, probe, &status);
  if (backend < 0) return bucle_rt_ws_abort(&ws, status);

  /* A native or dense analysis carries no provider at all, so it pays nothing
   * for this path beyond the scratch block commit is about to drop. */
  staged.backend = backend;
  if (backend == BUCHAR_BACKEND_EXTERNAL) {
    /* Point the staged analysis at the scratch record FIRST, so the release
     * hook below has a module reference to give back if this allocation is the
     * thing that fails. */
    staged.provider = probe;
    void* owned = bucle_rt_ws_result(&ws, 1, record_bytes);
    if (bucle_rt_ws_failed(&ws)) {
      release_backend_analysis(&staged);
      return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
          BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));
    }
    bucle_rt_copy(owned, probe, record_bytes);
    staged.provider = owned;
  }

  staged.factor_class = (int32_t)factor_class;
  staged.index_width = (int32_t)index_width;
  staged.rows = rows;
  staged.cols = cols;
  staged.nnz = nnz;

  staged.rowptr = (int64_t*)bucle_rt_ws_result(&ws, rows + 1, sizeof(int64_t));
  staged.colidx = (int64_t*)bucle_rt_ws_result(&ws, nnz, sizeof(int64_t));
  if (bucle_rt_ws_failed(&ws)) {
    release_backend_analysis(&staged);
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));
  }
  bucle_rt_copy(staged.rowptr, rowptr, (size_t)(rows + 1) * sizeof(int64_t));
  if (nnz > 0)
    bucle_rt_copy(staged.colidx, colidx, (size_t)nnz * sizeof(int64_t));

  status = kBucharDirectBackends[backend]->analyze(&ws, &staged);
  if (status.category != BUCLE_RT_STATUS_OK) {
    /* The same hook the destructor calls, on the staged copy. One cleanup path
     * for both, which is what keeps failure atomicity a mechanism rather than a
     * second implementation nobody exercises. */
    release_backend_analysis(&staged);
    return bucle_rt_ws_abort(&ws, status);
  }

  BucharDirectAnalysis* analysis =
      (BucharDirectAnalysis*)bucle_arc_alloc(kBucharDirectAnalysisTypeId);
  if (!analysis) {
    release_backend_analysis(&staged);
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));
  }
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

  buchar_direct_init();
  bucle_rt_workspace ws = bucle_rt_ws_open();
  bucle_rt_status status = kBucharDirectBackends[analysis->backend]->factor(
      &ws, &staged, analysis, values);
  if (status.category != BUCLE_RT_STATUS_OK) {
    /* The external backend takes its own module reference partway through its
     * factor, so a failure after that point has one to give back. The staged
     * copy is where it lives, and this is the same hook the destructor calls. */
    release_backend_factor(&staged);
    return bucle_rt_ws_abort(&ws, status);
  }

  BucharDirectFactor* factor =
      (BucharDirectFactor*)bucle_arc_alloc(kBucharDirectFactorTypeId);
  if (!factor) {
    release_backend_factor(&staged);
    return bucle_rt_ws_abort(&ws, bucle_rt_status_at(
        BUCLE_RT_STATUS_ALLOCATION_FAILED, -1));
  }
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
  if (!buchar_checked_product(factor->rows, rhs_count, &work_count))
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  buchar_direct_init();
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

  const bucle_rt_status status = kBucharDirectBackends[factor->backend]->solve(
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
