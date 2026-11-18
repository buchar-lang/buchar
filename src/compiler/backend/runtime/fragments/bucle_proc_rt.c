/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_proc_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Process creation is written over the platform's
 * documented API, and the argument quoting implements the Microsoft C
 * runtime's documented parsing rules in reverse; no other implementation was
 * a source.
 *
 * BUCLE/SYSTEM - running another program.
 *
 * WHAT IT IS. Seven entry points: start an executable with the parent's console
 * and answer its exit code, start one with both output directions captured and
 * answer a handle holding what it wrote, read either stream out of that handle,
 * release it, compose an argument vector into a Windows command line, and name
 * a failure category. That is the whole mechanism.
 *
 * WHAT IT DELIBERATELY IS NOT, and this is the load-bearing half of the phase.
 *
 * There is NO SHELL here (DG-SYS-D, option D1). No pipeline is built, no
 * redirect is interpreted, no built-in is recognised and no quoting regime but
 * the one below is applied. A shell line is a second language with a second
 * quoting regime whose behaviour differs per platform, and a caller that
 * genuinely wants one names the shell as the executable and passes the line as
 * an argument - visibly, in its own source, where a reader can see that a shell
 * is involved. A `run("cmd.exe", ["/c", line])` that a caller wrote is a
 * reviewable decision; the same thing done quietly inside this file is not.
 *
 * There is NO DISCOVERY. The path is the file; %PATH% is not searched and
 * neither is the application directory. That is enforced by the shape of the
 * platform door rather than by a check - bucle_rt_proc_spawn always passes the
 * path as `lpApplicationName`, which is the parameter whose presence switches
 * Windows' own search off - and it is the same rule bucle_dynlib_rt.c applies
 * to a library, for the same reason: deciding WHICH FILE is the caller's, and a
 * door that cannot search cannot be talked into searching.
 *
 * There is NO ASYNCHRONY, no signal, no job object, no environment
 * manipulation and no working-directory control. Each is excluded by the phase
 * specification by name, and each would be a mechanism of its own rather than a
 * parameter on one of these.
 *
 * There is NO STREAMING (DG-SYS-B, option B1). A captured child's output is
 * complete when bucle_proc_capture returns and not before. That is not a
 * limitation worked around, it is the contract: the shape the surface is meant
 * to become - `run_process(path, args) -> process_results` - answers when the
 * child is finished, so there is nothing for a partial answer to be given to.
 *
 * WHY IT IS BUCLE'S, AND WHY IT IS A RUNTIME FRAGMENT. LA4 puts the target
 * platform's own entry points in bucle_rt_platform.h "always", and starting a
 * process is one. It carries no language name on LA1's own test: an exit code
 * is not a BUCHAR idea and waiting for a child contains no language decision.
 * The split it inherits is the one the file surface already demonstrates -
 * bucle_io_rt.c is the neutral fragment, the language's runtime .cpp is the
 * caller, and the language's semantic JSON carries the surface. This phase
 * writes the first of those three and none of the others, which is why nothing
 * in any language can reach it when it lands. BUCLE/DYNLOAD-1 and
 * BUCLE/NETWORKING both shipped the same way and for the same reason.
 *
 * WHY IT IS A FRAGMENT OF ITS OWN. DG-RT-B's whole-cluster rule, read the way
 * bucle_dynlib_rt.c and bucle_net_rt.c read it: a cluster is linked whole, and
 * practically no program starts another program. Folding these seven symbols
 * into bucle_io_rt.c would tie every program that opens a FILE to the process
 * machinery, and the closure here has to be exactly these seven - nothing below
 * calls a symbol of any other fragment, because every platform call goes
 * through an always_inline door in bucle_rt_platform.h's `child processes`
 * block and every string operation is written out here.
 *
 * It registers in registerCoreRuntimeFragments beside the string, math, arith,
 * bud, text, io, oom, dynlib, time, args and net fragments, for their reason:
 * no language adapter owns it, and requiring one would put a neutral primitive
 * behind a language provider that may not be in the picture.
 *
 * IT ALLOCATES, WHICH MAKES IT THE FIRST OF THESE THREE THAT DOES, and the
 * allocation rule it follows is BUCLE/RUNTIME-8's own exception rather than its
 * default. DG-RT-L sends an allocation with nowhere to put a failure through a
 * checked door that traps; it says in the same breath that a caller which HAS a
 * status channel keeps using it. Every allocation below is on a path that has
 * one - the category and the `os_error` this mechanism already returns - and
 * the amounts are not a runtime's own bookkeeping but a child's output, which
 * can legitimately be large enough for the machine to refuse. So bucle_rt_alloc
 * is called directly, its result is tested, and a refusal becomes
 * BUCLE_PROC_UNAVAILABLE. Trapping instead would turn "the child printed more
 * than there is memory for" into a dead program, which is exactly the outcome a
 * status channel exists to prevent.
 *
 * Consequently this file does NOT include bucle_rt_alloc.h, and its closure
 * stays the seven symbols below rather than reaching bucle_oom_rt.c's two
 * reports.
 *
 * NO PROCESS-WIDE STATE. DG-1-18-D, applied here as it was to the file handle,
 * to the loader and to the sockets. There is no table of running children, no
 * last-error, and no cached temporary directory: every result of a call is
 * returned by that call, and the only thing that outlives one is the capture
 * handle the caller was explicitly given and explicitly releases.
 *
 * NOTHING HERE TERMINATES A PROGRAM. DG-1-18-C, and the io fragment's rule
 * restated: every entry point returns a BUCLE_PROC_* category and hands the
 * platform's own number back through an `os_error` out-parameter. A child that
 * could not be started is a value, never an abort - which is DG-SYS-C, and the
 * reason the category exists rather than a reserved exit code.
 *
 * EVERY HANDLE IS CLOSED ON EVERY PATH. There are up to six operating-system
 * handles live inside bucle_proc_capture - two capture files for writing, two
 * for reading, the child's process and the child's thread - and every failing
 * path between them unwinds through one cleanup that closes whatever is open
 * and deletes whatever was created. A handle leak here would not fail any test:
 * the child would still run, the output would still be right, and the program
 * would merely run out of handles on its ten-thousandth call.
 *
 * PLATFORM. Windows only, which is what the whole build targets
 * (x86_64-w64-mingw32). There is no #if here and none is wanted: every
 * platform-specific line lives in bucle_rt_platform.h's `child processes`
 * block, which a port replaces, and adding a second branch this repository
 * cannot build or test would be the speculative infrastructure the change
 * discipline forbids. The phase specification asked for both platforms;
 * DG-SYS-F declined, and the block's own comment records why.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_abi.h"

