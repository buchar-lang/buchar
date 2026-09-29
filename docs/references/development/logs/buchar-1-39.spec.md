<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-39 - the loopback socket surface

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: implemented.** DG-1-39-A through DG-1-39-E are resolved below, each on its recommendation. The log is
`docs/references/development/logs/buchar-1-39.md`.

## What is asked

Make `BUCLE/NETWORKING`'s eleven runtime symbols reachable from BUCHAR source.
That phase deliberately shipped a fragment no language can call, exactly as
`BUCLE/DYNLOAD-1` did; this is the phase that gives it a caller.

"A language surface" means something specific and enumerable in this
repository, and the enumeration is the point of this document. It is the set of
canonical edits that turns a C symbol nothing emits into a BUCHAR spelling a
program can write, a harness can test and a guide can document:

1. a **handle type** a program can hold;
2. a **status channel** a program can branch on;
3. **builtin declarations** in `buchar_sem.json` and its hooks - names,
   signatures, arities, diagnostics;
4. **lowering** that emits calls to `bucle_net_*`, classified under LA2;
5. **goldens and parity**, hardcoded and dynamic, under P6;
6. a **guide** section built from active harness cases, under LA7.

Nothing about the socket mechanism itself is in scope. The fragment is written,
audited and frozen; this phase adds no platform entry point and no `bucle_net_*`
symbol.

**CORRECTED BEFORE IMPLEMENTATION.** This document originally said "no C" and,
below, "no core edits", and the maintainer struck both as inherited rather than
reasoned. The chain is traceable: `BUCHAR/7-14` was pure BUCHAR library work and
its log recorded "no compiler change" as a fact about that phase;
`BUCLE/NETWORKING` repeated it; this document restated it as a prohibition and
built an LA1 argument on it. Neither is reachable here, for reasons that are
structural rather than matters of effort - see the two notes below.

## What `BUCLE/NETWORKING` already provides

Eleven entry points, described in `src/compiler/backend/runtime/bucle_abi.json`
under the `net` domain and defined in `bucle_net_rt.c`:

| Symbol | Shape |
| --- | --- |
| `bucle_net_invalid_socket` | `() -> u64` - the sentinel, so no caller restates it |
| `bucle_net_init` / `bucle_net_cleanup` | `(buf:u32) -> i32` - paired, refcounted by the platform |
| `bucle_net_listen` | `(i32 port, i32 backlog, buf:u64, buf:i32, buf:u32) -> i32` |
| `bucle_net_accept` | `(u64 listener, buf:u64, buf:u32) -> i32` |
| `bucle_net_receive` | `(u64, buf:u8, i64 capacity, buf:i64, buf:u32) -> i32` |
| `bucle_net_send` | `(u64, buf:const u8, i64 length, buf:i64, buf:u32) -> i32` |
| `bucle_net_shutdown_send` | `(u64, buf:u32) -> i32` |
| `bucle_net_close` | `(u64, buf:u32) -> i32` |
| `bucle_net_set_non_blocking` | `(u64, i32, buf:u32) -> i32` |
| `bucle_net_category_text` | `(i32) -> cstr` |

Every one returns a `BUCLE_NET_*` category and reports the platform's own code
through an `os_error` out-parameter. Every socket it hands out is already
non-blocking. It binds `127.0.0.1` and has no argument that could name another
interface.

**It also carries a link-line requirement, and this phase is what finally
exercises it.** `DG-NET-C` made fragment selection contribute `-lws2_32` to the
link line of a program that selects the socket fragment, and no such program
exists yet. Two checks cover the ends of that chain - check 9 of
`check_runtime_fragments.py` and check 4 of `check_program_target.py` - and the
call site between them, `finalize_program_runtime` asking the query and handing
the answer to `link_program`, is covered by nothing. **The first compile case
this phase adds covers it by construction**, and the phase should confirm that
rather than assume it: build one socket program and read `-lws2_32` out of its
`--verbosity 1` link recipe.

## The precedent, and why it is cheaper than it looks

BUCHAR's **file** surface is the direct precedent, and `BUCLE/NETWORKING`'s own
specification warned that it took `1-18A` through `1-18G` to reach what the
guide documents today. That warning is about scope, and it stands. But a large
part of `1-18A`'s cost was **inventing the resource machinery**, not using it,
and this phase inherits all of it.

