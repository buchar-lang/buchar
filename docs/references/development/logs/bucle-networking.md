<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/NETWORKING - loopback sockets as a runtime fragment

**Commit:** `35bf9aa7` (2026-09-23)

A language-neutral mechanism for listening on the loopback interface, taking a
connection without blocking, moving bytes over it and reporting platform
failure. Eleven runtime symbols in one new BUCLE fragment, `bucle_net_rt.c`,
over a new `loopback sockets` block in `bucle_rt_platform.h`. No lowering
change, no language change, no surface syntax, and no regenerated language
product: nothing in any of the three languages can reach it yet, and that is
correct - the BUCHAR surface over it is `BUCHAR/1-39`, and live plotting
(`BUCHAR/7-15`) is the caller beyond that.
`BUCLE/DYNLOAD-1` shipped the same way.

DG-NET-A through DG-NET-D are resolved in
`docs/references/phases/bucle-networking.md`, each on its recommendation. What
follows is what implementing them found.

**The four gates were the easy part; DG-NET-C was three sites, not one.** The
specification framed it as a single question - does `ws2_32` join every
program's link line, or only a program that selected this fragment - and the
per-program answer was the obvious one, because fragment selection is already
core and already per-program. What the specification did not have is that the
requirement has to be satisfied in three independent places, and it anticipated
only the middle one.

*The sysroot did not carry the archive.* `CMakeLists.txt` stages nine import
libraries into the private target sysroot from a hand-written list, and
`libws2_32.a` was not among them. Under any option, including the rejected "put
it in `defaultLibs`", no program could have linked Winsock at all. This is the
kind of thing an estimate anchored on `DYNLOAD-1` cannot see: `kernel32` was
already staged, so the loader never had to ask whether staging was a step.

*The link line.* `RuntimeFragment` gained `requiresLibraries` and
`runtimeModuleRequiredLibraries` answers what a materialized runtime module
requires. It asks the module's own contents rather than recording what the link
did, which is `fragmentAlreadyLinked`'s own argument reused: a fragment arrives
whole, so its symbols carrying bodies *is* the record, it cannot drift from the
module it describes, and it does not have to be reset correctly by each of
`materializeBuiltinRuntime`'s three link passes. `finalize_program_runtime` asks
before `optimizeAndEmit`, because at `-O 2` the optimizer may remove a body the
program does not call, and hands the answer to `link_program`. That reaches
`linkObjects` through `extraDefaultLibs`, the channel `--heaptrc-trace` has used
for `kernel32` since HEAPTRC's Tier B landed. **This phase added a supplier to an
existing seam rather than a seam**, which is the reason the CLI diff is forty
lines and not four hundred.

*The JIT, which the gate did not raise at all.* `kernel32` needed no `jit.cpp`
line because it is mapped into every Windows process before any BUCLE code runs
and only kernel32 exports its own entry points - so the process search reaches
the right module by construction. Neither half holds for `ws2_32`, and the
failing half is the one `BUCLE/RUNTIME-11` did not have to consider. RUNTIME-11
found the process search binding to the *wrong* module; here it can fail to find
one at all, because a search over loaded modules cannot reach a library nothing
loaded, and whether `ws2_32.dll` is in the compiler's address space is a
property of the compiler's dependency graph rather than of the program being
run. `jit.cpp` names it with a generator, which both chooses the module and
loads it. Unconditionally rather than on demand: inspecting a program's runtime
module for socket symbols first would put a runtime-domain question inside the
JIT's setup and would have to be kept in step with the fragment registry by
hand, which is the second statement of one fact the link-line half exists to
avoid.

**`defaultLibs` was close, and was refused on the audit rather than the cost.**
Adding `ws2_32` there is one line, and its runtime cost is genuinely nil: an
import library nothing references contributes no import directory entry, so no
numerical program would have gained a DLL dependency. What it costs is that
"which host libraries does this program require" stops being answerable from the
program, and the next fragment with a library requirement inherits whichever
answer is given here. DG-RT-B's rule is that a program links the smallest set it
needs, and a link line is part of what a program links.

