<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-43 - the child-process surface

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: implemented.** DG-1-43-A, DG-1-43-B, DG-1-43-C and DG-1-43-E are
resolved below on their recommendations; DG-1-43-D is resolved AGAINST its
recommendation, and that reversal is the largest single decision in the phase.
The log is `docs/references/development/logs/buchar-1-43.md`. The fragment this
sits on is `BUCLE/SYSTEM`, whose specification is
`docs/references/phases/bucle-system.md` and whose log is
`docs/references/development/logs/bucle-system.md`.

**One thing outside this specification's scope changed before implementation
began: the surface was extended from BUCHAR to all three languages.** PASCALLI
writes `ExecuteProcess` and `CaptureProcess`, BUBAS writes `SHELL`, and that
widening is what decides DG-1-43-D below.

## What is asked

Make `BUCLE/SYSTEM`'s seven runtime symbols reachable from BUCHAR source. That
phase deliberately shipped a fragment no language can call, exactly as
`BUCLE/DYNLOAD-1` and `BUCLE/NETWORKING` did; this is the phase that gives it a
caller. `bucle-system.md` already states the surface it was written for:

```buchar
def run(path: string, args: list[string]) -> int: ... ::
def run_process(path: string, args: list[string]) -> process_results: ... ::
```

`run` lets the child inherit the parent's console, so its output appears as the
program's own, and answers the exit code. `run_process` captures what the child
wrote and answers a record carrying its output, its error output, and its exit
code.

Nothing about the process mechanism itself is in scope. The fragment is
written, audited and frozen: this phase adds no platform entry point, no
`bucle_proc_*` symbol, and no second way to start a program.

## What `BUCLE/SYSTEM` already provides

Seven symbols in `src/compiler/backend/runtime/fragments/bucle_proc_rt.c`,
described in `src/compiler/backend/runtime/bucle_abi.json` under domain `proc`:

| Symbol | What it does |
| --- | --- |
| `bucle_proc_run` | spawn with an inherited console, wait, report the exit code |
| `bucle_proc_capture` | spawn with both output directions captured, wait, hand back an opaque capture |
| `bucle_proc_capture_length` | the length of one captured stream |
| `bucle_proc_capture_bytes` | the bytes of one stream, **borrowed** until release |
| `bucle_proc_capture_release` | drop a capture and everything it holds |
| `bucle_proc_quote` | compose a path and arguments into one Windows command line |
| `bucle_proc_category_text` | the text of a `BUCLE_PROC_*` category |

Four resolutions constrain anything built on them, and all four are settled
rather than open:

* **DG-SYS-A** puts argument quoting in the runtime, so the surface passes a
  list and the fragment composes the command line once.
* **DG-SYS-C** makes a child that could not be STARTED a distinguished
  `BUCLE_PROC_*` category rather than a reserved exit code, because any value
  reserved here is one a real program can return. `BUCLE_PROC_CAPTURE` is the
  one non-zero category that still writes an exit code: the child ran, and only
  the text was lost.
* **DG-SYS-D** admits an executable path and no shell line, enforced by the
  shape of the platform door rather than by a check. %PATH% is not consulted.
  A caller wanting a shell writes `run("cmd.exe", ["/c", line])` visibly, in
  its own source.
* **DG-SYS-E** made capture an opaque handle with accessors and one release,
  and `bucle_proc_capture_bytes` hands back a pointer valid only until that
  release.

## The precedent, and the one place it does not reach

`BUCHAR/1-39` is the model: the same shape of phase, one fragment behind it,
and its specification enumerates what "a language surface" costs in this
repository - a handle type, a status channel, builtin declarations and their
diagnostics, lowering classified under LA2, goldens under P6, and a guide
section under LA7. Read `docs/references/phases/buchar-1-39.md` and its log
before starting; the log's write set is the closest estimate available of this
one's.

The place the precedent does not reach is the return value. A socket surface
hands back a handle because a socket is a thing a program holds across
statements. A finished child is not: by the time a caller can observe anything,
the process has exited, both temporary files are deleted and every
operating-system handle is closed. That difference is DG-1-43-A, and it decides
most of this phase's cost.

## Decision gates

