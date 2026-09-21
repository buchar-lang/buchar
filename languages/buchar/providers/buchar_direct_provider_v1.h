/* =============================================
 * File: languages\buchar\providers\buchar_direct_provider_v1.h
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR language implementation
 *
 * BUCHAR/7-2D - the frozen external direct-solver provider ABI, version 1.
 *
 * THIS IS THE ONLY FILE A THIRD-PARTY ADAPTER INCLUDES FROM THIS REPOSITORY.
 * No compiler-private header crosses this line, and nothing here depends on a
 * BUCLE or BUCHAR header: it is self-contained over <stdint.h> and <stddef.h>,
 * which are freestanding. An adapter is buildable against this one file with no
 * BUCHAR checkout at all.
 *
 * -- what a provider is ------------------------------------------------------
 *
 * A dynamic library exporting exactly one symbol,
 * `buchar_direct_provider_v1_query`, which hands back a table of capability
 * bits and five function pointers. Everything a BUCHAR program does with a
 * direct sparse factorization - analyze a pattern, factor values against it,
 * solve, release either resource - it does through that table.
 *
 * The provider is optional. BUCHAR ships a native sparse LU and a native sparse
 * Cholesky, and a program with no provider pack installed solves with them; a
 * provider is reached only under the `dfp_auto` and `dfp_external_required`
 * policies. Nothing in a BUCHAR program names a provider, and no vendor name
 * appears anywhere in BUCHAR's semantics.
 *
 * -- designed against two vendor interfaces, on paper ------------------------
 *
 * 7-2E builds a SuperLU adapter and 7-2F a oneMKL PARDISO one, and this header
 * was fixed only once both were shown to fit. Designing an ABI against the one
 * implementation being written is how it acquires that implementation's shape.
 * What each demanded, and where it landed:
 *
 *   PARDISO's phase model      analyze / factor / solve are separate calls with
 *                              their own handles, which is phases 11, 22 and 33
 *                              exactly; release is phase -1 and is the two
 *                              release entry points.
 *   PARDISO's `mtype` classes  BUCHAR_DIRECT_PROVIDER_CLASS_*, which an adapter
 *                              maps: LLT to 2, LDLT to -2, LU to 11.
 *   Bunch-Kaufman LDLT         a factor class rather than an algorithm, so a
 *                              provider that pivots symmetrically and one that
 *                              does not both advertise CAP_LDLT.
 *   PARDISO thread control     `thread_count`, an input rather than an ambient
 *                              environment variable, so a reproducible run
 *                              stays reproducible on someone else's machine.
 *   PARDISO's CSR input        the matrix descriptor IS CSR, which is BUCHAR's
 *                              canonical representation, so that adapter
 *                              converts nothing.
 *   SuperLU's column input     CSR of A is CSC of A^T, so that adapter's
 *                              conversion is a pattern transpose it keeps in
 *                              its own analysis handle. This ABI does not
 *                              mention CSC, because which orientation a backend
 *                              wants is not observable.
 *   SuperLU's SamePattern      the analysis handle IS fixed-pattern reuse, and
 *                              CAP_PATTERN_REUSE is what advertises it. The
 *                              value-dependent SamePattern_SameRowPerm has no
 *                              bit and must never be reported as this one.
 *   Both, multiple RHS         `rhs_count` over column-major dense blocks, the
 *                              layout both vendors take natively.
 *   Neither, sparse QR         CAP_QR exists and both will report it false.
 *
 * -- what never crosses this boundary ----------------------------------------
 *
 * No C++ type, no STL type, no exception, no vendor structure, and no BUCHAR
 * ARC payload. Every argument is a fixed-width C scalar, a pointer to caller
 * memory, or an opaque handle the provider itself minted.
 *
 * EVERY PROVIDER ALLOCATION IS RELEASED BY THAT PROVIDER. A handle returned by
 * `analyze` is freed by `release_analysis` and by nothing else; the same for
 * `factor` and `release_factor`. BUCHAR never calls `free` on a provider
 * pointer, and a provider never frees a BUCHAR buffer. An adapter and the
 * program it serves may be linked against different C runtimes, and a block
 * allocated in one and freed in the other corrupts both heaps.
 *
 * -- buffer lifetime ---------------------------------------------------------
 *
 * The program owns every buffer it passes in and guarantees it for the duration
 * of the call and no longer. A provider that needs the pattern after `analyze`
 * returns must copy it into its own analysis handle. Concretely:
 *
 *   analyze   `pattern->rowptr` and `pattern->colidx` are live for the call.
 *   factor    `matrix->values` is live for the call. Its pattern is the one
 *             `analyze` saw and the program has already checked that, so a
 *             provider may assume it rather than re-verify it.
 *   solve     `rhs` is read and `solution` is written during the call.
 *
 * -- capabilities describe what is observable --------------------------------
 *
 * A capability bit answers a question a caller could otherwise answer only by
 * trying: does this provider do LDLT, does it take complex values, can it take
 * several right-hand sides at once. There is no `supernodal` bit and there will
 * not be one, because how a factorization is organized changes no answer the
 * program can see. A provider that advertises a bit and then reports
 * UNSUPPORTED for it is a defective provider; BUCHAR reports that as a missing
 * capability rather than pretending, and does not fall back.
 *
 * -- versioning --------------------------------------------------------------
 *
 * `abi_version` and `struct_size` are the first two fields of the table and
 * that is frozen: a future version 2 may reorder or retype everything after
 * them, and a version-1 host reading a version-2 table must be able to see the
 * mismatch before it reads anything else. The query function takes the
 * requested version so a provider supporting both can answer either; a provider
 * supporting only one returns a null pointer for anything else.
 */