#include <stdint.h>

/* The bytes one ReadFile asks for while draining a capture file.
 *
 * ReadFile's own count is a uint32_t, so a capture larger than 4 GiB would need
 * a loop whatever this number were; having the loop, the number is only a
 * question of how many system calls a megabyte costs. 64 KiB is the same
 * chunk check_loopback_socket.py drains a socket with and is large enough that
 * the call overhead disappears against the copy. */
#define BUCLE_PROC_READ_CHUNK 65536u

/* What a capture handle is.
 *
 * Two byte counts and two buffers, and nothing else - no file, no handle, no
 * child. By the time a caller holds one of these the child has exited, both
 * temporary files have been deleted and every operating-system handle has been
 * closed, so the only thing this owns is memory. That is what makes
 * bucle_proc_capture_release a free rather than a teardown, and what makes a
 * caller that forgets it leak bytes rather than hold a process open.
 *
 * `bytes[k]` is NUL terminated one past `length[k]`, which costs one byte and
 * removes an entire class of caller defect: a language surface turning this
 * into its own string type reads a length, but a C caller composing a
 * diagnostic reads a pointer, and a capture that was not terminated would have
 * made the second silently wrong. The terminator is not part of the length, so
 * binary output with embedded NULs is still reported exactly.
 *
 * A stream that produced nothing has a length of 0 and a pointer to a single
 * NUL rather than a null pointer, for bucle_rt_ws_take's reason: an empty
 * answer should stay an ordinary value rather than a null every consumer must
 * special-case. */
typedef struct BucleProcCapture {
  char*   bytes[2];
  int64_t length[2];
} BucleProcCapture;

/* Report a category and, where the caller asked for it, the platform's own
 * number. Every exit from every entry point below goes through this or through
 * bucle_proc_ok, so an out-parameter is never left holding a previous call's
 * value - the discipline bucle_dynlib_fail established and bucle_net_fail
 * repeated. */
static int32_t bucle_proc_fail(uint32_t* os_error, int32_t category,
                               uint32_t code) {
  if (os_error) *os_error = code;
  return category;
}

/* Report the platform's current failure, normalized. Reached only once a call
 * has already failed. */
static int32_t bucle_proc_failed(uint32_t* os_error) {
  const uint32_t code = bucle_rt_proc_error();
  return bucle_proc_fail(os_error, bucle_rt_proc_category(code), code);
}

static int32_t bucle_proc_ok(uint32_t* os_error) {
  if (os_error) *os_error = 0;
  return BUCLE_PROC_OK;
}

