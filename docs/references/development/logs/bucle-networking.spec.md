<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/NETWORKING - loopback sockets as a runtime fragment

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: implemented.** DG-NET-A through DG-NET-D are resolved below, each
on its recommendation. S1 through S3 are complete; the language surface is a
later phase and nothing in any language reaches the fragment.

## What is asked

Give a compiled program the ability to accept a TCP connection on the loopback
interface and exchange bytes over it, as one BUCLE runtime fragment. Its first
caller is a BUCHAR program that serves its own computed numbers to a browser
while a solve proceeds, which is `BUCHAR/7-14`'s DG-7-14-A5 and the successor
phase that owns live plotting. Nothing in any language can reach it when this
phase lands, and that is correct - `BUCLE/DYNLOAD-1` shipped the same way.

## Why a fragment, and why BUCLE rather than BUCHAR

A socket is a platform entry point, and LA4 puts the target platform's own
entry points in `bucle_rt_platform.h` "always". It carries no language name: a
byte stream is not a BUCHAR idea. The split this phase inherits is the one the
file surface already demonstrates - `bucle_io_rt.c` is the neutral fragment,
`languages/buchar/lowering/src/buchar_runtime.cpp` is BUCHAR's caller, and
`buchar_sem.json` carries the builtin surface. This phase writes the first of
those three and none of the others.

## The precedent this phase is shaped by

`BUCLE/DYNLOAD-1` is the nearest comparable and the estimate below is anchored
to it. It touched seven files:

| File | What it gained |
| --- | --- |
| `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` | a new block: six platform declarations, constants, vocabulary, seven `always_inline` doors |
| `src/compiler/backend/runtime/fragments/bucle_dynlib_rt.c` | new; 266 lines; five entry points |
| `src/compiler/backend/runtime/bucle_abi.json` | the domain and its five descriptions |
| `src/compiler/backend/runtime/runtime_fragment.cpp` | registration |
| `CMakeLists.txt` | `bucle_add_runtime_fragment(...)` and the `bucle_runtime` dependency |
| `tests/runtime/check_runtime_fragments.py` | `ALLOWED_PLATFORM` |
| `tests/runtime/check_dynamic_loader.py` | new |

## Decision gates

### DG-NET-A - how much protocol lives in C

| Option | Note |
| --- | --- |
| **A1** sockets only; HTTP framing is BUCHAR string work | smallest C surface, and framing a request line is generic string handling with no platform in it - the kind of thing the repository keeps out of core by policy |
| **A2** sockets plus a minimal HTTP request parser and response writer in C | one caller writes less; but a text protocol in the runtime is logic no language can inspect or test through the harness |
| **A3** a whole embedded server in C, with routes | rejected on sight: it is an application inside the runtime |

Recommendation is **A1**. It also keeps the fragment's closure small, which
DG-RT-B's whole-cluster rule asks for: practically no program opens a socket,
so these symbols must not ride into one on another cluster's back.

**Resolved: A1.** `bucle_net_rt.c` parses no request line and composes no
response. Its eleven entry points move bytes and report a category, and the
thirteen platform names its closure reaches are exactly the Winsock calls behind
them. HTTP framing is the language surface's, where a harness can reach it.


### DG-NET-B - the blocking model

| Option | Note |
| --- | --- |
| **B1** non-blocking, polled by the caller once per iteration | needs no threads, which the runtime does not have; the solve keeps its own control flow; a served update costs whatever one accept-and-write costs |
| **B2** blocking accept | trivial to write and useless here - the solve would stop between steps waiting for a browser |
| **B3** a serving thread | needs a threading story the runtime has not got, and shared state between it and the solve |

Recommendation is **B1**, which is what makes the caller's loop
`step(); serve_poll();` and nothing more.

**Resolved: B1.** Every socket the fragment hands out is non-blocking before the
caller sees it: `bucle_net_listen` sets the mode *before* `listen`, so a listener
can never be accepting while still blocking, and `bucle_net_accept` sets it again
on the accepted socket rather than relying on Windows' inheritance rule, which a
port might not share.