#ifndef BUCHAR_DIRECT_PROVIDER_V1_H
#define BUCHAR_DIRECT_PROVIDER_V1_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* The version this header describes, and the one exported symbol's name. An
 * adapter spells that name itself, in its own source; the macro is here so a
 * host resolving it and an adapter exporting it cannot drift. */
#define BUCHAR_DIRECT_PROVIDER_V1_ABI_VERSION 1u
#define BUCHAR_DIRECT_PROVIDER_V1_QUERY_SYMBOL "buchar_direct_provider_v1_query"

/* The instruction-set family the adapter was built for. A host refuses a table
 * whose architecture is not its own before it calls anything in it: an adapter
 * built for the wrong target usually fails to load at all, but one built for a
 * compatible-enough target can load and then compute nonsense. */
enum {
  BUCHAR_DIRECT_PROVIDER_ARCH_UNKNOWN = 0,
  BUCHAR_DIRECT_PROVIDER_ARCH_X86_64  = 1,
  BUCHAR_DIRECT_PROVIDER_ARCH_AARCH64 = 2
};

/* Factor classes, matching BUCHAR's own `dfc_*` ordinals. They are stated here
 * as their own constants rather than by reference: this header is what a third
 * party has, and a constant it must look up elsewhere is not frozen. */
enum {
  BUCHAR_DIRECT_PROVIDER_CLASS_LLT  = 0,
  BUCHAR_DIRECT_PROVIDER_CLASS_LDLT = 1,
  BUCHAR_DIRECT_PROVIDER_CLASS_LU   = 2,
  BUCHAR_DIRECT_PROVIDER_CLASS_QR   = 3
};

/* Capability bits. Each says that a well-formed request of that shape will be
 * attempted, not that it will succeed - a singular matrix still reports
 * SINGULAR from a provider that fully implements LU. */
