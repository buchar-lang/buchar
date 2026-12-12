<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-9 - an over-release is invisible to every lane

**Commit:** `12aa02bf` (2026-08-27)

The phase entry said `bucle run` returns 139 from a shell and 0 from
`subprocess` for the same crashing command, and concluded that the crash does
not reach the exit code the harness observes. Measured with the repository's own
toolchain, that diagnosis is wrong, and the correction is what set the design.

| probe | bash | `subprocess` |
| --- | --- | --- |
| access violation inside `main` | 139 | `0xc0000005` |
| access violation in an `atexit` handler | 139 | `0xc0000005` |
| `bucle run --fault-alloc 1` on `t649` | 139 | `0xc0000005` |
| `free(p); free(p);` | 0 | 0 |
| 96-byte `memset` into a 16-byte block, then `free` | 0 | 0 |

The exit-code channel was never broken. An access violation propagates
faithfully, `buchar.py` already fails on a nonzero `runtime_rc`, and
`expected.alloc_fault.txt` is thirty-four lines of `crash status 0xc0000005`
recorded through `subprocess`. The 139-versus-0 reading was one nondeterministic
manifestation of the bottom two rows: the Windows heap absorbs corruption
silently, so the same program faults sometimes and finishes cleanly other times.

And the motivating defect was not a double `free` at all. `bucle_arc_release`
frees a block when its refcount reaches zero; released a second time it loads
`rc` from a header the program no longer owns, stores `rc - 1` back into freed
memory, and - because `rc - 1` is `-1`, not `0` - issues no second `free`. One
allocation, one free, a stray write, and a balance of zero. No counter can see
that, and neither can block identity at `free`, because `free` is never reached
twice. This is why `DYNARRAYVALUEINIT-B3b-(2)` survived a full suite.

## The channel

DG-HARN-6-A, resolved: ARC quarantine plus over-free identity, folded into the
existing `expect_heap_balance` marker.

Identity kept alive across the free is the observation that works. In the
diagnostic regime `bucle_arc_release` no longer returns the block to the CRT:
`bucle_heaptrc_arc_retire` accounts it as freed, stamps bit 31 of the header's
reserved `flags` word, and keeps it. Every releasing call site is redirected to
`bucle_heaptrc_arc_release`, which reads the stamp and counts an over-release
instead of corrupting a dead header. The cost is the point rather than a side
effect: an address the CRT can hand out again is an address whose stamp means
nothing, so a diagnostic run holds every ARC block it ever allocated.

Both pieces are synthesized in `installHeapTracking`, so the OFF regime is still
byte-identical and the lane holds under `bucle run` exactly as under an emitted
executable - which the guarded page allocator, the strictly stronger tool, could
not have done, because it needs a linked object and `--heaptrc-trace` is
exe-only. It stays available behind the same regime if the wider coverage is
ever wanted.

Two edits, ordered. The retirement runs only where the releaser is defined - the
program runtime module - because only there is there a body to edit, and it runs
before the generic CRT redirect so the one `free` it replaces is still spelled
`free`. The guard is created everywhere, `linkonce_odr`, so a P5 unit module
carrying a declaration-only stub still releases through it and folds with the
program's copy at link time.

The native trace runtime gained the symmetric finding: `bucle_heaptrc_forget` of
a pointer that is not live is a double free, or a free of memory the program
never allocated. It is suppressed when the table has overflowed, since an
overflow already reports itself and must not manufacture a second wrong report.

The harness asserts the absence of any `HEAPTRC:` line rather than a menu of
known ones, so a finding it has never heard of fails the case instead of passing
quietly.

## What it found

`t286_aggregate_local_arc_field` and `t902_tuple_literal_arc_variable`, on the
first run, under `--execution exe` and `jit` alike, on Dev and Stable alike.
Reduced to:

```buchar
var t: tuple[array[string, 2], int] = (["aa", "bb"], 7);
var a: array[string, 2];
var n: int = 0;
a, n = t;                 # HEAPTRC: over-release: 2
```

`impl_buchar_lower_tuple_unpack` has a scalar arm that applies the copy-in
discipline and an inline-aggregate arm that is a bare `memcpy` with no leaf
walk. Both cases are real, neither is a regression, and neither is this phase's
to fix: filed as `DYNARRAYVALUEINIT-B3b-(3)`, which owes a survey of the other
inline-aggregate copies before it touches anything. Copy-only is clean, and so
are `list` and `dynarray` fields - pointer-valued, so they take the scalar arm.
Only the unpack of an inline aggregate over ARC leaves is affected.

