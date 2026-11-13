#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit the BUCLE/RUNTIME-2 fragment mechanism.

Twelve checks, all about the boundary between a runtime fragment and its host.
Ten carry a numbered entry below; 7 and 8 are the private-fragment-header
and provider-ABI-header audits, whose rules live in AGENTS.md's LA4 rather
than here.

1. Every fragment's undefined externals resolve under the JIT.

   This is the sharp risk in the slice. Before RUNTIME-2 the JIT defined three
   symbols by hand (printf, scanf, snprintf) and installed no process-symbol
   generator, which held only because the IRBuilder materializers reached almost
   nothing else; a C fragment reaches malloc, free, memset, memcpy and pow. An
   external a program never calls is never materialized by ORC, so running
   programs proves nothing about it - the enumeration has to be explicit.

   The enumeration and the lookup both happen inside the compiler, via
   `bucle run --check-runtime-fragments`, because they have to: the fragment
   registry is populated by the language composition adapters, and on Windows
   `printf` is not an exported symbol of anything (the UCRT declares it as an
   inline over __stdio_common_vfprintf), so no out-of-process approximation of
   JIT symbol resolution gives the right answer.

2. Every fragment is compiled at the SIMD baseline the mechanism states for it.

   BUCLE/RUNTIME-7 (7-H) raised the numerical fragment to x86-64-v3, and the
   whole of what that buys is a choice clang's vectorizer makes while compiling
   the fragment: 256-bit loops instead of 128-bit ones. Nothing downstream can
   recover it - the target attributes are stripped at link time, and a loop
   already vectorized narrow is not re-vectorized wide - so deleting one CMake
   argument would silently return the kernels to half speed with every test
   still passing. This check is what makes that a failure instead.

   It asserts the attribute AND the width, because the attribute alone is only
   the request. A future clang that stamps x86-64-v3 and still emits
   <2 x double> would satisfy the first and defeat the point.

   BUCLE/RUNTIME-15-LIBM raised one fragment for a different reason. LLVM libc
   selects its FMA or non-FMA algorithm from the target at compile time, and
   the two disagree in the last bit of atan and pow - so bucle_libm_rt is held
   to the FMA path instead of to a width: its evidence is llvm.fma.f64.

3. The program runtime object asks the host for nothing unexpected.

   `program_runtime.obj` carries the whole of a program's runtime, fragments
   included, so its undefined symbols are exactly what the runtime requires of
   the C runtime and of the program's own modules. A fragment that quietly
   widens the CRT surface shows up here as a new name rather than being
   discovered by BUCLE/TOOLCHAIN. The allowlists below are that surface,
   stated: ALLOWED_CRT for the C runtime, and - since BUCLE/DYNLOAD-1 put a
   loader behind the same header - ALLOWED_PLATFORM for the operating system.
   Two lists rather than one because they are two hosts, and because a phase
   that widens one should not be able to hide in the other's length.

4. The program's OWN module asks the host for nothing.

   Check 3 reads program_runtime.obj, which is where a fragment's CRT calls
   land. It therefore could not see the gap BUCLE/RUNTIME-7 (7-I) closed:
   BUCHAR's seventeen scalar math builtins and BUBAS's eleven were mapped in
   the language lowering tables straight to libm names, and lowering emitted
   those as external calls into the USER's module, one object further out than
   anything here looked. They reached no fragment, no ABI description and no
   audit, and the whole campaign could report a pinned CRT surface while every
   program using `sin` imported a CRT DLL check 3 never read.

   The rule is sharper than check 3's because it can be: a program module may
   name an owner-prefixed runtime symbol, `_fltused`, and a symbol some other
   object of the SAME compile defines - which is what a unit's functions are.
   There is no CRT allowlist, because the right number of CRT names in a
   program module is zero. The rule was measured before it was written - it
   holds over 94 BUCHAR programs spanning units, records, collections and the
   kernels - and negative-tested on both paths that feed it: pointing BUCHAR's
   `Tan` in buchar_lower.json, and BUBAS's `SIN` in its Tier-C op, back at the
   libm spelling each fails this check by name.

5. Every fragment computes the arithmetic generated code computes.

   BUCLE/RUNTIME-7 (7-J). Clang's default is FP_CONTRACT ON, so a C fragment
   fused a multiply and an add into one rounding while generated IRBuilder
   code, which carries no fast-math flag, never did - and the two sides then
   disagreed about the arithmetic of the same expression. 7-G measured that
   disagreement on `axpby_into` and could not resolve it, because no fused
   kernel reproduces both spellings it replaced; with contraction off all three
   agree. `-fwrapv` states the same agreement for the integers, generated
   arithmetic carrying no nsw/nuw.

   The two are checked differently because they are observable differently.
   Contraction leaves an exact mark in the bitcode - llvm.fmuladd, or a
   `contract` fast-math flag - so the rule is zero, in every fragment. Signed
   wrap leaves none: -fwrapv removes most of the nsw flags but the optimizer
   re-derives some from provable ranges, so a count is not a contract. That one
   is pinned at the source instead, by reading the flag list in CMakeLists.txt,
   which is the thing a slice would delete.

6. Every host symbol the runtime may require resolves from a NAMED library.

   BUCLE/RUNTIME-11. Check 1 proves a fragment's externals resolve; it cannot
   ask what they resolve TO, and that turned out to be the question. This
   process has two C runtimes mapped into it - ucrtbase.dll, the compiler's own,
   and msvcrt.dll, pulled in behind ADVAPI32 - and LLVM's process-wide search
   walks loaded modules in reverse load order, which here reaches the legacy one
   first. Every symbol the hand-defined table did not cover therefore bound to
   msvcrt: a second heap, a second stdout, a second errno, a second libm. It was
   measurable rather than notional, and check 1 reported success throughout,
   because it certified resolution against the CRT the program was not going to
   use.

   jit.cpp now names ucrtbase.dll as a generator ahead of the process search, so
   what the JIT resolves is chosen rather than found. This check is the standing
   statement of that: every name ALLOWED_CRT permits must be answerable by
   jit.cpp's hand-defined table or by a library jit.cpp names, and every name
   ALLOWED_PLATFORM permits must be a kernel32 export. It reads both the thunk
   list and the library list out of jit.cpp, so the audit follows the policy
   instead of restating it - a widened allowlist with no matching thunk fails
   here, and so does deleting the generator.

9. The host-library query answers what the fragment registry claims.

   BUCLE/NETWORKING, DG-NET-C. A fragment may declare a host library its
   selection puts on a program's link line, and `runtimeModuleRequiredLibraries`
   turns that claim into the `-l` entry the link recipe carries.

   It is checked HERE because nowhere else can reach it. A compiled program
   reaches the query through `finalize_program_runtime`, but no program in the
   corpus selects a fragment with a library requirement - the only such fragment
   is the socket one, and no language names its symbols yet - so every real
   compile gets an empty answer and passes identically whether the query works
   or is `return {}`. `--check-runtime-fragments` builds the one module that has
   linked every registered fragment, so it is the one place the query can be
   asked a question whose answer is not empty.

   The claims are read off the registry and the union off a materialized module,
   by different code, which is what makes their agreement mean something.

10. A fragment's loops reach the program as clang decided them.

   BUCLE/OPT-3 (DG-OPT-3-A). The program's middle end tunes for the program
   CPU, and it re-vectorized and re-unrolled fragment loops clang had already
   decided - a rank loop of one to three iterations gained an 8-wide body, and
   `chudnovsky` slowed. Core now marks every fragment loop at link time. No
   harness can see the marking go: answers and goldens stay the same and the
   program only gets slower. The check builds probes with `--lto=full`, whose
   runtime object is bitcode from the same pipeline builder, and refuses a
   fragment function holding a block the middle end's loop vectorizer or
   runtime unroller named - a name the fragment's own bitcode never carries.

11. A typed access is tagged in the fragments' own type system.

   BUCHAR/6-5 (DG-6-5-A, -B). A typed BIR access carries the alias tag clang
   gives the matching C type, chosen by name; a name that drifted from clang's
   would be assumed never to alias the fragment code reading the same object,
   which miscompiles rather than fails. The check compiles a probe through the
   fragment compiler and requires each of bir_to_llvm's names, and its root,
   to be clang's, and requires `_BitInt(64)` - the dynarray header's integer
   type - to stay distinct from `int64_t` and to reach the collections
   fragment.

12. A C++ fragment keeps a C fragment's rules and needs no C++ runtime.

   BUCLE/RUNTIME-15-LIBM (DG-7-23-B). The one C++ fragment wraps vendored LLVM
   libc. Its bitcode may reach no libc++, libc++abi, exception or RTTI
   machinery and nothing off the stated surface; its source may include only
   BUCLE-owned and generated fragment headers and the vendored tree, names no
   host entry point and redefines no BUCLE-owned type.

Usage:
    python tests/runtime/check_runtime_fragments.py [--keep]

