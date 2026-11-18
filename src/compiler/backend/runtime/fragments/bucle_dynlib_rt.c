/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_dynlib_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Written for this runtime over the platform's
 * documented API and the C runtime; no other implementation was a source.
 *
 * BUCLE/DYNLOAD-1 - target-platform library loading.
 *
 * WHAT IT IS. Five entry points: open a library at an already-resolved absolute
 * path under safe dependent-library search, resolve a symbol in it, take one
 * more reference on it, drop one, and name a failure category. That is the
 * whole mechanism.
 *
 * WHAT IT DELIBERATELY IS NOT, and this is the load-bearing half of the phase.
 * There is no discovery here - no directory is searched, no environment
 * variable is read, no configured root is consulted. There is no factor class,
 * no provider name, no ABI negotiation, no capability bit, and no fallback
 * policy. A caller that wants a provider decides *which file* by itself and
 * hands this an absolute path; everything above that line is the caller's, and
 * for BUCHAR/7-2D it is the direct-solver registry's. Building the loader with
 * one consumer's vocabulary in it is how a mechanism acquires that consumer's
 * shape, which is the same argument 7-2D's own header design records.
 *
 * WHY IT IS BUCLE'S, AND WHY IT IS RUNTIME. DG-7-2-C-D kept it out of 7-2D for
 * both halves of that: it is a new core subsystem with a platform surface, and
 * opening a file the operating system happens to execute contains no language
 * decision (LA1). It is *runtime* rather than compiler because its caller is:
 * 7-2D's registry lives behind the C0 backend vtable in the BUCHAR direct
 * fragment and runs inside the compiled program, where the compiler is not
 * present at all. The C++ `lang::ProviderRegistry` that selects language
 * frontends inside `bucle` is a different mechanism at a different time and
 * must not be extended to serve this - it would put a compiled program's
 * numerical backend selection inside the compiler.
 *
 * WHY IT IS A FRAGMENT OF ITS OWN. DG-RT-B's whole-cluster rule, read the way
 * bucle_arith_rt.c reads it: a cluster is linked whole, and practically no
 * program loads a library. Folding these five symbols into bucle_io_rt.c would
 * tie every program that opens a file to the loader, and folding them into
 * bucle_oom_rt.c - which practically every program does link - would put the
 * loader into all of them. Nothing here calls a symbol of any other fragment;
 * every platform call goes through an always_inline door in
 * bucle_rt_platform.h, so the cluster's closure is exactly these five symbols.
 *
 * It registers in registerCoreRuntimeFragments beside the string, math, arith,
 * bud, text, io and oom fragments, for their reason: no language adapter owns
 * it, and requiring one would put a neutral primitive behind a language
 * provider that may not be in the picture.
 *
 * NO ALLOCATION, ANYWHERE. Deliberate, and it is what keeps this file out of
 * BUCLE/RUNTIME-8's two-answer rule entirely: a mechanism that never allocates
 * needs neither a workspace to abort nor a checked door to trap through. The
 * one buffer is the UTF-16 path below, and it is a local of a stated size.
 *
 * NO PROCESS-WIDE STATE. DG-1-18-D, applied here for the same reason it was
 * applied to the file handle: every result of a call is returned by that call.
 * There is in particular no "last error" the way the platform has one, because
 * a caller that read it would be reading a different call's failure the moment
 * two of these run in one program.
 *
 * PLATFORM. Windows only, which is what the whole build targets
 * (x86_64-w64-mingw32). There is no #if here and none is wanted: every
 * platform-specific line lives in bucle_rt_platform.h's `dynamic libraries`
 * block, which a port replaces, and adding a second branch this repository
 * cannot build or test would be the speculative infrastructure the change
 * discipline forbids.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_abi.h"

#include <stdint.h>

/* The UTF-16 path buffer, in code units and including the terminator.
 *
 * A limit rather than an allocation, and a stack local rather than a static:
 * this file allocates nothing (see above) and holds no process-wide state, and
 * a path is live only across the one call that widens it. 1024 is generous by
 * three orders of magnitude against Windows' own default path limit of 260 and
 * still leaves the frame under a page, so no stack probe is introduced on a
 * path where the alternative was a heap allocation with a failure mode of its
 * own. A path that does not fit is reported as BUCLE_DL_INVALID rather than
 * truncated - a truncated path names a different file, and loading a different
 * file than the caller asked for is the one outcome this mechanism exists to
 * make impossible. */