/* ── composing a command line (DG-SYS-A, option A1) ──────────────────────────
 *
 * Windows has no argv. CreateProcessW takes one string, and the child's C
 * runtime splits it back into arguments by rules that are neither obvious nor
 * symmetric: a backslash before a quote is an escape, a backslash anywhere else
 * is an ordinary character, and the two cases are distinguished by what follows
 * a RUN of backslashes rather than by each one on its own.
 *
 * A1 puts that here rather than on every caller. The argument for it is not
 * convenience: it is that this is the one place the rules can be TESTED. The
 * repository already contains their inverse - bucle_args_rt.c's
 * scan_command_line implements the UCRT's own parser, because reading a
 * program's own arguments needs it - so the composer below has a real oracle
 * rather than a hand-written expectation, and tests/runtime/check_child_process.py
 * round-trips one against the other through an actual child process.
 *
 * THE PROGRAM NAME FOLLOWS A DIFFERENT RULE FROM EVERY OTHER TOKEN, and getting
 * that wrong is the classic defect of this code. The C runtime parses token 0
 * by its own rule - it ends at the first space or tab outside quotes, quotes
 * are dropped, and BACKSLASHES ARE ALWAYS LITERAL - because a Windows path
 * cannot contain a quote and so has nothing to escape. Escaping a path's
 * backslashes the way a later argument's are escaped would double every
 * separator in it, and the child would see `C:\\Windows\\...` as its own name.
 * quote_program and quote_argument below are two functions for that one reason.
 *
 * Both passes are written as one walk that counts when `out` is null and copies
 * when it is not, so the sizing pass and the emitting pass cannot disagree
 * about the length - the same shape bucle_args_rt.c's own scanner uses. */

/* Store one byte of the composed line, or only count it. */
static void put_byte(int8_t* out, int64_t* used, char byte) {
  if (out) out[*used] = (int8_t)byte;
  ++*used;
}

/* Does this token need quoting at all?
 *
 * An empty argument does: without quotes it would produce nothing and the child
 * would see a vector one shorter than the caller passed. Otherwise it is the
 * separators and the quote itself, plus the two vertical whitespace characters
 * the parser also treats as separators on some paths. Anything else - including
 * every backslash - is safe bare, which is what keeps an ordinary
 * `C:\dir\file.txt` argument readable in a process listing. */
static int needs_quoting(const char* text) {
  if (text[0] == '\0') return 1;
  for (const char* p = text; *p; ++p)
    if (*p == ' ' || *p == '\t' || *p == '"' || *p == '\n' || *p == '\v')
      return 1;
  return 0;
}

/* Emit the program name under the C runtime's token-0 rule.
 *
 * Quoted only when it contains a separator, and never escaped: a path cannot
 * contain a quote, so there is nothing an escape would be protecting, and
 * applying one would corrupt every separator in the path. A caller that somehow
 * has a quote in a path gets a line the child parses differently - and there is
 * no spelling of token 0 that would not, because the platform's own rule has no
 * escape in it. */
static void quote_program(const char* path, int8_t* out, int64_t* used) {
  const int quoted = needs_quoting(path);
  if (quoted) put_byte(out, used, '"');
  for (const char* p = path; *p; ++p)
    if (*p != '"') put_byte(out, used, *p);
  if (quoted) put_byte(out, used, '"');
}

/* Emit one later argument under the C runtime's general rule.
 *
 * The three cases, and they are the whole of it:
 *
 *   2N backslashes then a quote    -> 2N+1 backslashes and a literal quote, so
 *                                     the parser sees N backslashes and a
 *                                     character rather than a toggle;
 *   backslashes then the end       -> doubled, because the closing quote this
 *                                     function is about to emit would otherwise
 *                                     be escaped by the last of them;
 *   backslashes then anything else -> emitted as they are, because a backslash
 *                                     that is not before a quote is ordinary.
 *
 * The middle case is the one that is invisible until it is wrong. An argument
 * ending in a directory separator - `--out=C:\build\` is the ordinary way to
 * produce one - would otherwise close with `\"`, the parser would take the
 * quote as literal, and every remaining argument would be swallowed into this
 * one. */
