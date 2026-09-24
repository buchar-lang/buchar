<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-39 - the loopback socket surface

**Commit:** `d94db0ef` (2026-09-24)

`BUCLE/NETWORKING` shipped eleven `bucle_net_*` entry points no language could
call. This is their caller: two BUCHAR handle types, a status vocabulary of
eight, twenty-one members, one free function, and a runtime fragment that boxes
a descriptor. A program can now listen on `127.0.0.1`, take a connection
without waiting, move bytes and text over it, and be told which of the two
zero-byte answers it got.

DG-1-39-A through DG-1-39-E are resolved in
`docs/references/phases/buchar-1-39.md`, each on its recommendation. What
follows is what implementing them found.

**The specification's "no core edits, no C" was inherited rather than reasoned,
and the maintainer struck it before implementation.** It reached `1-39` by a
chain: `BUCHAR/7-14` was pure BUCHAR library work and its log recorded "no
compiler change" as a *fact about that phase*; `BUCLE/NETWORKING` repeated it
as a property; this phase's specification restated it as a prohibition and
built an LA1 argument on top of it. It is not reachable here, and the reason is
structural rather than a matter of effort. A constructor cannot be a method, so
`listen` costs one `BuiltinKind` enumerator in `builtin.hpp` and one arm in
`helpers.cpp` - the same arithmetic DG-1-18-A recorded, where nine free
functions cost nine enumerators and forty methods cost none. And core's
`TypeKind::Resource` is an ARC-managed `ptr(i8)` whose scope-exit release is
the whole reason a handle closes itself, while `bucle_net_*` hands out a bare
`uint64_t` and holds no state: something has to box it, and LA4 says that
something lives in the language.

**So the phase is three enumerator-sized core edits and one BUCHAR fragment,
and the rest is exactly what the specification predicted.** `TypeKind::Resource`
did its job: two handle types cost two rows of an array, as `1-18C` measured.

**DG-1-39-A paid for itself in diagnostics rather than in safety.** Two types
were chosen over one because the distinction is real in every socket program,
and the visible return is `t1115`: seven wrong-receiver calls, each a located
compile error naming the type that does have the member. With one `socket` type
every one of those lines would have compiled and failed at run time as
`net_invalid`, on a machine, under a peer.

**The runtime keeps one payload and two type ids, which is the honest shape of
that decision.** `listener` and `connection` differ in what the semantic pass
lets you call, and in nothing else: the same struct, the same accessors, two
`BucleArcTypeDesc` constants differing in their name. Duplicating the seventeen
accessors to match the surface would have stated one layout twice with nothing
keeping the two equal.

**The WSAStartup pairing is structural rather than remembered, and that is
DG-1-39-B's whole answer.** `DG-1-18-D` refused a process-wide "is Winsock
started" flag in the fragment, and this phase needed none either, because the
ARC graph already is one: every constructor takes exactly one initialisation
and every destructor drops exactly one, so the platform's refcount equals the
number of live boxes. It can therefore reach zero only after the last box's
destructor has closed the last socket - on the line above the cleanup call -
which is precisely the ordering a hand-written flag would have had to get
right. The one per-box bit, `started`, exists because a *failed* WSAStartup
must not be cleaned up; it is per-box state, not process-wide.

**The status rule needed one amendment to `bucle_file_status`'s, and the
amendment is why the vocabulary is its own (DG-1-39-C).** A file latches its
first failure and never lets a later success clear it. A socket does the same
for every category except `net_would_block`, which is transient: latching it
would make a box report `would_block` forever after its first empty poll. So OK
and WOULD_BLOCK overwrite each other and everything else latches. `net_closed`
latches with the failures although it is not one, deliberately - it is terminal.

**Two defects were found in core and language ARC ownership, both pre-existing,
both blocking, and both the same mistake made twice.** `BUCHAR/1-18A` added
`TypeKind::Resource` to `isArcOwning` and to the RELEASE side, and every list
of kinds that TAKES ownership was left as it was. So:

