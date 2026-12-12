<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-18F - the obligations the campaign left, and what a file nobody wrote found

**Commit:** `1231a154` (2026-09-06)

`1-18` closed its five implementation slices and left four obligations no slice
discharged. This phase discharges what a slice can, and the interesting part is
that discharging the first one found three defects in shipped code rather than
the missing test it was supposed to be.

## Nothing had ever handed the walked reader a file the compiler did not write

That is the whole finding, and everything below follows from it. `1-18B` proved
the DENSE reader against thirteen committed fixtures, each failing one reader
obligation. `1-18E` added the walked encoding - the general per-type witness -
and its cases round-trip the compiler's own output, which is the one input that
cannot be wrong. Extending the fixture generator to the walked encoding, in
order to test DG-1-18-J1's identity table, produced hostile files for the first
time, and three of them terminated the program where the campaign's own
constraint says every I/O failure is a status (DG-1-18-C).

**A corrupt file segfaulted the reader** whenever a `list`'s element is itself a
collection. Every container primitive is a no-op once the walk has latched a
failure, which is what lets an emitted witness be straight-line code - but the
INSERTION is the language's and ran regardless, and the staging slot the failed
element left behind is zeroed. Copy-in on a collection element deep-clones what
it is handed, so appending a zeroed slot dereferences null. A `list[myrecord]`
survived it because retaining a null leaf is harmless, which is why 1-18E's own
comment recorded that shape asymmetry and still shipped the defect. Reproduced
with an honest-checksum file whose outer count says two and whose payload holds
one element: SIGSEGV before, `io_format` and an untouched destination after.

**An invented count aborted the program.** A count of 2^40 reached
`list.reserve`, whose checked door printed `out of memory in 'list.reserve'` and
exited 1. That door is right for a program that asked for too much and wrong for
a file that lied, and a container may not turn the second into the first. The
new `bucle_bud_walk_bound` bounds a count against the bytes the record has left
before anything is built from it: every element of every collection costs at
least one payload byte, so a larger count describes a payload the file does not
contain. It forms rank-N products itself, with an overflow check, because a
wrapped product is a small positive number every later check would accept.

**A frame could claim a payload the file does not hold.** Obligation 8 says
`payload_bytes` fits inside the file; the walked path never checked it, relying
on reads failing at EOF. That was survivable while nothing depended on the
declared length - and the count bound above depends on it entirely, since a
200-byte file declaring a terabyte would license any count inside it. The claim
is now measured against the file before the walk begins.

## DG-1-18-J1's back-reference is declined, and the promise needs a language

The identity table was carried as "implemented but unexercised". It is neither.
A file with a VALID back-reference retained freed memory, and the reason is
structural: the reader registers the leaf it built in a staging slot, the
language's insertion deep-clones that leaf into the collection, and
`destroyValue` releases the staging object - so the table's entry dangles before
the next element resolves it. Registering the inserted clone instead removes the
dangling pointer and still does not deliver the promise, because the second
install is copy-in-cloned too. **Sharing cannot survive an insertion that copies
in**, which is the same fact that makes the writer's half unconstructible, seen
from the reading end.

So the container declines the encoding in both directions: `BUCLE_IO_FORMAT` on
meeting `0xF0`, and `BUCLE_IO_INVALID` rather than emitting one for a value that
shares a leaf - because a writer that emitted what this reader refuses would
turn a diagnosable file into a save that reports success and a load that
reports `io_format`. The encoding stays reserved and fully specified in the
format reference. Delivering it needs an insertion that can ADOPT a leaf rather
than copy it, which is a language capability; the phase that adds one owns both
halves of J1, and the reference now says so.

Two smaller holes came with it. The reader consulted `FLAG_SHARED_LEAVES` in
neither direction, and back-reference ordinals are positional and carry no type
- so a file could name a leaf of another type, installing a `list[list[int]]`
where a `list[int]` belongs, which is a cycle and a type confusion at once and
no checksum can see it. Both are moot in a reader that declines the encoding,
and both are now stated in the reference as obligations a reader that implements
it owes.