static void quote_argument(const char* text, int8_t* out, int64_t* used) {
  if (!needs_quoting(text)) {
    for (const char* p = text; *p; ++p) put_byte(out, used, *p);
    return;
  }

  put_byte(out, used, '"');
  for (const char* p = text;;) {
    int64_t backslashes = 0;
    while (*p == '\\') {
      ++backslashes;
      ++p;
    }
    if (*p == '\0') {
      for (int64_t i = 0; i < backslashes * 2; ++i) put_byte(out, used, '\\');
      break;
    }
    if (*p == '"') {
      for (int64_t i = 0; i < backslashes * 2 + 1; ++i)
        put_byte(out, used, '\\');
      put_byte(out, used, '"');
    } else {
      for (int64_t i = 0; i < backslashes; ++i) put_byte(out, used, '\\');
      put_byte(out, used, *p);
    }
    ++p;
  }
  put_byte(out, used, '"');
}

/* Walk the whole line once, counting into `*used` and copying into `out` when
 * it is not null. The terminator is written but not counted, exactly as
 * snprintf's return does not count its own. */
static void compose(const char* path, const void** args, int64_t count,
                    int8_t* out, int64_t* used) {
  *used = 0;
  quote_program(path, out, used);
  for (int64_t i = 0; i < count; ++i) {
    const char* argument = (const char*)args[i];
    put_byte(out, used, ' ');
    quote_argument(argument ? argument : "", out, used);
  }
  if (out) out[*used] = 0;
}

/* Compose `path` and `count` arguments into one Windows command line.
 *
 * The exported form of the composer above, and it is exported for one reason:
 * the rules it implements are the kind of code that is either exactly right or
 * subtly wrong for years, so they must be reachable by a test without starting
 * a process. check_child_process.py calls this directly for the cases a child
 * cannot demonstrate - an argument that is empty, one that ends in a
 * backslash - and round-trips the rest through a real child that reports what
 * bucle_args_rt.c made of the line.
 *
 * `buffer` null with `capacity` zero asks only for the size, which arrives in
 * `*needed` and EXCLUDES the terminator, the same convention
 * bucle_rt_utf8_from_utf16 offers and every caller here uses. A `capacity`
 * short of `*needed + 1` writes nothing and reports BUCLE_PROC_INVALID rather
 * than truncating: a truncated command line is a different command, and running
 * a different command than the caller asked for is the outcome DG-SYS-D exists
 * to make impossible.
 *
 * `count` may be 0, which is the ordinary case of running a program with no
 * arguments; `args` may then be null. A null entry inside `args` is composed as
 * an empty argument rather than refused, so a caller assembling a vector with a
 * gap gets a child whose argument count still matches what it passed. */
int32_t bucle_proc_quote(const char* path, const void** args, int64_t count,
                         int8_t* buffer, int64_t capacity, int64_t* needed) {
  int64_t used = 0;

  if (!needed) return BUCLE_PROC_INVALID;
  *needed = 0;
  if (!path || path[0] == '\0') return BUCLE_PROC_INVALID;
  if (count < 0 || (count > 0 && !args)) return BUCLE_PROC_INVALID;
  if (capacity < 0) return BUCLE_PROC_INVALID;

  compose(path, args, count, 0, &used);
  *needed = used;
  if (!buffer) return capacity == 0 ? BUCLE_PROC_OK : BUCLE_PROC_INVALID;
  if (capacity < used + 1) return BUCLE_PROC_INVALID;

  compose(path, args, count, buffer, &used);
  return BUCLE_PROC_OK;
}

/* ── widening ───────────────────────────────────────────────────────────────
 *
 * Both the path and the composed line cross into the platform as UTF-16. The
 * line has no bound a caller could be held to - it is as long as its arguments
 * are - so both are heap allocations sized by asking the conversion first,
 * rather than the fixed buffer bucle_dynlib_rt.c uses for a path that Windows
 * itself bounds.
 *
 * Returns the buffer, or null with the category already reported. */
static uint16_t* widen(const char* text, int32_t* os_category,
                       uint32_t* os_error) {
  const int32_t units = bucle_rt_proc_widen(text, 0, 0);
  if (units <= 0) {
    *os_category = bucle_proc_failed(os_error);
    return 0;
  }

  uint16_t* wide = (uint16_t*)bucle_rt_alloc((size_t)units * sizeof(uint16_t));
  if (!wide) {
    *os_category = bucle_proc_fail(os_error, BUCLE_PROC_UNAVAILABLE, 0);
    return 0;
  }
  if (bucle_rt_proc_widen(text, wide, units) <= 0) {
    *os_category = bucle_proc_failed(os_error);
    bucle_rt_free(wide);
    return 0;
  }
  return wide;
}

/* The path and the command line, widened together, since every caller needs
 * both or neither. Returns non-zero on success; on failure nothing is allocated
 * and the category is already reported. */