`1-18A` changed core: `include/bucle/compiler/sem/type.hpp`,
`include/bucle/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp`,
`printer.cpp` and core `src/compiler/lowering/ops/lower_ops.cpp`. **This phase
should change none of them**, and if it finds itself doing so that is evidence
of an LA1 breach rather than of necessary work. The reason is written into
`TypeKind::Resource`'s own design note:

> The DESCRIPTOR NAME LIVES IN `Type::name`, and that is the whole of what
> distinguishes one resource from another: `file` and a future `binwriter` are
> both Resource and are equal only to themselves [...] Core therefore learns one
> kind instead of five library types, and it holds NO I/O policy - not a type
> name, not a mode, not a runtime symbol.

So a `socket` handle type is one call to `buchar_ensure_resource_type(sem,
"socket")`, interned in `json_hooks.cpp` exactly as `file`, `binwriter` and
`binreader` are. `1-18C` measured that cost when it added two handle types at
once and recorded it: "the whole cost of two more handle types is this array."

Resource handles are ARC-owning and released at scope exit, with per-type
cleanup carried by `BucleArcTypeDesc::destructor` - which is what closes a file
the program forgot to close, and is the mechanism DG-1-39-B has to decide about
for a socket.

## Decision gates

### DG-1-39-A - one handle type or two

`file` is one type for a thing that is open. A socket is arguably two: a
**listener**, on which only `accept` and `close` are meaningful, and a
**connection**, on which only the transfer calls are. The runtime does not
distinguish them - both are a `u64` - so this is purely a language question.

| Option | Note |
| --- | --- |
| **A1** one `socket` type | one interning call, and `accept` on a connection is a run-time category rather than a compile-time error |
| **A2** `listener` and `connection` | two interning calls, and the distinction the program actually has becomes a type error the semantic pass can locate; `1-18C` shows two handle types cost almost nothing |
| **A3** one type with a mode field | rejected on sight: it is A1 with a hand-rolled tag and A2's diagnostics unavailable |

The gate matters because it is not reversible cheaply: it is in every signature
and every golden.

**Resolved: A2.** `listener` and `connection` are two interned `Resource` types
with two member tables. The cost was the two array rows `1-18C` predicted, and
the return is visible in `t1115_socket_wrong_receiver`: seven wrong-receiver
calls, each a located compile error that names the type which does have the
member. Under A1 every one of those lines would have compiled and failed at run
time as `net_invalid`, on a machine, under a peer.

The runtime does NOT mirror the split. One payload, one set of accessors, and
two `BucleArcTypeDesc` constants differing in their name alone - because the
distinction is about what the semantic pass permits and about nothing the
runtime can see. Duplicating seventeen accessors to match the surface would have
stated one layout twice with nothing keeping the two equal.

### DG-1-39-B - what closing means, and what the destructor does

A `file` handle closes itself at scope exit through the ARC destructor. A
socket has two complications a file does not.

First, `bucle_net_init`/`bucle_net_cleanup` are a **paired, process-wide**
refcount held by the platform, and the fragment deliberately keeps no flag of
its own (DG-1-18-D). Something must pair them. Whether that is the language
surface implicitly, a program-visible call, or a lifetime tied to the first and
last live handle is this gate.

Second, a listener and its accepted connections are independent handles whose
lifetimes overlap, and cleaning up Winsock while any of them is open invalidates
all of them.

**Resolved: the ARC graph is the count.** Every constructor in
`buchar_net_rt.c` takes exactly one `bucle_net_init` and every destructor drops
exactly one, so the platform's refcount equals the number of live boxes. It can
therefore reach zero only after the last box's destructor has closed the last
socket, on the line above the cleanup call - which is precisely the ordering a
hand-written flag would have had to get right, obtained by construction instead.
DG-1-18-D's refusal of process-wide mutable state is satisfied rather than
worked around: the only per-box bit, `started`, records whether THIS box's
initialisation succeeded, because a failed WSAStartup must not be cleaned up.

Closing explicitly does NOT drop the initialisation: it belongs to the box, not
to the socket, so an explicit `close()` and a scope-exit release reach the same
refcount by the same route.

