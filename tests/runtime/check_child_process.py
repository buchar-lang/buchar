#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit BUCLE/SYSTEM: starting another program, behaviourally.

The process fragment is runtime C with no language surface. No program compiles
to a call into it yet - a BUCHAR `run` and `run_process` are a phase of their
own - so no language harness can reach it, and `--check-runtime-fragments`
proves only that its eleven platform externals resolve and are attributable to
kernel32.dll. That is the JIT and link risk answered, not the mechanism
verified.

This closes the rest by linking the fragment's own bitcode into a small C driver
and giving it a real child to run. It needs no compiler front end, no language
and no lowering: the seven entry points are C, so they can be exercised as C,
which is also how a language surface will reach them.

Eight properties, and the second is the phase's reason for existing.

1. A child runs, inherits the console, and its exit code comes back. The
   uncaptured entry point redirects nothing, so the child's own line arrives in
   the driver's stdout - which is the only way to demonstrate inheritance,
   because a mechanism that captured it would look identical from outside.

2. THE ARGUMENT VECTOR SURVIVES THE COMMAND LINE. This is DG-SYS-A, and the
   whole reason the quoting is in the runtime rather than in every caller.
   Windows has no argv: the parent composes one string, the child's C runtime
   parses it back, and the rules are asymmetric enough that the round trip is
   the only honest test of them. The child reports every argument it received
   TWICE - once from its own `argv`, which the operating system's own parser
   produced, and once from `bucle_args_get`, which is BUCLE's reimplementation
   of the same rules in bucle_args_rt.c. The audit compares both against what
   the parent passed.

   The arguments are chosen to break a naive quoter: one empty, one with a
   space, one with a tab, one with a newline, one containing quotes, one ending
   in backslashes, and one that is an ordinary Windows path. The two that matter
   most are the last two. An argument ending in `\\` is what closes with `\"`
   under a quoter that forgot to double it, after which the parser reads the
   quote as literal and swallows every remaining argument into that one. And a
   path is what a quoter that escaped token 0 like an ordinary argument would
   hand the child with every separator doubled.

   The two readings are not asserted identically, on purpose. `argv` reaches the
   child through the process's active code page and a generated executable
   carries no UTF-8 manifest, so a non-ASCII argument is lossy there by
   construction - which is precisely why BUCLE/CMDLN-ARGS-1 reads the wide
   command line instead. So the BUCLE reading is asserted exact for every
   argument and the `argv` reading only for the ASCII ones, and the difference
   between them is measured rather than assumed.

3. The two output directions are captured separately. A child writes distinct
   text to each; the capture reports each on its own stream. A mechanism that
   merged them - DG-SYS-B's option B3 - would pass every other check here.

4. A capture larger than one read moves whole. The child writes more than the
   fragment's 64 KiB chunk in both directions, so the drain loop iterates rather
   than being asserted to.

5. A CHILD THAT CANNOT BE STARTED IS NOT A CHILD THAT FAILED. This is DG-SYS-C.
   A path that does not exist reports BUCLE_PROC_NOT_FOUND and writes no exit
   code; a file that exists and is not a program reports
   BUCLE_PROC_NOT_EXECUTABLE. Neither is reachable through an exit code, which
   is the option the gate refused.

6. The quoter is reachable without a process, and refuses to truncate. The cases
   a child cannot demonstrate - a capacity one byte short, a null size
   out-parameter, a negative count - are asserted directly, and a short capacity
   writes nothing rather than composing a different command.

7. No temporary file survives a capture. B1 creates two per call, and a
   mechanism that deleted them only on the successful path would leave the
   user's temporary directory filling up under a program that runs children in a
   loop.

8. No operating-system handle leaks. Up to six are live inside one capture, and
   a handle leak fails nothing else: the child still runs, the output is still
   right, and the program merely dies on its ten-thousandth call. The driver
   asks the platform for its own handle count around a run of captures.

Usage:
    python tests/runtime/check_child_process.py [--build <dev|stable>] [--keep]