## Validated

The detector was proved against a counter-factual rather than argued. A second
`bucle_arc_release` injected into emitted `-O 0` IR is reported once, exactly,
with correct stdout and exit 0; the identical injection built with the
pre-change compiler is silent five runs out of five.

BUCHAR compile parity 884/886 on Dev and 884/886 on Stable, and 883/886 under
`--execution jit` - the failures being the two above, plus HARN-7's standing
`expect_alloc_fault` exe-only refusal under the JIT. BUCHAR frontend 2/2;
PASCALLI compile 101/101 and frontend 36/36; BUBAS compile 17/17 and frontend
15/15. Harness self-tests 52/52, including five new ones covering an
over-release on a clean balance, both findings together, an unknown future
finding, and ordinary output that merely mentions HEAPTRC.
`test.py idempotence --language buchar --build dev` idempotent, 66 indexed files
matching the stable tree. `t649`'s `expected.alloc_fault.txt` is unchanged, so
quarantine does not perturb the fault sweep.

The OFF regime was checked rather than asserted: an emitted `.ll` built without
`--heaptrc` contains no `heaptrc` or `arc_retire` symbol at all, which follows
from every addition living inside `installHeapTracking` and that being called
only when a flag is set.

`--deep` could not corroborate it, and the reason is worth a phase of its own.
All 104 `expected.ll` goldens - 6 BUCHAR, 98 PASCALLI - were recorded under the
clang-cl toolchain `BUCLE/TOOLCHAIN` removed: they carry MSVC-ABI mangled string
symbols and `clang version 23.0.0` against the installed 22.1.8, so every case
that has one fails regardless of this change. `t585_arc_static_array_return`
differs on 2214 lines, none of them attributable here. Filed as
`BUCLE/DEEP-GOLDENS`.

**Files changed.** `src/compiler/backend/runtime/llvm_runtime.cpp` (the
over-release counter, the retire and guard definers, the two edits in
`installHeapTracking`, the two-finding exit report);
`src/compiler/backend/runtime/bucle_heaptrc_rt.cpp` (over-free identity in
`forget`, the `bucle_heaptrc_over_release` entry point, both findings in the
native report); `tests/harness/bucle_harness/heap.py` (`leak` becomes
`findings`, matched on the `HEAPTRC:` prefix);
`tests/harness/selftest/test_heap.py`; `tests/harness/README.md`;
`docs/cli/run.md`; phase tracking.

**Generated files regenerated.** `bucle gen` for buchar, pascalli, and bubas
before the first Dev build, per the stale-`out/generated` rule. No canonical
language input changed, so no `bucle submit` was required and no generated
product moved.

**Remaining risk.** This phase was opened as `HARN-6` and is recorded as
`HARN-9`. `BUCLE/HARN-6` already names a landed commit, `1a9e5fa1` of
2026-08-24, which carries no `done.md` entry of its own, so the code resolved to
two phases and `sync_done_metadata.py` wanted to stamp this entry with that
commit's hash and backdate it. Recoding was the maintainer's call. Until the
branch `claude/BUCLE/HARN-6` is renamed and the commit subject written as
`BUCLE/HARN-9:`, DT8's one-code-everywhere rule is broken at the branch name;
both are maintainer-owned. `1a9e5fa1` is still missing its `done.md` entry,
which is what made the collision invisible in the first place.

Quarantine keeps a released block readable, so a use-after-free read of a
payload now returns stale data instead of possibly faulting. That is a detection
this regime declines to make rather than one it removes - the read was silent
before too - and poisoning the payload would catch it, at the price of turning a
corruption into a stdout mismatch. Not taken here.

The stamp is bit 31 of the reserved `flags` word, so anything that frees an ARC
header without going through `bucle_arc_release` returns an unstamped block to
the CRT and can only cause a missed finding, never a false one. Only ARC blocks
are covered: a raw double free inside core or a C fragment is caught by the
trace runtime's over-free counter, which is `--heaptrc-trace` and therefore
exe-only, and no lane runs trace mode - it is there for a human, not for the
suite.

`docs/cli/run.md` claimed an access violation inside the JIT does not surface as
a nonzero CLI status. Measured over the first eight injection points of `t649`,
JIT and exe return `0xc0000005` at every one, and the sentence is corrected.
`fault.py`'s JIT refusal rests on the same premise and is left standing: it is
`BUCLE/HARN-7`'s contract, and relaxing it needs that phase's own evidence and
its own goldens.
