<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/SYSTEM - running another program

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: implemented.** DG-SYS-A through DG-SYS-D are resolved below, each
on its recommendation, and two gates implementation exposed - DG-SYS-E and
DG-SYS-F - are resolved with them. The log is
`docs/references/development/logs/bucle-system.md`.

## What is asked

Let a compiled program start another executable, wait for it, and learn how it
went. Two shapes are wanted, stated here as the BUCHAR surface they are meant
to become:

```buchar
def run(path: string, args: list[string]) -> int: ... ::
def run_process(path: string, args: list[string]) -> process_results: ... ::
```

`run` inherits the parent's console, so the child's output appears as the
program's own, and answers the exit code. `run_process` captures what the child
wrote and answers a record carrying its output, its error output, and its exit
code.

As with `BUCLE/NETWORKING`, this phase writes the neutral runtime fragment
only. Process creation is a platform entry point and belongs in
`bucle_rt_platform.h` under LA4; `run`, `run_process` and `process_results` are
a *language* surface and belong to a BUCHAR phase after this one. The name `run`
is free in `buchar_sem.json`, which today binds `open`, `exists` and `remove`
the same way.

## What makes this harder than it looks

Three things, each of which is a gate below.

**Windows has no `argv`.** `CreateProcessW` takes one command-line string, and
the child's C runtime parses it back into arguments by rules that are neither
obvious nor symmetric - a backslash before a quote is an escape, a backslash
elsewhere is not. A caller passing a list of arguments expects them to arrive
intact, which means the runtime quotes them, correctly, once.

**Capturing two streams can deadlock.** Read the child's standard output to
completion while it fills the error pipe, and the child blocks on a full pipe
buffer while the parent blocks on a read that will never finish. The usual
answers are two threads, overlapped I/O, or a polling loop - and the runtime has
no threads.

**A record crosses the runtime boundary.** `process_results` is the first
result of this shape, so the successor surface phase should check what
`BUCLE/RECORD-CONSOLIDATION` intends for the neutral record substrate before
inventing a second convention.

## Decision gates

### DG-SYS-A - what the caller passes

| Option | Note |
| --- | --- |
| **A1** a list of arguments, quoted by the runtime per the documented rules | the caller writes what it means; the quoting is written once, in the one place that can test it |
| **A2** one pre-built command-line string | trivial in the runtime, and moves a notoriously error-prone job onto every caller |

Recommendation is **A1**.

**Resolved: A1.** `bucle_proc_quote` composes the vector, and it is an
exported entry point rather than an internal helper for one reason: A1's
argument is that the quoting belongs where it can be TESTED, and a static
helper cannot be reached without starting a process.

Implementation found the oracle A1 assumed but did not name. The repository
already contains the inverse of these rules - `bucle_args_rt.c`'s
`scan_command_line` implements the UCRT's own parser, because reading a
program's own arguments needs it - so the composer is checked against a real
parser rather than a hand-written expectation. `check_child_process.py`
round-trips twelve adversarial arguments through a child that reports each
one twice: once from its own `argv`, which the operating system's parser
produced, and once from `bucle_args_get`. Both readings are asserted, and the
second is what makes the first meaningful - a quoter and a splitter written
by the same hand could agree with each other and with nothing else.

**The program name follows a different rule from every other token**, and
that is the finding worth carrying forward. The C runtime parses token 0 by
its own rule - it ends at the first separator outside quotes, quotes are
dropped, and backslashes are ALWAYS literal, because a Windows path cannot
contain a quote - so `quote_program` and `quote_argument` are two functions.
Escaping a path the way a later argument is escaped would double every
separator in it, and the child would see its own name as `C:\\Windows\\...`.
The other half of the same asymmetry is an argument ending in a run of
backslashes: unquoted it needs nothing, quoted its run must be doubled, or
the closing quote is escaped by the last of them and every remaining
argument is swallowed into that one. Both are negative-tested.

### DG-SYS-B - how output is captured

| Option | Note |
| --- | --- |
| **B1** redirect each stream to a temporary file; read both after the child exits | no deadlock is possible, no threads are needed, and it is the same code on both platforms; the cost is that nothing streams and a very long run holds its output on disk |
| **B2** a polling loop over the pipes | streams, and needs no threads; more platform-specific code, and the poll granularity is a tuning parameter nobody wants to own |
| **B3** merge the error stream into the output stream, one pipe | no deadlock and it streams; the caller loses the distinction, which is often the thing it wanted |

Recommendation is **B1** for `run_process`, whose contract is "answer when the
child is finished" and therefore does not need streaming at all. `run` needs
none of this: it inherits the parent's handles and there is nothing to capture.