Exit code 0 when all twelve checks pass. Objects are emitted under local/tmp/
per repository artifact policy.
"""

import argparse
import pathlib
import re
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

OUT_ROOT = ROOT / "local" / "tmp" / "runtime_fragments"
RUNTIME_OBJ = "program_runtime.obj"

# One program per language whose runtime module actually contains fragment code:
# BUCHAR reaches the linear-algebra kernels, BUBAS reaches each of its two
# RUNTIME-3B fragments - t10 the scalar surface alone, t09 the string cluster
# with it - and PASCALLI reaches all three of its RUNTIME-3A fragments. The
# PASCALLI entries
# are chosen for the CRT names they pull rather than for coverage: a string
# program reaches strstr through Pos, a scalar program reaches round, and a
# cross-unit program is the one that proves the cluster survives the unit
# boundary. What the whole cluster *contains* is irrelevant here - the runtime
# module is optimized, so only what a program calls reaches this audit.
PROGRAMS = [
    ("buchar", "tests/buchar/cases/compile/t642_linalg_matmul/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t641_linalg_spmv/main.bu"),
    # RUNTIME-5's three fragments, chosen for the CRT names they pull:
    # t24 reaches strtoll and atof through int()/float() and snprintf through
    # str(), t15 reaches scanf through input(), t764 is the complex closure, and
    # t308 is the only path that reaches the string hash.
    ("buchar", "tests/buchar/cases/compile/t24_cast_builtins/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t15_input_noprompt/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t764_complex_mul_div/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t308_set_string_key/main.bu"),
    # RUNTIME-6's two fragments. t253 exercises the list's shift-and-compare
    # surface, which is where memmove and memcmp enter; t622 finalises a COO
    # assembly into CSR, which is the sparse fragment's only path through
    # calloc and through the coordinate reporter in buchar_rt.c.
    ("buchar", "tests/buchar/cases/compile/t253_list_insert_remove/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t622_sparsematrix_finalize/main.bu"),
    # BUCLE/RUNTIME-7 (7-I)'s fragment, in the two languages that name it.
    # Both cases take their argument from stdin, and that is what makes them
    # the ones to read rather than the older t120/t121/t17: those call each
    # builtin on a LITERAL, and while these were spelled as the bare libm names
    # a literal folded - LLVM answered sin(0.) at compile time, so no call ever
    # reached an object file and check 4 below would have passed on a program
    # that still had the defect. An argument the optimizer cannot see is the
    # whole point of both cases.
    ("buchar", "tests/buchar/cases/compile/t839_math_runtime_arguments/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t922_complex_runtime_arguments/main.bu"),
    ("bubas", "tests/bubas/cases/compile/t19_math_runtime_arguments/main.bas"),
    ("bubas", "tests/bubas/cases/compile/t10_expressions/main.bas"),
    ("bubas", "tests/bubas/cases/compile/t09_string_ops/main.bas"),
    ("pascalli", "tests/pascalli/cases/compile/uses_shared_string/main.pas"),
    ("pascalli", "tests/pascalli/cases/compile/string_functions/main.pas"),
    ("pascalli", "tests/pascalli/cases/compile/std_functions/main.pas"),
]

# What a program's runtime module is allowed to require of the C runtime.
# Everything here is either declared by bucle_rt_platform.h, emitted by an
# IRBuilder materializer, or synthesized by the backend from an LLVM memory
# intrinsic. A name arriving here that is not on this list is a widened CRT
# surface and has to be a deliberate, reviewed addition.
#
# BUCLE/RUNTIME-11 made the list answerable rather than only declarative. Check 6
# below requires every name here to resolve under the JIT from a library the
# compiler NAMES - the hand-defined table in jit.cpp, or ucrtbase.dll - so this
# is no longer a permission a program can hold while the JIT quietly satisfies it
# from somewhere else. `sprintf` left with that phase and is the one name the new
# check found: the UCRT exports it no more than it exports `printf`, nothing in
# this tree calls it, no door in bucle_rt_platform.h declares it, and permitting
# it while it could only ever have been answered by msvcrt.dll is precisely what
# check 6 exists to refuse. Adding it back means adding a thunk beside the printf
# family, which is the discipline rather than an obstacle to it.
ALLOWED_CRT = {
    # bucle_rt_platform.h, the fragments' only door to the CRT
    "malloc", "calloc", "free", "memset", "memcpy", "memmove", "memcmp",
    "realloc",
    "strstr", "strcmp", "strlen", "round", "atof", "rand", "srand",
    "printf", "snprintf", "scanf", "exit",
    # emitted by the IRBuilder materializers or by the lowering's own libm
    # builtin table. `strtod` left with RUNTIME-5: its only emitter was
    # buchar_cast_to_f64, which reaches the platform door's `atof` now - the
    # same call with the end pointer discarded. `calloc` moved up with
    # RUNTIME-6, which gave it a door of its own: the collection runtimes
    # allocate a zero-filled bucket table or flat store, and an alloc-then-zero
    # pair would leave the CRT to touch pages it never has to.
    "abort",
    "fgets", "fflush", "puts", "putchar",
    "atoi", "strncmp", "strtoll",
    "sqrt", "fmod", "llabs",
    # BUCLE/RUNTIME-7 (7-I), through bucle_math_rt.c and the doors it reaches
    # them by. These were not new demands on the C runtime - every one of them
    # was already in the import table of any program that called the matching
    # builtin - they were the same demands moved from the program's own module
    # into the runtime module, where this audit can see them at all.
    #
    # Which of them actually appear depends on the host: the fragment compiles
    # for the generic baseline, but RUNTIME-3A strips its target attributes at
    # the link, so the program runtime module optimizes them under the HOST's
    # target machine. floor, ceil, fmin, fmax - and sqrt and fabs before them -
    # become roundsd, minsd/maxsd and sqrtsd there rather than calls. They are
    # listed because the fragment is entitled to them, not because a
    # measurement here found them.
    #
    # BUCLE/RUNTIME-15-LIBM took the other seventeen away - pow, sin, cos, tan,
    # asin, acos, atan, atan2, hypot, sinh, cosh, exp, log, log2, log10, expm1
    # and log1p - because their doors now call bucle_libm_rt, LLVM libc
    # compiled into the program, and a program's answer stopped depending on
    # the ucrtbase.dll of the machine that runs it (DG-7-23-A). They are absent
    # on purpose rather than merely unused: a fragment that reached the C
    # runtime's transcendental functions again fails check 3 by name.
    "floor", "ceil", "fmin", "fmax",
    # UCRT stdio plumbing reachable from the above
    "__acrt_iob_func", "__stdio_common_vfprintf", "__stdio_common_vfscanf",
    # BUCHAR/1-18A, through bucle_rt_platform.h's file doors. Unlike RUNTIME-7I's
    # fifteen math names - which were already in the import table of any program
    # that called the matching builtin, and only MOVED into the runtime module
    # where this audit could see them - every name here is a genuinely new demand
    # on the C runtime, and the first this surface has made since it was written.
    # Each is unavoidable: there is no way to hold an open file without them.
    #
    # W10 measured all nine before the fragment was written. Each is defined in
    # the packaged sysroot's libmsvcrt.a AND exported by ucrtbase.dll, so they
    # link ahead of time and resolve under the JIT by ordinary process search -
    # which is why jit.cpp needs no host thunk for any of them, unlike the printf
    # family the UCRT declares inline and exports not at all.
    "fclose", "fread", "fwrite", "fflush", "ferror",
    # BUCHAR/1-95, DG-1-95-E: the wide open and remove replaced fopen and
    # remove. The narrow pair read a path through the process's active code
    # page, which is UTF-8 in bucle.exe (its manifest) and the system code page
    # in a generated executable - so one non-ASCII path named two files. Both
    # are ucrtbase exports and in the sysroot's import library, exactly as the
    # pair they replace.
    "_wfopen", "_wremove",
    # The 64-bit seek and tell pair. fseek/ftell take a 32-bit long on this
    # target and simulation output routinely exceeds 2 GB, so the narrow pair has
    # no door and no caller. These were the MSVC-CRT spellings and survived the
    # LLVM-MinGW transition as genuine exports; MinGW-w64's fseeko64/ftello64
    # shims are present too and are the fallback, not the choice.
    "_fseeki64", "fgetpos",
    # The one place an errno is read. bucle_rt_io_category normalizes it into the
    # BUCLE_IO_* vocabulary inside the platform block, so no raw errno value
    # reaches the runtime, lowering, or any language surface.
    "_errno",
    # BUCHAR/1-18D, through bucle_text_rt.c and the scanning doors it reaches
    # `strtod` by. This is a genuine widening of one name and is unavoidable:
    # `atof` is already here and cannot do the job, because it discards the
    # position it stopped at. A text loader parses spans inside a buffer it
    # already holds, so the end pointer is how it advances; without one, every
    # number would have to be copied into a NUL-terminated scratch, which is the
    # per-number allocation the slice exists to avoid.
    #
    # It is a RETURN rather than a first arrival: RUNTIME-5 removed it when its
    # only emitter, buchar_cast_to_f64, moved to the `atof` door. `strtoll` is
    # already listed and the integer scanner reaches it through the matching
    # door. Nothing else in the text fragment is new - it formats through the
    # `snprintf` already here and moves bytes through the 1-18A file doors.
    "strtod",
    # BUCHAR/7-2D, through bucle_rt_platform.h's `process environment` door. One
    # name, one caller, one job: the direct-solver provider registry reads where
    # an optional provider pack was installed.
    #
    # It is a widening and it is worth stating why it is not the ambient read
    # the provider policy refuses. %PATH% and the registry are refused because a
    # DIFFERENT LIBRARY can be loaded through them - the failure is silent and
    # the program computes with something nobody chose. This variable names one
    # absolute file, nothing is searched, and a variable that is absent, empty
    # or wrong leaves the program on its built-in solvers, which is the answer a
    # machine that never heard of a provider already gives.
    "getenv",
}


# BUCLE/DYNLOAD-1. What a program's runtime module is allowed to require of the
# OPERATING SYSTEM, stated separately from ALLOWED_CRT above because it is a
# separate host. Everything here is declared by the `dynamic libraries` block of
# bucle_rt_platform.h, which is the fragments' one door to the platform exactly
# as the rest of that header is their one door to the C runtime; keeping the two
# lists apart is what makes "the loader widened the OS surface" a different
# sentence from "something widened the CRT surface".
#
# All eight are kernel32 exports. They link ahead of time because `kernel32` is
# already in the target sysroot's defaultLibs, and they resolve under the JIT by
# ordinary process search because kernel32.dll is mapped into every Windows
# process before any BUCLE code runs - so neither the link recipe nor jit.cpp's
# hand-defined symbol table needed a line for this phase. Both were measured.
#
# The list is short on purpose and the omissions are decisions. There is no
# FormatMessage/LocalFree pair: the Windows text for the case that matters - a
# library present but missing a dependency - is the same as for an absent
# library, so it distinguishes nothing the BUCLE_DL_* category does not, and it
# would put a second character-encoding conversion on a failure path. There is
# no AddDllDirectory: the search this mechanism performs is fixed by
# LOAD_LIBRARY_SEARCH_DEFAULT_DIRS and the loaded library's own directory, and a
# runtime that could add a directory would be discovery policy, which belongs to
# the caller.
# BUCHAR/7-2D adds the last two. Discovery has to turn "an executable-relative
# providers/ directory" into an absolute path before the loader will accept one,
# and only the platform knows where the running executable is; the narrowing
# door is its pair, because the path arrives wide and the rest of the runtime
# holds paths as UTF-8 bytes. Neither is discovery policy - GetModuleFileNameW
# reports one fact and searches nothing - which is why they belong to the door
# rather than to the registry that composes paths out of them.
# BUCLE/RUNTIME-10 adds the last three, from the `clocks` block of the same
# header. They are the second use this list has seen of the property DYNLOAD-1
# established and this phase re-measured: all three are kernel32 exports, so they
# link ahead of time against the target sysroot's defaultLibs and resolve under
# the JIT by ordinary process search.
#
# The omissions are decisions here too. There is no GetTickCount64 and no
# timeBeginPeriod: the first is the coarse counter the precise entry points
# replace, and the second changes a process-wide scheduler property to make a
# clock look better, which is exactly the ambient global state the runtime
# refuses. There is no GetProcessTimes, so no CPU-time clock: its granularity is
# the scheduler quantum, about 15 ms, and offering it beside a door measured at
# 100 ns would invite it to be read as an equal.
#
# The cycle counter appears in neither list and needs no entry in either.
# __builtin_readcyclecounter is an LLVM intrinsic that becomes one rdtsc, so it
# names no symbol at all - the one door in this header that widens no surface.
ALLOWED_PLATFORM = {
    "LoadLibraryExW", "GetProcAddress", "FreeLibrary",
    "GetModuleHandleExW", "GetLastError", "MultiByteToWideChar",
    "WideCharToMultiByte", "GetModuleFileNameW",
    "QueryPerformanceCounter", "QueryPerformanceFrequency",
    "GetSystemTimePreciseAsFileTime",
    # BUCLE/CMDLN-ARGS-1, from the `process command line` block. A kernel32
    # export like the clocks, so it links ahead of time the same way; under the
    # JIT it is deliberately NOT the process's, because that process is the
    # compiler - jit.cpp's hand-defined table answers it with the program's
    # command line, and a JITDylib's own definitions win over every generator.
    "GetCommandLineW",
    # BUCLE/NETWORKING, from the `loopback sockets` block. The first thirteen
    # entries here that are NOT kernel32 exports, which is why PLATFORM_LIBRARIES
    # below is a tuple rather than the single name it was: Winsock is a second
    # operating-system library, so "the platform surface is one library's
    # exports" had to become "each platform name belongs to a platform library
    # this repository states".
    #
    # They are also the first platform names that needed work at BOTH ends.
    # kernel32 is in the target sysroot's defaultLibs and mapped into every
    # Windows process, so the loader, the clocks and the command line needed
    # neither a link-recipe line nor a jit.cpp line. ws2_32 is in neither
    # position, so DG-NET-C gives it both: the fragment declares the library it
    # requires and fragment selection carries it onto the link line of the
    # program that selected it, while jit.cpp names ws2_32.dll as a generator -
    # which under the JIT also LOADS it, the process search being unable to find
    # a module nothing happened to map.
    #
    # The omissions are decisions here as they are for the loader and the
    # clocks. There is no inet_addr and no htons: 127.0.0.1 is a constant this
    # runtime writes down and a port is swapped with __builtin_bswap16, so two
    # symbols buy nothing a compiler builtin does not. There is no setsockopt,
    # and SO_REUSEADDR in particular is refused rather than merely unused -
    # on Windows it lets a second socket take over an address another socket is
    # actively listening on. There is no select, WSAPoll or overlapped I/O: the
    # non-blocking calls below ARE the polling model (DG-NET-B, option B1), and
    # a readiness API would be the threading story the runtime has not got. And
    # there is nothing for outbound connections, names, TLS or datagrams, each
    # excluded by the phase specification by name.
    "socket", "bind", "listen", "accept", "recv", "send", "shutdown",
    "closesocket", "ioctlsocket", "getsockname",
    "WSAStartup", "WSACleanup", "WSAGetLastError",
    # BUCLE/SYSTEM, from the `child processes` block. Eleven names, and all
    # eleven are kernel32 exports - so this phase is back in the position the
    # loader, the clocks and the command line were in, and out of the one the
    # sockets are in: no link-recipe line, no jit.cpp generator, no staging
    # entry. PLATFORM_LIBRARY_OF below gains nothing for that reason, and the
    # default attribution to kernel32.dll is what these are checked against.
    #
    # The omissions are decisions here as they are for every block above.
    # There is no CreatePipe, PeekNamedPipe or overlapped I/O: DG-SYS-B captures
    # through temporary files, because two pipes deadlock unless something
    # drains both and this runtime has no threads to spend on that. There is no
    # TerminateProcess and no job object: a mechanism that could kill a child
    # would need a policy for when, which belongs to a caller with its own
    # control flow. There is no CreateProcessA and no environment block - the
    # child inherits the parent's environment, and manipulating it is excluded
    # by the phase specification by name. There is no SetCurrentDirectory and no
    # working-directory parameter, for the same reason. And there is no
    # SearchPathW, which is the whole of DG-SYS-D: the spawn passes the path as
    # lpApplicationName, which is the parameter whose presence switches Windows'
    # own search off, so no door here can be talked into discovery.
    #
    # GetTempPathW and GetTempFileNameW are the pair B1 needs and are worth
    # naming: the platform chooses the name AND creates the file atomically, so
    # two captures running at the same moment - or one harness under --jobs
    # auto - cannot be handed the same name, which a name composed from a clock
    # or a counter could not promise.
    "CreateProcessW", "WaitForSingleObject", "GetExitCodeProcess",
    "CloseHandle", "GetStdHandle", "GetTempPathW", "GetTempFileNameW",
    "CreateFileW", "ReadFile", "GetFileSizeEx", "DeleteFileW",
    # BUCHAR/1-95, from the `directories, names and the environment` block and
    # the clocks' calendar door. Nine names, all kernel32 exports, so the
    # position is the loader's and the clocks': no link-recipe line, no jit.cpp
    # generator. The omissions are decisions: there is no RemoveDirectoryW, no
    # SetEnvironmentVariableW and no ReadDirectoryChangesW, each excluded by the
    # phase specification by name, and no MoveFileWithProgressW or CopyFileW -
    # a rename that cannot be atomic is refused, never turned into a copy.
    "GetFileAttributesW", "CreateDirectoryW", "MoveFileExW", "FindFirstFileW",
    "FindNextFileW", "FindClose", "GetEnvironmentVariableW",
    "FileTimeToSystemTime", "SystemTimeToTzSpecificLocalTime",
}


# BUCLE/NETWORKING. Which platform library answers which platform name.
#
# Stated per name rather than as one library because there are now two, and
# because the check below must be able to fail for the right reason: a socket
# entry point that kernel32 does not export is correct, and a NEW name that
# neither library exports is the widened surface this audit exists to catch.
# One combined set of exports would have accepted a name from either library
# without ever asking which, which is the question DG-RT-O's ordered chain will
# have to answer explicitly.
PLATFORM_LIBRARY_OF = {
    "socket": "ws2_32.dll", "bind": "ws2_32.dll", "listen": "ws2_32.dll",
    "accept": "ws2_32.dll", "recv": "ws2_32.dll", "send": "ws2_32.dll",
    "shutdown": "ws2_32.dll", "closesocket": "ws2_32.dll",
    "ioctlsocket": "ws2_32.dll", "getsockname": "ws2_32.dll",
    "WSAStartup": "ws2_32.dll", "WSACleanup": "ws2_32.dll",
    "WSAGetLastError": "ws2_32.dll",
}


# Not calls, and not the C runtime: symbols the code generator emits into an
# object on its own initiative. No lowering table names them and no runtime owns
# them, so neither audit below can read one as a widened CRT surface.
#
#   __main   - MinGW's entry-point convention. LLVM inserts a call to it at the
#              top of any function literally named `main` when the triple is
#              `*-windows-gnu`; libmingw32 answers it at the link and
#              BUCLE/TOOLCHAIN (T5) answers it in the JIT. It is the reason this
#              category has a name rather than being one exception inline.
#   _fltused - the MSVC-ABI marker an object touching floating point carries,
#              which that linker reads to pull in floating-point support. No
#              object has carried it since the target became MinGW-UCRT; it is
#              named because the category is what these audits check, not
#              because a measurement here found it.
COMPILER_SUPPLIED = {"__main", "_fltused"}


# BUCLE/RUNTIME-7 (7-H): the SIMD baseline stated per fragment, the same way
# ALLOWED_CRT states the CRT surface. A fragment named here is compiled with
# -march=<value> by bucle_add_runtime_fragment; a fragment absent from it takes
# the portable default, and every one of those must agree with the others on
# what that default is, so a stray -march cannot arrive unnoticed either.
#
# Only the numerical fragment is raised. The rest are collections, strings,
# scalar doors and structural assembly passes - loops that do not vectorize gain
# nothing from a wider vector, and raising them would narrow the hardware the
# runtime runs on for no measured return.
#
# BUCHAR/7-2C2 split buchar_direct_rt into five, and only one of them is raised.
# The dense reference backend's element loops are dense loops and vectorize; the
# dispatcher is argument validation, the pattern pass is integer graph work, and
# the two sparse backends are gather/scatter through index arrays no vectorizer
# can widen. Raising those four would fail the width assertion below, and would
# deserve to: a wider vector a fragment cannot use is a claim it does not meet.
FRAGMENT_TARGETS = {
    "buchar_direct_dense_rt": "x86-64-v3",
    "buchar_linalg_rt": "x86-64-v3",
}

# A raised fragment must actually contain the wider operation. This is the
# property the slice bought; the attribute above is only what asked for it.
WIDE_VECTOR_MARK = "<4 x double>"

# BUCLE/RUNTIME-15-LIBM. The second reason a fragment is raised, and it is not
# width. LLVM libc chooses its FMA or non-FMA algorithm at compile time, from
# the target features, and the two differ in the last bit of atan on about 1%
# of inputs and of pow on about 0.07%. The program baseline is what fixes which
# one a program runs - and the compiler's own copy, bucle_libm, is built at the
# same target so a folded constant takes the same path. A fragment raised for
# this reason must carry the fused operation the raise selected; the mark is
# what the non-FMA algorithm never emits.
FMA_PATH_TARGETS = {
    "bucle_libm_rt": "x86-64-v3",
}
FMA_PATH_MARK = "@llvm.fma.f64("

_TARGET_CPU = re.compile(r'"target-cpu"="([^"]*)"')


def find_llvm_dis() -> str:
    found = shutil.which("llvm-dis") or shutil.which("llvm-dis.exe")
    if found:
        return found
    raise SystemExit("llvm-dis not found on PATH; it reads the fragment bitcode")


def fragment_bitcode_dir(compiler: pathlib.Path) -> pathlib.Path:
    # <build>/bin/Release/bucle.exe -> <build>/gen/runtime_fragments
    directory = compiler.parents[2] / "gen" / "runtime_fragments"
    if not directory.is_dir():
        raise SystemExit(f"fragment bitcode directory not found: {directory}")
    return directory


def check_fragment_targets(compiler: pathlib.Path) -> list:
    disassembler = find_llvm_dis()
    failures = []
    portable = {}

    for bitcode in sorted(fragment_bitcode_dir(compiler).glob("*.bc")):
        name = bitcode.stem
        result = subprocess.run([disassembler, str(bitcode), "-o", "-"],
                                capture_output=True, text=True)
        if result.returncode != 0:
            failures.append(f"{name}: llvm-dis failed: {result.stderr.strip()}")
            continue
        text = result.stdout
        stamped = set(_TARGET_CPU.findall(text))
        if len(stamped) != 1:
            failures.append(f"{name}: expected one target-cpu in the bitcode, "
                            f"found {sorted(stamped) or 'none'}")
            continue
        actual = stamped.pop()

        fma_expected = FMA_PATH_TARGETS.get(name)
        if fma_expected is not None:
            if actual != fma_expected:
                failures.append(f"{name}: declared TARGET {fma_expected} did "
                                f"not reach the bitcode, which is stamped "
                                f"{actual} - check bucle_add_runtime_fragment "
                                f"in CMakeLists.txt")
            elif FMA_PATH_MARK not in text:
                failures.append(f"{name}: stamped {actual} but its bitcode "
                                f"calls no llvm.fma.f64, so it compiled the "
                                f"non-FMA algorithm and the compiler's folding "
                                f"copy no longer computes what it does")
            else:
                print(f"[ok] {name} raised baseline ({actual}, FMA path)")
            continue

        expected = FRAGMENT_TARGETS.get(name)
        if expected is None:
            portable.setdefault(actual, []).append(name)
            print(f"[ok] {name} portable baseline ({actual})")
            continue

        if actual != expected:
            failures.append(f"{name}: declared TARGET {expected} did not reach "
                            f"the bitcode, which is stamped {actual} - check "
                            f"bucle_add_runtime_fragment in CMakeLists.txt")
            continue
        if WIDE_VECTOR_MARK not in text:
            failures.append(f"{name}: stamped {actual} but its bitcode contains "
                            f"no {WIDE_VECTOR_MARK} operation, so the raised "
                            f"target bought no width")
            continue
        print(f"[ok] {name} raised baseline ({actual}, vectorized wide)")

    if len(portable) > 1:
        failures.append("fragments left at the portable default disagree on it: "
                        + "; ".join(f"{cpu}: {', '.join(sorted(names))}"
                                    for cpu, names in sorted(portable.items())))
    return failures


# BUCLE/RUNTIME-7 (7-J). The two flags that make a fragment's arithmetic the
# same arithmetic generated code performs. They are properties of the mechanism
# rather than of any fragment, so they live in the shared flag list and every
# fragment carries them.
ARITHMETIC_FLAGS = ("-ffp-contract=off", "-fwrapv")

# What contraction leaves behind when it happens. llvm.fmuladd is FP_CONTRACT
# ON's spelling; the `contract` fast-math flag is -ffp-contract=fast's. Either
# one in a fragment means the flag stopped reaching the compile.
_CONTRACTED = re.compile(r"llvm\.fmuladd\.|"
                         r"= (?:fadd|fsub|fmul|fdiv|fneg)[a-z ]* contract\b")


def check_fragment_arithmetic(compiler: pathlib.Path) -> list:
    """Fragments must not contract, and the flag list must still ask for it."""
    failures = []

    cmakelists = (ROOT / "CMakeLists.txt").read_text(encoding="utf-8")
    start = cmakelists.find("function(bucle_add_runtime_fragment")
    end = cmakelists.find("endfunction()", start) if start >= 0 else -1
    if start < 0 or end < 0:
        failures.append("bucle_add_runtime_fragment not found in CMakeLists.txt, "
                        "so the fragment compile flags could not be read")
    else:
        body = cmakelists[start:end]
        for flag in ARITHMETIC_FLAGS:
            if flag not in body:
                failures.append(
                    f"bucle_add_runtime_fragment no longer passes {flag}; a "
                    f"fragment would then compute arithmetic generated code "
                    f"does not - see BUCLE/RUNTIME-7 (7-J)")
            else:
                print(f"[ok] fragment compile flags carry {flag}")

    disassembler = find_llvm_dis()
    for bitcode in sorted(fragment_bitcode_dir(compiler).glob("*.bc")):
        name = bitcode.stem
        result = subprocess.run([disassembler, str(bitcode), "-o", "-"],
                                capture_output=True, text=True)
        if result.returncode != 0:
            failures.append(f"{name}: llvm-dis failed: {result.stderr.strip()}")
            continue
        hits = _CONTRACTED.findall(result.stdout)
        if hits:
            failures.append(
                f"{name}: {len(hits)} contracted floating-point operations in "
                f"the bitcode, so -ffp-contract=off did not reach it - the "
                f"fragment rounds once where generated code rounds twice")
            continue
        print(f"[ok] {name} uncontracted")

    return failures


# ---------------------------------------------------------------------------
# 11. A typed access is tagged in the fragments' own type system.
#
# BUCHAR/6-5 (DG-6-5-A). bir_to_llvm tags a typed BIR load or store with the
# type-based alias tag clang gives the matching C type, by NAME, under clang's
# root. Two tags under one root that differ by name are assumed never to alias,
# so a name that drifts from clang's - a clang that spells int64_t's type
# differently, or a target where int64_t is `long` - would let the optimizer
# reorder a generated element store past a fragment's read of the same element.
# That miscompiles instead of failing, so it is pinned here: every name
# cTypeAliasName returns must be the one this toolchain's fragment compiler
# gives the C type a fragment uses, and the root and character node must match.
#
# It also holds DG-6-5-B's premise. The dynarray header's integers are
# `_BitInt(64)` because that tag differs from int64_t's; if a clang unified the
# two, every element store would again alias the header, and the hoisting this
# bought would be gone with no test failing.

BIR_TO_LLVM = ROOT / "src" / "compiler" / "lowering" / "bir_to_llvm.cpp"
# The C type a fragment reads for each LLVM access type cTypeAliasName knows.
PROBE_C_TYPES = {
    "isPointerTy()": "void*",
    "isDoubleTy()": "double",
    "isFloatTy()": "float",
    "isIntegerTy(64)": "int64_t",
    "isIntegerTy(32)": "int32_t",
    "isIntegerTy(16)": "int16_t",
}
_ALIAS_NAME = re.compile(r'if \(T->(is\w+\(\d*\))\) return "([^"]+)";')
_TBAA_ROOT = re.compile(r'createTBAARoot\("([^"]+)"\)')
_TBAA_CHAR = re.compile(r'createTBAAScalarTypeNode\("([^"]+)", root\)')
_MD_NODE = re.compile(r"^!(\d+) = !\{(.*)\}$", re.M)
_TBAA_USE = re.compile(r"load [^\n]*!tbaa !(\d+)")


def _fragment_clang(compiler: pathlib.Path) -> pathlib.Path:
    """The clang bucle_add_runtime_fragment compiles with, from the build tree."""
    cache = compiler.parents[2] / "CMakeCache.txt"
    match = re.search(r"^CMAKE_C_COMPILER:[A-Z]+=(.+)$",
                      cache.read_text(encoding="utf-8"), re.M)
    if not match:
        raise SystemExit(f"CMAKE_C_COMPILER not found in {cache}")
    c_compiler = pathlib.Path(match.group(1).strip())
    return c_compiler.with_name("clang" + c_compiler.suffix)


def _tbaa_type_names(ir: str) -> list:
    """The access-type name of every load tag in `ir`, in order."""
    nodes = {number: body for number, body in _MD_NODE.findall(ir)}

    def name_of(node: str) -> str:
        first = nodes.get(node, "").split(",")[0].strip()
        if first.startswith('!"'):
            return first[2:-1]
        return name_of(first.lstrip("!")) if first.startswith("!") else ""

    names = []
    for tag in _TBAA_USE.findall(ir):
        operands = [part.strip() for part in nodes.get(tag, "").split(",")]
        names.append(name_of(operands[1].lstrip("!")) if len(operands) > 1 else "")
    return names


def _tbaa_chain(ir: str, type_name: str) -> list:
    """The names from `type_name`'s node up to its root."""
    nodes = {number: body for number, body in _MD_NODE.findall(ir)}
    by_name = {}
    for number, body in nodes.items():
        first = body.split(",")[0].strip()
        if first.startswith('!"'):
            by_name.setdefault(first[2:-1], number)
    chain, node = [], by_name.get(type_name)
    while node is not None:
        parts = [part.strip() for part in nodes[node].split(",")]
        chain.append(parts[0][2:-1])
        node = parts[1].lstrip("!") if len(parts) > 1 else None
    return chain