## DG-1-18-J2's guard could not fire, and was deleted rather than restated

The dynamic guard was a recursion-depth ceiling of 256. The emitted bracket it
counted is entered once per WITNESS call, so it measured the type's nesting,
which `BUD_MAX_NODES` bounds at 64 - and the case it was written for, a file
whose back-references form a cycle, never recursed in the first place, because
resolving a back-reference installs a pointer.

It was first re-anchored onto a per-record work counter, and that counter could
not be made to fire either, once counts were bounded by the bytes remaining. A
guard that cannot fire is worse than none, because it reads as a discharged
obligation - which is exactly how this one survived a gate, a slice and a
review. So `bucle_bud_walk_enter` and `bucle_bud_walk_leave` are gone, and J2's
"reports rather than hangs" is discharged by the count bound and the frame
check, both of which fire, and each of which a committed fixture proves.

## The dense fast path has an instrument, and it is not a clock

`1-18E`'s roadmap asked for a performance case and got a structural argument.
The failure it feared is silent and gradual - a dense `array[float, n]` routed
through the per-element walk produces identical bytes and passes every golden -
but the SELECTION is a compile-time fact, visible in the emitted IR as which
entry point the call names. `tests/buchar/check_bud_fast_path.py` compiles six
programs to LLVM IR and asserts each takes the strategy its type calls for:
three dense values must call `bucle_bud_save`/`bucle_bud_load` and emit no
`__bud_witness_`, three walked values must call the `_walk` complements and emit
one. It was proved by inverting `buchar_bud_is_bulk` by hand and watching it
report nine defects, not by assertion.

The measurement that motivates it, recorded here because a number measured once
on one machine is evidence and not a gate. One million `float` elements, Dev
build, this machine: bulk save 17-18 ms against walked save 64-71 ms, bulk load
23 ms against walked load 54 ms - roughly 3.6x and 2.3x. The walked side is a
`list[float]` and so also pays its own append, so this is the cost of the two
paths a program actually takes rather than of the transfer alone.

## `char` is not a BUCHAR type, so its obligation was never a test

The queue carried `char` as "the one scalar whose in-memory width is not its
encoded width", needing the same two sites from any future scalar like it. The
first half is true of the FORMAT and the second was unreachable: `var c: char`
answers *unknown dimension or prefix 'char'*, because `char` is not in BUCHAR's
`builtinTypes` at all. No BUCHAR program can round-trip one, so the case that
obligation asked for cannot be written.

What could be done was to make the asymmetry impossible to get wrong. The
language's bulk selector restated the format's scalar list by hand and excluded
`char` with a comment; it now asks core's `impl_bud_scalar_is_dense`, which
compares the format's canonical encoded width against the language's in-memory
width. The storage half stays the language's - which of its collections are one
run - and the element half is the format's, where the widths are defined. The
copy that could have drifted with nothing able to catch it is gone.

## The guide had no `file` section at all

`1-18A` shipped `open`, `exists`, `remove`, `readbytes`, `writebytes`,
`readraw`, `writeraw`, `seek`, `size`, `position`, `eof`, `status`,
`clearstatus`, `flush` and `close`, and none of them appeared in
`language_ai_guide.md`. A reader with no access to this repository could use
`.bud` and text I/O and not know the raw file surface existed. It is written
now, snippet-first, every claim verified by running it - which caught two the
member table alone would have got wrong: `writebytes` takes a byte buffer and
not a string, and `readbytes` FILLS its destination rather than resizing it.
`readraw`'s non-portability is stated where a reader meets it, which `1-18A`'s
own risk note said existed nowhere else. `loadtxt` holding the whole file, which
`1-18D` asked for by name, is one sentence beside `textreader`.