* *Assignment took no ownership.* `f = open(b, "write");` stored the pointer
  while the value was still a statement temporary, and the statement-boundary
  drain released exactly what the variable now named. The handle read back as
  whatever the freed payload happened to hold and every later call on it
  failed. `BUCHAR/1-22` found this identical defect in the hash set and the two
  sparse kinds and fixed those three; `Resource` was not in the list it
  extended.
* *Declaration from a borrowed lvalue took no ownership either.* `var alias:
  file = f;` stored the pointer without retaining, and the two names released
  one block at scope exit - an over-release `--heaptrc` reports, with a double
  close underneath it.

Neither is this phase's to have introduced, and both had to be fixed to finish
it: a socket poll loop is `c = l.accept();` and cannot be written any other way.
A resource is RETAINED rather than cloned on both paths, and that is the one
thing these arms do differently from the four beside them: there is no
meaningful copy of an open socket, so `a = b` means both names refer to one.
`t1114` covers both, through a socket and through a `file`.

**DG-NET-C's uncovered call site is closed by construction, and the failure mode
is sharper than expected.** `BUCLE/NETWORKING` left four lines -
`finalize_program_runtime` asking `runtimeModuleRequiredLibraries` and handing
the answer to `link_program` - covered by nothing, bracketed at both ends and
reachable by neither. The first socket program exercises it. Neutering the call
site to `*hostLibraries = {}` does not produce a program missing a flag: it
produces a program that **does not link at all**, because nothing else supplies
Winsock. `check_buchar_socket.py` names that case rather than leaving a reader
with lld's undefined-symbol list.

**A partial `send` is not observable on Windows, and the audit says so instead
of pretending.** The surface implements the contract - report what moved, let
the caller advance its offset - and the receive direction exercises it 256 times
over. The send direction cannot be made to: Winsock's non-blocking `send` was
measured all-or-nothing against the request. With the peer draining nothing,
single calls of 4, 8 and 64 MiB each moved everything; once the buffer was
genuinely full, 4000 consecutive calls moved zero; and after a bounded 64 KiB
drain, 4000 more still moved zero. The case `0 < sent < length` - which
`bucle_net_send`'s own description states, and which a POSIX `send` produces
readily - has no way to occur here. Three test designs were built and discarded
before this was measured rather than assumed.

**The compile harness cannot test a socket, and that is a property of the
fragment rather than a gap.** `BUCLE/NETWORKING` offers `listen` and `accept`
and no `connect`, so a BUCHAR program cannot be its own peer; the harness runs
one program with an optional stdin and no companion process. The split is
therefore by what needs a peer: everything reachable without one is a parity
golden, and `tests/runtime/check_buchar_socket.py` is the rest, driving a
compiled program from a Python client thread as `check_loopback_socket.py`
drives the C one. Its handshake is through files rather than stdout, because
BUCHAR has no flush and a pipe is block buffered - a marker printed by the
program would not arrive until it had finished waiting for the audit to act.
That has a side effect worth keeping: a regression in the `file` surface fails
the socket audit.

**Two audits grew, and one of them the right way rather than the easy way.**
`check_vocabulary_agreement.py` gained a fourth vocabulary, and it is the first
that is a STATUS rather than a mode - a misnumbered mode opens the wrong file
and is noticed, a misnumbered status reports a live connection as dead in a
branch taken thousands of times a second. It cost one table entry plus an
enumerator reader, because `BUCLE_NET_*` is an explicitly numbered enum where
the three before it are `#define`s; reading both spellings keeps the choice a
fragment author's rather than a condition of being audited.

`check_program_target.py`'s import table refused `ws2_32.dll` outright. The easy
fix was a fourth entry in `ALLOWED_SYSTEM_DLLS`, and it was refused for
DG-NET-C's own reason: that list is unconditional, so it would have said *any*
program may import Winsock - the widening the gate declined when it kept
`ws2_32` out of `defaultLibs`. The check now reads each program's own link
recipe and permits an import the recipe asked for, so an import that arrives
without one still fails. The corpus reports four programs importing `ws2_32.dll`
and 1011 that do not.

