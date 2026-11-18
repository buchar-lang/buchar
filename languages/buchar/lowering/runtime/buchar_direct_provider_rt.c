/* =============================================
 * File: languages\buchar\lowering\runtime\buchar_direct_provider_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR language implementation
 *
 * Derivation: original. Written for this runtime over the platform's
 * documented API and the C runtime; no other implementation was a source.
 *
 * BUCHAR/7-2D - the external provider registry, one backend behind the 7-2C
 * vtable.
 *
 * WHAT IS HERE. Discovery policy, ABI negotiation, capability matching, status
 * translation, and the association between a loaded module and every resource
 * derived from it. In other words: everything above `open a file the operating
 * system happens to execute`, which BUCLE/DYNLOAD-1 deliberately kept out of
 * the loader so the loader would not acquire this consumer's shape.
 *
 * WHAT IS NOT HERE. No vendor name, no vendor structure, no vendor status code.
 * A provider is a file exporting one symbol; which file, and therefore which
 * vendor, is decided by the pack an application ships and by nothing in this
 * repository. That is why `dfp_auto` and `dfp_external_required` are the only
 * two policies that reach this file and why neither of them names anybody.
 *
 * -- discovery inspects exactly two places -----------------------------------
 *
 *   1. BUCHAR_DIRECT_PROVIDER, an absolute path to ONE provider library. This
 *      is deployment configuration - where a pack was installed - which is a
 *      property of the machine rather than of the program. When it is set it is
 *      the only candidate, so a misconfigured deployment reports its own
 *      failure instead of quietly loading something else.
 *
 *   2. <directory of the running executable>/providers/direct_v1.index, a UTF-8
 *      text file listing candidate libraries by pack-relative path, one per
 *      line, in the packager's own priority order.
 *
 * AND NOTHING ELSE. Not the working directory, not %PATH%, not the compiler
 * installation, not the registry. A provider that loads because a DLL happened
 * to be adjacent is a preloading vector and a test that passes for the wrong
 * reason.
 *
 * WHY AN INDEX FILE RATHER THAN A DIRECTORY SCAN. The scan is the thing the
 * paragraph above rejects, in miniature: it loads what is there. An index makes
 * loading a decision somebody wrote down - the packager states which libraries
 * are hers and in what order - and it costs no new operating-system surface,
 * because the file doors already exist while directory enumeration would need
 * three more platform entry points and a hand-declared find-data layout. Load
 * ORDER also stops being filesystem order, which is not a contract anywhere.
 *
 * -- the module reference lives on the resource -------------------------------
 *
 * A module stays mapped while any analysis or factor derived from it is alive,
 * and the reference is held BY THAT RESOURCE rather than by a global count a
 * caller could get wrong. Each resource carries its own BucharDirectProvider
 * record: an analysis takes one at acquisition, and a factor takes a second
 * with bucle_dynlib_retain rather than borrowing the analysis's. That is what
 * makes releasing an analysis while a factor is alive safe - the factor's own
 * reference is what keeps the code it is about to call mapped.
 *
 * NOTHING IS CACHED. A second acquisition opens the library again, which on
 * every platform this targets is a reference-count increment on an already
 * mapped image rather than a second load. A cache would be process-wide state
 * whose invalidation nobody asked for, and the phase's ownership rule is
 * expressible without one.
 *
 * -- no allocation crosses the CRT boundary ------------------------------------
 *
 * Every provider handle is released by the provider that minted it, and every
 * BUCHAR block by BUCHAR. An adapter may be linked against a different C
 * runtime than the program, and a block allocated in one and freed in the other
 * corrupts both heaps. The one shared buffer is the caller's CSR, which the
 * provider reads during a call and never retains.
 */

/* Two generated ABI headers rather than the usual one. `buchar_rt_abi.h` is
 * this fragment's own, and `bucle_rt_abi.h` is where the BUCLE/DYNLOAD-1 loader
 * entry points are declared - a cross-owner runtime call, exactly like the ARC
 * allocator the sibling fragments reach, which arrives the same way through
 * bucle_rt_arc.h. This one is spelled directly because the loader has no
 * BUCLE-owned wrapper header and needs none: its vocabulary is already in
 * bucle_rt_platform.h beside the door it is built on.
 *
 * `buchar_direct_provider_v1.h` is the frozen external contract, and LA4 admits
 * it as this language's public provider ABI header: it is self-contained over
 * the freestanding headers, declares no symbol at all - only types and one
 * function-pointer typedef - and restates no CRT, platform, ARC, string or
 * allocation convention. Reading the layout from the same file a third-party
 * adapter compiles against is the point; a host-side copy of it would be the
 * silent divergence DG-LA4-A's limit 3 exists to prevent, one level further out
 * where no audit could see it. */