`BUCLE_NET_WOULD_BLOCK` is therefore a category of its own rather than a member
of `BUCLE_IO_*`. Under B1 it is the ordinary answer to "is there a connection
waiting" and "has the peer sent anything", so a caller reads it many times per
second; folding it into `BUCLE_IO_INVALID`, the nearest existing category, would
have made the normal case indistinguishable from a caller defect.

The pair it must be told apart from is `BUCLE_NET_CLOSED`, and the two are the
reason property 4 of the check exists: both are zero bytes at the platform -
`recv` returning 0 is an orderly shutdown, `recv` failing with `WSAEWOULDBLOCK`
is "try again" - and an API that conflated them either spins forever on a dead
connection or drops a live one.


### DG-NET-C - the link line

Windows needs `ws2_32`, which is new: `BUCLE/DYNLOAD-1` reached `kernel32`,
already implicit. The question is whether the import joins every program's link
line or only a program that selected this fragment. Fragment selection is
already core and already per-program, so the second is consistent - but it means
fragment selection must now be able to contribute a link-line entry, which it
has not had to do before. This is the gate with a real mechanism behind it, and
it is why the phase sits in exclusion class B.

**Resolved: per program, and it was three sites rather than one.** The gate
named the link line; implementation found the requirement has to be satisfied in
three independent places, and the specification anticipated only the middle one.

**The sysroot did not carry the archive.** `CMakeLists.txt` stages nine import
libraries into the private target sysroot from a hand-written list, and
`libws2_32.a` was not among them - so under any option, including the rejected
"add it to `defaultLibs`", no program could have linked Winsock at all. The
archive is now staged, and deliberately *not* added to `defaultLibs`: staging is
what makes a link possible, and `defaultLibs` is what would make every program
name it.

**The link line.** `RuntimeFragment` gained `requiresLibraries`, and
`runtimeModuleRequiredLibraries` answers what a materialized runtime module
requires. It asks the module's own contents rather than recording what the link
did, which is `fragmentAlreadyLinked`'s own argument reused - a fragment arrives
whole, so its symbols carrying bodies *is* the record, and it cannot drift from
the module it describes, nor depend on `materializeBuiltinRuntime` linking three
times. `finalize_program_runtime` asks before `optimizeAndEmit`, because at
`-O 2` the optimizer may remove a body the program does not call, and hands the
answer to `link_program`. That reaches `linkObjects` through `extraDefaultLibs`,
the same channel `--heaptrc-trace` has used for `kernel32` since HEAPTRC's Tier B
landed: this phase added a *supplier* to an existing seam rather than a seam.

**The JIT, which the gate did not raise.** `kernel32` needed no `jit.cpp` line
because it is mapped into every Windows process before any BUCLE code runs and
only kernel32 exports its own entry points - so the process search reaches the
right module by construction. Neither half holds for `ws2_32`, and the failing
half is the one `BUCLE/RUNTIME-11` did not have to consider: the process search
cannot find a module that is not loaded, and whether `ws2_32.dll` is loaded into
the compiler is a property of the *compiler's* dependency graph rather than of
the program being run. `jit.cpp` therefore names it with a generator, which both
chooses the module and loads it.

Naming it unconditionally rather than on demand is deliberate. Inspecting a
program's runtime module for socket symbols first would put a runtime-domain
question inside the JIT's setup and would have to be kept in step with the
fragment registry by hand - the second statement of one fact this gate's
link-line half exists to avoid.

**What it cost the audits.** `PLATFORM_LIBRARY` in
`check_runtime_fragments.py` was a single string asserting that every
`ALLOWED_PLATFORM` name is a `kernel32` export. It is now a per-name attribution
plus the set derived from it, and check 6 asks each name of the library this
repository says answers it rather than of the union - a union would accept a
kernel32-shaped name that only `ws2_32` exports and silently move a symbol
between two hosts whose availability differs. A seventh check went beside it:
a platform library `jit.cpp` does not name is one the JIT would have to find by
itself.

`check_vocabulary_agreement.py` gained agreement 7, which compares a fragment's
claimed library against the sysroot staging list - the two hand-written
authorities this gate created. Its `provides` parser also had to be fixed rather
than extended: it took every string literal after the fragment's name as a
provided symbol, which was exact while a registration held one vector and
silently wrong the moment one held two.