def check_typed_access_names(compiler: pathlib.Path) -> list:
    failures = []
    source = BIR_TO_LLVM.read_text(encoding="utf-8")
    start = source.find("static const char* cTypeAliasName")
    body = source[start:source.find("\n}\n", start)] if start >= 0 else ""
    expected = _ALIAS_NAME.findall(body)
    root = _TBAA_ROOT.search(source)
    char = _TBAA_CHAR.search(source)
    if not expected or not root or not char:
        return ["cTypeAliasName or its TBAA root could not be read from "
                "bir_to_llvm.cpp, so the typed-access names went unchecked"]

    probes = []
    for predicate, _ in expected:
        c_type = PROBE_C_TYPES.get(predicate)
        if c_type is None:
            failures.append(f"cTypeAliasName handles {predicate}, which this "
                            f"check has no C type to probe for")
            continue
        probes.append(c_type)
    probes.append("_BitInt(64)")

    out_dir = OUT_ROOT / "tbaa"
    out_dir.mkdir(parents=True, exist_ok=True)
    probe = out_dir / "probe.c"
    probe.write_text(
        '#include "bucle_rt_platform.h"\n' + "".join(
            f"{c_type} probe_{index}({c_type}* p) {{ return *p; }}\n"
            for index, c_type in enumerate(probes)), encoding="utf-8")
    ir_path = out_dir / "probe.ll"
    result = subprocess.run(
        [str(_fragment_clang(compiler)), "-std=c17", "-O2", "-S", "-emit-llvm",
         "-I", str(ROOT / "src" / "compiler" / "backend" / "runtime" / "fragments"),
         str(probe), "-o", str(ir_path)],
        capture_output=True, text=True)
    if result.returncode != 0:
        return failures + [f"the TBAA probe did not compile: {result.stderr.strip()}"]
    ir = ir_path.read_text(encoding="utf-8")
    emitted = _tbaa_type_names(ir)
    if len(emitted) != len(probes):
        return failures + [f"the TBAA probe produced {len(emitted)} tagged "
                           f"loads for {len(probes)} probes"]

    for (predicate, name), actual in zip(expected, emitted):
        c_type = PROBE_C_TYPES[predicate]
        if actual != name:
            failures.append(f"bir_to_llvm tags a {predicate} access \"{name}\", "
                            f"but the fragment compiler tags {c_type} "
                            f"\"{actual}\" - a typed access would be assumed "
                            f"never to alias the C code reading the same object")
        else:
            print(f"[ok] typed {predicate} access shares {c_type}'s tag \"{name}\"")
    chain = _tbaa_chain(ir, emitted[0]) if emitted else []
    if chain[-2:] != [char.group(1), root.group(1)]:
        failures.append(f"bir_to_llvm roots its tags at \"{char.group(1)}\" < "
                        f"\"{root.group(1)}\", but the fragment compiler's "
                        f"chain is {chain}")
    else:
        print(f"[ok] typed accesses share the fragments' TBAA root "
              f"\"{root.group(1)}\"")

    header_name = emitted[-1]
    int64_name = dict(zip(probes, emitted)).get("int64_t")
    if header_name == int64_name:
        failures.append(f"_BitInt(64) and int64_t share the tag "
                        f"\"{header_name}\", so the dynarray header aliases "
                        f"every int element again (DG-6-5-B)")
    else:
        print(f"[ok] the dynarray header's \"{header_name}\" is distinct "
              f"from an int element's \"{int64_name}\"")

    # And the retype reached the fragment: its extent read carries that tag.
    disassembler = find_llvm_dis()
    bitcode = fragment_bitcode_dir(compiler) / "buchar_collections_rt.bc"
    if bitcode.is_file():
        result = subprocess.run([disassembler, str(bitcode), "-o", "-"],
                                capture_output=True, text=True)
        function = re.search(
            r"^define [^\n]*@buchar_dynarray_dimension_or\(.*?^}",
            result.stdout, re.M | re.S)
        tags = _tbaa_type_names(function.group(0) + "\n" + result.stdout) \
            if function else []
        if tags[:1] != [header_name]:
            failures.append(f"buchar_dynarray_dimension_or reads an extent "
                            f"tagged {tags[:1]}, not \"{header_name}\" - the "
                            f"dynarray header is no longer dynarray_header_int")
        else:
            print(f"[ok] the dynarray header is read as \"{header_name}\"")
    return failures