Exit code 0 when all eight hold. Artifacts are emitted under local/tmp/ per
repository artifact policy.
"""

import argparse
import pathlib
import shutil
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

OUT_ROOT = ROOT / "local" / "tmp" / "child_process"

# The BUCLE_PROC_* vocabulary, mirrored from the `child processes` block of
# src/compiler/backend/runtime/fragments/bucle_rt_platform.h. Restated here
# rather than parsed out of it on purpose, exactly as check_loopback_socket.py
# restates BUCLE_NET_* and check_dynamic_loader.py restates BUCLE_DL_*: an audit
# that read the values from the file under test would agree with a renumbering
# that broke every caller.
(OK, INVALID, NOT_FOUND, NOT_EXECUTABLE, DENIED, UNAVAILABLE, CAPTURE,
 PLATFORM) = range(8)

STREAM_OUTPUT, STREAM_ERROR = 0, 1

# What the child writes in `emit` mode, and the code it exits with. Asymmetric
# on purpose: a mechanism that wired both streams to the same file would pass
# with two equal strings.
#
# The child puts both streams into BINARY mode before writing, so these are the
# exact bytes that reach the capture. That is the point rather than a
# convenience: the capture's contract is "what the child wrote", and leaving the
# C runtime's text-mode line-ending translation in the path would have made this
# audit assert the CRT's policy instead of the fragment's fidelity.
EMIT_OUT = b"this went to the output stream\n"
EMIT_ERR = b"and this one to the error stream\n"
EMIT_CODE = 3

# What the child prints in `hello` mode, and the code it exits with. The marker
# has to be findable in the driver's own stdout, so it must not look like one of
# the driver's `key=value` lines.
HELLO_MARKER = b"### the child wrote this to the inherited console ###"
HELLO_CODE = 7

# `bulk` mode. Both are larger than the fragment's 64 KiB read chunk, and they
# differ so a mechanism that reported one length for both would fail.
BULK_OUT_BYTES = 200_000
BULK_ERR_BYTES = 150_000

# How many captures property 8 performs. Large enough that a leak of one handle
# per call is unmistakable against the noise of an ordinary process, small
# enough that the whole audit stays under a second.
HANDLE_ROUNDS = 64

# The arguments property 2 round-trips. Adversarial by construction; see the
# module docstring for what each one is for.
ARGUMENTS = [
    "plain",
    "with space",
    "",
    'has a " quote',
    'ends in backslashes\\\\',
    "C:\\dir\\sub\\file.txt",
    'mixed \\" and space',
    "tab\there",
    "newline\nhere",
    '"already quoted"',
    "quote at end\"",
    "unicode \u00fcn\u00efc\u00f8d\u00e9",
]

# Which of them `argv` can be asked about at all. A non-ASCII argument reaches
# the child's narrow `argv` through the active code page and is lossy there by
# construction, which is the defect BUCLE/CMDLN-ARGS-1 exists to route around -
# so it is excluded from the `argv` comparison and still asserted exactly
# against the BUCLE reading.
def argv_comparable(argument: str) -> bool:
    return all(ord(c) < 128 for c in argument)


# How long the driver may take. Every child it starts exits immediately, so
# anything near this is a wait that did not return.
DRIVER_TIMEOUT_SECONDS = 120


def as_c_hex(data: bytes) -> str:
    return "".join("%02x" % b for b in data)


CHILD_SOURCE = r"""
/* The child BUCLE/SYSTEM's audit runs.
 *
 * It is linked against bucle_args_rt.bc so that it can report every argument
 * twice: once from the C runtime's own `argv`, and once from bucle_args_get,
 * which is BUCLE's reimplementation of the same parsing rules. Comparing both
 * against what the parent passed is what makes the quoter's round trip a real
 * test rather than an agreement between two halves of one file.
 *
 * The three stubs below are what bucle_args_rt.bc leaves undefined. In a
 * compiled BUCLE program the first is a language's ARC string adapter and the
 * other two are bucle_oom_rt.c's reports; here they are the smallest honest
 * implementations, because this program has no ARC and no runtime to report
 * through. */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <fcntl.h>
#include <io.h>

int64_t bucle_args_count(void);
void*   bucle_args_get(int64_t index);

/* The adapter bucle_args_get hands its bytes to. A BUCLE language returns an
   ARC string; this returns a plain NUL-terminated copy, which is all the caller
   below reads. */
void* bucle_string_arc_from_bytes(const char* bytes, int64_t length) {
  char* copy = (char*)malloc((size_t)length + 1u);
  if (!copy) { fprintf(stderr, "child: out of memory\n"); exit(90); }
  if (length > 0) memcpy(copy, bytes, (size_t)length);
  copy[length] = '\0';
  return copy;
}

void bucle_rt_out_of_memory(const char* site) {
  fprintf(stderr, "child: out of memory at %s\n", site);
  exit(91);
}

void bucle_rt_extent_error(const char* site, int64_t extent) {
  fprintf(stderr, "child: bad extent %lld at %s\n", (long long)extent, site);
  exit(92);
}