#define BUCLE_DYNLIB_PATH_UNITS 1024

/* Absolute in the sense the platform's safe search requires: a drive-qualified
 * path (`C:\...`) or a root-qualified one (`\\server\share\...`, and the
 * extended `\\?\C:\...` form with it).
 *
 * This is a check rather than a comment because the two LOAD_LIBRARY_SEARCH
 * flags the door applies *require* an absolute path - a relative one makes the
 * call fail with a platform code that says nothing about why - and because a
 * relative path is precisely the input that would re-engage the search order
 * this mechanism exists to switch off. The phase's contract is "an
 * already-resolved absolute path"; resolving is the caller's, and refusing what
 * was not resolved is how that stays true.
 *
 * Reading past p[0] is safe without a length: `&&` short-circuits, so p[1] is
 * read only when p[0] is not the terminator, and p[2] only when p[1] is not. */
static int bucle_dynlib_is_absolute(const char* p) {
  const int drive = ((p[0] >= 'A' && p[0] <= 'Z') ||
                     (p[0] >= 'a' && p[0] <= 'z')) &&
                    p[1] == ':' && (p[2] == '\\' || p[2] == '/');
  const int rooted = (p[0] == '\\' || p[0] == '/') &&
                     (p[1] == '\\' || p[1] == '/');
  return drive || rooted;
}

/* Report a category and, where the caller asked for it, the platform's own
 * number. Every exit from every entry point below goes through this, so an
 * out-parameter is never left holding a previous call's value. */
static int32_t bucle_dynlib_fail(uint32_t* os_error, int32_t category,
                                 uint32_t code) {
  if (os_error) *os_error = code;
  return category;
}

/* Widen an absolute UTF-8 path into `wide`, in place, with `/` folded to `\`.
 *
 * The fold is not cosmetic. Windows accepts either separator almost everywhere,
 * but LoadLibraryEx REFUSES a path containing a forward slash once the
 * LOAD_LIBRARY_SEARCH flags are in play, and it refuses it with a generic
 * invalid-parameter code. A caller whose manifest happened to spell the path
 * with forward slashes would then see an unexplainable failure on a file that
 * is plainly there. Folding names the same file - the two separators are
 * interchangeable in the filesystem - so this normalizes rather than reinterprets.
 *
 * Returns non-zero on success. Zero means the path did not fit or was not
 * well-formed UTF-8; the platform's code is in `*os_error` either way. */
static int bucle_dynlib_widen_path(const char* path, uint16_t* wide,
                                   uint32_t* os_error) {
  const int32_t units = bucle_rt_lib_widen(path, wide, BUCLE_DYNLIB_PATH_UNITS);
  if (units <= 0) {
    if (os_error) *os_error = bucle_rt_lib_error();
    return 0;
  }
  for (int32_t i = 0; i < units; ++i)
    if (wide[i] == (uint16_t)'/') wide[i] = (uint16_t)'\\';
  return 1;
}

/* Open the library at `path` and hand its module back through `*module`.
 *
 * `path` must be absolute; see bucle_dynlib_is_absolute. Dependent libraries
 * are searched under BUCLE_RT_LIB_SEARCH_SAFE, which reaches the loaded
 * library's own directory, the application directory and the system directory,
 * and reaches neither the current working directory nor %PATH%.
 *
 * On success the category is BUCLE_DL_OK and `*module` is a reference the
 * caller owns and must close exactly once. On failure `*module` is null and no
 * module is left mapped - there is no partially open state to clean up, because
 * the platform's own call is the only thing that could have created one. */
int32_t bucle_dynlib_open(const char* path, void** module, uint32_t* os_error) {
  if (!module) return bucle_dynlib_fail(os_error, BUCLE_DL_INVALID, 0);
  *module = 0;
  if (!path || path[0] == '\0')
    return bucle_dynlib_fail(os_error, BUCLE_DL_INVALID, 0);
  if (!bucle_dynlib_is_absolute(path))
    return bucle_dynlib_fail(os_error, BUCLE_DL_INVALID, 0);

  uint16_t wide[BUCLE_DYNLIB_PATH_UNITS];
  if (!bucle_dynlib_widen_path(path, wide, os_error))
    return BUCLE_DL_INVALID;

  void* opened = bucle_rt_lib_open(wide);
  if (!opened) {
    const uint32_t code = bucle_rt_lib_error();
    return bucle_dynlib_fail(os_error, bucle_rt_lib_category(code), code);
  }
  *module = opened;
  if (os_error) *os_error = 0;
  return BUCLE_DL_OK;
}