static int widen_request(const char* path, const void** args, int64_t count,
                         uint16_t** wide_path,
                         uint16_t** wide_command, int32_t* os_category,
                         uint32_t* os_error) {
  int64_t needed = 0;

  *wide_path = 0;
  *wide_command = 0;

  if (bucle_proc_quote(path, args, count, 0, 0, &needed) != BUCLE_PROC_OK) {
    *os_category = bucle_proc_fail(os_error, BUCLE_PROC_INVALID, 0);
    return 0;
  }

  char* line = (char*)bucle_rt_alloc((size_t)needed + 1u);
  if (!line) {
    *os_category = bucle_proc_fail(os_error, BUCLE_PROC_UNAVAILABLE, 0);
    return 0;
  }
  if (bucle_proc_quote(path, args, count, (int8_t*)line, needed + 1, &needed)
      != BUCLE_PROC_OK) {
    bucle_rt_free(line);
    *os_category = bucle_proc_fail(os_error, BUCLE_PROC_INVALID, 0);
    return 0;
  }

  *wide_path = widen(path, os_category, os_error);
  if (!*wide_path) {
    bucle_rt_free(line);
    return 0;
  }
  *wide_command = widen(line, os_category, os_error);
  bucle_rt_free(line);
  if (!*wide_command) {
    bucle_rt_free(*wide_path);
    *wide_path = 0;
    return 0;
  }
  return 1;
}

/* ── running ────────────────────────────────────────────────────────────────
 *
 * Spawn, wait, read the exit code, close both handles. Shared by the captured
 * and uncaptured entry points, which differ only in what they put in the
 * startup information and whether they ask for handle inheritance.
 *
 * The thread handle is closed here beside the process handle, and that is worth
 * naming: CreateProcessW hands back two references and a caller that closes
 * only the obvious one leaks the other on every call, invisibly, because the
 * child still runs and still exits. */
static int32_t spawn_and_wait(const uint16_t* wide_path,
                              uint16_t* wide_command, int inherit_handles,
                              BucleRtStartupInfoW* startup, int32_t* exit_code,
                              uint32_t* os_error) {
  BucleRtProcessInformation child;
  uint32_t code = 0;

  bucle_rt_zero(&child, sizeof child);
  if (!bucle_rt_proc_spawn(wide_path, wide_command, inherit_handles, startup,
                           &child))
    return bucle_proc_failed(os_error);

  if (!bucle_rt_proc_wait(child.process)) {
    const int32_t category = bucle_proc_failed(os_error);
    bucle_rt_proc_close_handle(child.thread);
    bucle_rt_proc_close_handle(child.process);
    return category;
  }

  if (!bucle_rt_proc_exit_code(child.process, &code)) {
    const int32_t category = bucle_proc_failed(os_error);
    bucle_rt_proc_close_handle(child.thread);
    bucle_rt_proc_close_handle(child.process);
    return category;
  }

  bucle_rt_proc_close_handle(child.thread);
  bucle_rt_proc_close_handle(child.process);

  /* The platform's exit code is a uint32_t and this ABI reports an int32_t,
     because an exit code is a small number a caller compares against 0 and
     because every other integer in this runtime is signed. The reinterpretation
     is exact - no bit is lost - so a child that exited with 0xC0000005 is
     reported as the negative number that bit pattern is, which is how a
     structured-exception termination conventionally reads. */
  *exit_code = (int32_t)code;
  return bucle_proc_ok(os_error);
}

/* Start `path` with the parent's own console and answer its exit code.
 *
 * Nothing is redirected and nothing is captured: the child writes where the
 * parent writes, so its output interleaves with the parent's exactly as a
 * program started from the same console would. That is the whole difference
 * between this and bucle_proc_capture, and it is why this one needs no
 * temporary file, no inherited handle and no allocation beyond the command line
 * itself.
 *
 * `inherit_handles` is 0 here. The console is inherited whatever that flag
 * says - it is not a handle in the sense the flag controls - so passing 1 would
 * hand the child every inheritable handle the parent happens to hold, for no
 * gain at all.
 *
 * `*exit_code` is written only on BUCLE_PROC_OK. On every other category no
 * child ran, so there is no exit code to report, and it is left as the 0 set on
 * entry rather than as a number a caller might act on. */