#include "bucle_rt_platform.h"
#include "bucle_rt_status.h"
#include "bucle_rt_workspace.h"
#include "buchar_rt_shared.h"
#include "buchar_direct_provider_v1.h"
#include "bucle_rt_abi.h"
#include "buchar_rt_abi.h"

#include <stdint.h>

/* The environment variable naming one already-resolved absolute library path.
 * See the `process environment` door in bucle_rt_platform.h for why reading one
 * variable here is not the ambient read the policy refuses elsewhere. */
#define BUCHAR_PROVIDER_ENV "BUCHAR_DIRECT_PROVIDER"

/* The executable-relative pack, and the index inside it. */
#define BUCHAR_PROVIDER_PACK_DIR "providers"
#define BUCHAR_PROVIDER_INDEX    "direct_v1.index"

/* Path buffers, in bytes including the terminator. The loader's own limit is
 * 1024 UTF-16 code units, so a composed path longer than this could not be
 * opened anyway; refusing it here reports a usable failure instead of pushing a
 * truncated path at the door. Locals rather than statics: this file holds no
 * process-wide state, for the reason DG-1-18-D gives. */
#define BUCHAR_PROVIDER_PATH_BYTES 1024

/* The index file's ceiling. A list of library paths is a handful of lines; a
 * file larger than this is not one, and reading it into a stack buffer is what
 * keeps discovery allocation-free on a path with no workspace to abort into. */
#define BUCHAR_PROVIDER_INDEX_BYTES 4096

/* What every resource derived from one module carries. `table` points into the
 * module and is valid exactly as long as `module` is held. */
typedef struct {
  void* module;
  const buchar_direct_provider_v1* table;
} BucharDirectProvider;

/* -- small string and path helpers ------------------------------------------
 *
 * Unprefixed, like the dispatcher's own `validate_pattern`: the `buchar_` prefix
 * marks a symbol with linkage, and a prefixed static that survives -O2 arrives
 * in the harvested runtime ABI as a symbol needing a description it should
 * never have. */

static int64_t text_length(const char* text) {
  int64_t n = 0;
  while (text[n] != '\0') ++n;
  return n;
}

/* Append `text` at `*at` in `buffer`, which holds `capacity` bytes including
 * the terminator. Returns non-zero on success; on overflow the buffer is left
 * terminated and unusable rather than truncated, because a truncated path names
 * a different file. */
static int path_append(char* buffer, int64_t capacity, int64_t* at,
                       const char* text) {
  const int64_t n = text_length(text);
  if (*at + n + 1 > capacity) return 0;
  for (int64_t i = 0; i < n; ++i) buffer[*at + i] = text[i];
  *at += n;
  buffer[*at] = '\0';
  return 1;
}

/* Cut a path back to its directory, terminator included, keeping the trailing
 * separator. Returns the new length, or -1 when the path has no separator -
 * which for the executable's own path cannot happen, and is refused rather than
 * assumed. */
static int64_t path_to_directory(char* buffer, int64_t length) {
  for (int64_t i = length; i > 0; --i) {
    const char c = buffer[i - 1];
    if (c == '\\' || c == '/') {
      buffer[i] = '\0';
      return i;
    }
  }
  return -1;
}

/* The running executable's directory, with its trailing separator, as UTF-8.
 * Zero when the platform refused, the path did not fit, or it has no directory
 * part. */
static int64_t executable_directory(char* buffer, int64_t capacity) {
  uint16_t wide[BUCHAR_PROVIDER_PATH_BYTES];
  const int32_t units =
      bucle_rt_lib_executable_path(wide, BUCHAR_PROVIDER_PATH_BYTES);
  if (units <= 0) return 0;
  const int32_t bytes = bucle_rt_lib_narrow(wide, buffer, (int32_t)capacity);
  if (bytes <= 0) return 0;
  const int64_t cut = path_to_directory(buffer, (int64_t)bytes - 1);
  return cut < 0 ? 0 : cut;
}