**This gate also exposed two pre-existing ownership defects that had to be fixed
to satisfy it**, both from one mistake made twice: `BUCHAR/1-18A` added
`TypeKind::Resource` to `isArcOwning` and to the release side, and every list of
kinds that TAKES ownership was left alone. Assignment (`c = l.accept();`) stored
without taking ownership and the statement drain freed what the variable named;
declaration from a borrowed lvalue (`var alias: file = f;`) stored without
retaining and the two names released one block. Both are repaired, a resource is
retained rather than cloned on both paths, and `t1114` covers them through a
socket and through a `file`.

### DG-1-39-C - how the status channel is spelled

`BUCLE_NET_*` is a closed eight-member vocabulary and is deliberately *not*
`BUCLE_IO_*`, because `BUCLE_NET_WOULD_BLOCK` is the ordinary answer rather than
a failure - see `BUCLE/NETWORKING`'s DG-NET-B resolution.

| Option | Note |
| --- | --- |
| **C1** a `net_status` enum, interned as `io_status` is | one more `createEnumType` call, and the vocabulary stays closed and its own; a caller writes `net_would_block` and means it |
| **C2** reuse `io_status` | no new type, but `WOULD_BLOCK` has no member there and adding one widens a vocabulary five other surfaces share |
| **C3** an integer | rejected: it is the thing `io_status` exists instead of |

The unused-result rule `buchar_is_io_status` keys on is worth reading before
choosing: a status a program ignores is how a socket loop silently drops
connections.

**Resolved: C1.** `net_status` is interned exactly as `io_status` is, with the
eight `BUCLE_NET_*` members in ordinal order. The unused-result rule keys on the
two interned identities rather than on anything looser, so a user's own
enumeration is untouched.

The transfers are deliberately OUTSIDE the rule. `receive` and `send` answer a
count, so a program that ignores one has ignored a number rather than a failure,
and the failure it might have missed is on `status`, which its loop condition
reads anyway. Widening the rule to counts would have made the commonest correct
line in the surface a diagnostic. `t1117` records exactly which calls the rule
fires on.

The hand-agreed correspondence between BUCHAR's words and BUCLE's ordinals is
audited: agreement 4 of `check_vocabulary_agreement.py`, the first of its
vocabularies that is a status rather than a mode.

### DG-1-39-D - what `receive` and `send` take and give

The runtime moves raw bytes with an explicit capacity and reports how many
moved. BUCHAR has `string`, `dynarray[uint8, n]` and views. A partial send is
*success* and the caller must loop; that contract has to survive into whatever
spelling is chosen, or the surface will truncate silently.

Note the live hazard recorded in `1-18A`'s own remaining risk: `BUCHAR/1-23`
is open, and `dynarray[uint8, n]` element reads load four bytes rather than
one, so a program that inspects `buf[i]` gets the wrong answer through no fault
of the I/O path. A byte-buffer surface designed now inherits that.

**That hazard is closed.** `BUCHAR/1-23` landed in `786a93aa`, so `buf[i]`
reads one byte. `check_buchar_socket.py` sums a megabyte element by element and
compares against the sender, which would not be writable otherwise.

**Resolved: D2, bytes and text.** `c.receive(ref buf)` and
`c.send(buf, offset, length)` over `dynarray[uint8, n]`, mirroring
`readbytes`/`writebytes`; plus `c.receivetext(capacity) -> string` and
`c.sendtext(text, offset)`. Both directions answer a COUNT, because zero bytes
is the answer to both "nothing yet" and "the peer is done" and only `status`
separates them.

The text pair is not a framing layer - it is two member rows - and without it
the surface is unusable by its own caller: BUCHAR has no conversion from a
string to a byte buffer at all, so `7-15` would have to assemble an HTTP
response a character at a time.

`send` takes an explicit offset rather than a slice because a BUCHAR view
carries a COMPILE-TIME extent (`view[uint8, 2]`), so "the rest of this buffer"
has no spelling in the language and a partial-send loop cannot be written with
one.

### DG-1-39-E - how much of a server the surface implies

`DG-NET-A` kept HTTP out of the runtime and said framing "belongs above this
line, in whichever language acquires the surface". `BUCHAR/7-15` says the same
from the other side: "The HTTP framing itself is string work and belongs here
rather than in the fragment."

Both point at BUCHAR. Neither says whether it is **this** phase or `7-15`.