/* Resolve one exported symbol and hand its address back through `*address`.
 *
 * The address is a plain code or data pointer with no lifetime of its own: it
 * is valid exactly as long as the module reference it came from, which is why
 * a caller that keeps the address keeps the module. This function does not
 * retain on the caller's behalf, because a mechanism that silently took a
 * reference per symbol would leave a module count no caller could reason
 * about - the reference is the caller's to hold (7-2D holds it on the resource
 * derived from the module). */
int32_t bucle_dynlib_symbol(void* module, const char* name, void** address,
                            uint32_t* os_error) {
  if (!address) return bucle_dynlib_fail(os_error, BUCLE_DL_INVALID, 0);
  *address = 0;
  if (!module || !name || name[0] == '\0')
    return bucle_dynlib_fail(os_error, BUCLE_DL_INVALID, 0);

  void* found = bucle_rt_lib_symbol(module, name);
  if (!found) {
    const uint32_t code = bucle_rt_lib_error();
    return bucle_dynlib_fail(os_error, bucle_rt_lib_category(code), code);
  }
  *address = found;
  if (os_error) *os_error = 0;
  return BUCLE_DL_OK;
}

/* Take one more reference on an already-open module.
 *
 * `*retained` is the same handle `module` is; the call adds a reference rather
 * than producing a second identity. That is what makes the count usable the way
 * 7-2D needs it: a module stays mapped while any resource derived from it is
 * alive, each resource holding its own reference and closing it in its own
 * destructor, with no global count a caller could get wrong.
 *
 * A handle that is not an open module fails rather than corrupting the count. */
int32_t bucle_dynlib_retain(void* module, void** retained, uint32_t* os_error) {
  if (!retained) return bucle_dynlib_fail(os_error, BUCLE_DL_INVALID, 0);
  *retained = 0;
  if (!module) return bucle_dynlib_fail(os_error, BUCLE_DL_INVALID, 0);

  void* held = 0;
  if (!bucle_rt_lib_retain(module, &held) || !held) {
    const uint32_t code = bucle_rt_lib_error();
    return bucle_dynlib_fail(os_error, bucle_rt_lib_category(code), code);
  }
  *retained = held;
  if (os_error) *os_error = 0;
  return BUCLE_DL_OK;
}

/* Drop one reference. The module is unmapped when the last one goes, and every
 * symbol address resolved from it becomes invalid at that moment.
 *
 * Closing null is a caller defect rather than a no-op, and is reported as one:
 * a mechanism that quietly accepted it would make a double close - the thing
 * that unmaps a module another resource is still using - indistinguishable from
 * correct code. */
int32_t bucle_dynlib_close(void* module, uint32_t* os_error) {
  if (!module) return bucle_dynlib_fail(os_error, BUCLE_DL_INVALID, 0);
  if (!bucle_rt_lib_close(module)) {
    const uint32_t code = bucle_rt_lib_error();
    return bucle_dynlib_fail(os_error, bucle_rt_lib_category(code), code);
  }
  if (os_error) *os_error = 0;
  return BUCLE_DL_OK;
}

/* The category's own name, for a caller composing a diagnostic.
 *
 * Neutral English naming no operating system, which is what makes it BUCLE's to
 * state: it is this mechanism's vocabulary rather than any language's wording,
 * the same way bucle_rt_out_of_memory owns the text of its own report. A
 * language that wants its own phrasing maps the category itself; what it must
 * not do is invent a sixth category, because the vocabulary is closed here.
 *
 * The platform's number is deliberately not part of the text. A caller that
 * wants it has it, from the same call that produced the category, and only the
 * caller knows whether its reader is a developer or a program user. */
const char* bucle_dynlib_category_text(int32_t category) {
  switch (category) {
    case BUCLE_DL_OK:           return "ok";
    case BUCLE_DL_INVALID:      return "the library path or symbol name was not usable";
    case BUCLE_DL_NOT_FOUND:    return "the library, or something it requires, was not found";
    case BUCLE_DL_NOT_LOADABLE: return "the library is present but could not be loaded";
    case BUCLE_DL_NO_SYMBOL:    return "the library exports no such symbol";
    case BUCLE_DL_PLATFORM:     return "the operating system refused the request";
    default:                    return "unknown dynamic-library status";
  }
}