### DG-1-43-A - whether the capture becomes a BUCHAR type

`docs/todo.md` has carried a standing assumption that it does: the capture
handle is an ordinary allocation with an explicit release rather than an ARC
object, so the language fragment that boxes it is what gives it a destructor -
the same shape `1-39` used for a socket descriptor. That is one answer, and
stating the surface as `run_process(...) -> process_results` is a different one.

| Option | Note |
| --- | --- |
| **A1** the capture never reaches BUCHAR | `buchar_proc_rt.c` calls `bucle_proc_capture`, copies both streams into BUCHAR heap strings, calls `bucle_proc_capture_release`, and returns the record. No new `TypeKind`, no ARC destructor, no ownership list to extend. Both streams are materialised whether or not the caller reads them. |
| **A2** an ARC-boxed capture handle, as `1-39` boxed a socket | a caller reads one stream and pays for one; the handle is a live resource with a destructor, which means a new interned type, the `isArcOwning` lists, and the class-K exposure `1-39` entered unplanned. It buys laziness over a child that has already exited and whose output is already fully in memory. |

**Resolved: A1.** The borrowed-pointer contract DG-SYS-E states is
exactly the shape that wants to be consumed immediately rather than held, and
A2 would hand a BUCHAR program a handle whose only remaining operations are two
reads of memory the runtime has already finished writing. A1 also keeps the
phase out of class K, which is the difference between `1-39`'s size and
something markedly smaller.

The cost to state honestly: under A1 a child that prints a gigabyte is a
gigabyte of BUCHAR string, with no way for a caller to decline it. If that is
unacceptable the answer is a bound on the capture, not A2.

Implementation confirmed the saving A1 was chosen for and added one the gate did
not name. There is no handle type, no ARC destructor, no `isArcOwning` entry and
no class-K exposure - and because the capture is consumed inside the call, there
is no member hook either, which is where `1-39` spent most of its semantic work.
BUBAS could not have had A2 at all: a numeric handle in a language with no
destructor would have leaked on every call that forgot to release it.

### DG-1-43-B - what `process_results` is

The first record to cross this boundary, which `bucle-system.md` flags and
`docs/todo.md` repeats. Check what `BUCLE/RECORD-CONSOLIDATION` intends for the
neutral record substrate before inventing a second convention; if that phase
has not landed, the gate is whether to wait for it or to build the record in
`buchar_proc_rt.c` the way BUCHAR builds any other record and accept the
retrofit.

Related and smaller: whether `process_results` carries a status field at all,
or whether status is DG-1-43-C's separate channel and the record holds only
output, error output and exit code.

**Resolved: build it in the language, and carry the status.**
`BUCLE/RECORD-CONSOLIDATION` has not landed, so there is nothing to wait for and
the retrofit is accepted. `process_results` is an ordinary interned
`TypeKind::Record` with four fields - `status`, `code`, `output`, `error` - and
PASCALLI's `TProcessResult` is the same four. It carries the status because the
variadic shape DG-1-43-D settled leaves no out-parameter position, so the return
value is the only channel a caller has.

**The four fields are read POSITIONALLY by core's lowering arm**, because core
must learn no BUCHAR or PASCALLI member name (LA1, W3). That is a hand-sync
obligation in both directions, and it is checked rather than trusted: the arm
verifies the four field KINDS before it writes anything, so a language that
interns them in another order lowers to nothing and fails at its first golden.

### DG-1-43-C - how a spawn failure reaches a BUCHAR program

`run(path, args) -> int` as spelled cannot answer this. DG-SYS-C deliberately
refused to fold "could not start" into the exit code, so a surface returning
only an `int` either loses the distinction the runtime went out of its way to
keep, or quietly reserves a value and breaks DG-SYS-C's own reasoning.

| Option | Note |
| --- | --- |
| **C1** a `proc_status` channel, as `1-39` gave sockets a `net_status` | one more status vocabulary and its agreement check; consistent with the file and socket surfaces, which a reader already knows |
| **C2** the status rides on `process_results`, and bare `run` gets a `ref` out-parameter or a second spelling | fewer vocabularies; asymmetric, and `run`'s simple case stops being simple |
| **C3** a failure to START is a located diagnostic that stops the program | no channel at all; wrong for a program whose whole purpose is to try an executable that may be absent |

