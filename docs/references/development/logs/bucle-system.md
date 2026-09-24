<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/SYSTEM - running another program

**Commit:** `6e61ae4e` (2026-09-24)

A compiled program could not start another one. This is the mechanism: eleven
kernel32 doors in a new `child processes` block, seven entry points over them in
`bucle_proc_rt.c`, and an audit that runs a real child and asks it what it was
given. A program can now run an executable with its own console and learn the
exit code, or run one with both output directions captured and be handed
everything it wrote.

DG-SYS-A through DG-SYS-D are resolved in
`docs/references/phases/bucle-system.md`, each on its recommendation; DG-SYS-E
and DG-SYS-F are new, raised before implementation and resolved with them. What
follows is what implementing them found.

**The hard part was the part the specification said it would be, and the
repository already contained the answer to it.** `BUCLE/CMDLN-ARGS-1` wrote
`scan_command_line` in `bucle_args_rt.c`, which implements the UCRT's own
command-line parser, because reading a program's arguments needs one. This phase
needs its exact inverse. That is not a coincidence to note in passing - it is
the difference between a quoter checked against a hand-written expectation and
one checked against a parser, and `check_child_process.py` is built on it: the
child it starts is linked against `bucle_args_rt.bc` and reports every argument
TWICE, once from its own `argv` and once from `bucle_args_get`. Both readings
are asserted. The second is what makes the first worth having, because a quoter
and a splitter written by one hand could agree with each other and with nothing
else, and the first is what makes the second worth having, because BUCLE's
parser agreeing with BUCLE's quoter proves only that they match.

**The program name follows a different rule from every other token, and that is
the defect this code exists to not have.** The C runtime parses token 0 by its
own rule - it ends at the first separator outside quotes, quotes are dropped,
and backslashes are ALWAYS literal, because a Windows path cannot contain a
quote and so has nothing to escape. Every later argument follows the general
rule, where a run of backslashes is doubled before a quote and before the
closing quote and left alone everywhere else. So `quote_program` and
`quote_argument` are two functions rather than one with a flag: escaping a path
the way an argument is escaped doubles every separator in it, and the child
sees its own name as `C:\\Windows\\...`.

The other half of the same asymmetry is an argument that ends in backslashes.
Unquoted it needs nothing. Quoted, its run must be doubled, or the closing quote
is escaped by the last of them, the parser reads it as literal, and every
remaining argument is swallowed into that one. Both are in the twelve the audit
round-trips, and neutering the doubling fails the audit by name through both
parsers independently.

**DG-SYS-B chose files over pipes, and the reason is stronger than "no
deadlock".** Two pipes deadlock unless something drains both, and the three
usual answers - two threads, overlapped I/O, a polling loop - are respectively
unavailable, a large amount of platform-specific code, and a tuning parameter
this file would own forever. A file cannot fill, so neither side ever blocks and
there is nothing to tune. What tipped it beyond that is `GetTempFileNameW`: the
platform chooses the name AND creates the file atomically, so two captures at
the same moment, or one harness under `--jobs auto`, cannot be handed the same
name and no window exists in which a name is known but the file is not yet
taken. A name composed here from a clock or a counter would have had both
problems, and neither would have shown up in a single-threaded test.

**`run` is the entry point with nothing in it, and that is the whole difference
between the two.** It redirects nothing, inherits the console, creates no
temporary file and asks for no handle inheritance - deliberately not, because a
console is inherited whatever that flag says, so passing 1 would hand the child
every inheritable handle the parent happens to hold for no gain at all. It is
also the only property here that cannot be observed from inside: the audit finds
the uncaptured child's own line in the DRIVER's stdout, because a mechanism that
captured it would look identical from outside.

**DG-SYS-E was not in the specification and had to be, because the ABI has no
`free`.** `bucle_rt_free` is an `always_inline` door rather than a symbol, so a
caller handed a heap pointer has nothing to release it with. The capture is
therefore an opaque handle with accessors and one release, which makes acquire
and release a visible pair the way the loader's module handle is. By the time a
caller holds one, the child has exited, both temporary files are deleted and
every operating-system handle is closed - so the release is a free rather than a
teardown, and a caller that forgets it leaks bytes rather than holding a process
open.

**That makes this the first of the three platform fragments that allocates, and
it takes `BUCLE/RUNTIME-8`'s exception rather than its default.** DG-RT-L sends
an allocation with nowhere to put a failure through a checked door that traps,
and says in the same breath that a caller which HAS a status channel keeps using
it. Every allocation here is on a path that has one, and the amounts are not a
runtime's own bookkeeping but a child's output, which can legitimately be larger
than the machine will serve. `bucle_rt_alloc` is called directly, its result is
tested, and a refusal becomes `BUCLE_PROC_UNAVAILABLE`; trapping would turn "the
child printed more than there is memory for" into a dead program, which is what
a status channel exists to prevent. The consequence is worth stating because it
is the opposite of what an allowlist would predict: declining the checked door
keeps the closure at exactly seven symbols, because `bucle_rt_alloc.h` would
have reached `bucle_oom_rt.c`'s two reports.