**Files changed**

* `include/bucle/compiler/sem/builtin.hpp` - `NetListen`, the surface's one
  enumerator.
* `src/compiler/sem/helpers.cpp` - its arm in `builtinKindFromPackage`.
* `src/compiler/lowering/ops/lower_ops.cpp` - the `Resource` assignment arm.
* `languages/buchar/runtime/buchar_net_rt.c` - new; seventeen entry points over
  one payload and two ARC type ids.
* `languages/buchar/runtime/buchar_abi.json` - the `net` domain, its seventeen
  descriptions, and four ARC globals.
* `languages/buchar/sem/buchar_sem.json` - `listen` -> `NetListen`, and the
  three new hooks in their passes.
* `languages/buchar/sem/src/json_hooks.cpp` - the two handle types, the
  `net_status` vocabulary, two member tables, three hooks, and the
  unused-result rule widened to the second status type.
* `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` - their
  declarations.
* `languages/buchar/lowering/src/lower_ops.cpp` - `buchar_lower_net_call`, the
  two member families, and the `Resource` declaration-init arm.
* `languages/buchar/lowering/src/buchar_runtime.cpp` - the fragment's
  registration and its `provides`.
* `CMakeLists.txt` - the fragment and its two dependency edges.
* `tests/runtime/check_buchar_socket.py` - new; six properties against a real
  peer.
* `tests/runtime/check_vocabulary_agreement.py` - the `net statuses`
  agreement, and an enumerator reader beside the `#define` one.
* `tests/runtime/check_program_target.py` - check 1 reads each program's link
  recipe; `--verbosity 1` on every case rather than only under `--lto`.
* `tests/buchar/cases/compile/t1111`-`t1117` - seven goldens.
* `tests/buchar/cases/frontend/guide/ai_198`-`ai_200`,
  `tests/buchar/cases/compile/guide_ai_201` - four guide cases.
* `docs/languages/buchar/authoring/language_ai_guide_master.md` - the
  `Listening on a socket` section.
* `docs/references/phases/buchar-1-39.md` - the five resolutions.

**Generated files regenerated**

* `buchar_rt_abi.h` and `buchar_rt_decls.hpp`, by the build's own
  `gen_runtime_abi.py` step, from the extended `buchar_abi.json`.
* The three language trees were regenerated before the first Dev build, per the
  stale-tree rule. `buchar_sem.json` changed, so BUCHAR was regenerated and
  submitted: 66 indexed files, of which `sem/src/package.cpp` and
  `sem/src/passes.cpp` carry the change. PASCALLI and BUBAS were byte-identical
  and nothing was submitted for them.
* `docs/languages/buchar/overview/language_ai_guide.md` and the three user
  guides, by `render_snippet_docs.py`.

**Validated**

* `cmake --preset llvm-mingw-release-dev`, then
  `cmake --build --preset build-llvm-mingw-release-dev`: clean, no warnings.
* `test.py run buchar compile --strategy parity`: **1191/1191**.
* `test.py run buchar frontend --strategy parity`: **194/194**.
* `test.py run pascalli compile --strategy parity`: **214/214**;
  `pascalli frontend`: 76/76; `bubas frontend`: 16/16; `bubas compile`: 19/19.
* `test.py idempotence --language buchar --build dev`: idempotent, and the 66
  indexed files match the stable tree.
* `check_buchar_socket.py --build dev`: all six properties, including a
  megabyte through a 4 KiB receive loop with the byte sums agreeing on both
  sides. **Negative-tested twice.** Neutering
  `finalize_program_runtime`'s `*hostLibraries` fails property 1 by name and
  the program stops linking; making `record` conflate `WOULD_BLOCK` with
  `CLOSED` fails the run outright. Both reverted, and the suite re-run after
  each.