Running the snippets also caught a defect the guide was already teaching. A
top-level `return;` - outside a `def`, as `1-18B`'s own `savebin` snippet used
it - reaches LLVM as `ret void` in a function returning `i64`, and the compile
stops with `IR verification failed` and no source location at all. Both snippets
now guard without it, which is the better teaching anyway: every call on a
closed handle answers `io_closed`, so a program with a failed open carries on
and checks. The compiler defect is queued in `docs/todo.md` rather than fixed
here, per SG1 - a raw verifier message where a located diagnostic belongs.

**Files changed** -
`src/compiler/backend/runtime/fragments/bucle_bud_rt.c` (the count bound, the
frame check, the back-reference refusal in both directions, the depth guard's
removal), `src/compiler/backend/runtime/bucle_abi.json` and
`runtime_fragment.cpp` (one symbol added, two removed),
`src/compiler/lowering/ops/lower_ops.cpp` and
`include/bucle/compiler/lowering/ops/lower_ops.hpp` (the failed-element check,
the bounded counts, `impl_bud_scalar_is_dense`, the retired back-reference
branch and witness bracket), `languages/buchar/lowering/src/lower_ops.cpp` (the
derived selector), `tests/buchar/fixtures/bud/generate_bud_fixtures.py` (the
walked encoding as a second implementation, and eight new fixtures),
`tests/buchar/check_bud_fast_path.py` (new),
`tests/buchar/cases/compile/t981_bud_shared_leaves/` (new, with eight committed
fixtures), `tests/runtime/runtime_abi_baseline.json`,
`docs/references/architecture/bud_format_reference.md` (the presence tag, the
walked/bulk selection rule, obligation 9a, the back-reference's status and the
two obligations a reader that implements it owes),
`docs/languages/buchar/overview/language_ai_guide.md` (the `file` section and
the `loadtxt` sentence), `docs/references/phases/buchar-1-18f.md` (new),
`docs/todo.md`, `docs/done.md`, and the phase index.

**Generated files regenerated** - `bucle gen --language buchar|pascalli|bubas`
before the first Dev build, as policy requires. No canonical language input
changed, so `bucle submit` promoted nothing; scoped BUCHAR generation is
idempotent and all 66 indexed files match the stable tree. The ABI baseline was
re-harvested (489 symbols).

**Validated** - Dev release build clean with no warnings. BUCHAR compile parity
1002/1002 hardcoded and dynamic; BUCHAR frontend parity 2/2; PASCALLI compile
parity 102/102; BUBAS compile parity 18/18 - the last two because core lowering
and a BUCLE-owned fragment are shared infrastructure. Regeneration idempotence
OK.
`bucle run --check-runtime-fragments`: 60/60 fragment externals resolve.
`check_runtime_ownership.py` and `check_runtime_abi.py` pass (491 described
symbols agree with the 489-symbol baseline).
`generate_bud_fixtures.py --check` matches, and `--verify` accepts the
compiler's own walked output for a record, a set, a heap array of strings, a
tuple and a list of lists - the last of which it reproduces BYTE-IDENTICALLY,
which is the strongest agreement the two implementations have ever had.
`check_bud_fast_path.py` passes and was proved to fail on an inverted selector.
`t981` carries `expect_heap_balance`, passes in both execution lanes, and every
fixture was additionally run from a shell, because `bucle run` returns 0 from a
subprocess for a teardown crash - which is how two of the three defects above
would have stayed invisible.

**Remaining risk** - DG-1-18-J1 is not delivered and is now declined rather than
half-implemented; the phase that gives BUCHAR an adopting insertion owns it, and
until then no BUCLE program can produce or consume a shared leaf. The walked
reader is exercised against eight hostile files, which is eight more than
before and fewer than the thirteen the dense reader has; the shapes covered are
a nested list, and a record, set or dynarray under a damaged frame is untested.
`char` remains unreachable from BUCHAR, so the format's narrow-width arm and
`bucle_bud_walk_narrow` are still correct by inspection only - the selector no
longer restates the rule, but nothing exercises it either. The fast-path
checker asserts selection and not cost: a change that keeps the bulk entry point
and makes it slow passes. And `bucle_bud_walk_shared_at` now has no caller; it
is left defined as the reserved half of an encoding the reference still
specifies.