# ---------------------------------------------------------------------------
# 10. A fragment's loops reach the program as clang decided them.
#
# BUCLE/OPT-3 (DG-OPT-3-A). The program's middle end tunes for the program CPU,
# and before this phase it re-vectorized and re-unrolled fragment loops clang
# had already decided; freezeFragmentLoopDecisions in runtime_fragment.cpp now
# marks every one at link time. Nothing a harness observes depends on it - same
# answers, same goldens - so losing the marking would only show as a slower
# program, which is why it is audited here.
#
# The runtime module's optimized IR is observable in one place: an --lto=full
# build leaves program_runtime.obj as bitcode, optimized by the same pipeline
# builder as every other path. The fragment bitcode clang emits carries no block
# names, so a block the middle end's loop vectorizer or runtime unroller made is
# recognizable by the name it was given. A fragment function holding more such
# blocks than its own bitcode does was transformed a second time.
#
# The one legitimate way a mark could appear is a loop of a generated
# (IRBuilder) runtime body inlined into a fragment function, which the marking
# deliberately leaves open; no probe below reaches one.

LOOP_PROGRAMS = [
    # buchar_collections_rt: the rank loops OPT-3 was found on.
    ("buchar", "tests/buchar/cases/compile/t1045_dynarray_growth_rank2_exposed_region/main.bu"),
    # The direct solvers, structure, sparse and dense fragments, the last of
    # which is built for x86-64-v3 and was still re-unrolled.
    ("buchar", "tests/buchar/cases/compile/t999_direct_native_cholesky_laplacian/main.bu"),
    # buchar_linalg_rt, the other x86-64-v3 fragment.
    ("buchar", "tests/buchar/cases/compile/t642_linalg_matmul/main.bu"),
    # bucle_bud_rt and the string hash.
    ("buchar", "tests/buchar/cases/compile/t1037_assoc_bud_roundtrip/main.bu"),
]

