<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-18B - native binary snapshots, and a format decided before it was built

**Commit:** `a669aa2d` (2026-08-29)

`savebin` and `loadbin` over the `.bud` container: dense arrays and heap
collections, COO sparse arrays and CSR sparse matrices, with every reader
obligation reporting a status rather than terminating a program.

## The format was written and approved first, and it paid twice

DG-1-18-B required the byte-level reference and its fixtures before
implementation rather than derived from it, and the reason it gives is that a
version bump after files exist is the one thing a scientific format may not
casually do. That sequencing earned two things that could not have been
retrofitted.

`docs/references/architecture/bud_format_reference.md` is the canonical
authority, per DG-1-18-I under `references/architecture/` rather than in the
BUCHAR tree. The 1-18B roadmap line still named the pre-gate location and is
corrected.

The **container kind** field exists because of it. The maintainer's answer on
`loadbin` refusing a multi-record file was a principle - every surface comes in
a complementary pair and a file is read by the complement of whatever wrote it -
and stating it before any file existed showed that record count cannot enforce
it: a stream that appended exactly one record and closed cleanly is
byte-indistinguishable from a snapshot in every other header field, so the case
most likely to go unnoticed is exactly the one counting cannot catch. Four bytes,
unaddable later without a header field.

The **fixture generator is a second implementation of the specification**
(`tests/buchar/fixtures/bud/generate_bud_fixtures.py`). Its `--verify` walks a
file through the reader obligations in the document's order and names the first
one that fails, which is a check no golden comparing the runtime to itself can
make. It settled the question outright: the compiler-written snapshot of
`[1.0, 2.0, 3.0]` is **byte-identical** to the fixture the generator produced
from the document, so the two independent readings of the format agree.

## The boundary, and the direction of the call

The runtime is BUCLE's and knows no BUCHAR layout: it is handed a storage code,
an element code, a width, a rank, two extent vectors and up to three component
runs, all assembled at the call site. Reading needed the opposite direction -
reconstructing a value sized by the file means resizing a collection, which is
the language's operation - so the reader calls back through a thunk the language
supplies as an opaque pointer, the convention the element witnesses already use.
Neither side learns the other's layout; only the direction of the call had to be
decided.

Which extents are schema and which travel per record is a property of the source
type, and getting it backwards would have been a false refusal rather than a
strict one. A compile-time-shaped `array` guarantees its extents, so they are the
schema and a file that disagrees is refused. A `vector`, `matrix`, `dynarray` or
either sparse kind does not - extents are runtime state and are not part of
assignment compatibility - so its extents are dynamic and a load reshapes the
destination from the file.

## `io_format`, and what it separates

The status vocabulary gained a ninth category, appended in both hand-synced
tables. `BUCLE_IO_FORMAT` says the file was reached and read and is not what it
claims; `BUCLE_IO_INVALID` says the call was wrong. The two ask a programmer for
opposite responses - go and look at the file, or go and look at the code - and a
physicist reloading last month's run is the reader who needs them apart.

The unused-result rule reached both builtins with no new site: it keys on a
statement whose own expression has the interned `io_status` type.

## A lane that could not do its job and reported OK anyway

`_probe_heap` created its probe directory but not the `out/test` container the
ordinary run gets, and `fopen` does not create directories. **Every 1-18A
heap-balance I/O case has therefore been passing vacuously**: each open failed,
the program did no I/O at all, and the probe - which observes the exit code and
the report, never the output - saw a clean run of a program that had done
nothing. It surfaced only because a 1-18B case then indexed a collection it
expected a load to have resized, and exited non-zero where the others exited 0.

Fixed in the heap probe and in the fault-alloc sweep. The eight 1-18A cases pass
again, this time having actually run.

## Validated

BUCHAR compile **916/916 parity**, and 913/913 under `--execution jit --jobs 4`
with the three `exe_only` fixture cases reported as skips. BUCHAR frontend 2/2;
PASCALLI 36/36 and 101/101; BUBAS 15/15 and 17/17; harness self-tests 7/7
modules.

`--check-runtime-fragments` 47/47, up from 46/46 - and **no CRT name was added**,
which is the opposite of 1-18A: every door the container needs was already in
`bucle_rt_platform.h`, so `ALLOWED_CRT` is untouched. The ABI baseline gained
exactly the ten new symbols and lost none; runtime ownership holds;
`idempotence --language buchar` idempotent with 66 indexed files matching the
stable tree.

At `--jobs auto` the JIT suite reports 909/913 with `t904`-`t907` - the
direct-solver cases - failing their heap probe. They pass individually, and pass
in parallel with `--filter direct`; the whole suite is clean at `--jobs 4`. No
1-18B code is reachable from any of them.

**Files changed.** `src/compiler/backend/runtime/fragments/bucle_bud_rt.c` (new),
`bucle_rt_platform.h`, `bucle_abi.json`, `runtime_fragment.cpp`, `CMakeLists.txt`,
`include/bucle/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp`,
`languages/buchar/sem/buchar_sem.json`, `languages/buchar/sem/src/json_hooks.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`,
`languages/buchar/runtime/buchar_collections_rt.c`,
`languages/buchar/runtime/buchar_sparse_rt.c`,
`languages/buchar/runtime/buchar_abi.json`,
`tests/harness/bucle_harness/languages/buchar.py`,
`tests/runtime/runtime_abi_baseline.json`,
`tests/buchar/fixtures/bud/` (new: generator and 18 committed fixtures),
`.gitattributes`, eight cases `t935`-`t942`,
`docs/references/architecture/bud_format_reference.md` (new), its `readme.md`,
`docs/languages/buchar/overview/language_ai_guide.md`,
`docs/references/phases/buchar-1-18.md`, `docs/todo.md`, `docs/done.md`.

**Generated files regenerated.** `bucle gen --language buchar` and
`bucle submit --language buchar --what all`; `package.cpp` carries the two new
builtin spellings. `harvest_runtime_abi.py --write-baseline` re-recorded the ABI.

**Remaining risk.** A corrupt payload is detected after its bytes have landed in
the destination, because the dense fast path reads straight into it; the
alternative is a full-size temporary per load, which gives up the property the
fast path exists for. The status is the program's protection and the
unused-result rule makes it impossible to forget, but a program that ignores a
failed load and reads on sees damaged data. Stated in the reference.

`.bud` files are declared binary in `.gitattributes`; before that the repository
relied on git's NUL-byte heuristic for fixtures whose bytes are the contract.
The embedded-bitcode `#include` list in `runtime_fragment.cpp` is a sixth
hand-maintained site per fragment that W4's five-site list does not name - an
omission there is a compile error rather than a silent one, so it is recorded
rather than fixed. Narrow integer element classes are exercised through
`array[...]` only: `BUCHAR/1-23` is open and reads `dynarray[uint8, n]` elements
at the wrong width, which would make a `dynarray` assertion over them vacuous
rather than wrong.