**Resolved: C1**, with the vocabulary mirroring `BUCLE_PROC_*` one to one and
added to `tests/runtime/check_vocabulary_agreement.py`, which is what keeps the
two from drifting. BUCHAR spells it `proc_status` and PASCALLI `TProcStatus`, so
that audit now checks the same eight constants against two language tables and an
agreement names the file its table lives in.

**The bare `run` keeps its `int` and answers `-1` for a child that never ran**,
and that is stated as a LANGUAGE policy rather than as a reservation in the
runtime. DG-SYS-C's distinction is intact in the category; what this records is
that the int surface has nowhere to put it, which is why the record form exists
and why every guide says to use it when the difference matters. BUBAS has only
the int surface, so BUBAS cannot tell the two apart at all.

### DG-1-43-D - how `args: list[string]` reaches the fragment

`bucle_proc_run` and `bucle_proc_capture` take a count and an array of C
strings. A BUCHAR `list[string]` is an ARC collection of ARC strings, so
something must walk it into a `const char* const*` with the lifetimes right for
the duration of the call. The gate is where that walk lives - a helper in
`buchar_proc_rt.c`, or lowering that materialises the vector at the call site -
and whether an empty list, a list holding an empty string, and a string
containing a NUL are accepted, refused, or silently truncated.

**Recommendation:** the walk in `buchar_proc_rt.c`, and a NUL inside an
argument refused with a located diagnostic rather than truncated - a truncated
argument is a different argument, which is the reasoning `bucle_proc_quote`
already applies to a short buffer.

**Resolved AGAINST the recommendation: the surface is VARIADIC and there is no
collection to walk.** `run(path, arg, arg, ...)` takes its arguments as operands,
and core materialises the `const char* const*` on the stack from them.

The recommendation is right for a BUCHAR-only phase and wrong for this one. A
`list[string]`, a PASCALLI `array of string` and BUBAS's string arrays are three
different shapes; the third is parser-only and cannot be executed at all; and
walking each would mean a C fragment, an ABI domain, a CMake declaration and a
registration per language - class B three times, for one mechanism. A call's own
operands are already language strings, and `bucle_string_arc_data` - one of the
five shared adapters every language's string runtime implements - reaches their
bytes without core learning any layout. One Tier-B arm therefore serves all
three, and this phase writes no language runtime fragment and no build wiring at
all. It is `BUCLE/RUNTIME-10`'s model rather than `BUCHAR/1-39`'s.

What that costs is stated rather than hidden: **an argument vector cannot be
computed.** A caller that builds its arguments in a loop has no way to pass them.
A `list[string]` overload for BUCHAR alone remains available later and would cost
exactly the fragment this gate originally specified.

**The NUL refusal is not implemented, and it is unreachable rather than
skipped.** BUCHAR performs no escape processing in a string literal, so a literal
cannot carry a NUL, and a computed string's bytes are not knowable at compile
time. A check over literals alone would be a diagnostic no program could trigger.
The fragment receives a C string, a NUL ends it, and all three language guides
say so.

An empty argument list is accepted and passes `count = 0`. An empty STRING is an
ordinary argument and survives the round trip; the audit passes one.

### DG-1-43-E - how much this surface implies

What it must not grow into: no streaming (DG-SYS-B's temporary files answer
only "when the child is finished"), no asynchronous child, no process group, no
kill, no environment control, and no PATH search. The gate is only whether the
absence of a search needs a companion - a BUCHAR way to FIND an executable -
or whether a caller naming an absolute path is the whole contract.

**Resolved: no companion.** Locating an executable is a policy question with a
different answer per caller, and `BUCLE/DYNLOAD-1` already settled the same
question the same way for libraries: the caller decides which file and passes an
absolute path. Nothing in the three surfaces streams, runs a child in the
background, controls an environment, names a process group or can stop one.

## What this phase must not do

* Add a platform entry point, a `bucle_proc_*` symbol, or a second spawn path.
  The fragment is frozen.