/* -- status translation ------------------------------------------------------
 *
 * Two vocabularies meet here and neither leaks into the other. A BUCLE_DL_*
 * category describes what happened to a FILE, and a provider status describes
 * what happened to a MATRIX; both become the bucle_rt_status the dispatcher
 * already returns and `sparse.bu` already maps.
 *
 * The loader's categories collapse to two answers, and the split is the one the
 * policy cares about. NOT_FOUND is UNAVAILABLE: there is no provider here, and
 * `dfp_auto` may go on to a native backend. Everything else - a file that is
 * there and will not load, a missing export, a refusal from the operating
 * system - is INCOMPATIBLE: something was installed and could not be used, and
 * reporting that as "unavailable" would hide a broken deployment behind a
 * message that reads like an absent one. */
static int32_t status_from_loader(int32_t dl_category) {
  if (dl_category == BUCLE_DL_NOT_FOUND || dl_category == BUCLE_DL_INVALID)
    return BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE;
  return BUCLE_RT_STATUS_PROVIDER_INCOMPATIBLE;
}

static bucle_rt_status status_from_provider(
    buchar_direct_provider_status status) {
  switch (status.code) {
    case BUCHAR_DIRECT_PROVIDER_OK:
      return bucle_rt_status_ok();
    case BUCHAR_DIRECT_PROVIDER_ALLOCATION_FAILED:
      return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED,
                                status.position);
    case BUCHAR_DIRECT_PROVIDER_SINGULAR:
      return bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, status.position);
    case BUCHAR_DIRECT_PROVIDER_NOT_POSITIVE_DEFINITE:
      return bucle_rt_status_at(BUCLE_RT_STATUS_NOT_POSITIVE_DEFINITE,
                                status.position);
    /* A provider that advertised a capability and then declines the request is
     * a defective provider, and this is the loudest available way to say so. It
     * is never converted into a fallback: routing the system somewhere else
     * would turn a packaging fault into a silent change of solver. */
    case BUCHAR_DIRECT_PROVIDER_UNSUPPORTED:
      return bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_CAPABILITY,
                                status.position);
    case BUCHAR_DIRECT_PROVIDER_INVALID_INPUT:
      return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT,
                                status.position);
    default:
      /* INTERNAL, and anything a future provider invents. A code this host does
       * not know is a broken contract rather than a numerical outcome. */
      return bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_INCOMPATIBLE,
                                status.position);
  }
}

/* -- negotiation --------------------------------------------------------------
 *
 * Everything checkable is checked before the first numerical call, and in an
 * order chosen so each check can trust the one before it: the version says the
 * fields may be read at all, the size says this host's view of them matches the
 * adapter's, the architecture says the code is runnable, the slots say the
 * table is complete, and the capabilities say the request is one the provider
 * claims. */
static uint64_t required_capability(int32_t factor_class) {
  switch (factor_class) {
    case BUCHAR_DIRECT_LLT:  return BUCHAR_DIRECT_PROVIDER_CAP_LLT;
    case BUCHAR_DIRECT_LDLT: return BUCHAR_DIRECT_PROVIDER_CAP_LDLT;
    case BUCHAR_DIRECT_LU:   return BUCHAR_DIRECT_PROVIDER_CAP_LU;
    case BUCHAR_DIRECT_QR:   return BUCHAR_DIRECT_PROVIDER_CAP_QR;
    default:                 return 0;
  }
}

/* Non-zero when this table is usable by this host at all. `*category` carries
 * the reason when it is not. */
static int table_is_compatible(const buchar_direct_provider_v1* table,
                               int32_t* category) {
  *category = BUCLE_RT_STATUS_PROVIDER_INCOMPATIBLE;
  if (!table) return 0;
  if (table->abi_version != BUCHAR_DIRECT_PROVIDER_V1_ABI_VERSION) return 0;
  if (table->struct_size != (uint32_t)sizeof(buchar_direct_provider_v1))
    return 0;
  if (table->target_arch != BUCHAR_DIRECT_PROVIDER_ARCH_X86_64) return 0;
  if (!table->analyze || !table->factor || !table->solve
      || !table->release_analysis || !table->release_factor)
    return 0;
  /* BUCHAR's values are f64 and its indices are i64. A provider serving neither
   * is not incompatible with this host's ABI - it implements the ABI correctly
   * and does something else - so this one is a missing capability. */
  *category = BUCLE_RT_STATUS_PROVIDER_CAPABILITY;
  if (!(table->capabilities & BUCHAR_DIRECT_PROVIDER_CAP_REAL64)) return 0;
  if (!(table->capabilities & BUCHAR_DIRECT_PROVIDER_CAP_INDEX64)) return 0;
  *category = BUCLE_RT_STATUS_OK;
  return 1;
}