int32_t bucle_proc_run(const char* path, const void** args, int64_t count,
                       int32_t* exit_code, uint32_t* os_error) {
  BucleRtStartupInfoW startup;
  uint16_t* wide_path = 0;
  uint16_t* wide_command = 0;
  int32_t category = BUCLE_PROC_OK;

  if (!exit_code) return bucle_proc_fail(os_error, BUCLE_PROC_INVALID, 0);
  *exit_code = 0;

  if (!widen_request(path, args, count, &wide_path, &wide_command, &category,
                     os_error))
    return category;

  bucle_rt_zero(&startup, sizeof startup);
  startup.cb = (uint32_t)sizeof startup;

  category = spawn_and_wait(wide_path, wide_command, 0, &startup, exit_code,
                            os_error);
  bucle_rt_free(wide_command);
  bucle_rt_free(wide_path);
  return category;
}

/* ── capturing (DG-SYS-B, option B1) ─────────────────────────────────────────
 *
 * Each output direction is redirected to a temporary file and both are read
 * back after the child has exited.
 *
 * WHY NOT PIPES, which is the question this design has to answer. Two pipes
 * deadlock: a parent that reads the output pipe to completion while the child
 * fills the error pipe waits forever on a read that cannot finish, while the
 * child waits forever on a write into a buffer nobody is draining. The three
 * ways out are two threads, overlapped I/O, or a polling loop - and this
 * runtime has no threads, will not acquire any for this, and a poll interval
 * would be a tuning parameter this file would then own forever.
 *
 * A file has none of those properties. It cannot fill, so the child never
 * blocks; there is nothing to drain, so the parent never blocks; and the code
 * is the same shape on a platform whose pipes behave differently. What it costs
 * is that nothing streams and a very long run holds its output on disk, and
 * neither matters to a mechanism whose contract is "answer when the child is
 * finished".
 *
 * The files are the platform's own temporary names, created atomically by
 * GetTempFileNameW, and both are deleted before this function returns on every
 * path that got as far as creating them. */

/* Close both write handles, close both read handles, delete both files, and
 * free anything allocated. Called from every exit path in bucle_proc_capture,
 * including the successful one, so that the only thing which can outlive that
 * function is the capture the caller was given. */
static void release_capture_files(void* write_handles[2], void* read_handles[2],
                                  uint16_t names[2][BUCLE_RT_PROC_TEMP_UNITS],
                                  int created[2]) {
  for (int k = 0; k < 2; ++k) {
    bucle_rt_proc_close_handle(write_handles[k]);
    bucle_rt_proc_close_handle(read_handles[k]);
    write_handles[k] = 0;
    read_handles[k] = 0;
    if (created[k]) bucle_rt_proc_remove(names[k]);
    created[k] = 0;
  }
}

/* Read one finished capture file whole. Returns non-zero on success, with the
 * bytes in `*bytes` and the count in `*length`; the buffer is NUL terminated
 * one past the count.
 *
 * The size is asked for before the read rather than the buffer being grown, so
 * a child that printed more than the machine can hold is refused before
 * anything is allocated instead of after several reallocations. The read still
 * loops, because the file may be larger than one ReadFile's uint32_t count and
 * because a short read is not an error. */
static int read_captured(void* file, char** bytes, int64_t* length) {
  *bytes = 0;
  *length = 0;

  const int64_t size = bucle_rt_proc_file_size(file);
  if (size < 0) return 0;

  char* buffer = (char*)bucle_rt_alloc((size_t)size + 1u);
  if (!buffer) return 0;

  int64_t total = 0;
  while (total < size) {
    const int64_t remaining = size - total;
    const uint32_t request =
        remaining > (int64_t)BUCLE_PROC_READ_CHUNK ? BUCLE_PROC_READ_CHUNK
                                                   : (uint32_t)remaining;
    uint32_t moved = 0;
    if (!bucle_rt_proc_read(file, buffer + total, request, &moved)) {
      bucle_rt_free(buffer);
      return 0;
    }
    /* Zero bytes with a successful read is end of file. It can legitimately
       arrive short of the size asked for: the size was measured after the child
       exited, but a file whose length the platform reports optimistically would
       otherwise leave this loop spinning on a read that will never advance. */
    if (moved == 0) break;
    total += (int64_t)moved;
  }

  buffer[total] = '\0';
  *bytes = buffer;
  *length = total;
  return 1;
}

/* Start `path` with both output directions captured, wait for it, and answer
 * its exit code together with a handle holding everything it wrote.
 *
 * `*capture` is set only on BUCLE_PROC_OK and on BUCLE_PROC_CAPTURE's sibling
 * case - which is to say: it is set when there is something to hand over, and
 * left null otherwise, so a caller that tests the category and a caller that
 * tests the pointer reach the same conclusion. A capture that IS handed over is
 * the caller's and is released with bucle_proc_capture_release exactly once.
 *
 * The child's standard input is the parent's own, unredirected. Only the two
 * output directions are captured, because only those are what "capture what the
 * child wrote" means, and a child that reads is a child the parent may
 * legitimately want to feed.
 *
 * `inherit_handles` is 1 here, which is what carries the two capture-file write
 * handles into the child. It is also why those two are the only inheritable
 * handles this function creates: every other handle it opens is created without
 * the inheriting security attributes, so the child receives exactly the three
 * it is told about and nothing else. */