#define BUCHAR_DIRECT_PROVIDER_CAP_LLT             0x0000000000000001ull
#define BUCHAR_DIRECT_PROVIDER_CAP_LDLT            0x0000000000000002ull
#define BUCHAR_DIRECT_PROVIDER_CAP_LU              0x0000000000000004ull
#define BUCHAR_DIRECT_PROVIDER_CAP_QR              0x0000000000000008ull
#define BUCHAR_DIRECT_PROVIDER_CAP_REAL64          0x0000000000000010ull
#define BUCHAR_DIRECT_PROVIDER_CAP_COMPLEX128      0x0000000000000020ull
#define BUCHAR_DIRECT_PROVIDER_CAP_INDEX32         0x0000000000000040ull
#define BUCHAR_DIRECT_PROVIDER_CAP_INDEX64         0x0000000000000080ull
#define BUCHAR_DIRECT_PROVIDER_CAP_MULTIPLE_RHS    0x0000000000000100ull
#define BUCHAR_DIRECT_PROVIDER_CAP_TRANSPOSE_SOLVE 0x0000000000000200ull
#define BUCHAR_DIRECT_PROVIDER_CAP_PATTERN_REUSE   0x0000000000000400ull
#define BUCHAR_DIRECT_PROVIDER_CAP_THREAD_CONTROL  0x0000000000000800ull

/* The provider's own result vocabulary, neutral in the sense that no vendor's
 * numbering shows through. An adapter translates its backend's codes into these
 * and keeps the raw one for its own diagnostics; BUCHAR translates these into
 * `numerical_status`, which is the only thing a BUCHAR program sees.
 *
 * UNSUPPORTED is the honest answer to a request the provider will not attempt,
 * and it is distinct from INVALID_INPUT: the first says "not me", the second
 * says "that is not a matrix". BUCHAR reports the first as
 * `ns_provider_capability_missing` and never silently retries elsewhere. */
enum {
  BUCHAR_DIRECT_PROVIDER_OK                    = 0,
  BUCHAR_DIRECT_PROVIDER_INVALID_INPUT         = 1,
  BUCHAR_DIRECT_PROVIDER_ALLOCATION_FAILED     = 2,
  BUCHAR_DIRECT_PROVIDER_SINGULAR              = 3,
  BUCHAR_DIRECT_PROVIDER_NOT_POSITIVE_DEFINITE = 4,
  BUCHAR_DIRECT_PROVIDER_UNSUPPORTED           = 5,
  BUCHAR_DIRECT_PROVIDER_INTERNAL              = 6
};

/* A result and where it happened. `position` is a row, column or entry index
 * when the code has one - the zero pivot's column, the malformed entry's
 * offset - and -1 when it does not. It is advisory: a host may report it and
 * must not branch on it, because two providers will not agree on what they can
 * localize. */
typedef struct {
  int32_t code;
  int32_t reserved;
  int64_t position;
} buchar_direct_provider_status;

/* One sparse matrix in canonical CSR, which is BUCHAR's own representation.
 *
 * `rowptr` has `rows + 1` entries, starts at zero and ends at `nnz`. Within a
 * row, `colidx` is strictly ascending, so a row holds no duplicate column and
 * needs no sort. `values` is `nnz` doubles for a real64 matrix and `nnz`
 * adjacent real/imaginary pairs for complex128; it is null in `analyze`, where
 * only the pattern is read.
 *
 * The width of `rowptr` and `colidx` is `index_width` in the options, and a
 * host only ever passes a width the provider advertised. At 32 the two pointers
 * address `int32_t` arrays and must be cast before use; at 64 they address
 * `int64_t` arrays. BUCHAR's own indices are 64-bit, so a 32-bit-only provider
 * is served by an adapter that narrows with an overflow check of its own. */
typedef struct {
  int64_t     rows;
  int64_t     cols;
  int64_t     nnz;
  const void* rowptr;
  const void* colidx;
  const void* values;
} buchar_direct_provider_matrix;

/* Everything about a request that is not the matrix itself.
 *
 * `thread_count` is the explicit thread-control input. One means one thread and
 * a reproducible result; zero means the provider's own default, whatever the
 * machine it runs on decides. A provider without CAP_THREAD_CONTROL ignores the
 * field, and a host may infer nothing from that.
 *
 * `transpose` is read by `solve` alone and requires CAP_TRANSPOSE_SOLVE.
 *
 * `flags` and `reserved` are zero in version 1. A provider must reject a
 * non-zero `flags` with INVALID_INPUT rather than ignore it, which is what lets
 * a later version add a flag without the addition failing silently. */
typedef struct {
  int32_t  factor_class;
  int32_t  index_width;
  int32_t  thread_count;
  int32_t  transpose;
  uint32_t flags;
  uint32_t reserved;
} buchar_direct_provider_options;