/* Try one absolute path. On success `*out` holds an open module and its table,
 * and the caller owns the reference. On failure nothing is left mapped: a
 * module opened and then rejected is closed here, which is what "a failed load,
 * query or negotiation publishes no partially live module" means in code. */
static int32_t try_candidate(const char* path, int32_t factor_class,
                             BucharDirectProvider* out) {
  out->module = 0;
  out->table = 0;

  uint32_t os_error = 0;
  void* module = 0;
  const int32_t opened = bucle_dynlib_open(path, &module, &os_error);
  if (opened != BUCLE_DL_OK) return status_from_loader(opened);

  void* address = 0;
  const int32_t resolved = bucle_dynlib_symbol(
      module, BUCHAR_DIRECT_PROVIDER_V1_QUERY_SYMBOL, &address, &os_error);
  if (resolved != BUCLE_DL_OK) {
    bucle_dynlib_close(module, &os_error);
    /* A library that loads and exports no query is not a provider at all. That
     * is an incompatible one rather than an absent one - it was installed. */
    return BUCLE_RT_STATUS_PROVIDER_INCOMPATIBLE;
  }

  buchar_direct_provider_v1_query_fn query =
      (buchar_direct_provider_v1_query_fn)address;
  const buchar_direct_provider_v1* table =
      query(BUCHAR_DIRECT_PROVIDER_V1_ABI_VERSION);

  int32_t category = BUCLE_RT_STATUS_OK;
  if (!table_is_compatible(table, &category)) {
    bucle_dynlib_close(module, &os_error);
    return category;
  }

  const uint64_t needed = required_capability(factor_class);
  if (needed == 0 || !(table->capabilities & needed)) {
    bucle_dynlib_close(module, &os_error);
    return BUCLE_RT_STATUS_PROVIDER_CAPABILITY;
  }

  out->module = module;
  out->table = table;
  return BUCLE_RT_STATUS_OK;
}

/* The more specific of two refusals, so a run that tried several candidates
 * reports the most informative reason rather than the last one.
 *
 * CAPABILITY beats INCOMPATIBLE beats UNAVAILABLE, because that is the order of
 * how much the operator learns: "nothing is installed" is the least actionable
 * answer and "this provider does not do LDLT" is the most. */
static int32_t worse_of(int32_t a, int32_t b) {
  if (a == BUCLE_RT_STATUS_PROVIDER_CAPABILITY
      || b == BUCLE_RT_STATUS_PROVIDER_CAPABILITY)
    return BUCLE_RT_STATUS_PROVIDER_CAPABILITY;
  if (a == BUCLE_RT_STATUS_PROVIDER_INCOMPATIBLE
      || b == BUCLE_RT_STATUS_PROVIDER_INCOMPATIBLE)
    return BUCLE_RT_STATUS_PROVIDER_INCOMPATIBLE;
  return BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE;
}

/* -- the index file ----------------------------------------------------------
 *
 * UTF-8 text, one pack-relative library path per line, in priority order. A
 * line whose first non-blank character is '#' is a comment and a blank line is
 * skipped, so a pack can carry its own notes. Both separators are accepted in a
 * listed path; the loader folds them.
 *
 * Read whole into a stack buffer with the file doors 1-18A already opened.
 * Nothing here allocates, which is what lets discovery run before the analysis
 * workspace exists and report a failure with nothing to unwind. */
static int64_t read_index(const char* path, char* text, int64_t capacity) {
  BucleRtFile* file = bucle_rt_file_open(path, 0);
  if (!file) return -1;
  const size_t got = bucle_rt_file_read(file, text, (size_t)capacity - 1);
  const int failed = bucle_rt_file_error(file);
  bucle_rt_file_close(file);
  if (failed) return -1;
  text[got] = '\0';
  return (int64_t)got;
}