int32_t bucle_proc_capture(const char* path, const void** args, int64_t count,
                           void** capture, int32_t* exit_code,
                           uint32_t* os_error) {
  BucleRtSecurityAttributes inherit;
  BucleRtStartupInfoW startup;
  uint16_t names[2][BUCLE_RT_PROC_TEMP_UNITS];
  uint16_t directory[BUCLE_RT_PROC_TEMP_UNITS];
  void* write_handles[2] = {0, 0};
  void* read_handles[2] = {0, 0};
  int created[2] = {0, 0};
  uint16_t* wide_path = 0;
  uint16_t* wide_command = 0;
  BucleProcCapture* held = 0;
  int32_t category = BUCLE_PROC_OK;

  if (!capture || !exit_code)
    return bucle_proc_fail(os_error, BUCLE_PROC_INVALID, 0);
  *capture = 0;
  *exit_code = 0;

  if (!widen_request(path, args, count, &wide_path, &wide_command, &category,
                     os_error))
    return category;

  if (bucle_rt_proc_temp_directory(directory, BUCLE_RT_PROC_TEMP_UNITS) == 0) {
    category = bucle_proc_failed(os_error);
    bucle_rt_free(wide_command);
    bucle_rt_free(wide_path);
    return category;
  }

  bucle_rt_zero(&inherit, sizeof inherit);
  inherit.length = (uint32_t)sizeof inherit;
  inherit.inherit_handle = 1;

  for (int k = 0; k < 2; ++k) {
    if (!bucle_rt_proc_temp_file(directory, names[k])) {
      category = bucle_proc_failed(os_error);
      release_capture_files(write_handles, read_handles, names, created);
      bucle_rt_free(wide_command);
      bucle_rt_free(wide_path);
      return category;
    }
    created[k] = 1;
    write_handles[k] = bucle_rt_proc_open_capture(names[k], &inherit);
    if (write_handles[k] == BUCLE_RT_PROC_INVALID_HANDLE) {
      write_handles[k] = 0;
      category = bucle_proc_failed(os_error);
      release_capture_files(write_handles, read_handles, names, created);
      bucle_rt_free(wide_command);
      bucle_rt_free(wide_path);
      return category;
    }
  }

  bucle_rt_zero(&startup, sizeof startup);
  startup.cb = (uint32_t)sizeof startup;
  startup.flags = BUCLE_RT_PROC_USE_STD_HANDLES;
  startup.std_input = bucle_rt_proc_std_input();
  startup.std_output = write_handles[BUCLE_PROC_STREAM_OUTPUT];
  startup.std_error = write_handles[BUCLE_PROC_STREAM_ERROR];

  category = spawn_and_wait(wide_path, wide_command, 1, &startup, exit_code,
                            os_error);
  bucle_rt_free(wide_command);
  bucle_rt_free(wide_path);
  if (category != BUCLE_PROC_OK) {
    release_capture_files(write_handles, read_handles, names, created);
    return category;
  }

  /* The child has exited, so the parent's own write handles are what is still
     holding the two files open. They are closed before the files are reopened
     for reading, which is the ordering that makes the size below the final one
     rather than whatever had been flushed. */
  for (int k = 0; k < 2; ++k) {
    bucle_rt_proc_close_handle(write_handles[k]);
    write_handles[k] = 0;
  }

  held = (BucleProcCapture*)bucle_rt_alloc(sizeof(BucleProcCapture));
  if (!held) {
    release_capture_files(write_handles, read_handles, names, created);
    /* The child RAN and its exit code is real; only the output is lost. That is
       exactly what BUCLE_PROC_CAPTURE says, and it is why *exit_code is left
       holding what spawn_and_wait put there. */
    return bucle_proc_fail(os_error, BUCLE_PROC_CAPTURE, 0);
  }
  bucle_rt_zero(held, sizeof(BucleProcCapture));

  for (int k = 0; k < 2; ++k) {
    read_handles[k] = bucle_rt_proc_open_captured(names[k]);
    if (read_handles[k] == BUCLE_RT_PROC_INVALID_HANDLE) {
      read_handles[k] = 0;
      const uint32_t code = bucle_rt_proc_error();
      bucle_rt_free(held->bytes[0]);
      bucle_rt_free(held);
      release_capture_files(write_handles, read_handles, names, created);
      return bucle_proc_fail(os_error, BUCLE_PROC_CAPTURE, code);
    }
    if (!read_captured(read_handles[k], &held->bytes[k], &held->length[k])) {
      bucle_rt_free(held->bytes[0]);
      bucle_rt_free(held);
      release_capture_files(write_handles, read_handles, names, created);
      return bucle_proc_fail(os_error, BUCLE_PROC_CAPTURE, 0);
    }
  }

  release_capture_files(write_handles, read_handles, names, created);
  *capture = held;
  return bucle_proc_ok(os_error);
}