**What was not chosen, and why it was close.** Adding `ws2_32` to `defaultLibs`
is one line, and its runtime cost is genuinely nil - an import library nothing
references contributes no import directory entry, so no numerical program would
have gained a DLL dependency. It was refused on the audit property rather than
on the cost: "which host libraries does this program require" stops being
answerable from the program, and the next fragment with a library requirement
inherits whichever answer is given here.


### DG-NET-D - how it is tested

A test that binds a fixed port is hostile to `--jobs auto` and fails on a
machine that happens to be using it. Bind port 0, read the ephemeral port back,
and connect to that. Binding `127.0.0.1` rather than `0.0.0.0` also keeps
Windows Firewall silent, which matters for `check_clean_machine.py`. Whether
the suite may contain a socket test at all on a clean machine is the gate; the
recommendation is yes, restricted to loopback and ephemeral ports.

**Loopback only.** The fragment binds `127.0.0.1` and offers no way to ask for
another interface. A numerical program should not become a network service on a
shared machine, and a door that is not there cannot be opened by accident.

**Resolved: yes, loopback and ephemeral.**
`tests/runtime/check_loopback_socket.py` links the fragment's own bitcode into a
C driver and runs it against a Python client in the checker's process, which is
`check_dynamic_loader.py`'s shape: the entry points are C, so they are exercised
as C, which is also how a language surface will reach them.

Seven properties. The driver's stdout drives the exchange - it prints the
ephemeral port it was given and then marks the two points where the client must
act - because three of the seven are about *when* something happens rather than
what is sent, and a marker is what makes those orderings deterministic instead
of timing-dependent.

Two are worth naming here because nothing else in the suite would notice them.
The **accept poll count** is what proves accept did not block: a blocking accept
returns on the first call having waited, so a count of zero with a client that
connects later is the regression, and a regression in the other direction hangs
rather than fails - which is why the driver runs under a timeout and a timeout is
reported as this property rather than as a flake. And **`WOULD_BLOCK` followed by
`CLOSED` on the same socket** is the distinction described under DG-NET-B.

The **loopback-only property is the one that cannot be argued from a successful
connection**, since a listener bound to `0.0.0.0` passes every other check here.
The client therefore also tries the same port on this machine's own LAN address,
which must be refused; on a machine with no non-loopback IPv4 address it reports
a skip rather than a pass. It was negative-tested by binding `INADDR_ANY`:
every other property still passed and this one failed by name.

The link-line half of DG-NET-C is *not* tested here, and the file says so. This
driver is an ordinary C program carrying `-lws2_32` on its own command line;
fragment selection is not in play. That half is covered from both ends instead,
because no program in the corpus can exercise it end to end:

- **check 9 of `check_runtime_fragments.py`** asks the real
  `runtimeModuleRequiredLibraries` about the `--check-runtime-fragments` probe
  module, which by construction has linked every registered fragment - the only
  module anywhere that can give the query a non-empty answer. The claims are
  read off the registry and the union off a materialized module, by different
  code, so their agreement means something. A query that lost the linkage test,
  the deduplication or the field fails it.
- **check 4 of `check_program_target.py`** reads the link recipe: a program that
  requires nothing carries the sysroot manifest's library set exactly - DG-NET-C's
  own property read from the program's end - and `--heaptrc-trace`, the channel's
  other supplier, adds exactly one `-lkernel32` to the same program's recipe.
  That is the only positive exercise of `extraDefaultLibs` available until a
  language names a socket symbol, and it closes a seam that had no test at all
  since HEAPTRC's Tier B.

Both were negative-tested: neutering the query to `return {}` fails the first by
name, and disconnecting `--heaptrc-trace`'s kernel32 push fails the second. What
neither reaches is the call site between them - `finalize_program_runtime` asking
the query and handing the answer to `link_program` - which the first program that
requires a library covers by construction.


## What it actually touched

Sixteen files against `DYNLOAD-1`'s seven. The four extra are all DG-NET-C's, and
they are the phase's finding rather than an overrun: `ws2_32` is the first host
library the runtime has needed that `kernel32` was not.