| Option | Note |
| --- | --- |
| **E1** sockets only; `7-15` writes the HTTP | the clean layering, and it leaves `7-15` holding a request parser as well as a plot player |
| **E2** sockets plus a minimal request/response helper in the BUCHAR standard library | framing is string work and the stdlib is where BUCHAR string work lives; `io.plot.svg` is the precedent for a library-level module with no compiler change |
| **E3** a `serve` builtin | rejected: it is DG-NET-A's A3 one layer up |

E2 is worth weighing rather than dismissing: a helper in the standard library is
not a compiler surface, costs no semantic JSON, and is testable by the same
harness - but it is scope this phase's title does not promise.

**Resolved: E1.** Sockets only. Nothing here parses a request line or composes a
response, and `BUCHAR/7-15` owns the framing - which is string work, and which
now has a surface to sit on. E2 remains available to `7-15` on its own merits:
`io.plot.svg` is the precedent for a library-level module with no compiler
change, and nothing in this phase forecloses it.

## What this phase must not do

- **Minimal core edits, and each one accounted for.** `TypeKind::Resource` does
  make a second resource TYPE cost core nothing, and that held. What it does not
  cover is a free function: a constructor cannot be a method, so `listen` costs
  one `BuiltinKind` enumerator and one arm in `builtinKindFromPackage`, which is
  DG-1-18-A's own arithmetic (nine free functions cost nine enumerators; forty
  methods cost none). The third core edit was not foreseen and is a repair
  rather than a feature - see the note below.
- **No new `bucle_net_*` symbol and no platform entry point.** The fragment is
  frozen. A surface that needs a twelfth entry point has found a gap in
  `BUCLE/NETWORKING` and should say so rather than add one here. A BUCHAR
  fragment of its own is a different thing and is required: core's
  `TypeKind::Resource` is an ARC-managed `ptr(i8)` whose scope-exit release is
  what closes a forgotten handle, while `bucle_net_*` hands out a bare
  `uint64_t` and holds no state. Something must box it, and LA4 puts that in the
  language.
- **No outbound connection, no DNS, no TLS, no IPv6, no datagrams.** The
  fragment offers none, and the phase excludes them by inheritance.
- **No permanent parity skip.** P6: a correctly implemented op gets none.

## Effort

**Smaller than `1-18A` through `1-18G`, and larger than one sitting.** The file
campaign was seven sub-phases because it invented the resource machinery, the
`.bud` container, the text substrate and the general walk. This phase inherits
the machinery and adds no format.

Against that, a socket surface has something the file surface did not: a
**caller-driven loop** whose correctness is about timing rather than content.
`WOULD_BLOCK` versus `CLOSED`, a partial send, and an accept that must not
block are the three contracts most likely to be got wrong, and each needs a
golden that would fail if they were conflated - which
`tests/runtime/check_loopback_socket.py` already demonstrates is possible to
write, and is worth reading before designing the cases.

Expect the goldens to be the bulk of it.

## Stages

- **S0 - decisions.** DG-1-39-A through DG-1-39-E.
- **S1 - types and status.** The handle type(s) interned in `json_hooks.cpp`,
  the status vocabulary, and the ARC destructor policy DG-1-39-B settles.
- **S2 - the builtin surface.** `buchar_sem.json`, its hooks, arities and
  located diagnostics for every refusal the runtime can report.
- **S3 - lowering.** Classified under LA2; Tier B if only runtime names vary,
  Tier C with the three-site rule of LA5 if BUCHAR logic is involved.
  Regenerate and submit.
- **S4 - cases and parity.** Hardcoded and dynamic, including the three timing
  contracts above. **One of these is the first program that requires a host
  library**, so confirm `-lws2_32` reaches its link recipe.
- **S5 - the guide.** Authored in the master and rendered, per LA7.

## Validation

```powershell
cmake --build --preset build-llvm-mingw-release-dev
python tests/harness/test.py run buchar compile --strategy parity --build dev
python tests/runtime/check_runtime_fragments.py
python tests/runtime/check_vocabulary_agreement.py --build dev
python tests/runtime/check_loopback_socket.py --build dev
python tests/runtime/check_buchar_socket.py --build dev
python tests/runtime/check_program_target.py --build dev
python tests/docs/validate_agent_docs.py
```

`check_program_target.py` is in the list because this phase is the first to put
a second entry on a program's link line, and check 4 there is what reads it.
Note that its pinned-mnemonic gate currently fails for reasons predating
`BUCLE/NETWORKING` - see that phase's log - so read its failure list rather than
re-recording the baseline reflexively.