/* Copy the line starting at `*at` into `line`, advancing `*at` past it.
 * Returns non-zero while a line was produced. Leading and trailing blanks are
 * dropped, so an editor's stray space does not become part of a filename. */
static int next_line(const char* text, int64_t length, int64_t* at,
                     char* line, int64_t capacity) {
  while (*at < length && (text[*at] == '\n' || text[*at] == '\r')) ++*at;
  if (*at >= length) return 0;
  int64_t start = *at;
  while (*at < length && text[*at] != '\n' && text[*at] != '\r') ++*at;
  int64_t stop = *at;
  while (start < stop && (text[start] == ' ' || text[start] == '\t')) ++start;
  while (stop > start
         && (text[stop - 1] == ' ' || text[stop - 1] == '\t')) --stop;
  int64_t n = stop - start;
  if (n >= capacity) n = 0;  /* refuse rather than truncate */
  for (int64_t i = 0; i < n; ++i) line[i] = text[start + i];
  line[n] = '\0';
  return 1;
}

/* -- acquisition -------------------------------------------------------------
 *
 * The two places, in order, with the configured one exclusive: when
 * BUCHAR_DIRECT_PROVIDER is set the operator has named a file, and searching on
 * past it would silently substitute a different one for the one they chose. */
static int32_t acquire(int32_t factor_class, BucharDirectProvider* out) {
  const char* configured = bucle_rt_env(BUCHAR_PROVIDER_ENV);
  if (configured && configured[0] != '\0')
    return try_candidate(configured, factor_class, out);

  char directory[BUCHAR_PROVIDER_PATH_BYTES];
  const int64_t base = executable_directory(directory,
                                            BUCHAR_PROVIDER_PATH_BYTES);
  if (base <= 0) return BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE;

  char path[BUCHAR_PROVIDER_PATH_BYTES];
  int64_t at = 0;
  for (int64_t i = 0; i < base; ++i) path[i] = directory[i];
  at = base;
  path[at] = '\0';
  if (!path_append(path, BUCHAR_PROVIDER_PATH_BYTES, &at,
                   BUCHAR_PROVIDER_PACK_DIR "\\" BUCHAR_PROVIDER_INDEX))
    return BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE;

  char text[BUCHAR_PROVIDER_INDEX_BYTES];
  const int64_t length = read_index(path, text, BUCHAR_PROVIDER_INDEX_BYTES);
  if (length < 0) return BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE;

  int32_t reported = BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE;
  int64_t cursor = 0;
  char line[BUCHAR_PROVIDER_PATH_BYTES];
  while (next_line(text, length, &cursor, line, BUCHAR_PROVIDER_PATH_BYTES)) {
    if (line[0] == '\0' || line[0] == '#') continue;
    at = base;
    path[at] = '\0';
    if (!path_append(path, BUCHAR_PROVIDER_PATH_BYTES, &at,
                     BUCHAR_PROVIDER_PACK_DIR "\\")
        || !path_append(path, BUCHAR_PROVIDER_PATH_BYTES, &at, line)) {
      reported = worse_of(reported, BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE);
      continue;
    }
    const int32_t category = try_candidate(path, factor_class, out);
    if (category == BUCLE_RT_STATUS_OK) return BUCLE_RT_STATUS_OK;
    reported = worse_of(reported, category);
  }
  return reported;
}

/* -- the options every call carries ------------------------------------------
 *
 * `thread_count` is 1: BUCHAR has no spelling for a thread count, and a
 * reproducible single-threaded result is the answer a language that cannot ask
 * for anything else should give. It is sent EXPLICITLY rather than left at the
 * provider's default, which is the point of the field - a run stays reproducible
 * on a machine somebody else configured, instead of depending on whatever
 * ambient variable a vendor library happens to read. Raising it is a later
 * phase's decision and changes this one line. */
static buchar_direct_provider_options options_for(int32_t factor_class) {
  buchar_direct_provider_options options;
  options.factor_class = factor_class;
  options.index_width = 64;
  options.thread_count = 1;
  options.transpose = 0;
  options.flags = 0;
  options.reserved = 0;
  return options;
}