/* Arguments are reported as hex so that a space, a tab, a newline or a quote
   inside one cannot be confused with the line protocol carrying it. */
static void put_hex(const char* label, int index, const char* text) {
  printf("%s%d=", label, index);
  for (const unsigned char* p = (const unsigned char*)text; *p; ++p)
    printf("%02x", (unsigned)*p);
  printf("\n");
}

static void emit(const char* text, FILE* stream) {
  fwrite(text, 1, strlen(text), stream);
  fflush(stream);
}

static void bulk(FILE* stream, char fill, long count) {
  for (long i = 0; i < count; ++i) fputc(fill, stream);
  fflush(stream);
}

int main(int argc, char** argv) {
  const char* mode = argc >= 2 ? argv[1] : "";

  /* Binary, so what this child writes is exactly what the capture holds. Text
     mode would translate every newline on the way out, and the audit would then
     be asserting the C runtime's line-ending policy rather than the fragment's
     fidelity. */
  _setmode(_fileno(stdout), _O_BINARY);
  _setmode(_fileno(stderr), _O_BINARY);

  if (strcmp(mode, "hello") == 0) {
    printf("%s\n", HELLO_MARKER);
    fflush(stdout);
    return HELLO_CODE;
  }

  if (strcmp(mode, "emit") == 0) {
    emit(EMIT_OUT, stdout);
    emit(EMIT_ERR, stderr);
    return EMIT_CODE;
  }

  if (strcmp(mode, "bulk") == 0) {
    bulk(stdout, 'a', BULK_OUT_BYTES);
    bulk(stderr, 'b', BULK_ERR_BYTES);
    return 0;
  }

  if (strcmp(mode, "report") == 0) {
    /* argv[0] is the program and argv[1] is the mode, so the payload starts at
       2. The two readings are numbered from 0 over the payload so the audit
       compares like with like. */
    printf("argv_count=%d\n", argc - 2);
    for (int i = 2; i < argc; ++i) put_hex("argv", i - 2, argv[i]);

    /* bucle_args_count excludes the program name, so its payload starts at
       index 2 of bucle_args_get for the same reason argv's does. */
    const int64_t bucle_count = bucle_args_count();
    printf("bucle_count=%lld\n", (long long)(bucle_count - 1));
    for (int64_t i = 2; i <= bucle_count; ++i) {
      char* text = (char*)bucle_args_get(i);
      put_hex("bucle", (int)(i - 2), text);
      free(text);
    }
    fflush(stdout);
    return 0;
  }

  fprintf(stderr, "child: unknown mode\n");
  return 99;
}
"""


DRIVER_SOURCE = r"""
/* The driver BUCLE/SYSTEM's audit runs.
 *
 * It declares the seven entry points itself rather than including the generated
 * bucle_rt_abi.h. That is deliberate, and it is check_dynamic_loader's and
 * check_loopback_socket's argument repeated: a language surface reaches this
 * ABI by declaring it, so declaring it here is the same act, and a signature
 * that drifted from the description would fail to LINK rather than quietly
 * agreeing with a header both sides generated from the same file. */

#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

int32_t     bucle_proc_run(const char* path, const void** args, int64_t count,
                           int32_t* exit_code, uint32_t* os_error);
int32_t     bucle_proc_capture(const char* path, const void** args,
                               int64_t count, void** capture,
                               int32_t* exit_code, uint32_t* os_error);
int64_t     bucle_proc_capture_length(void* capture, int32_t stream);
const char* bucle_proc_capture_bytes(void* capture, int32_t stream);
void        bucle_proc_capture_release(void* capture);
int32_t     bucle_proc_quote(const char* path, const void** args, int64_t count,
                             int8_t* buffer, int64_t capacity, int64_t* needed);
const char* bucle_proc_category_text(int32_t category);

#define ARGUMENT_COUNT ARGUMENT_COUNT_VALUE
static const char* const ARGUMENT_HEX[ARGUMENT_COUNT] = ARGUMENT_HEX_VALUE;

/* The arguments are carried into this file as hex and decoded here, so nothing
   about them has to survive a C string literal on the way. That matters more
   than it looks: two of them exist precisely because they contain the
   characters an escaping layer gets wrong, and an audit whose own transport
   mangled them would be testing its generator instead of the quoter. */
static char* from_hex(const char* hex) {
  const size_t units = strlen(hex) / 2;
  char* out = (char*)malloc(units + 1);
  if (!out) { fprintf(stderr, "driver: out of memory\n"); exit(90); }
  for (size_t i = 0; i < units; ++i) {
    unsigned value = 0;
    sscanf(hex + i * 2, "%2x", &value);
    out[i] = (char)value;
  }
  out[units] = '\0';
  return out;
}