_LOOP_REWRITE_BLOCK = re.compile(
    r"^(?:vector\.body|[\w.]*\.(?:epil|prol)\.|[\w.]*unroll_iter)[\w.]*:", re.M)
_FUNCTION_BODY = re.compile(r"^define [^@\n]*@([\w.$]+)\(.*?^}", re.M | re.S)
_LINK_SUFFIX = re.compile(r"\.\d+$")


def _loop_rewrites(ir: str) -> dict:
    return {match.group(1): len(_LOOP_REWRITE_BLOCK.findall(match.group(0)))
            for match in _FUNCTION_BODY.finditer(ir)}


def check_fragment_loop_decisions(compiler: pathlib.Path) -> list:
    disassembler = find_llvm_dis()
    failures = []

    # Every function a fragment defines, with the marks its own bitcode carries:
    # none, under a clang that discards value names, but counted rather than
    # assumed.
    decided = {}
    for bitcode in sorted(fragment_bitcode_dir(compiler).glob("*.bc")):
        result = subprocess.run([disassembler, str(bitcode), "-o", "-"],
                                capture_output=True, text=True)
        if result.returncode != 0:
            failures.append(f"{bitcode.stem}: llvm-dis failed: "
                            f"{result.stderr.strip()}")
            continue
        decided.update(_loop_rewrites(result.stdout))

    for language, relative in LOOP_PROGRAMS:
        source = ROOT / relative
        label = f"{language}/{source.parent.name}"
        out_dir = OUT_ROOT / "loops" / source.parent.name
        build(compiler, language, source, out_dir, ("--lto=full",))
        runtime_obj = out_dir / RUNTIME_OBJ
        if not runtime_obj.exists() or runtime_obj.read_bytes()[:2] != b"BC":
            failures.append(f"{label}: --lto=full left no bitcode {RUNTIME_OBJ}")
            continue
        result = subprocess.run([disassembler, str(runtime_obj), "-o", "-"],
                                capture_output=True, text=True)
        if result.returncode != 0:
            failures.append(f"{label}: llvm-dis failed: {result.stderr.strip()}")
            continue

        reached = 0
        before = len(failures)
        for name, count in sorted(_loop_rewrites(result.stdout).items()):
            fragment_name = _LINK_SUFFIX.sub("", name)
            if fragment_name not in decided:
                continue
            reached += 1
            if count > decided[fragment_name]:
                failures.append(
                    f"{label}: fragment function {name} holds {count} loop "
                    f"blocks the program's middle end vectorized or "
                    f"runtime-unrolled; freezeFragmentLoopDecisions in "
                    f"runtime_fragment.cpp must mark every fragment loop - "
                    f"see BUCLE/OPT-3")
        if reached == 0:
            failures.append(f"{label}: reaches no fragment function, so it "
                            f"audits nothing")
        elif len(failures) == before:
            print(f"[ok] {label} {reached} fragment functions keep clang's "
                  f"loop decisions")

    return failures


# ---------------------------------------------------------------------------
# 6. A language-private fragment header stays inside DG-LA4-A's four limits.
#
# LA4's purpose is negative - a fragment restates neither a CRT declaration, nor
# an ARC layout, nor a string layout, nor an allocation convention of its own -
# but its implementation was an allowlist of includes, and an allowlist
# over-blocks whatever its author did not foresee. BUCHAR/7-2C found the case:
# two fragments of one language needing to agree on that language's own struct,
# about which no BUCLE header has an opinion. It could not share one, so it kept
# a 1300-line fragment and wrote a worktree scheduling rule into its roadmap -
# process debt accreting around a rule that was not aimed at it.
#
# DG-LA4-A widened the allowlist by exactly one category, scoped to a single
# language's own fragments, and made the constraint that justified the original
# rule machine-checked for the first time. That is the net tightening: the rule
# used to be trusted and is now enforced, even as the allowlist grew.
#
# Four limits, one per way this category could become the coupling it replaced.

# The C freestanding headers. A private header may reach these because they
# declare no symbol - only types, limits and macros - so no convention can
# diverge behind one.
FREESTANDING_HEADERS = {
    "stdint.h", "stddef.h", "stdbool.h", "stdarg.h", "stdalign.h",
    "stdnoreturn.h", "float.h", "limits.h", "iso646.h",
}

_COMMENT = re.compile(r"/\*.*?\*/|//[^\n]*", re.S)
_INCLUDE_QUOTED = re.compile(r'^\s*#\s*include\s+"([^"]+)"', re.M)
_INCLUDE_ANGLED = re.compile(r"^\s*#\s*include\s+<([^>]+)>", re.M)
# An identifier immediately followed by `(` that does not open a function
# POINTER declarator. `bucle_rt_status (*analyze)(...)` is a struct member and
# names no symbol; `void *malloc(size_t)` names one.
_DECLARATOR = re.compile(r"\b(\w+)\s*\(\s*(?!\*)")
_TYPEDEF_TRAILING = re.compile(r"\}\s*(\w+)\s*;")
_TYPEDEF_SIMPLE = re.compile(r"\btypedef\s+[^;{}]*?\b(\w+)\s*;")
_STRUCT_TAG = re.compile(r"\b(?:struct|union|enum)\s+(\w+)\s*\{")


def _strip_comments(text: str) -> str:
    return _COMMENT.sub(" ", text)


def _top_level_chunks(text: str):
    """Yield the parts of `text` outside any brace-delimited body.

    A call inside a `static inline` body is a use, not a declaration, and the
    brace depth is exactly what tells the two apart - so the scan below reads
    only depth zero, and a header may still call bucle_rt_status_at from a
    helper it defines.
    """
    depth = 0
    current = []
    for ch in text:
        if ch == "{":
            if depth == 0:
                yield "".join(current)
                current = []
            depth += 1
        elif ch == "}":
            depth = max(0, depth - 1)
        elif depth == 0:
            current.append(ch)
    yield "".join(current)


def _declared_type_names(text: str) -> set:
    body = _strip_comments(text)
    names = set(_TYPEDEF_TRAILING.findall(body))
    names |= set(_TYPEDEF_SIMPLE.findall(body))
    names |= set(_STRUCT_TAG.findall(body))
    return names


