<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/DYNLOAD-1 - target-platform library loading

**Commit:** `1638552b` (2026-09-03)

A language-neutral mechanism for opening a library at an already-resolved
absolute path under safe dependent-library search, resolving a symbol in it,
taking and dropping references, and reporting platform failure. Five runtime
symbols in one new BUCLE fragment, `bucle_dynlib_rt.c`, over a new `dynamic
libraries` block in `bucle_rt_platform.h`. No compiler change, no lowering
change, no language change, no surface syntax, and no regenerated language
product: nothing in any of the three languages can reach it yet, and that is
correct - `BUCHAR/7-2D`'s provider registry is its first caller.

**Where it lives, and why that was the whole question.** DG-7-2-C-D had already
resolved that this is a BUCLE phase rather than a slice of `7-2D`; what the
implementation had to settle is that it is *runtime* rather than compiler. Its
caller decides it: `7-2D`'s registry sits behind the direct solver's C0 backend
vtable and runs inside the compiled program, where the compiler is not present.
The C++ `lang::ProviderRegistry` that selects language frontends inside `bucle`
is a different mechanism at a different time, and extending it would have put a
compiled program's numerical backend selection inside the compiler. So the
loader is C, in a fragment, reached the way every other runtime primitive is.

**A fragment of its own, on DG-RT-B's whole-cluster rule, argued as
`bucle_arith_rt`'s was.** Practically no program loads a library, so these five
symbols must not ride into one on another cluster's back. Its closure is exactly
those five: every platform call goes through an `always_inline` door, so the
fragment references no other fragment and no CRT function at all - measured, its
undefined set is six kernel32 names and nothing else. Registered in
`registerCoreRuntimeFragments` beside the other seven BUCLE-owned fragments, so
it is reachable with no language in the picture. Because
`linkRequiredRuntimeFragments` links a fragment only for a symbol a module has
already declared and left empty, and no program declares one, it costs every
existing program nothing while `--check-runtime-fragments` still enumerates it.

**The platform surface went into `bucle_rt_platform.h` rather than beside the
loader.** That header's name is `platform`, not `crt`, and its property is
BUCLE/TOOLCHAIN's: swapping the host rewrites one file. A loader declaring
`LoadLibraryExW` in its own `.c` would have broken that for a distinction no
caller can observe. Six kernel32 declarations, the search constants, the
`BUCLE_DL_*` category vocabulary and seven doors, in one block a port replaces
whole - modelled on the `files` block DG-1-18-F put there for the same reason.
`check_runtime_fragments.py` states the result as `ALLOWED_PLATFORM`, separate
from `ALLOWED_CRT`: two hosts, two lists, so a phase that widens one cannot hide
in the other's length. Neither the link recipe nor `jit.cpp` needed a line -
`kernel32` is already in the sysroot's `defaultLibs` and kernel32.dll is mapped
into every Windows process, so all six link ahead of time and resolve under the
JIT by ordinary process search. Both were measured, not assumed.

**What it deliberately does not contain.** No discovery: no directory is
searched, no environment variable read, no configured root consulted. No factor
class, provider name, ABI version, capability bit, or fallback policy. A caller
decides *which file* and hands over an absolute path. Building the loader with
its one known consumer's vocabulary in it is how a mechanism acquires that
consumer's shape, which is the argument `7-2D`'s own header design already
records against designing an ABI around a single implementation.

**Three properties that are enforced rather than documented.**

* *An unresolved path is refused.* A relative, empty or null path is
  `BUCLE_DL_INVALID` and never reaches the platform. Not a formality: a relative
  path is exactly the input that re-engages the search order this exists to
  switch off, and the `LOAD_LIBRARY_SEARCH` flags reject one with a code that
  explains nothing.
* *Forward slashes are folded to backslashes.* `LoadLibraryEx` refuses a path
  containing `/` once those flags are in play, with a generic
  invalid-parameter code, so a caller whose manifest spelled the path that way
  would see an unexplainable failure on a file plainly present. The two
  separators name the same file, so this normalizes rather than reinterprets.
* *It allocates nothing and holds no process-wide state.* The former keeps it
  out of `BUCLE/RUNTIME-8`'s two-answer rule entirely - a mechanism that never
  allocates needs neither a workspace to abort nor a checked door to trap
  through - and the one buffer is a 1024-unit stack local, generous by three
  orders of magnitude against Windows' own 260-character path limit and small
  enough to introduce no stack probe. A path that does not fit is reported
  rather than truncated, because a truncated path names a different file. The
  latter is DG-1-18-D: there is in particular no "last error", because a caller
  reading one would be reading a different call's failure the moment two of
  these run in one program.

**Reporting.** Every entry point returns a `BUCLE_DL_*` category and hands back
the platform's own number through an `os_error` out-parameter, because the
category answers *what kind* and only the number answers *which one*.
`FormatMessage` was weighed and declined: the Windows text for the case that
actually matters - a library present but missing a dependency - is the same
"The specified module could not be found." as for an absent library, so it
distinguishes nothing the category does not, and it would have put a second
character-encoding conversion on a failure path.
`bucle_dynlib_category_text` gives the neutral English name instead, BUCLE's to
state for the reason `bucle_rt_out_of_memory` owns the text of its own report.