**A fragment of its own, on DG-RT-B's whole-cluster rule, with one more reason
than `bucle_dynlib_rt` had.** Practically no program opens a socket, so folding
these eleven symbols into `bucle_io_rt` would tie every program that opens a
*file* to Winsock - and since DG-NET-C this fragment carries a link-line entry
with it, so a program that acquired it on another cluster's back would acquire a
`ws2_32` import too. Its closure is exactly the eleven: every platform call goes
through an `always_inline` door, so it references no other fragment and no CRT
function at all. Measured, its undefined set is thirteen `ws2_32` names and
nothing else.

**No process-wide state, including no "is Winsock started" flag.** Windows
reference-counts `WSAStartup`/`WSACleanup` itself, so `bucle_net_init` and
`bucle_net_cleanup` pass the pairing through and hold nothing. A flag would have
been the process-wide mutable state DG-1-18-D refused for the file handle, and
it would have been wrong in the one case that matters - two independent parts of
one program each initialising and each cleaning up.

**`BUCLE_NET_WOULD_BLOCK` is a category rather than an error, and that is what
made a ninth vocabulary necessary.** Under B1 it is the ordinary answer to "is
there a connection waiting" and "has the peer sent anything", so a caller reads
it many times per second; folding it into `BUCLE_IO_INVALID`, the nearest
existing category, would have made the normal case indistinguishable from a
caller defect. The pair it must be told apart from is `BUCLE_NET_CLOSED`: both
are zero bytes at the platform - `recv` returning 0 is an orderly shutdown,
`recv` failing with `WSAEWOULDBLOCK` is "try again" - and an API that conflated
them either spins forever on a dead connection or drops a live one.

**Loopback is enforced by shape rather than by check.**
`bucle_rt_sock_bind_loopback` takes no address, so no entry point above it has an
argument that could name another interface, and there is no `INADDR_ANY` in the
block at all. `SO_REUSEADDR` is refused rather than merely unused: on Windows it
lets a second socket take over an address another socket is actively listening
on, and the lingering-`TIME_WAIT` problem it is usually reached for does not
arise on an ephemeral port.

**Two audits had to grow, and one had a latent defect this phase exposed.**
`check_runtime_fragments.py`'s `PLATFORM_LIBRARY` was a single string asserting
that every `ALLOWED_PLATFORM` name is a `kernel32` export; it is now a per-name
attribution, and check 6 asks each name of the library this repository says
answers it rather than of the union - a union would accept a kernel32-shaped
name that only `ws2_32` exports and silently move a symbol between two hosts
whose availability differs. A check went beside it: a platform library `jit.cpp`
does not name is one the JIT would have to find by itself.

`check_vocabulary_agreement.py` gained agreement 7, comparing a fragment's
claimed library against the sysroot staging list - the two hand-written
authorities this gate created, with the failure mode that lld would name a
missing library rather than the fragment that asked for it. Its `provides`
parser also had to be *fixed* rather than extended: it took the first string
literal in a registration as the fragment's name and all the rest as provided
symbols, which was exact while a registration held one vector and silently wrong
the moment one held two. `ws2_32` was read as an eleventh provided symbol and
both directions of check 6 failed for a defect that was the parser's.

**Files changed**

* `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` - the `loopback
  sockets` block: thirteen platform declarations, the `BUCLE_NET_*` vocabulary,
  the Winsock status codes, and fifteen `always_inline` doors.
* `src/compiler/backend/runtime/fragments/bucle_net_rt.c` - new; eleven entry
  points.
* `src/compiler/backend/runtime/bucle_abi.json` - the `net` domain and its
  eleven descriptions.
* `src/compiler/backend/runtime/runtime_fragment.cpp` - registration, and
  `runtimeModuleRequiredLibraries`.
* `include/bucle/compiler/backend/runtime/runtime_fragment.hpp` -
  `requiresLibraries` and that query.
* `CMakeLists.txt` - the fragment, the `bucle_runtime` dependency, and
  `libws2_32.a` in the sysroot staging list.