def check_private_fragment_headers() -> list:
    failures = []
    owned_dir = ROOT / "src" / "compiler" / "backend" / "runtime" / "fragments"
    owned_headers = {path.name for path in owned_dir.glob("*.h")}
    if not owned_headers:
        return ["BUCLE-owned fragment header directory is empty: "
                + str(owned_dir)]

    owned_types = set()
    for path in sorted(owned_dir.glob("*.h")):
        owned_types |= _declared_type_names(path.read_text(encoding="utf-8"))

    privates = sorted(ROOT.glob("languages/*/runtime/*_rt_shared.h"))
    if not privates:
        print("[ok] no language-private fragment header in the tree")
        return failures

    for header in privates:
        language = header.parents[1].name
        rel = header.relative_to(ROOT).as_posix()
        before = len(failures)
        expected = language + "_rt_shared.h"
        if header.name != expected:
            failures.append(
                rel + ": a language-private fragment header must be named "
                + expected + ", so its owner is readable at every include site")
            continue
        text = header.read_text(encoding="utf-8")
        body = _strip_comments(text)

        # Limit 1 - includes only BUCLE-owned fragment headers and freestanding
        # C headers. Notably not the generated <owner>_rt_abi.h: that is the ABI
        # description's product and belongs to the .c files, not to a header two
        # of them share.
        for name in _INCLUDE_QUOTED.findall(text):
            if name not in owned_headers:
                failures.append(
                    rel + ': includes "' + name + '", which is not a '
                    "BUCLE-owned fragment header - DG-LA4-A admits only "
                    + owned_dir.name + "/*.h and the freestanding C headers")
        for name in _INCLUDE_ANGLED.findall(text):
            if name not in FREESTANDING_HEADERS:
                failures.append(
                    rel + ": includes <" + name + ">, which is not a "
                    "freestanding C header - a hosted header brings CRT "
                    "declarations the platform door owns")

        # Limit 2 - declares no CRT symbol and no bucle_* symbol. Either would
        # be a second spelling of a convention that must have exactly one.
        for chunk in _top_level_chunks(body):
            if re.search(r"\bextern\b", chunk):
                failures.append(
                    rel + ": carries an `extern` declaration; a private header "
                    "holds types and inline helpers, and a shared SYMBOL is an "
                    "ABI entry with a description, not a header line")
            for name in _DECLARATOR.findall(chunk):
                if name.startswith("bucle_"):
                    failures.append(
                        rel + ": declares " + name + ", a BUCLE symbol - the "
                        "platform, ARC, status, workspace and allocation "
                        "conventions have one spelling each, and it is not here")
                elif name in ALLOWED_CRT or name in ALLOWED_PLATFORM:
                    failures.append(
                        rel + ": declares the host symbol " + name
                        + " - a fragment reaches the C runtime and the "
                        "operating system only through bucle_rt_platform.h")

        # Limit 3 - defines no type name a BUCLE-owned header already defines.
        clash = sorted(_declared_type_names(text) & owned_types)
        if clash:
            failures.append(
                rel + ": redefines " + ", ".join(clash) + ", which a "
                "BUCLE-owned fragment header already defines - a layout stated "
                "twice diverges silently and forever")

        # Limit 4 - never included across languages. The include path in
        # CMakeLists is per fragment, so this cannot happen by accident; it is
        # checked because the whole category exists to not become the coupling
        # it replaced.
        for source in sorted(ROOT.glob("languages/*/**/*.c")):
            if header.name not in source.read_text(encoding="utf-8"):
                continue
            if source.relative_to(ROOT).parts[1] != language:
                failures.append(
                    source.relative_to(ROOT).as_posix() + ": includes "
                    + header.name + ", which is private to " + language
                    + " - a private header is shared among ONE language's own "
                    "fragments and never across two")

        if len(failures) == before:
            print("[ok] " + rel + " within the DG-LA4-A limits")
    return failures


# ---------------------------------------------------------------------------
# 7. A public provider ABI header stays inside its own four limits.
#
# BUCHAR/7-2D, and DG-LA4-A's precedent applied a second time. LA4's include
# allowlist admitted one category - a header private to one language's own
# fragments - and 7-2D found the case that category does not cover: a header
# that is deliberately PUBLIC, because a third-party adapter compiles against it
# outside this repository entirely, and which the registry fragment must read
# for exactly the reason DG-LA4-A gave - the alternative is a host-side copy of
# a layout, with no mechanism to keep the two equal and a miscomputation rather
# than a link error when they drift.
#
# So the allowlist grows by one more audited category, and the audit is what
# makes it a category rather than an exception. The limits are LA4's purpose
# restated for a header whose reader may have nothing else from this tree:
#
#   1. it includes only freestanding C headers - not a BUCLE-owned fragment
#      header, not a generated ABI header, not the language's private one. A
#      third party has none of those, so a public contract that needed one would
#      not be a contract;
#   2. it declares no symbol. Types, macros and function-pointer typedefs only:
#      a provider ABI is a table of pointers a loaded module fills in, and there
#      is nothing in it to link against. An `extern` here would be a runtime
#      symbol without an ABI description;
#   3. it defines no type name a BUCLE-owned header already defines;
#   4. it is never included by another language's fragment.
PROVIDER_HEADER_GLOB = "languages/*/providers/*.h"


def check_provider_abi_headers() -> list:
    failures = []
    owned_dir = ROOT / "src" / "compiler" / "backend" / "runtime" / "fragments"
    owned_types = set()
    for path in sorted(owned_dir.glob("*.h")):
        owned_types |= _declared_type_names(path.read_text(encoding="utf-8"))

    headers = sorted(ROOT.glob(PROVIDER_HEADER_GLOB))
    if not headers:
        print("[ok] no public provider ABI header in the tree")
        return failures

    for header in headers:
        language = header.parents[1].name
        rel = header.relative_to(ROOT).as_posix()
        before = len(failures)
        text = header.read_text(encoding="utf-8")
        body = _strip_comments(text)

        # Limit 1 - freestanding C headers alone.
        for name in _INCLUDE_QUOTED.findall(text):
            failures.append(
                rel + ': includes "' + name + '" - a public provider ABI '
                "header is compiled by a third party who has no other file "
                "from this repository, so it reaches nothing but the "
                "freestanding C headers")
        for name in _INCLUDE_ANGLED.findall(text):
            if name not in FREESTANDING_HEADERS:
                failures.append(
                    rel + ": includes <" + name + ">, which is not a "
                    "freestanding C header")

        # Limit 2 - declares no symbol at all.
        for chunk in _top_level_chunks(body):
            if re.search(r"\bextern\b", chunk.replace('extern "C"', "")):
                failures.append(
                    rel + ": carries an `extern` declaration - a provider ABI "
                    "is a table of function POINTERS a loaded module fills in, "
                    "and a symbol here would be a runtime entry point with no "
                    "ABI description and nothing to resolve it")
            for name in _DECLARATOR.findall(chunk):
                if name in ALLOWED_CRT or name in ALLOWED_PLATFORM:
                    failures.append(
                        rel + ": declares the host symbol " + name)

        # Limit 3 - no type name a BUCLE-owned header already defines.
        clash = sorted(_declared_type_names(text) & owned_types)
        if clash:
            failures.append(
                rel + ": redefines " + ", ".join(clash) + ", which a "
                "BUCLE-owned fragment header already defines")

        # Limit 4 - never included across languages.
        for source in sorted(ROOT.glob("languages/*/**/*.c")):
            if header.name not in source.read_text(encoding="utf-8"):
                continue
            if source.relative_to(ROOT).parts[1] != language:
                failures.append(
                    source.relative_to(ROOT).as_posix() + ": includes "
                    + header.name + ", which belongs to " + language
                    + " - a provider contract is one language's, and a "
                    "fragment of another reaching it is the cross-language "
                    "coupling the whole category exists to not become")

        if len(failures) == before:
            print("[ok] " + rel + " within the public provider ABI limits")
    return failures


# ---------------------------------------------------------------------------
# 12. A C++ fragment keeps a C fragment's rules and needs no C++ runtime.
#
# BUCLE/RUNTIME-15-LIBM admitted one runtime fragment written in C++,
# bucle_libm_rt, because LLVM libc is templated C++ and DG-7-23-B rejected
# translating it. LA4's rules were written for C and are enforced
# at two levels, so both are restated here for a fragment whose source is C++:
#
#   the bitcode - checks 1, 3 and 5 already read every fragment's .bc,
#   whatever language produced it. What C++ adds is a runtime C does not have:
#   exceptions, RTTI, operator new and the rest of libc++/libc++abi. None of it
#   may be reached, so an undefined external carrying a C++ mangling or a
#   C++ runtime prefix fails, as do a personality function and a typeinfo
#   object; and the externals that remain must be on the stated CRT or platform
#   surface, as any fragment's are.
#
#   the source - it includes, by quoted name, only BUCLE-owned fragment
#   headers, a generated <owner>_rt_abi.h, or a file under third_party/ (the
#   vendored library it wraps), and nothing angled; it names no CRT or platform
#   entry point at all, declared or called, because a C++ fragment has no
#   platform door to call it through; and it redefines no type a BUCLE-owned
#   header defines. The build flags that make "no C++ runtime" a build fact -
#   -fno-exceptions, -fno-rtti and -nostdinc++ - are read from CMakeLists.txt,
#   which is what a slice would delete.
#
# Which fragments are C++ is read from the bitcode's own source records rather
# than from a list, so a second C++ fragment is audited the day it appears - and
# is a new gate by the build comment's own terms.

CPP_FRAGMENT_FLAGS = ("-fno-exceptions", "-fno-rtti", "-nostdinc++")
_CPP_RUNTIME_PREFIXES = ("_Z", "__cxa_", "__gxx_", "_Unwind_", "__dynamic_cast")
_DIFILE = re.compile(r'!DIFile\(filename: "([^"]+)"')
_PERSONALITY = re.compile(r"\bpersonality\b")
_TYPEINFO = re.compile(r"@_ZTI\w*")
_UNQUALIFIED_CALL = re.compile(r"(?<![\w:.>])(\w+)\s*\(")


def _cpp_fragment_sources(ir: str) -> list:
    """The repository's own C++ sources a bitcode was compiled from."""
    sources = []
    for name in _DIFILE.findall(ir):
        path = name.replace("\\\\", "/").replace("\\", "/")
        if path.endswith(".cpp") and not path.startswith("third_party/"):
            sources.append(path)
    return sorted(set(sources))