static buchar_direct_provider_matrix matrix_for(
    const BucharDirectAnalysis* analysis, const double* values) {
  buchar_direct_provider_matrix matrix;
  matrix.rows = analysis->rows;
  matrix.cols = analysis->cols;
  matrix.nnz = analysis->nnz;
  matrix.rowptr = (const void*)analysis->rowptr;
  matrix.colidx = (const void*)analysis->colidx;
  matrix.values = (const void*)values;
  return matrix;
}

/* -- the backend ------------------------------------------------------------
 *
 * Four vtable entries plus the two release hooks 7-2D added. `analyze` is
 * unusual among the four in that the dispatcher has already put a provider on
 * the staged analysis - acquisition happens during selection, because `dfp_auto`
 * has to know whether a provider exists before it decides to settle for a
 * native backend. */

static bucle_rt_status provider_analyze(bucle_rt_workspace* ws,
                                        BucharDirectAnalysis* analysis) {
  (void)ws;
  BucharDirectProvider* provider = (BucharDirectProvider*)analysis->provider;
  if (!provider || !provider->table)
    return bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE, -1);

  const buchar_direct_provider_options options =
      options_for(analysis->factor_class);
  const buchar_direct_provider_matrix pattern = matrix_for(analysis, 0);

  void* handle = 0;
  const bucle_rt_status status = status_from_provider(
      provider->table->analyze(&pattern, &options, &handle));
  if (status.category != BUCLE_RT_STATUS_OK) return status;
  if (!handle)
    return bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_INCOMPATIBLE, -1);
  analysis->provider_analysis = handle;
  return bucle_rt_status_ok();
}

static bucle_rt_status provider_factor(bucle_rt_workspace* ws,
                                       BucharDirectFactor* factor,
                                       const BucharDirectAnalysis* analysis,
                                       const double* values) {
  BucharDirectProvider* source = (BucharDirectProvider*)analysis->provider;
  if (!source || !source->table || !analysis->provider_analysis)
    return bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE, -1);

  /* The factor's OWN module reference, taken before anything else can fail.
   * Borrowing the analysis's would make releasing an analysis unmap the code a
   * live factor is still calling into - which is precisely the case the phase
   * asks to be proven, and it is proven by there being two references rather
   * than by a rule about ordering. */
  BucharDirectProvider* held = (BucharDirectProvider*)bucle_rt_ws_result(
      ws, 1, sizeof(BucharDirectProvider));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);

  uint32_t os_error = 0;
  void* retained = 0;
  if (bucle_dynlib_retain(source->module, &retained, &os_error) != BUCLE_DL_OK)
    return bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_INCOMPATIBLE, -1);
  held->module = retained;
  held->table = source->table;
  factor->provider = held;

  const buchar_direct_provider_options options =
      options_for(analysis->factor_class);
  const buchar_direct_provider_matrix matrix = matrix_for(analysis, values);

  void* handle = 0;
  const bucle_rt_status status = status_from_provider(
      source->table->factor(analysis->provider_analysis, &matrix, &options,
                            &handle));
  if (status.category != BUCLE_RT_STATUS_OK) return status;
  if (!handle)
    return bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_INCOMPATIBLE, -1);
  factor->provider_factor = handle;
  return bucle_rt_status_ok();
}

/* The dispatcher hands every backend one row-major `rows x rhs_count` block and
 * takes the answer back in place. The ABI is column-major with distinct input
 * and output buffers, because that is what both vendor interfaces take
 * natively, so this is where the two meet.
 *
 * Two scratch blocks rather than one in-place shuffle: the provider must not
 * alias `rhs` and `solution`, and a factor class whose solution is shorter than
 * its right-hand side - QR - has no in-place spelling at all. */