* `src/cli/cmd/compile_engine.cpp` - the runtime's host libraries reach
  `link_program`.
* `src/compiler/backend/llvm/jit.cpp` - `ws2_32.dll` named as a generator.
* `tests/runtime/check_loopback_socket.py` - new.
* `tests/runtime/check_runtime_fragments.py` - thirteen `ALLOWED_PLATFORM`
  names, per-name library attribution, the jit.cpp naming check, and check 9,
  the host-library query's only positive exercise.
* `tests/runtime/check_program_target.py` - check 4, the link recipe's
  composition: the sysroot's set exactly, plus exactly what a supplier asked
  for.
* `src/tools/bucle/commands/run_command.cpp` - `--check-runtime-fragments`
  reports each fragment's required libraries and the query's answer for the
  probe module.
* `tests/runtime/check_vocabulary_agreement.py` - agreement 7, and the
  positional `provides` parser.
* `tests/runtime/check_license_notices.py` - `libws2_32.a`, and a message that
  no longer claims every staged library is in every program.
* `NOTICE-COMPILED-PROGRAM.txt` - `libws2_32.a`, named as the one member a
  program links only if it uses it.
* `docs/references/phases/bucle-networking.md` - the four resolutions and the
  file record.

**Generated files regenerated**

* `bucle_rt_abi.h` and `bucle_rt_decls.hpp`, by the build's own
  `gen_runtime_abi.py` step, from the extended `bucle_abi.json`.
* The three language trees were regenerated before the first Dev build of the
  phase, per the stale-tree rule. No canonical language input changed, so
  nothing was submitted.

**Validated**

* `cmake --preset llvm-mingw-release-dev`, then
  `cmake --build --preset build-llvm-mingw-release-dev`: clean, no warnings.
* `check_loopback_socket.py --build dev`: all seven properties, first run.
  Negative-tested by binding `INADDR_ANY` instead of `127.0.0.1` - every other
  property still passed and the loopback-only property failed by name, which is
  what makes it evidence rather than decoration.
* `check_runtime_fragments.py` (dev): holds. 13 `ALLOWED_PLATFORM` names resolve
  from `ws2_32.dll`, 12 from `kernel32.dll`, every non-default platform library
  is named by `jit.cpp`, and `bucle_net_rt` is at the portable baseline and
  uncontracted.
* `check_vocabulary_agreement.py --build dev`: 7/7. 491 provided symbols across
  29 fragments, and the one claimed host library is staged.
* `check_license_notices.py`: 89/89.
* `check_program_target.py` (dev, whole corpus): both new assertions hold, the
  import tables hold, and no emitted object carries an EVEX-encoded instruction.
  Its pinned-mnemonic gate FAILS, and **that failure is pre-existing and not this
  phase's**: the STABLE tree, which contains none of this work, produces the
  identical failure with identical counts - `fldl` x92, `fstp` x16, `fstpl` x104,
  `fxch` x70, `movbeq` x14, `shrxl` x29, `vpcmpeqb` x58. See `Remaining risk`.
* `validate_agent_docs.py`, `git diff --check`.
* **The link-line half of DG-NET-C.** It is deliberately *not* covered by
  `check_loopback_socket.py`, whose driver is an ordinary C program carrying
  `-lws2_32` on its own command line with no fragment selection in play.

  It was first verified by temporarily attaching `requiresLibraries` to
  `buchar_rt`, which every BUCHAR program selects: `-lws2_32` appeared in the
  emitted link recipe, lld resolved it against the staged sysroot, the program
  linked and ran, and the entry disappeared again when the requirement was
  removed. That experiment is now a standing pair of checks - check 9 of
  `check_runtime_fragments.py` and check 4 of `check_program_target.py` - each
  negative-tested: neutering `runtimeModuleRequiredLibraries` to `return {}`
  fails the first by name, and disconnecting `--heaptrc-trace`'s kernel32 push
  fails the second by name. Both reverted.

**Remaining risk**