**DG-SYS-C's vocabulary needed one category the file and socket ones do not
have.** `BUCLE_PROC_CAPTURE` reports a child that RAN: the spawn succeeded, the
wait succeeded, the exit code is real, and only the output was lost. It exists
because B1's capture is the one step that can fail AFTER the child is finished,
and folding it into a general platform failure would make "we never ran it"
indistinguishable from "we ran it and lost the text" - which is the distinction
this gate exists to make at the other end. It is the only non-zero category that
writes `*exit_code`.

**DG-SYS-D is enforced by the shape of the call, not by a check.**
`bucle_rt_proc_spawn` always passes the path as `lpApplicationName`, and that
parameter's presence is precisely what switches Windows' own search off. %PATH%
is not consulted and neither is the application directory. There is no argument
anywhere in this mechanism that could ask for a search, so there is no check
that could later be relaxed - the same move `BUCLE/NETWORKING` made for the
loopback restriction and `BUCLE/DYNLOAD-1` for library discovery.

**This phase is cheaper than its queue entry expected, and class K did not
claim it.** `docs/todo.md` said a phase of this shape should be scheduled
against class K until it proves otherwise, on `BUCHAR/1-39`'s precedent. It
proves otherwise: a neutral fragment with no language surface reaches no
`TypeKind` and no lowering ownership list, so it wrote exactly the class-B files
its subject named. The queue entry also expected to pay DG-NET-C's inherited
mechanism, and it does not - every platform entry point here is a kernel32
export, already in the target sysroot's `defaultLibs` and already mapped into
every Windows process, so there is no `requiresLibraries` claim, no link-recipe
line, no `jit.cpp` generator and no staging entry. The mechanism is inherited
and deliberately unused. The durable lesson is the distinction rather than
either outcome: a SURFACE phase's write set is not knowable from its subject and
a MECHANISM phase's is.

**The three restated Windows structures were measured, not counted.**
`STARTUPINFOW`, `PROCESS_INFORMATION` and `SECURITY_ATTRIBUTES` are passed by
address, so their shape is part of the call rather than of a header - the
position `BucleRtSockAddrIn` is already in. Each is spelled with naturally
aligned fixed-width fields so the compiler's own padding reproduces the
platform's layout, and every offset and size was checked against `<windows.h>`'s
own definitions in a throwaway program before the fragment was written: 104, 24
and 24 bytes, with all seven interior offsets agreeing. A hand-counted offset
here is the kind of error that produces a child with the wrong standard handles
rather than a compile failure.

**The audit was negative-tested four times, and each neutering failed it by
name.** Removing the trailing-backslash doubling failed `quote_hard` and both
round-trips, reporting the argument index. Disabling the temporary-file deletion
reported 136 survivors against 0 before. Dropping the child thread handle on the
success path reported exactly 64 leaked handles over 64 rounds. Pointing
`std_error` at the output file - which is DG-SYS-B's option B3 implemented by
accident - failed five properties, including both bulk lengths. All four were
reverted and the suite re-run after each.

**Files changed**

* `src/compiler/backend/runtime/fragments/bucle_rt_platform.h` - a new `child
  processes` block: eleven kernel32 declarations, three restated structures, the
  constants, the eight-value `BUCLE_PROC_*` vocabulary and fifteen
  `always_inline` doors over them.
* `src/compiler/backend/runtime/fragments/bucle_proc_rt.c` - new; seven entry
  points, the two-rule command-line composer, and one capture payload.
* `src/compiler/backend/runtime/bucle_abi.json` - the `proc` domain and its
  seven descriptions.
* `src/compiler/backend/runtime/runtime_fragment.cpp` - the embedded header and
  the registration, with an empty `requiresLibraries`.
* `CMakeLists.txt` - the fragment declaration and its dependency edge.
* `tests/runtime/check_runtime_fragments.py` - eleven names added to
  `ALLOWED_PLATFORM`, with the omissions recorded as decisions.
* `tests/runtime/check_child_process.py` - new; eight properties against a real
  child, four of them negative-tested.
* `docs/references/phases/bucle-system.md` - six resolutions, and S1's "both
  platforms" superseded.
* `docs/todo.md` - the queue entry removed; the class-B row, the graphics-track
  wave table and `BUCLE/REPRO-1`'s placement argument updated, and the surface
  constraint rewritten as a constraint on the phase that must obey it.

**Generated files regenerated**

* `bucle_rt_abi.h` and `bucle_rt_decls.hpp`, by the build's own
  `gen_runtime_abi.py` step, from the extended `bucle_abi.json`. The seven new
  declarations are what the fragment's own signatures had to match, and two of
  them were rewritten to match rather than the other way round: `args` is
  `const void**` and the quoter's buffer is `int8_t*`, because those are the
  spellings `buf:const ptr` and `buf:i8` produce and `bucle_io_rt.c` already
  uses `int8_t*` for the same reason.