* Admit a shell line, restore a PATH search, or add any argument that could ask
  for one. DG-SYS-D is enforced by shape, and this phase must not add a check
  that could later be relaxed.
* Put a language name into `include/bucle/`, `src/compiler/` or `src/gen/`
  (LA1). The BUCHAR-side materialisation belongs in
  `languages/buchar/runtime/buchar_proc_rt.c` and registers through
  `registerRuntimeFragment` beside the existing ones (LA4).
* Inherit the `assoc` and `dynarray` member-expression pair that class L
  carries. They have nothing to do with a child process; the standing rule is
  that a phase owes a home to what its own work uncovered and nothing to a
  defect it merely sits beside in one file.

## Effort

**Measured: smaller than `1-39` per language, and larger in total because it is
three languages.** The estimate below held for BUCHAR. What it could not predict
is that the variadic resolution removed the language runtime fragment as well as
the handle type, so the phase entered neither class B nor class K - and that
BUBAS's share is dominated by a grammar addition, which renumbered its terminals
and moved twenty expected-error goldens that print a raw token id.

The original estimate follows.

**Smaller than `1-39` if DG-1-43-A resolves to A1, and comparable if it does
not.** A1 removes the handle type, the ARC destructor, the ownership lists and
the class-K exposure, which were a substantial share of `1-39`'s surface. What
remains is two builtins, a status vocabulary, the argument walk, lowering, and
the goldens.

Expect the goldens to be the bulk of it either way, and note one thing the
socket phase did not have to solve: a case that starts a child must start
something that exists on the test machine and behaves identically on it. The
compiled test program itself is the obvious candidate, and
`tests/runtime/check_child_process.py` should be read for what `BUCLE/SYSTEM`
already found workable.

## Stages

- **S0 - decisions.** DG-1-43-A through DG-1-43-E.
- **S1 - the record and the status.** `process_results` per DG-1-43-B, the
  status vocabulary per DG-1-43-C, interned in `json_hooks.cpp` with its
  declarations in the hand-written `json_hooks.hpp`.
- **S2 - the builtin surface.** `buchar_sem.json`, hooks, arities, and a
  located diagnostic for every refusal - including DG-1-43-D's NUL rule. The
  names `run` and `run_process` are free, as `bucle-system.md` records.
- **S3 - the language fragment.** `languages/buchar/runtime/buchar_proc_rt.c`,
  its `buchar_abi.json` domain and `provides`, its `bucle_add_runtime_fragment`
  declaration, and its registration in `buchar_runtime.cpp`. Five hand-synced
  sites; `check_runtime_fragments.py` enforces four of them.
- **S4 - lowering.** Classified under LA2; Tier B if only runtime names vary,
  Tier C with LA5's three-site rule otherwise. Regenerate and submit.
- **S5 - cases and parity.** Hardcoded and dynamic under P6, including a child
  that cannot be started, a child that fails, a child that prints to both
  streams, and an argument needing quoting.
- **S6 - the guide.** Authored in the master and rendered, per LA7.

## Validation

```powershell
cmake --build --preset build-llvm-mingw-release-dev
python tests/harness/test.py run buchar compile --strategy parity --build dev
python tests/runtime/check_runtime_fragments.py
python tests/runtime/check_vocabulary_agreement.py --build dev
python tests/runtime/check_child_process.py --build dev
python tests/runtime/check_program_target.py --build dev
python tests/examples/check_examples.py --build dev
python tests/docs/validate_agent_docs.py
```

`check_vocabulary_agreement.py` is load-bearing here rather than routine: under
DG-1-43-C the BUCHAR status vocabulary restates `BUCLE_PROC_*`, and that check
is the only thing standing between the two and silent drift.

## What this unblocks

`examples/buchar/pde/11_fdm_evolution_served` asked for a `--launch-browser`
option in `BUCHAR/7-17C` and could not have one, because nothing in BUCHAR can
start a program. With this surface it is one call - the executable being
`cmd.exe` under its full path, with `/c`, `start`, an empty title and the URL
as its four arguments - and that invocation is also the smallest concrete
evidence the repository has that `args: list[string]` is load-bearing rather
than convenient: a surface taking a bare path and no argument vector would not
answer it.