/* The provider table.
 *
 * `abi_version` and `struct_size` are first and stay first; see the versioning
 * note in the file header. `struct_size` is `sizeof(buchar_direct_provider_v1)`
 * as the ADAPTER compiled it, which is what makes a header-version mismatch
 * visible even when both sides claim ABI 1.
 *
 * `name` and `version` are NUL-terminated ASCII owned by the provider and valid
 * for as long as its module is loaded. They identify the implementation in a
 * diagnostic and in a pack manifest; nothing selects on them.
 *
 * All five function pointers are required and none may be null, including for a
 * factor class the provider does not implement - such a class is answered with
 * UNSUPPORTED from the call, not with a hole in the table. A host rejects a
 * table with a null slot as incompatible before it calls anything.
 *
 * The five calls need not be thread-safe with respect to one handle, and a host
 * serializes its own use of a handle. Distinct handles must be independently
 * usable, because a program may hold several factors at once. */
typedef struct {
  uint32_t abi_version;
  uint32_t struct_size;
  uint32_t target_arch;
  uint32_t reserved;
  uint64_t capabilities;
  const char* name;
  const char* version;

  /* Build a structural analysis of `pattern`, whose `values` is null. The
   * handle is opaque to the host and is released by `release_analysis`. On any
   * non-OK result `*out_analysis` is null and the provider has released
   * whatever it had built - a failed analyze leaves nothing behind. */
  buchar_direct_provider_status (*analyze)(
      const buchar_direct_provider_matrix* pattern,
      const buchar_direct_provider_options* options,
      void** out_analysis);

  /* Build a numeric factor from `matrix`, whose pattern is the one `analyze`
   * saw. Several factors may be derived from one analysis and each is
   * independent; the analysis must be alive for the call and need not outlive
   * it. On any non-OK result `*out_factor` is null. */
  buchar_direct_provider_status (*factor)(
      void* analysis,
      const buchar_direct_provider_matrix* matrix,
      const buchar_direct_provider_options* options,
      void** out_factor);

  /* Solve. `rhs` is `rhs_rows` by `rhs_count` and `solution` is
   * `solution_rows` by `rhs_count`, both DENSE COLUMN-MAJOR with no padding -
   * each right-hand side is contiguous, which is the layout both vendor
   * interfaces take natively. They are distinct buffers and the provider must
   * not alias them. An `rhs_count` above one requires CAP_MULTIPLE_RHS.
   *
   * For a square factor class `solution_rows` equals `rhs_rows`; for QR it is
   * the column count of the factored matrix. */
  buchar_direct_provider_status (*solve)(
      void* factor,
      const buchar_direct_provider_options* options,
      const double* rhs, int64_t rhs_rows, int64_t rhs_count,
      double* solution, int64_t solution_rows);

  /* Release. Each is called exactly once per handle and never with null. After
   * `release_analysis` a factor already derived from that analysis stays
   * usable - the factor is self-contained, which is what lets a program discard
   * an analysis it will not reuse. */
  void (*release_analysis)(void* analysis);
  void (*release_factor)(void* factor);
} buchar_direct_provider_v1;

/* The one exported symbol.
 *
 * Returns the table for `requested_abi_version`, or null when the provider does
 * not implement that version. The returned pointer is owned by the provider and
 * stays valid while its module is loaded; a host copies nothing and frees
 * nothing. The call must have no side effect a second call would repeat
 * differently - a host may query more than once.
 *
 * An adapter exports it as:
 *
 *     const buchar_direct_provider_v1*
 *     buchar_direct_provider_v1_query(uint32_t requested_abi_version);
 *
 * with default C linkage and no name decoration, which on x86-64 Windows,
 * Linux and macOS alike means the symbol is spelled exactly as written. */
typedef const buchar_direct_provider_v1* (*buchar_direct_provider_v1_query_fn)(
    uint32_t requested_abi_version);

#ifdef __cplusplus
}  /* extern "C" */
#endif

#endif /* BUCHAR_DIRECT_PROVIDER_V1_H */