* *Windows only, deliberately.* Every platform-specific line is in the one block
  a port replaces, and no `#if` was added: a second branch this repository
  cannot build or test would be speculative infrastructure. A POSIX port
  replaces the thirteen declarations and their doors and writes no
  initialisation pair at all.
* *Untested by any program.* `provenance` is `source` and `coverage` is
  `untested` in the description, honestly: the eleven symbols are exercised by
  the new audit's driver rather than by emitted code, because no lowering names
  them yet. `BUCHAR/1-39` is what makes them `ir`.
* *The link-line path is covered at both ends, and not in the middle.* Nothing
  in the suite selects a fragment with a library requirement, so no real compile
  can exercise the chain end to end. Two checks cover it from the two sides
  instead. Check 9 of `check_runtime_fragments.py` asks the real
  `runtimeModuleRequiredLibraries` about the `--check-runtime-fragments` probe
  module - the one module anywhere that has linked every registered fragment -
  and requires its answer to equal the union of the registry's claims, which are
  read by different code. Check 4 of `check_program_target.py` reads the link
  recipe from the other end: a program that requires nothing carries the sysroot
  manifest's library set exactly, and `--heaptrc-trace` - the channel's other
  supplier - adds exactly one `-lkernel32` to the same program's recipe.

  What remains uncovered is the four-line call site between them:
  `finalize_program_runtime` asking the query and handing the answer to
  `link_program`. Removing that call fails no test today. It is covered by
  construction by the first program that requires a library, which is
  `BUCHAR/1-39`'s first compile case; that phase's specification carries the
  obligation explicitly.
* *`ws2_32.dll` is loaded by every `bucle run`.* One mapping of a system DLL the
  loader already has cached, and only in the compiler's process, never in a
  compiled program. The alternative was a conditional generator keyed on the
  program's runtime symbols, which is a runtime-domain question inside the JIT's
  setup and a second statement of the fragment registry.
* *`state` is described as `crt`.* Sockets touch the operating system rather than
  the C runtime, which no `stateClass` value names exactly; `crt` is the existing
  class for process state outside the materialized runtime, and
  `bucle_dynlib_close` took it for the same reason. Adding a `platform` class
  would have meant editing `runtime_abi.schema.json`, a contract change this
  phase had no other reason to make.
* *A partial send is the caller's to loop on.* `bucle_net_send` reports what
  moved and returns `BUCLE_NET_OK`; it does not loop internally, because looping
  until everything moved would be a blocking write inside a non-blocking
  mechanism. A language surface that forgets this truncates silently, so the
  surface phase owns a golden for it.
* *The blocking-mode door is exposed.* `bucle_net_set_non_blocking` exists so the
  mode is observable and therefore testable, and because a caller may have a
  reason to block on one socket. It is not a route back to DG-NET-B's option B2 -
  nothing in the fragment waits whatever mode a socket is in - but it is the one
  door through which a caller can build something that does.
* *A pre-existing, unrelated gate failure is left standing.*
  `check_program_target.py`'s pinned instruction vocabulary was recorded by
  `BUCLE/RUNTIME-14` on 2026-09-15, and thirty BUCHAR cases now emit seven
  mnemonics it does not contain - the `t1075`-`t1102` FDM family and six `text`
  cases. Every one of the seven is INSIDE `x86-64-v3`, so this is the gate
  reporting a codegen change for review, which is what it was built to do, and
  not a baseline violation: x87 (`fldl`, `fstp`, `fstpl`, `fxch`) is in the
  original x86-64 baseline, and `movbe`, BMI2's `shrx` and VEX `vpcmpeqb` are
  `v3` features.

  It is not this phase's to re-record. The stable tree reproduces it exactly, so
  it arrived with work that landed between the baseline's recording and this
  branch's base; re-recording here would absorb another phase's codegen change
  under this commit, which is precisely the reflex the check's own documentation
  warns against. Whoever owns those cases should read the diff and re-record
  deliberately.
* *`WSADATA` is a 512-byte opaque buffer rather than a layout.* `WSAStartup` is
  told nothing about the buffer's size, so the margin against the documented
  ~400 bytes is the protection rather than a check. Nothing reads a field of it.