**Resolved: B1.** Each direction is redirected to a temporary file the
platform names and creates atomically through `GetTempFileNameW`, and both
are read back after the child exits. The atomicity is the half of B1 worth
naming: two captures running at the same moment - or one harness under
`--jobs auto` - cannot be handed the same name, and no window exists in which
a name is known but the file is not yet taken, which a name composed from a
clock or a counter could not promise.

`run` inherits the console and redirects nothing, so it carries no temporary
file, no inherited handle and no capture at all. That is also the only way
the inheritance can be demonstrated: the audit reads the uncaptured child's
own line out of the DRIVER's stdout, because a mechanism that captured it
would look identical from outside.

B1's cost is real and is stated rather than worked around: nothing streams,
and a child's whole output is held in memory when the capture is read back.
The second is what makes the allocation rule below an exception rather than
the default - see DG-SYS-E.

### DG-SYS-C - what failure looks like

A child that cannot be started is not a child that failed. The repository has a
shape for this in `bucle_rt_status.h`'s structured result, and a precedent in
the `io_status` channel the file surface latches. The gate is whether a spawn
failure travels as a distinguished status or as a reserved exit code;
recommendation is the status, because an exit code is the child's to choose and
any reserved value can be produced by a real program.

**Resolved: the status.** `BUCLE_PROC_*` is an eight-value vocabulary in the
`child processes` block of `bucle_rt_platform.h`, stated the way `BUCLE_IO_*`
states errno, `BUCLE_DL_*` the loader and `BUCLE_NET_*` the sockets. It is NOT
`bucle_rt_status.h`'s structured result, and the reason is the one that
already separates the other three: that result is a category and a POSITION,
and a failed spawn has no position - what it has is a platform error number,
which every entry point here already returns through `os_error`.

**One category reports a child that RAN.** `BUCLE_PROC_CAPTURE` means the
spawn succeeded, the wait succeeded and the exit code is real, but the output
could not be read back. It exists because B1's capture is the one step that
can fail AFTER the child is finished, and folding it into a general platform
failure would have made "we never ran it" indistinguishable from "we ran it
and lost the text" - which is exactly the distinction this gate exists to
make at the other end. It is the only non-zero category that writes
`*exit_code`.

### DG-SYS-D - the shell

Whether a command may be a shell line - a pipeline, a redirect, a built-in - or
only an executable path. Recommendation is **only an executable path**: a shell
line is a second language with a second quoting regime, its behaviour differs
per platform, and a caller that genuinely wants one can name the shell as the
executable and pass the line as an argument, visibly.

**Resolved: only an executable path.** It is enforced by the SHAPE of the
platform door rather than by a check inside it, which is the same move
`BUCLE/NETWORKING` made for the loopback restriction and
`BUCLE/DYNLOAD-1` for library discovery. `bucle_rt_proc_spawn` always passes
the path as `lpApplicationName`, and that parameter's presence is precisely
what switches Windows' own search off: %PATH% is not consulted and neither is
the application directory. There is no argument anywhere in this mechanism
that could ask for a search, so there is no check that could later be
relaxed.

A caller that wants a shell writes `run("cmd.exe", ["/c", line])`, in its own
source, where a reader can see that a shell is involved.

### DG-SYS-E - how captured bytes leave the fragment

Exposed by implementation and not named above. The ABI has no neutral `free`:
`bucle_rt_free` is an `always_inline` door in `bucle_rt_platform.h`, not a
symbol, so a caller handed a heap pointer has nothing to release it with.
Capture must therefore state its ownership rather than inherit one.

| Option | Note |
| --- | --- |
| **E1** an opaque capture handle, with accessors and one release | acquire and release are one visible pair, as the loader's module handle is; the fragment's allocations never escape into a caller with no door to free them |
| **E2** two `(pointer, length)` pairs and a paired release | fewer entry points; an eight-parameter call, and two raw pointers whose only legal free is one specific symbol |
| **E3** hand back the two temporary paths and let the caller read them | the fragment then allocates nothing at all, matching the loader and the sockets exactly; cleanup becomes the caller's, and it only exists under B1 |

**Resolved: E1.** `bucle_proc_capture` hands back one opaque pointer;
`bucle_proc_capture_length` and `_bytes` read either stream from it and
`_capture_release` drops the whole thing. By the time a caller holds one the
child has exited, both temporary files are deleted and every
operating-system handle is closed, so the release is a free rather than a
teardown and a caller that forgets it leaks bytes rather than holding a
process open.