def check_cpp_fragments(compiler: pathlib.Path) -> list:
    failures = []
    disassembler = find_llvm_dis()
    owned_dir = ROOT / "src" / "compiler" / "backend" / "runtime" / "fragments"
    owned_headers = {path.name for path in owned_dir.glob("*.h")}
    owned_types = set()
    for path in sorted(owned_dir.glob("*.h")):
        owned_types |= _declared_type_names(path.read_text(encoding="utf-8"))
    host_surface = ALLOWED_CRT | ALLOWED_PLATFORM | COMPILER_SUPPLIED

    found = 0
    for bitcode in sorted(fragment_bitcode_dir(compiler).glob("*.bc")):
        name = bitcode.stem
        result = subprocess.run([disassembler, str(bitcode), "-o", "-"],
                                capture_output=True, text=True)
        if result.returncode != 0:
            failures.append(f"{name}: llvm-dis failed: {result.stderr.strip()}")
            continue
        ir = result.stdout
        sources = _cpp_fragment_sources(ir)
        if not sources:
            continue
        found += 1
        before = len(failures)

        # The bitcode: no C++ runtime, and nothing off the stated surface.
        declared = re.findall(r"^declare [^@\n]*@\"?([\w.$]+)\"?\(", ir, re.M)
        for symbol in sorted(set(declared)):
            if symbol.startswith("llvm."):
                continue
            if symbol.startswith(_CPP_RUNTIME_PREFIXES):
                failures.append(f"{name}: reaches the C++ runtime symbol "
                                f"{symbol} - a C++ fragment links no libc++ "
                                f"and no libc++abi")
            elif symbol not in host_surface:
                failures.append(f"{name}: leaves {symbol} undefined, which is "
                                f"on neither the CRT nor the platform surface")
        if _PERSONALITY.search(ir):
            failures.append(f"{name}: a function carries an exception "
                            f"personality, so -fno-exceptions did not reach it")
        if _TYPEINFO.search(ir):
            failures.append(f"{name}: carries a typeinfo object, so -fno-rtti "
                            f"did not reach it")

        # The source.
        for rel in sources:
            path = ROOT / rel
            if not path.is_file():
                failures.append(f"{name}: its bitcode names {rel}, which is not "
                                f"in the repository")
                continue
            text = path.read_text(encoding="utf-8")
            body = _strip_comments(text)
            for include in _INCLUDE_QUOTED.findall(text):
                vendored = (ROOT / "third_party").glob("*/" + include)
                if (include in owned_headers
                        or re.fullmatch(r"\w+_rt_abi\.h", include)
                        or any(True for _ in vendored)):
                    continue
                failures.append(f'{rel}: includes "{include}", which is '
                                f"neither a BUCLE-owned fragment header, nor a "
                                f"generated ABI header, nor vendored under "
                                f"third_party/")
            for include in _INCLUDE_ANGLED.findall(text):
                failures.append(f"{rel}: includes <{include}> - a C++ "
                                f"fragment reaches no system header of its own")
            for called in sorted(set(_UNQUALIFIED_CALL.findall(body))
                                 & (ALLOWED_CRT | ALLOWED_PLATFORM)):
                failures.append(f"{rel}: names the host entry point {called} - "
                                f"a C++ fragment reaches no C runtime and no "
                                f"operating system")
            clash = sorted(_declared_type_names(text) & owned_types)
            if clash:
                failures.append(f"{rel}: redefines {', '.join(clash)}, which a "
                                f"BUCLE-owned fragment header already defines")

        if len(failures) == before:
            print(f"[ok] {name} is C++ ({', '.join(sources)}) and reaches no "
                  f"C++ runtime and nothing off the stated surface")

    cmakelists = (ROOT / "CMakeLists.txt").read_text(encoding="utf-8")
    start = cmakelists.find("function(bucle_add_runtime_fragment")
    end = cmakelists.find("endfunction()", start) if start >= 0 else -1
    body = cmakelists[start:end] if start >= 0 and end >= 0 else ""
    for flag in CPP_FRAGMENT_FLAGS:
        if flag not in body:
            failures.append(f"bucle_add_runtime_fragment no longer passes {flag} "
                            f"to a C++ fragment")
    if found == 0:
        print("[ok] no C++ fragment in the build")
    return failures


def find_compiler() -> pathlib.Path:
    """The executable under test, chosen by bucle_locator.

    Refuses rather than guessing when both release trees are built, so an
    audit never silently reports on a compiler nobody just built.
    """
    return pathlib.Path(bucle_locator.resolve_or_exit(root=ROOT))


def find_llvm_nm() -> str:
    found = shutil.which("llvm-nm") or shutil.which("llvm-nm.exe")
    if found:
        return found
    raise SystemExit("llvm-nm not found on PATH; it reads the object symbol tables")


def check_jit_resolution(compiler: pathlib.Path) -> list:
    result = subprocess.run([str(compiler), "run", "--check-runtime-fragments"],
                            capture_output=True, text=True)
    sys.stdout.write(result.stdout)
    if result.returncode != 0:
        sys.stderr.write(result.stderr)
        return ["fragment externals do not all resolve under the JIT"]
    if "fragment externals resolve under JIT" not in result.stdout:
        return ["--check-runtime-fragments reported nothing; "
                "is any fragment registered?"]
    return []


_REQUIRES_LIBRARY = re.compile(r"^\s+requires-library (\S+)$", re.M)
_REQUIRED_LIBRARIES = re.compile(r"^required-libraries \(\d+\):(.*)$", re.M)


def check_required_libraries(compiler: pathlib.Path) -> list:
    """Check 9: the host-library query answers what the registry claims.

    BUCLE/NETWORKING, DG-NET-C. A fragment may declare a host library its
    selection puts on a program's link line, and `runtimeModuleRequiredLibraries`
    is what turns that claim into the `-l` entry `link_program` appends.

    THE REASON THIS CHECK EXISTS IS THAT NOTHING ELSE CAN REACH IT. A compiled
    program reaches the query through `finalize_program_runtime`, but no program
    in the corpus selects a fragment with a library requirement - the only such
    fragment is the socket one, and no language can name its symbols yet - so
    every real compile gets an empty answer and passes identically whether the
    query works or is `return {}`. The whole BUCHAR suite is blind to it.

    `--check-runtime-fragments` is the one place with a module that has linked
    every registered fragment, so it is the one place the query can be asked a
    question with a non-empty answer.

    The two sides are produced by different code and that is the point: the
    per-fragment lines are read off the REGISTRY, and the union is what the query
    returned for a materialized MODULE. Summing the registry here and comparing
    it with itself would agree by construction and notice nothing. A query that
    lost the linkage test, the deduplication, or the field itself disagrees.

    What it does not cover is stated rather than implied: this proves the answer
    is right, not that `finalize_program_runtime` asks for it or that
    `link_program` forwards it. `check_program_target.py` covers the rest of that
    chain from the other end.
    """
    result = subprocess.run([str(compiler), "run", "--check-runtime-fragments"],
                            capture_output=True, text=True)
    if result.returncode != 0:
        return ["--check-runtime-fragments failed, so the host-library query "
                "could not be read"]

    claimed = sorted(set(_REQUIRES_LIBRARY.findall(result.stdout)))
    union = _REQUIRED_LIBRARIES.search(result.stdout)
    if union is None:
        return ["--check-runtime-fragments printed no `required-libraries` "
                "line - runtimeModuleRequiredLibraries is no longer being "
                "asked, and the link-line half of DG-NET-C is then covered by "
                "nothing at all"]
    answered = sorted(union.group(1).split())

    if answered != claimed:
        return [
            "the host-library query disagrees with the fragment registry: "
            f"fragments claim {claimed or '[]'} and "
            f"runtimeModuleRequiredLibraries answered {answered or '[]'} for a "
            "module that linked every one of them - a program selecting such a "
            "fragment would be linked with the wrong `-l` set, and the failure "
            "would surface as an undefined platform symbol naming neither the "
            "fragment nor this mechanism"]

    if not claimed:
        # Correct but vacuous, and worth saying so rather than printing an `ok`
        # that reads like coverage. It becomes non-vacuous again the moment any
        # fragment declares a library.
        print("[skip] no fragment declares a host library, so the query has "
              "nothing to answer")
        return []

    print(f"[ok] the host-library query answers the registry's claims "
          f"({', '.join(answered)})")
    return []


# BUCLE/RUNTIME-11, DG-RT-O. The two files below state one policy between them,
# and this check is what keeps them saying the same thing.
#
# jit.cpp defines a handful of CRT symbols by hand, then adds a generator for a
# NAMED library ahead of the process-wide search. Everything the named library
# exports therefore resolves to it; anything else falls through to a search whose
# answer is decided by module load order, and this process has two C runtimes
# mapped into it, so that answer was msvcrt.dll for every symbol the hand-defined
# table did not cover. Both regexes read jit.cpp rather than restating it, so
# adding a thunk or naming another library widens this check automatically and
# deleting either narrows it - which is the only way two files can hold one
# policy without a third place to forget.
JIT_SOURCE = ROOT / "src" / "compiler" / "backend" / "llvm" / "jit.cpp"
_JIT_HAND_DEFINED = re.compile(r'mangleAndIntern\("([^"]+)"\)')
_JIT_NAMED_LIBRARY = re.compile(
    r'DynamicLibrarySearchGenerator::Load\(\s*"([^"]+)"')

# The operating system's own entry points are not in that story, and until
# BUCLE/NETWORKING none of them needed a generator either. Only kernel32.dll
# exports kernel32's entry points - there is no second kernel32 for a load order
# to choose between - so the process search reaches the right module for those by
# construction rather than by luck. The library is named here anyway, because
# "attributable to a named library" is the property under audit and DG-RT-O's
# option (c), which replaces the process search with an ordered chain of named
# libraries, should find this already answered.
#
# BUCLE/NETWORKING made it two. Winsock's entry points are ws2_32.dll's, and
# that library differs from kernel32 in the property this audit rests on: it is
# not necessarily MAPPED into the compiler's process at all, so the process
# search could fail to find it rather than find the wrong one. jit.cpp therefore
# names it with a generator, which both chooses the module and loads it -
# and because it is named there, check 6 below finds it through
# _JIT_NAMED_LIBRARY without this file restating the policy.
#
# The default for a platform name with no entry in PLATFORM_LIBRARY_OF above.
# kernel32 rather than "unknown" because that is what every platform block
# before this phase reached, so a new name lands on the existing claim and has
# to be moved deliberately rather than silently acquiring a new library.
PLATFORM_LIBRARY = "kernel32.dll"