* `check_vocabulary_agreement.py --build dev`: 8/8, 509 provided symbols across
  30 fragments. The new agreement was negative-tested by transposing
  `net_closed` and `net_in_use` in `kBucharNetStatusNames`, which failed by name
  and named both sides; reverted.
* `check_runtime_fragments.py` (dev): holds.
* `check_loopback_socket.py --build dev`: all seven properties still hold.
* `check_license_notices.py`: 89/89.
* `check_program_target.py` (dev, 1431 cases, 1015 programs): the import table,
  both link-recipe assertions and the EVEX gate hold. Its pinned-mnemonic gate
  FAILS; see `Remaining risk`.
* `validate_agent_docs.py`, `git diff --check`.

**Remaining risk**

* *A short positive `send` is untested, because this platform does not produce
  one.* Measured rather than assumed - see above. The branch is implemented and
  the offset loop that consumes it is exercised in both directions; what is
  untested is a kernel behaviour Windows does not exhibit. A POSIX port makes it
  reachable, and the audit's property 5 already has the shape to assert it.
* *The pinned-mnemonic gate fails, and eight mnemonics are two phases' work.*
  Seven - `fldl` x92, `fstp` x16, `fstpl` x104, `fxch` x70, `movbeq` x14,
  `shrxl` x29, `vpcmpeqb` x58 - are pre-existing with identical counts, recorded
  in `bucle-networking.md`, which reproduced them on the Stable tree and
  declined to re-record. The eighth, `rolw` x4, IS this phase's: it is
  `__builtin_bswap16` in `bucle_rt_sock_bind_loopback`'s port conversion,
  emitted inside `bucle_net_listen` in the four socket programs'
  `program_runtime.obj`. `rol` is base x86-64 and inside the pinned baseline, so
  this is the gate reporting a codegen addition for review, which is what it is
  for. **It is deliberately not re-recorded here**, because `--write-baseline`
  would absorb the other phase's seven under this commit - the reflex that
  phase's log warns against. The maintainer should re-record once, deliberately,
  with both attributions in hand.
* *Windows only, by inheritance.* Every platform line is in
  `bucle_rt_platform.h`'s one block; nothing in this phase is conditional. A
  POSIX port replaces that block and this surface follows unchanged.
* *One ARC box per empty poll.* `l.accept()` allocates a box whether or not a
  connection arrived, so a tight poll loop performs one allocation and one free
  per iteration. It is ~32 bytes through the program's own allocator, and
  `t1112` holds the heap balanced across 21 rounds. The alternative - filling a
  caller-supplied `ref connection` - would have made the empty answer and the
  real one two different shapes of value, which is the distinction the surface
  exists to erase.
* *Two class-L defects were NOT taken on.* `docs/todo.md` hands "whoever is the
  active member of class L" two open member-expression lowering faults, in
  `assoc` and `dynarray`, and says in the same breath that handing them to a
  surface phase would roughly double its scope for reasons of file adjacency
  alone. They are untouched and still open; the todo entry is rewritten to stop
  naming a landed phase.
* *This phase is class K after all.* The class table lists core
  `lower_ops.cpp` as class K with no active members, and the specification
  expected `1-39` to be H+L. The ARC ownership repair put it in K as well. No
  lasting constraint follows - the phase is landing - but a wave scheduled on
  the old assumption would have been wrong, and the two defects it repaired are
  the reason.
* *`net_status` and `io_status` are two closed vocabularies a program may hold
  at once.* A socket program that also writes files has both in scope, and
  nothing stops it comparing a `net_status` with an `io_status`: they are
  distinct interned enums, so the comparison is a type error, but the NAMES are
  close enough (`net_closed` / `io_closed`, `net_invalid` / `io_invalid`) that a
  reader may misattribute one in a diagnostic. No case covers that confusion
  because there is nothing yet to assert about it.