**The consequence is that this is the first of the three platform fragments
that ALLOCATES**, and the rule it follows is `BUCLE/RUNTIME-8`'s own
exception rather than its default. DG-RT-L sends an allocation with nowhere
to put a failure through a checked door that traps, and says in the same
breath that a caller which HAS a status channel keeps using it. Every
allocation here is on a path that has one, and the amounts are not a
runtime's own bookkeeping but a child's output, which can legitimately be
larger than the machine will serve. So `bucle_rt_alloc` is called directly,
its result is tested, and a refusal becomes `BUCLE_PROC_UNAVAILABLE`.
Trapping instead would turn "the child printed more than there is memory
for" into a dead program, which is what a status channel exists to prevent.
The fragment therefore does not include `bucle_rt_alloc.h`, and its closure
stays exactly seven symbols.

The borrowed-pointer half is stated where it is easiest to get wrong:
`bucle_proc_capture_bytes` returns a pointer valid until the release and no
longer, which is the contract `bucle_dynlib_symbol` already states for an
address resolved from a module.

### DG-SYS-F - one platform or two

Exposed by implementation. S1 below asks for "both platforms", and no
platform block in `bucle_rt_platform.h` is written that way.

| Option | Note |
| --- | --- |
| **F1** Windows only, as every block before it | the `dynamic libraries`, `clocks` and `loopback sockets` blocks each say "there is no #if here and none is wanted"; a port replaces the block |
| **F2** both branches behind `#if` | honours S1 as written, and the POSIX path is genuinely simpler; untestable, unbuildable and unreviewable in this repository |

**Resolved: F1, and S1's wording is superseded.** The whole build targets
`x86_64-w64-mingw32`, so an `#if` would put an unmeasured platform inside the
one file whose entire value is that a port rewrites it wholesale - and a
second branch nothing here can build or test is the speculative
infrastructure the change discipline forbids. A POSIX backend replaces the
eleven declarations, the three structures, the constants, the `BUCLE_PROC_*`
vocabulary and the doors over them; `bucle_proc_rt.c` is unchanged by such a
port, which is the property being protected.

## Effort

Comparable in size to `BUCLE/NETWORKING` and harder in detail. The entry-point
count is lower - spawn, wait, exit code, and the capture plumbing - but the
Windows and POSIX paths diverge more than sockets do, and the argument quoting
is the kind of code that is either exactly right or subtly wrong for years.
Expect a C file in the same 300 to 400 line band, a platform block of similar
size to the dynamic-library one, and the same seven-file footprint as
`DYNLOAD-1`.

**It must not share a wave with `BUCLE/NETWORKING`.** Both write
`bucle_rt_platform.h`, `bucle_abi.json`, `runtime_fragment.cpp` and
`CMakeLists.txt`, which is exclusion class B. Two phases in one wave must not
share a class.

**Measured after the fact: the estimate held on size and was wrong about
cost.** The fragment is in the predicted band and the platform block is a
little larger than the loader's. What did not hold is the class-B inheritance
the queue entry expected to pay: every platform entry point this phase
reaches is a kernel32 export, so there is no `requiresLibraries` claim, no
link-recipe line, no `jit.cpp` generator and no sysroot staging entry.
DG-NET-C's mechanism is inherited and deliberately not used, which puts this
phase back in the position the loader, the clocks and the command line were
in rather than the one the sockets are in. Class B is still the right
classification - it writes the build wiring - but the wave constraint it
carried is cheaper than the table assumed.

It did NOT enter class K. `BUCHAR/1-39` landed there unplanned and
`docs/todo.md` says a phase of this shape should be scheduled against it
until it proves otherwise; this one proves otherwise, because a neutral
fragment with no language surface reaches no `TypeKind` and no lowering
ownership list. The difference is that `1-39` was a SURFACE phase and this is
the mechanism under one.

## Stages

- **S0 - decisions.** DG-SYS-A through DG-SYS-D.
- **S1 - the platform block.** Process creation, wait, exit code, and handle
  redirection behind `always_inline` doors. "Both platforms" is superseded by
  DG-SYS-F; the block is Windows only, as every platform block before it is.
- **S2 - the fragment.** `bucle_proc_rt.c`, its `bucle_abi.json` domain,
  registration, CMake declaration, and the argument quoting with its own unit
  check.
- **S3 - the check.** `tests/runtime/check_child_process.py`, which builds its
  own child rather than running one from the build tree: the child is linked
  against `bucle_args_rt.bc` so it can report every argument twice, once from
  the operating system's `argv` and once from BUCLE's own splitter, which is
  what makes DG-SYS-A's round trip a test rather than an agreement. Eight
  properties, four of them negative-tested.

Excluded: the BUCHAR surface, asynchronous or streaming children, signals, job
objects, environment manipulation, and working-directory control beyond what
S1 needs.

## Validation

```powershell
cmake --build --preset build-llvm-mingw-release-dev
python tests/runtime/check_runtime_fragments.py --build dev
python tests/runtime/check_vocabulary_agreement.py --build dev
python tests/harness/test.py run buchar compile --strategy parity --build dev
```