PLATFORM_LIBRARIES = sorted(
    {PLATFORM_LIBRARY} | set(PLATFORM_LIBRARY_OF.values()))


def _exported_names(library: str, names) -> set:
    """Which of `names` the given DLL exports, asked exactly as the JIT asks.

    GetProcAddress against one module handle is what a DynamicLibrarySearchGenerator
    built over that library does, so this measures the policy rather than
    modelling it.
    """
    import ctypes

    handle = ctypes.WinDLL(library)._handle
    get_proc = ctypes.windll.kernel32.GetProcAddress
    get_proc.restype = ctypes.c_void_p
    get_proc.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
    return {name for name in names if get_proc(handle, name.encode("ascii"))}


def check_jit_crt_attribution() -> list:
    """Check 6: every permitted host name resolves from a library we name.

    The audit above proves a fragment's externals RESOLVE. This one proves they
    resolve to something chosen, which is a different question and the one
    BUCLE/RUNTIME-11 found unanswered: --check-runtime-fragments reported success
    while certifying resolution against the legacy CRT, and an audit that answers
    for a different C runtime than the program uses is worse than no audit.
    """
    if sys.platform != "win32":
        print("[skip] JIT CRT attribution is a Windows policy")
        return []

    source = JIT_SOURCE.read_text(encoding="utf-8")
    hand_defined = set(_JIT_HAND_DEFINED.findall(source))
    libraries = _JIT_NAMED_LIBRARY.findall(source)
    if not libraries:
        return ["jit.cpp names no library for the JIT to resolve against; "
                "the CRT surface is back to whatever module load order picks "
                "(BUCLE/RUNTIME-11)"]

    failures = []

    resolved = set(hand_defined)
    for library in libraries:
        resolved |= _exported_names(library, ALLOWED_CRT)
    unattributable = sorted(ALLOWED_CRT - resolved)
    if unattributable:
        failures.append(
            "ALLOWED_CRT permits host symbols the JIT cannot resolve from a "
            f"named library ({', '.join(libraries)}) or from jit.cpp's "
            f"hand-defined table: {', '.join(unattributable)} - each would "
            "fall through to the process search and bind to whichever C "
            "runtime module load order reaches first")
    else:
        print(f"[ok] ALLOWED_CRT resolves from {', '.join(libraries)} "
              f"and {len(hand_defined)} hand-defined symbols")

    # BUCLE/NETWORKING. Each platform name is checked against the library this
    # file says answers it, not against the union of both libraries' exports.
    # The distinction matters: a union would accept a new kernel32-shaped name
    # that only ws2_32 exports, and silently move a symbol between two hosts
    # whose availability differs - ws2_32 has to be loaded, kernel32 always is.
    off_platform = []
    for library in PLATFORM_LIBRARIES:
        claimed = {name for name in ALLOWED_PLATFORM
                   if PLATFORM_LIBRARY_OF.get(name, PLATFORM_LIBRARY) == library}
        if not claimed:
            continue
        missing = sorted(claimed - _exported_names(library, claimed))
        if missing:
            off_platform.append(f"{library}: {', '.join(missing)}")
        else:
            print(f"[ok] {len(claimed)} ALLOWED_PLATFORM names resolve "
                  f"from {library}")
    if off_platform:
        failures.append(
            "ALLOWED_PLATFORM names symbols the library this file attributes "
            "them to does not export (" + "; ".join(off_platform) + ") - the "
            "platform surface is stated per name as one library's exports, and "
            "these are not")

    # A platform library the JIT does not name is one the process search would
    # have to find by itself, which for a library that may not be mapped is not
    # a search that can be relied on. kernel32 is exempt because it is mapped
    # into every Windows process before any BUCLE code runs and is the default
    # this file attributes an unlisted name to.
    unnamed = sorted(set(PLATFORM_LIBRARY_OF.values())
                     - {library.lower() for library in libraries})
    if unnamed:
        failures.append(
            "ALLOWED_PLATFORM attributes names to platform libraries jit.cpp "
            f"does not name: {', '.join(unnamed)} - under the JIT those "
            "resolve only if something happened to map the library, which is "
            "a property of the compiler's dependencies rather than of the "
            "program being run (BUCLE/NETWORKING, DG-NET-C)")
    else:
        print(f"[ok] every non-default platform library is named by jit.cpp")

    return failures


# Every prefix a runtime symbol can carry: the four owners, plus the unprefixed
# read/write helpers bucle_abi.json files under naming "unprefixed" and the ARC
# type-descriptor globals lowering emits per program. bucle_abi.json's own audit
# note calls that set the concrete defect the bucle_rt_v1_ rename fixes; until
# then it is stated here once and read by checks 3 and 4.
OWNED_PREFIXES = ("bucle_", "buchar_", "pascal_", "bubas_",
                  "write_", "read_", "k")

_NM_LINE = re.compile(r"^\s*(?:[0-9a-fA-F]+)?\s*([A-Za-z?])\s+(\S+)\s*$")


def undefined_symbols(nm: str, obj: pathlib.Path) -> set:
    result = subprocess.run([nm, "--undefined-only", str(obj)],
                            capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"llvm-nm failed on {obj}: {result.stderr.strip()}")
    names = set()
    for line in result.stdout.splitlines():
        match = _NM_LINE.match(line)
        if match:
            names.add(match.group(2))
    return names


def defined_symbols(nm: str, obj: pathlib.Path) -> set:
    result = subprocess.run([nm, "--defined-only", str(obj)],
                            capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"llvm-nm failed on {obj}: {result.stderr.strip()}")
    names = set()
    for line in result.stdout.splitlines():
        match = _NM_LINE.match(line)
        if match:
            names.add(match.group(2))
    return names


def build(compiler: pathlib.Path, language: str, source: pathlib.Path,
          out_dir: pathlib.Path, extra: tuple = ()) -> None:
    if out_dir.exists():
        shutil.rmtree(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    result = subprocess.run(
        [str(compiler), "compile", "--language", language, "--mode", "hardcoded",
         "--emit", "exe", *extra, "--output-dir", str(out_dir), str(source)],
        capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(
            f"failed to build {source}:\n{result.stdout}{result.stderr}")


def check_runtime_surface(nm: str, language: str, source: pathlib.Path,
                          out_dir: pathlib.Path) -> list:
    label = f"{language}/{source.parent.name}"
    runtime_obj = out_dir / RUNTIME_OBJ
    if not runtime_obj.exists():
        return [f"{label}: no {RUNTIME_OBJ} was emitted"]

    # A runtime symbol left undefined here is answered by another of the
    # program's own objects, which is ordinary; only CRT-shaped names matter,
    # and those are the ones no owner prefix claims.
    unexpected = sorted(
        name for name in undefined_symbols(nm, runtime_obj)
        if not name.startswith(OWNED_PREFIXES)
        and name not in ALLOWED_CRT
        and name not in ALLOWED_PLATFORM
        and name not in COMPILER_SUPPLIED)
    if unexpected:
        return [f"{label}: {RUNTIME_OBJ} requires host symbols outside the "
                f"stated CRT and platform surface: {', '.join(unexpected)}"]
    print(f"[ok] {label} runtime CRT surface")
    return []


def check_program_module_surface(nm: str, language: str, source: pathlib.Path,
                                 out_dir: pathlib.Path) -> list:
    """BUCLE/RUNTIME-7 (7-I): a program's own module names no CRT symbol.

    The one object check 3 cannot reach, and the one the elementary functions
    were hiding in. No CRT allowlist: a program module is entitled to the
    runtime's own vocabulary, to what the code generator supplies itself, and to
    whatever the rest of ITS OWN compile defines - a unit's functions and
    globals, which are undefined here for an ordinary linking reason and have
    nothing to do with the C runtime.

    The objects read here are built at -O 0. BUCLE/RUNTIME-14 gives an
    optimized program module an inlinable copy of the runtime it calls, and an
    inlined runtime body legitimately names the C library from the program's
    own object - so at -O 2 this check could no longer tell a lowering table
    from the optimizer's work. At -O 0 no copy is injected, the module is
    exactly what lowering produced, and lowering does not depend on -O.
    """
    label = f"{language}/{source.parent.name}"
    objects = sorted(out_dir.glob("*.obj"))
    modules = [obj for obj in objects if obj.name != RUNTIME_OBJ]
    if not modules:
        return [f"{label}: no program module was emitted"]

    # Every symbol this program supplies itself, the runtime module included:
    # it is the program's other half, not the host.
    supplied = set()
    for obj in objects:
        supplied |= defined_symbols(nm, obj)

    failures = []
    for module in modules:
        unexpected = sorted(
            name for name in undefined_symbols(nm, module)
            if not name.startswith(OWNED_PREFIXES)
            and name not in COMPILER_SUPPLIED
            and name not in supplied)
        if unexpected:
            failures.append(
                f"{label}: {module.name} asks the host for symbols the runtime "
                f"does not own: {', '.join(unexpected)} - a lowering table "
                f"naming a C library function directly, which is what "
                f"BUCLE/RUNTIME-7 (7-I) removed")
    if not failures:
        print(f"[ok] {label} program module surface")
    return failures


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--keep", action="store_true",
                        help="keep the emitted objects for inspection")
    args = parser.parse_args()

    compiler = find_compiler()
    nm = find_llvm_nm()
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")

    failures = check_jit_resolution(compiler)
    failures += check_required_libraries(compiler)
    failures += check_jit_crt_attribution()
    failures += check_fragment_targets(compiler)
    failures += check_fragment_arithmetic(compiler)
    failures += check_fragment_loop_decisions(compiler)
    failures += check_typed_access_names(compiler)
    failures += check_private_fragment_headers()
    failures += check_provider_abi_headers()
    failures += check_cpp_fragments(compiler)

    for language, relative in PROGRAMS:
        source = ROOT / relative
        out_dir = OUT_ROOT / language / source.parent.name
        build(compiler, language, source, out_dir)
        failures += check_runtime_surface(nm, language, source, out_dir)
        lowered_dir = out_dir / "O0"
        build(compiler, language, source, lowered_dir, ("-O", "0"))
        failures += check_program_module_surface(nm, language, source,
                                                 lowered_dir)

    if not args.keep and OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT, ignore_errors=True)

    if failures:
        print()
        for failure in failures:
            print("FAIL: " + failure)
        return 1
    print("\nruntime fragment mechanism holds")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