* The three language trees were regenerated before the first Dev build, per the
  stale-tree rule. No canonical language input changed, so nothing was submitted
  for any of them.

**Validated**

* `cmake --preset llvm-mingw-release-dev`, then
  `cmake --build --preset build-llvm-mingw-release-dev`: clean, no warnings.
* `check_child_process.py --build dev`: all eight properties. **Negative-tested
  four times**, each reverted and re-run - see above.
* `check_runtime_fragments.py` (dev): holds. The eleven new platform names are
  attributable to kernel32.dll, bringing that audit to 23 `ALLOWED_PLATFORM`
  names resolved from it.
* `check_vocabulary_agreement.py --build dev`: 8/8, 516 provided symbols across
  31 fragments, and still exactly one claimed host library - the fragment
  claims none.
* `check_runtime_abi.py` (dev): 537 described symbols agree with the 500-symbol
  baseline. The seven new ones are `provenance: source` and enter no baseline,
  because nothing emits them.
* `test.py run buchar compile --strategy parity`: **1191/1191**;
  `buchar frontend`: 194/194.
* `test.py run pascalli compile --strategy parity`: **214/214**;
  `pascalli frontend`: 76/76; `bubas frontend`: 27/27; `bubas compile`: 118/118.
  The full set is owed rather than optional: this phase writes core runtime and
  fragment-selection files all three languages link through.
* `test.py idempotence --language buchar --build dev`: idempotent, and the 66
  indexed files match the stable tree.
* `check_loopback_socket.py --build dev`, `check_dynamic_loader.py` (dev),
  `check_runtime_ownership.py` (dev): all hold.
* `check_license_notices.py` (dev): 89/89. The fragment claims no host library,
  so the staged notice set is unchanged.
* `check_program_target.py` (dev, 1531 cases, 1043 programs): the import table,
  both link-recipe assertions and the EVEX gate hold. Its pinned-mnemonic gate
  FAILS; see `Remaining risk`.
* `validate_agent_docs.py`, `git diff --check`.

**Remaining risk**

* *The pinned-mnemonic gate fails, and none of it is this phase's.* Eight
  mnemonics - `fldl` x92, `fstp` x16, `fstpl` x104, `fxch` x70, `movbeq` x14,
  `rolw` x4, `shrxl` x29, `vpcmpeqb` x58 - at counts byte-identical to what
  `buchar-1-39.md` recorded on Dev. Seven of them reproduce on the STABLE tree,
  whose compiler predates this change entirely, which is the control; the
  eighth, `rolw`, is `1-39`'s own and is absent from Stable only because the
  four socket cases build no program there. This phase can add none of them by
  construction: a fragment is linked only into a module that already declares
  one of its symbols, and nothing in the repository declares a `bucle_proc_*`
  name. **It is deliberately not re-recorded**, for the reason `1-39`'s log
  gives - `--write-baseline` would absorb two other phases' attributions under
  this commit. The maintainer should re-record once, deliberately.
* *The fragment reaches no language, and that is the phase, not a gap.*
  `BUCLE/DYNLOAD-1` and `BUCLE/NETWORKING` both shipped this way. The
  consequence to schedule around is that nothing in the corpus exercises these
  seven symbols, so `check_child_process.py` is the whole of their coverage
  until a surface phase exists - which is exactly the position the socket
  fragment was in for one phase, and `docs/todo.md` now carries the constraint.
* *Windows only, by decision rather than by inheritance.* DG-SYS-F declined S1's
  "both platforms". Every platform line is in one block; `bucle_proc_rt.c` is
  unchanged by a port, which is the property being protected.
* *A capture is held whole in memory, which B1 chose and this states.* A child
  that prints a gigabyte costs a gigabyte in the parent. The size is measured
  before anything is allocated, so a refusal is reported rather than discovered
  after several reallocations, but a caller that wants to bound a child's output
  has no way to ask this mechanism to.
* *`GetTempFileNameW`'s 16-bit unique space is not defended against.* It fails
  once 65535 files with the `blc` prefix exist in the temporary directory, which
  is reported as `BUCLE_PROC_UNAVAILABLE` rather than silently reusing a name.
  Reaching it needs a program that leaked, and this mechanism deletes both files
  on every path - but a machine on which some other program filled that space
  would fail here.
* *Two stray `.buex` files appeared at the repository root during the suite
  run.* They are `guide_ai_143`'s: its `@save` and `@snapshot` name bare files
  where `t482` and `t483` name `local/tmp/buchar_save_sink/`, so the case writes
  into the harness's working directory against the artifact policy. Pre-existing
  and unrelated to this phase; the two files were removed and the case was NOT
  changed, because it is a generated guide case whose master is
  `language_ai_guide_master.md` and fixing it means regenerating the guide.