static void put_hex(const char* key, const char* bytes, int64_t length) {
  printf("%s=", key);
  for (int64_t i = 0; i < length; ++i)
    printf("%02x", (unsigned)(unsigned char)bytes[i]);
  printf("\n");
}

static unsigned long handle_count(void) {
  DWORD count = 0;
  if (!GetProcessHandleCount(GetCurrentProcess(), &count)) return 0;
  return (unsigned long)count;
}

int main(int argc, char** argv) {
  if (argc < 3) {
    fprintf(stderr, "usage: driver <child.exe> <not-a-program>\n");
    return 2;
  }
  const char* child = argv[1];
  const char* not_a_program = argv[2];

  uint32_t os_error = 0;
  int32_t exit_code = 0;
  int64_t needed = 0;
  void* capture = 0;

  /* ── 6. the quoter, without a process ────────────────────────────────── */

  /* Argument checking first, before anything is composed. */
  printf("quote_null_needed=%d\n",
         bucle_proc_quote("p", 0, 0, 0, 0, 0));
  printf("quote_null_path=%d\n",
         bucle_proc_quote(0, 0, 0, 0, 0, &needed));
  printf("quote_empty_path=%d\n",
         bucle_proc_quote("", 0, 0, 0, 0, &needed));
  printf("quote_negative_count=%d\n",
         bucle_proc_quote("p", 0, -1, 0, 0, &needed));

  {
    /* The sizing pass, and then the same call one byte short of what it asked
       for. A short capacity must write NOTHING: a truncated command line is a
       different command, which is the outcome DG-SYS-D exists to prevent. */
    const void* two[2];
    two[0] = "alpha";
    two[1] = "beta gamma";
    printf("quote_size=%d\n", bucle_proc_quote("prog.exe", two, 2, 0, 0, &needed));
    printf("quote_needed=%lld\n", (long long)needed);

    int8_t* room = (int8_t*)malloc((size_t)needed + 1u);
    memset(room, '#', (size_t)needed + 1u);
    printf("quote_short=%d\n",
           bucle_proc_quote("prog.exe", two, 2, room, needed, &needed));
    printf("quote_short_untouched=%d\n", room[0] == '#');

    printf("quote_exact=%d\n",
           bucle_proc_quote("prog.exe", two, 2, room, needed + 1, &needed));
    put_hex("quote_line", (const char*)room, needed);
    free(room);
  }

  {
    /* The two cases a child cannot demonstrate on its own, composed and
       reported so the audit can assert the exact bytes: an empty argument,
       which must become a bare pair of quotes rather than nothing, and one
       that both needs quoting AND ends in backslashes, whose run must be
       doubled before the closing quote.

       The second needs the space in it. Without one the argument needs no
       quotes at all and is emitted bare, so there is no closing quote for a
       trailing backslash to escape and nothing to double - which is correct
       behaviour and tests nothing. */
    const void* hard[2];
    hard[0] = "";
    hard[1] = "a b\\\\";
    bucle_proc_quote("p.exe", hard, 2, 0, 0, &needed);
    int8_t* room = (int8_t*)malloc((size_t)needed + 1u);
    bucle_proc_quote("p.exe", hard, 2, room, needed + 1, &needed);
    put_hex("quote_hard", (const char*)room, needed);
    free(room);
  }

  {
    /* A path with a space is quoted and NOT backslash-escaped, which is the C
       runtime's token-0 rule and the asymmetry this file exists to pin. */
    bucle_proc_quote("C:\\Program Files\\x\\y.exe", 0, 0, 0, 0, &needed);
    int8_t* room = (int8_t*)malloc((size_t)needed + 1u);
    bucle_proc_quote("C:\\Program Files\\x\\y.exe", 0, 0, room, needed + 1,
                     &needed);
    put_hex("quote_program", (const char*)room, needed);
    free(room);
  }

  /* ── 5. a child that cannot be started ───────────────────────────────── */

  exit_code = 12345;
  printf("run_missing=%d\n",
         bucle_proc_run("Z:\\no\\such\\program.exe", 0, 0, &exit_code,
                        &os_error));
  printf("run_missing_exit=%d\n", exit_code);

  exit_code = 12345;
  printf("run_not_executable=%d\n",
         bucle_proc_run(not_a_program, 0, 0, &exit_code, &os_error));
  printf("run_not_executable_exit=%d\n", exit_code);

  printf("run_null_exit_code=%d\n", bucle_proc_run(child, 0, 0, 0, &os_error));

  /* ── 1. a child runs, inherits the console, and reports its exit code ─── */

  {
    const void* args[1];
    args[0] = "hello";
    fflush(stdout);   /* so the child's own line is not reordered behind ours */
    printf("run_hello=%d\n", bucle_proc_run(child, args, 1, &exit_code,
                                            &os_error));
    printf("run_hello_exit=%d\n", exit_code);
    fflush(stdout);
  }

  /* ── 3. the two output directions are captured separately ────────────── */

  {
    const void* args[1];
    args[0] = "emit";
    printf("capture=%d\n", bucle_proc_capture(child, args, 1, &capture,
                                              &exit_code, &os_error));
    printf("capture_exit=%d\n", exit_code);
    printf("capture_handed_over=%d\n", capture != 0);
    if (capture) {
      const int64_t out_length = bucle_proc_capture_length(capture, 0);
      const int64_t err_length = bucle_proc_capture_length(capture, 1);
      put_hex("capture_out", bucle_proc_capture_bytes(capture, 0), out_length);
      put_hex("capture_err", bucle_proc_capture_bytes(capture, 1), err_length);
      /* A capture is NUL terminated one past its length, which is what lets a
         caller composing a diagnostic read it as a C string. */
      printf("capture_out_terminated=%d\n",
             bucle_proc_capture_bytes(capture, 0)[out_length] == 0);
      printf("capture_unknown_length=%lld\n",
             (long long)bucle_proc_capture_length(capture, 2));
      printf("capture_unknown_bytes_null=%d\n",
             bucle_proc_capture_bytes(capture, 2) == 0);
      bucle_proc_capture_release(capture);
      capture = 0;
    }
    printf("capture_null_length=%lld\n",
           (long long)bucle_proc_capture_length(0, 0));
    printf("capture_null_bytes_null=%d\n", bucle_proc_capture_bytes(0, 0) == 0);
    /* Releasing nothing is legal and is the ordinary state after a failed
       capture, so a caller can write one cleanup path. */
    bucle_proc_capture_release(0);
    printf("capture_release_null_survived=1\n");
  }

  /* ── 4. a capture larger than one read moves whole ───────────────────── */

  {
    const void* args[1];
    args[0] = "bulk";
    printf("bulk=%d\n", bucle_proc_capture(child, args, 1, &capture, &exit_code,
                                           &os_error));
    printf("bulk_exit=%d\n", exit_code);
    if (capture) {
      const int64_t out_length = bucle_proc_capture_length(capture, 0);
      const int64_t err_length = bucle_proc_capture_length(capture, 1);
      const char* out = bucle_proc_capture_bytes(capture, 0);
      const char* err = bucle_proc_capture_bytes(capture, 1);
      int out_ok = 1, err_ok = 1;
      for (int64_t i = 0; i < out_length; ++i) if (out[i] != 'a') out_ok = 0;
      for (int64_t i = 0; i < err_length; ++i) if (err[i] != 'b') err_ok = 0;
      printf("bulk_out_length=%lld\n", (long long)out_length);
      printf("bulk_err_length=%lld\n", (long long)err_length);
      printf("bulk_out_uniform=%d\n", out_ok);
      printf("bulk_err_uniform=%d\n", err_ok);
      bucle_proc_capture_release(capture);
      capture = 0;
    }
  }

  /* ── 2. the argument vector survives the command line ────────────────── */

  {
    const void* args[ARGUMENT_COUNT + 1];
    char* decoded[ARGUMENT_COUNT];
    args[0] = "report";
    for (int i = 0; i < ARGUMENT_COUNT; ++i) {
      decoded[i] = from_hex(ARGUMENT_HEX[i]);
      args[i + 1] = decoded[i];
    }
    printf("report=%d\n",
           bucle_proc_capture(child, args, ARGUMENT_COUNT + 1, &capture,
                              &exit_code, &os_error));
    printf("report_exit=%d\n", exit_code);
    if (capture) {
      put_hex("report_out", bucle_proc_capture_bytes(capture, 0),
              bucle_proc_capture_length(capture, 0));
      put_hex("report_err", bucle_proc_capture_bytes(capture, 1),
              bucle_proc_capture_length(capture, 1));
      bucle_proc_capture_release(capture);
      capture = 0;
    }
    for (int i = 0; i < ARGUMENT_COUNT; ++i) free(decoded[i]);
  }

  /* ── 8. no operating-system handle leaks ─────────────────────────────── */

  {
    const void* args[1];
    unsigned long before, after;
    args[0] = "emit";
    /* One capture before the measurement, so whatever the C runtime opens on
       its first pass through this path is already open when `before` is
       taken. */
    if (bucle_proc_capture(child, args, 1, &capture, &exit_code, &os_error)
        == 0)
      bucle_proc_capture_release(capture);
    capture = 0;

    before = handle_count();
    for (int i = 0; i < HANDLE_ROUNDS; ++i) {
      if (bucle_proc_capture(child, args, 1, &capture, &exit_code, &os_error)
          != 0) {
        printf("handle_rounds_ok=0\n");
        break;
      }
      bucle_proc_capture_release(capture);
      capture = 0;
    }
    after = handle_count();
    printf("handle_rounds_ok=%d\n", capture == 0);
    printf("handle_growth=%ld\n", (long)(after - before));
  }

  /* Every category has text, including one this vocabulary does not define. */
  printf("text_ok=%d\n", bucle_proc_category_text(0) != 0
                         && bucle_proc_category_text(6) != 0
                         && bucle_proc_category_text(99) != 0);
  fflush(stdout);
  return 0;
}
"""


def find_clang() -> str:
    found = shutil.which("clang") or shutil.which("clang.exe")
    if found:
        return found
    raise SystemExit("clang not found on PATH; it links the fragment bitcode "
                     "into the driver and the child")


def fragment_bitcode(compiler: pathlib.Path, name: str) -> pathlib.Path:
    # <build>/bin/Release/bucle.exe -> <build>/gen/runtime_fragments
    path = compiler.parents[2] / "gen" / "runtime_fragments" / name
    if not path.is_file():
        raise SystemExit(f"runtime fragment bitcode not found: {path}")
    return path


def build(clang: str, source: str, name: str, bitcode: pathlib.Path,
          defines: dict) -> pathlib.Path:
    out = OUT_ROOT / (name + ".exe")
    path = OUT_ROOT / (name + ".c")
    path.write_text(source, encoding="utf-8")
    step = [clang, "-O1", "-o", str(out), str(path), str(bitcode)]
    for key, value in defines.items():
        step.append(f"-D{key}={value}")
    result = subprocess.run(step, capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"{name} build failed:\n  " + " ".join(step) + "\n"
                         + result.stdout + result.stderr)
    return out


def c_string(data: bytes) -> str:
    """A C string literal for `data`, safe on a compiler command line.

    Everything outside printable ASCII becomes a three-digit octal escape rather
    than a hexadecimal one, because `\\xNN` in C keeps consuming hex digits and
    would swallow a following character that happens to be one. A carriage
    return in particular has to be escaped rather than passed through: the
    literal travels as a `-D` on the command line, and a raw CR ends the line
    the preprocessor is reading.
    """
    out = []
    for byte in data:
        if byte == 0x5C:
            out.append("\\\\")
        elif byte == 0x22:
            out.append('\\"')
        elif 0x20 <= byte < 0x7F:
            out.append(chr(byte))
        else:
            out.append("\\%03o" % byte)
    return '"' + "".join(out) + '"'


def temp_files() -> int:
    """How many of the fragment's own temporary files exist right now.

    Keyed on the `blc` prefix bucle_rt_proc_temp_file asks GetTempFileNameW for,
    so a file some other program left behind is not counted as a leak of this
    one.
    """
    return len(list(pathlib.Path(tempfile.gettempdir()).glob("blc*.tmp")))


def parse_child_report(payload: bytes) -> dict:
    """What the child said about its own arguments, as two lists of bytes."""
    lines = payload.decode("ascii", errors="replace").splitlines()
    seen = {}
    for line in lines:
        if "=" not in line:
            continue
        key, _, value = line.partition("=")
        seen[key] = value
    report = {"argv": [], "bucle": []}
    for label in ("argv", "bucle"):
        count = int(seen.get(label + "_count", "-1"))
        for i in range(max(count, 0)):
            report[label].append(bytes.fromhex(seen.get(f"{label}{i}", "")))
        report[label + "_count"] = count
    return report


def expected() -> list:
    """What the driver must print, in order.

    Stated as a list rather than a golden file because every line is an
    assertion about one named property, and a diff against a blob would not say
    which one moved. Entries whose value is None are recorded and checked
    separately below, because they carry bytes rather than a number.
    """
    space_path = b'"C:\\Program Files\\x\\y.exe"'
    return [
        # 6. the quoter, without a process
        ("quote_null_needed", INVALID),
        ("quote_null_path", INVALID),
        ("quote_empty_path", INVALID),
        ("quote_negative_count", INVALID),
        ("quote_size", OK),
        ("quote_needed", len(b'prog.exe alpha "beta gamma"')),
        ("quote_short", INVALID),
        ("quote_short_untouched", 1),
        ("quote_exact", OK),
        ("quote_line", as_c_hex(b'prog.exe alpha "beta gamma"')),
        # `a b\\` quoted: the run of two backslashes at the end is doubled to
        # four, so the closing quote is not escaped by the last of them.
        ("quote_hard", as_c_hex(b'p.exe "" "a b' + b"\\" * 4 + b'"')),
        ("quote_program", as_c_hex(space_path)),
        # 5. a child that cannot be started is not a child that failed
        ("run_missing", NOT_FOUND),
        ("run_missing_exit", 0),
        ("run_not_executable", NOT_EXECUTABLE),
        ("run_not_executable_exit", 0),
        ("run_null_exit_code", INVALID),
        # 1. a child runs, inherits the console, and reports its exit code
        ("run_hello", OK),
        ("run_hello_exit", HELLO_CODE),
        # 3. the two output directions are captured separately
        ("capture", OK),
        ("capture_exit", EMIT_CODE),
        ("capture_handed_over", 1),
        ("capture_out", as_c_hex(EMIT_OUT)),
        ("capture_err", as_c_hex(EMIT_ERR)),
        ("capture_out_terminated", 1),
        ("capture_unknown_length", -1),
        ("capture_unknown_bytes_null", 1),
        ("capture_null_length", -1),
        ("capture_null_bytes_null", 1),
        ("capture_release_null_survived", 1),
        # 4. a capture larger than one read moves whole
        ("bulk", OK),
        ("bulk_exit", 0),
        ("bulk_out_length", BULK_OUT_BYTES),
        ("bulk_err_length", BULK_ERR_BYTES),
        ("bulk_out_uniform", 1),
        ("bulk_err_uniform", 1),
        # 2. the argument vector survives the command line
        ("report", OK),
        ("report_exit", 0),
        ("report_out", None),
        ("report_err", as_c_hex(b"")),
        # 8. no operating-system handle leaks
        ("handle_rounds_ok", 1),
        ("handle_growth", 0),
        ("text_ok", 1),
    ]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--build", choices=("dev", "stable"),
                        help="which build tree's compiler locates the fragment")
    parser.add_argument("--keep", action="store_true",
                        help="keep the emitted driver and child")
    args = parser.parse_args()

    compiler = pathlib.Path(
        bucle_locator.resolve_or_exit(root=ROOT, build=args.build))
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")
    clang = find_clang()
    proc_bitcode = fragment_bitcode(compiler, "bucle_proc_rt.bc")
    args_bitcode = fragment_bitcode(compiler, "bucle_args_rt.bc")
    print(f"fragment: {proc_bitcode.name}, oracle: {args_bitcode.name}")

    if OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT)
    OUT_ROOT.mkdir(parents=True, exist_ok=True)

    child = build(clang, CHILD_SOURCE, "child", args_bitcode, {
        "HELLO_MARKER": c_string(HELLO_MARKER),
        "HELLO_CODE": HELLO_CODE,
        "EMIT_OUT": c_string(EMIT_OUT),
        "EMIT_ERR": c_string(EMIT_ERR),
        "EMIT_CODE": EMIT_CODE,
        "BULK_OUT_BYTES": BULK_OUT_BYTES,
        "BULK_ERR_BYTES": BULK_ERR_BYTES,
    })

    hexes = ", ".join('"' + as_c_hex(a.encode("utf-8")) + '"' for a in ARGUMENTS)
    driver = build(clang, DRIVER_SOURCE, "driver", proc_bitcode, {
        "ARGUMENT_COUNT_VALUE": len(ARGUMENTS),
        "ARGUMENT_HEX_VALUE": "{" + hexes + "}",
        "HANDLE_ROUNDS": HANDLE_ROUNDS,
    })

    # A file that exists and is not a program, for property 5's second half.
    not_a_program = OUT_ROOT / "not_a_program.txt"
    not_a_program.write_text("this is not an executable\n", encoding="utf-8")

    failures = []
    reported = {}
    order = []
    console = []

    before_temp = temp_files()

    process = subprocess.run([str(driver), str(child), str(not_a_program)],
                             capture_output=True, text=True,
                             timeout=DRIVER_TIMEOUT_SECONDS)
    after_temp = temp_files()

    for line in process.stdout.splitlines():
        if "=" not in line or line.startswith("#"):
            console.append(line)
            continue
        key, _, value = line.partition("=")
        reported[key] = value
        order.append(key)

    if process.returncode != 0:
        failures.append(f"driver exited {process.returncode}: {process.stderr}")

    wanted = expected()
    if order != [key for key, _ in wanted]:
        failures.append("driver reported a different set of properties than "
                        f"this audit asserts:\n  reported: {order}\n"
                        f"  expected: {[k for k, _ in wanted]}")
    else:
        for key, value in wanted:
            if value is None:
                continue
            if reported[key] != str(value):
                failures.append(
                    f"{key}: expected {value}, driver reported {reported[key]}")
            else:
                print(f"[ok] {key} = {value}")

    # 1, the half the driver cannot assert about itself: the uncaptured child
    # wrote to the console the driver inherited, so its line is in the driver's
    # own stdout. A mechanism that redirected it would leave this empty.
    marker = HELLO_MARKER.decode("ascii")
    if any(marker in line for line in console):
        print("[ok] the uncaptured child wrote to the inherited console")
    else:
        failures.append(
            "the uncaptured child's own output did not reach the driver's "
            "stdout, so bucle_proc_run did not let it inherit the console - "
            "which is the whole of what distinguishes it from "
            "bucle_proc_capture")

    # 2. the round trip, against both parsers.
    if "report_out" in reported:
        report = parse_child_report(bytes.fromhex(reported["report_out"]))
        wanted_bytes = [a.encode("utf-8") for a in ARGUMENTS]

        if report["bucle_count"] != len(ARGUMENTS):
            failures.append(
                f"the child's BUCLE reading counted {report['bucle_count']} "
                f"arguments, not {len(ARGUMENTS)} - the quoter lost or merged "
                "one, which for an argument ending in backslashes is the "
                "classic way to do it")
        else:
            changed = [index for index, (sent, got)
                       in enumerate(zip(wanted_bytes, report["bucle"]))
                       if sent != got]
            for index in changed:
                failures.append(
                    f"argument {index} came back changed through "
                    f"bucle_args_get: sent {wanted_bytes[index]!r}, child saw "
                    f"{report['bucle'][index]!r}")
            if not changed:
                print(f"[ok] all {len(ARGUMENTS)} arguments round-tripped "
                      "through bucle_args_rt.c's own parser")

        comparable = [(i, a) for i, a in enumerate(wanted_bytes)
                      if argv_comparable(ARGUMENTS[i])]
        if report["argv_count"] != len(ARGUMENTS):
            failures.append(
                f"the child's argv counted {report['argv_count']} arguments, "
                f"not {len(ARGUMENTS)} - the operating system's own parser "
                "disagreed with the composed line")
        else:
            drift = [i for i, sent in comparable
                     if report["argv"][i] != sent]
            if drift:
                failures.append(
                    "these ASCII arguments came back changed through the "
                    f"operating system's own argv: {drift} - the quoter and "
                    "the C runtime's parser disagree, and bucle_args_rt.c "
                    "agreeing with the quoter would not have shown it")
            else:
                print(f"[ok] {len(comparable)} ASCII arguments round-tripped "
                      "through the C runtime's own argv")

        lossy = [i for i, a in enumerate(ARGUMENTS) if not argv_comparable(a)]
        for i in lossy:
            if report["argv"][i] == wanted_bytes[i]:
                print(f"[note] argument {i} survived argv intact on this "
                      "machine's code page; it is still not asserted, because "
                      "that is a property of the code page rather than of the "
                      "quoter")
            else:
                print(f"[ok] argument {i} is lossy through argv and exact "
                      "through the wide command line, which is the defect "
                      "BUCLE/CMDLN-ARGS-1 routes around")

    # 7. no temporary file survived.
    if after_temp > before_temp:
        failures.append(
            f"{after_temp - before_temp} of the fragment's own temporary files "
            f"({before_temp} before, {after_temp} after) survived the run. "
            "Each capture creates two and must delete both on every path, "
            "including the failing ones - a mechanism that cleaned up only "
            "after success fills a user's temporary directory under a program "
            "that runs children in a loop")
    else:
        print(f"[ok] no temporary file survived ({before_temp} before, "
              f"{after_temp} after)")

    if not args.keep and OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT, ignore_errors=True)

    if failures:
        print()
        for failure in failures:
            print("FAIL: " + failure)
        return 1
    print("\nchild processes hold")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