**A new audit, because no language harness can reach this code.**
`tests/runtime/check_dynamic_loader.py` links the fragment's own bitcode into a
small C driver and runs it against fixture DLLs it builds, exercising twenty-
seven assertions over six properties: an unresolved path is refused; absent,
not-an-image and no-such-symbol are told apart; a resolved symbol is callable
and returns what the fixture computes; retain and close balance across a close
the retain paid for; a dependent library IS taken from the loaded library's own
directory; and it is taken from nowhere else. The driver declares the five
entry points itself rather than including the generated `bucle_rt_abi.h`,
because that is how a third party reaches this ABI.

The last two are the phase's reason for existing and are the pair that cannot be
argued from a passing load. The fixture imports a second DLL; loaded from an
unrelated working directory it must succeed *and the imported function must
run* - the reported value is `42 + 17`, so a bound import is what proves it. The
same image with its dependency present only in the current working directory and
only on `%PATH%` must fail with `BUCLE_DL_NOT_FOUND`. Negative-tested rather
than asserted: with `BUCLE_RT_LIB_SEARCH_SAFE` set to the default search order,
every other assertion still passed and that one alone flipped to a successful
load - which is the preloading vector, executable.

**Files changed**

* `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` - new `dynamic
  libraries` block: six platform declarations, the safe-search and codepage
  constants, the `BUCLE_DL_*` vocabulary, and seven `always_inline` doors.
* `src/compiler/backend/runtime/fragments/bucle_dynlib_rt.c` - new; the five
  entry points.
* `src/compiler/backend/runtime/bucle_abi.json` - the `dynlib` domain and its
  five descriptions.
* `src/compiler/backend/runtime/runtime_fragment.cpp` - registration.
* `CMakeLists.txt` - `bucle_add_runtime_fragment(bucle_dynlib_rt ...)` and the
  `bucle_runtime` dependency.
* `tests/runtime/check_runtime_fragments.py` - `ALLOWED_PLATFORM`, read by
  check 3 and by the DG-LA4-A private-header limit.
* `tests/runtime/check_dynamic_loader.py` - new.
* `AGENTS.md`, `CLAUDE.md` - LA4's BUCLE-owned set now says
  `bucle_rt_platform.h` covers the target platform's entry points as well as the
  C runtime, and the "restates nothing" clause names a platform declaration.
* `docs/todo.md`, `docs/done.md`, `docs/references/development/phase_index.md`.

**Generated files regenerated**

`bucle_rt_abi.h` and `bucle_rt_decls.hpp` are build-step products of
`bucle_abi.json` and were regenerated by the build. No `bucle gen` product
changed - the phase touches no canonical language input - though both language
trees were regenerated before the first Dev build per repository policy.

**Validated**

* `check_dynamic_loader.py` - 27/27 on Dev and on Stable; negative-tested by
  disabling the safe-search flags, where `dependency_unreachable` alone flipped.
* `check_runtime_fragments.py` - holds on Dev and Stable, the new fragment at
  the portable baseline and uncontracted, 54/54 fragment externals resolving
  under the JIT.
* `check_runtime_ownership.py` - holds on Dev and Stable.
* `check_runtime_abi.py` - **fails, and the failure is inherited**: ten
  `bucle_bud_walk_*` descriptions carry `"state": "pure"`, which is not in the
  audit's `STATE` set. Identical on this branch's baseline commit, none of the
  five new descriptions is among them, and the defect is already queued as
  `BUCLE/ABI-1`.
* Complete parity suites, Dev **and** Stable: BUCHAR compile 978/978, BUCHAR
  frontend 2/2, PASCALLI compile 101/101, PASCALLI frontend 36/36, BUBAS compile
  17/17, BUBAS frontend 15/15.
* `validate_agent_docs.py`, `git diff --check`.

**Remaining risk**

* *Windows only, deliberately.* Every platform-specific line is in the one block
  a port replaces, and no `#if` was added: a second branch this repository
  cannot build or test would be speculative infrastructure.
* *Untested by any program.* `provenance` is `source` and `coverage` is
  `untested` in the description, honestly: the five symbols are exercised by the
  new audit's driver rather than by emitted code, because no lowering names them
  yet. `7-2D` is what makes them `ir`.
* *The path limit is a limit.* 1024 UTF-16 units. A `\\?\`-prefixed extended
  path near the platform's 32767-unit maximum is refused as `BUCLE_DL_INVALID`
  rather than opened. That is a reported refusal rather than a wrong file, and
  raising it is one constant plus a decision about the stack.
* *`retain` rests on `GetModuleHandleEx(FROM_ADDRESS)`.* A handle that is not a
  mapped module fails rather than corrupting the count, which the audit checks;
  a handle that was already closed is a use-after-free the platform cannot be
  asked to diagnose, and `7-2D`'s resource ownership is what prevents it.
* *`state` is described as `crt`.* The loader touches the operating system's
  module list, which no `stateClass` value names exactly; `crt` is the existing
  class for process state outside the materialized runtime. Adding a `loader`
  class would have meant editing `runtime_abi.schema.json`, which is a contract
  change this phase had no other reason to make.