static bucle_rt_status provider_solve(bucle_rt_workspace* ws,
                                      const BucharDirectFactor* factor,
                                      double* work, int64_t rhs_count) {
  BucharDirectProvider* provider = (BucharDirectProvider*)factor->provider;
  if (!provider || !provider->table || !factor->provider_factor)
    return bucle_rt_status_at(BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE, -1);

  int64_t rhs_size = 0;
  int64_t solution_size = 0;
  if (!buchar_checked_product(factor->rows, rhs_count, &rhs_size)
      || !buchar_checked_product(factor->cols, rhs_count, &solution_size))
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);

  double* rhs = (double*)bucle_rt_ws_scratch(ws, rhs_size, sizeof(double));
  double* solution =
      (double*)bucle_rt_ws_scratch(ws, solution_size, sizeof(double));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, -1);

  for (int64_t column = 0; column < rhs_count; ++column)
    for (int64_t row = 0; row < factor->rows; ++row)
      rhs[column * factor->rows + row] = work[row * rhs_count + column];

  const buchar_direct_provider_options options =
      options_for(factor->factor_class);
  const bucle_rt_status status = status_from_provider(
      provider->table->solve(factor->provider_factor, &options, rhs,
                             factor->rows, rhs_count, solution, factor->cols));
  if (status.category != BUCLE_RT_STATUS_OK) return status;

  for (int64_t column = 0; column < rhs_count; ++column)
    for (int64_t row = 0; row < factor->cols; ++row)
      work[row * rhs_count + column] = solution[column * factor->cols + row];
  return bucle_rt_status_ok();
}

/* Zero for every class, and the comment on the vtable slot says why: what an
 * external provider serves is a run-time fact about a module that may not be
 * installed, and acquisition is the only place that fact exists. Selection
 * therefore never consults this entry. */
static int provider_supports(int32_t factor_class) {
  (void)factor_class;
  return 0;
}

/* Give the provider its handle back, then drop this resource's module
 * reference. In that order, and it matters: the code that frees the handle
 * lives in the module, so unmapping first would call into unmapped memory.
 *
 * The provider record itself is a plain block the dispatcher frees; this hook
 * releases only what the dispatcher cannot see, and nulls it so the same hook
 * running on a staged copy after a failed create cannot release twice. */
static void release_provider(BucharDirectProvider* provider, void** handle,
                             void (*release)(void*)) {
  if (!provider) return;
  if (*handle && release) {
    release(*handle);
    *handle = 0;
  }
  if (provider->module) {
    uint32_t os_error = 0;
    bucle_dynlib_close(provider->module, &os_error);
    provider->module = 0;
  }
  provider->table = 0;
}

static void provider_release_analysis(BucharDirectAnalysis* analysis) {
  BucharDirectProvider* provider = (BucharDirectProvider*)analysis->provider;
  release_provider(provider, &analysis->provider_analysis,
                   provider && provider->table
                       ? provider->table->release_analysis : 0);
}

static void provider_release_factor(BucharDirectFactor* factor) {
  BucharDirectProvider* provider = (BucharDirectProvider*)factor->provider;
  release_provider(provider, &factor->provider_factor,
                   provider && provider->table
                       ? provider->table->release_factor : 0);
}

static const BucharDirectBackend kBucharDirectProviderBackend = {
  provider_analyze, provider_factor, provider_solve, provider_supports,
  provider_release_analysis, provider_release_factor
};

/* The fragment's vtable accessor, as every backend fragment has. */
void* buchar_direct_provider_backend(void) {
  return (void*)&kBucharDirectProviderBackend;
}

/* Discovery and negotiation, for the dispatcher's `select_backend`.
 *
 * `out_provider` is a block the caller already owns - a workspace result on the
 * analysis being staged - so this function allocates nothing and a failure
 * leaves nothing to unwind. On success the block holds an open module reference
 * the resource now owns; on failure it is zeroed and the returned category is
 * the reason, one of the three PROVIDER_* ones.
 *
 * Separate from the vtable because it runs BEFORE a backend is chosen: `auto`
 * settles for a native backend only once this has said there is no usable
 * provider, and `required` reports exactly what this said. */
int32_t buchar_direct_provider_acquire(int64_t factor_class,
                                       void* out_provider) {
  BucharDirectProvider* provider = (BucharDirectProvider*)out_provider;
  if (!provider) return BUCLE_RT_STATUS_PROVIDER_UNAVAILABLE;
  provider->module = 0;
  provider->table = 0;
  return acquire((int32_t)factor_class, provider);
}

/* The size of the record a caller must reserve for one, so the dispatcher can
 * stage it without this file's struct being visible there. A function rather
 * than a constant in the shared header: the layout is this fragment's alone,
 * and a number restated elsewhere is a layout stated twice. */
int64_t buchar_direct_provider_record_bytes(void) {
  return (int64_t)sizeof(BucharDirectProvider);
}