/* How many bytes the child wrote to one stream.
 *
 * The terminator is not counted, so binary output containing NUL bytes is
 * reported exactly. An unknown stream or a null capture answers -1 rather than
 * 0, because 0 is a real answer that a silent child produces and a caller must
 * be able to tell the two apart. */
int64_t bucle_proc_capture_length(void* capture, int32_t stream) {
  const BucleProcCapture* held = (const BucleProcCapture*)capture;
  if (!held) return -1;
  if (stream != BUCLE_PROC_STREAM_OUTPUT && stream != BUCLE_PROC_STREAM_ERROR)
    return -1;
  return held->length[stream];
}

/* The bytes of one stream, NUL terminated one past its length.
 *
 * Borrowed, not owned: the pointer is valid until bucle_proc_capture_release,
 * and a caller that wants to keep the text past that copies it. That is the
 * same contract bucle_dynlib_symbol states for an address resolved from a
 * module, and it is what keeps this mechanism's ownership a single pair -
 * acquire the capture, release the capture - rather than one per stream.
 *
 * Null for an unknown stream or a null capture. A stream the child wrote
 * nothing to is a pointer to an empty string rather than null, so a caller
 * composing a diagnostic never has to test. */
const char* bucle_proc_capture_bytes(void* capture, int32_t stream) {
  const BucleProcCapture* held = (const BucleProcCapture*)capture;
  if (!held) return 0;
  if (stream != BUCLE_PROC_STREAM_OUTPUT && stream != BUCLE_PROC_STREAM_ERROR)
    return 0;
  return held->bytes[stream];
}

/* Release a capture and everything it holds.
 *
 * Null is accepted and does nothing, which is the opposite of what
 * bucle_net_close and bucle_dynlib_close do with their own null, and the
 * difference is deliberate. Those two guard an operating-system resource whose
 * double release harms another part of the program, so a null there is worth
 * reporting as the caller defect it is. This releases memory the caller was
 * handed by one call, on a path where a null capture is the ordinary state
 * after a failed one - so accepting it lets a caller write a single cleanup
 * without first asking whether it got anything. */
void bucle_proc_capture_release(void* capture) {
  BucleProcCapture* held = (BucleProcCapture*)capture;
  if (!held) return;
  bucle_rt_free(held->bytes[0]);
  bucle_rt_free(held->bytes[1]);
  bucle_rt_free(held);
}

/* The category's own name, for a caller composing a diagnostic.
 *
 * Neutral English naming no operating system, which is what makes it BUCLE's to
 * state: it is this mechanism's vocabulary rather than any language's wording,
 * the same way bucle_net_category_text owns the sockets' and
 * bucle_dynlib_category_text owns the loader's. A language that wants its own
 * phrasing maps the category itself; what it must not do is invent a ninth
 * category, because the vocabulary is closed here.
 *
 * BUCLE_PROC_CAPTURE's text says what survived rather than what was lost,
 * because a caller reading it still has a real exit code and needs to be told
 * so.
 *
 * The platform's number is deliberately not part of the text. A caller that
 * wants it has it, from the same call that produced the category, and only the
 * caller knows whether its reader is a developer or a program user. */
const char* bucle_proc_category_text(int32_t category) {
  switch (category) {
    case BUCLE_PROC_OK:             return "ok";
    case BUCLE_PROC_INVALID:        return "the request to run a program was not usable";
    case BUCLE_PROC_NOT_FOUND:      return "there is no such executable";
    case BUCLE_PROC_NOT_EXECUTABLE: return "the file is not a program this machine can run";
    case BUCLE_PROC_DENIED:         return "permission to run the program was refused";
    case BUCLE_PROC_UNAVAILABLE:    return "the machine could not provide what running the program needs";
    case BUCLE_PROC_CAPTURE:        return "the program ran and its exit code is known, but its output was lost";
    case BUCLE_PROC_PLATFORM:       return "the operating system refused the request";
    default:                        return "unknown process status";
  }
}