| File | What it gained |
| --- | --- |
| `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` | the `loopback sockets` block: thirteen platform declarations, the `BUCLE_NET_*` vocabulary, the Winsock status codes, and fifteen `always_inline` doors |
| `src/compiler/backend/runtime/fragments/bucle_net_rt.c` | new; eleven entry points |
| `src/compiler/backend/runtime/bucle_abi.json` | the `net` domain and its eleven descriptions |
| `src/compiler/backend/runtime/runtime_fragment.cpp` | registration, and `runtimeModuleRequiredLibraries` |
| `include/bucle/compiler/backend/runtime/runtime_fragment.hpp` | `requiresLibraries`, and that query |
| `CMakeLists.txt` | the fragment, the `bucle_runtime` dependency, and `libws2_32.a` in the sysroot staging list |
| `src/cli/cmd/compile_engine.cpp` | the runtime's host libraries reach `link_program` |
| `src/compiler/backend/llvm/jit.cpp` | `ws2_32.dll` named as a generator |
| `tests/runtime/check_runtime_fragments.py` | thirteen `ALLOWED_PLATFORM` names, per-name library attribution, the check that every non-default platform library is named by `jit.cpp`, and check 9 |
| `tests/runtime/check_program_target.py` | check 4, the link recipe's composition |
| `src/tools/bucle/commands/run_command.cpp` | the audit mode reports required libraries and the query's answer |
| `tests/runtime/check_vocabulary_agreement.py` | agreement 7, and a `provides` parser that reads vectors positionally |
| `tests/runtime/check_license_notices.py` | `libws2_32.a`, and a message that no longer says every staged library is in every program |
| `tests/runtime/check_loopback_socket.py` | new |
| `NOTICE-COMPILED-PROGRAM.txt` | `libws2_32.a`, named as the one member a program links only if it uses it |

## Effort, as estimated

**The fragment is roughly one and a half `DYNLOAD-1`s.** Ten to fourteen entry
points against its five - initialise, shutdown, listen, accept, receive, send,
close, set-non-blocking, and the error channel - which puts the C file at 350
to 450 lines against its 266, over a platform block of a dozen declarations and
their doors. The same seven files are touched, plus the link-line work
DG-NET-C decides. Three stages, below.

**The fragment is not where the cost is.** BUCHAR's *file* surface took the
`1-18A` through `1-18G` sub-phases to reach what the guide documents today. A
socket surface is smaller - one handle type, a status channel that already has
a shape to copy in `io_status`, and no record rows to parse - but it is a
language surface with semantic JSON, lowering, goldens and parity behind it,
and it should be estimated as its own phase rather than as this one's tail.
Anyone reading this estimate as "sockets in one phase" should read it as
"sockets in one phase, reachable from BUCHAR in the phase after it". That phase
is now specified as `BUCHAR/1-39`, and it is cheaper than this paragraph feared:
`TypeKind::Resource` already exists, so a `socket` handle type costs core
nothing and the file campaign's core edits are not repeated.

## Stages

- **S0 - decisions.** DG-NET-A through DG-NET-D.
- **S1 - the platform block.** `bucle_rt_platform.h` gains the sockets block and
  its `always_inline` doors, both platforms, with the Windows initialisation
  handled once.
- **S2 - the fragment.** `bucle_net_rt.c`, its `bucle_abi.json` domain,
  registration, and the CMake declaration including DG-NET-C's outcome.
- **S3 - the check.** `tests/runtime/check_loopback_socket.py` on an ephemeral
  port, plus `ALLOWED_PLATFORM` in `check_runtime_fragments.py`.

Excluded: outbound connections, DNS, TLS, IPv6 beyond what loopback needs,
datagrams, and any language surface.

## Validation

```powershell
cmake --build --preset build-llvm-mingw-release-dev
python tests/runtime/check_runtime_fragments.py --build dev
python tests/runtime/check_vocabulary_agreement.py --build dev
python tests/runtime/check_loopback_socket.py --build dev
python tests/harness/test.py run buchar compile --strategy parity --build dev
```

The full language suite is required because the fragment touches the link line
and fragment build wiring, which every program shares.
