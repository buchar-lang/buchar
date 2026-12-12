<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-28 - a failed load leaves its destination as it found it

**Commit:** `76e01961` (2026-09-08)

`1-18` promised, in the format reference and in the language guide alike, that a
failed read leaves its destination as it was found. Three read paths did not keep
it, a fourth branch could not be tested at all, and the walked reader had hostile
files for one value shape out of six. All four are closed, and the coverage found
a fifth defect that killed the program.

**The text destinations were clobbered, not merely resized.** `loadtxt` walks its
buffer twice - once for the shape, once for the fill - and the destination is
resized between them. The shape pass proved every field a DOUBLE and the fill
pass converted it to the destination's element class, so a field only the second
would reject had already cost the first a resize: a file of 1, 2, 1.5, 4 into a
`dynarray[int, 1]` holding `[9]` answered `io_format` with the destination grown
to four and `d[0]` overwritten with 1. One scanner now serves both passes,
converting each cell into a stack scratch when there is no destination, so
nothing in the fill pass can fail. `textreader.next` had the same shape and takes
the same helper; a refused row now leaves the previous row in place entire, where
it used to leave the offending row's first cells. See DG-1-28-B.

**The dense `.bud` load now verifies before it writes, by reading the payload
twice.** `bud_read_one_record` read index blocks and values straight into the
destination and checked `payload_crc` afterwards, so `payload_crc.bud` into an
`array[float, 3]` holding `[9., 9., 9.]` reported `io_format` with the
destination holding 1, 2, 3. The payload is now streamed once through a
4096-byte stack scratch to compute the checksum, the stream seeks back, and the
existing sizing, reshape and single bulk transfer run unchanged with no checksum
arithmetic on them. The record reader is one function, so `binreader.read`
inherits the second pass. Measured on the authoring machine, best of five: a
one-million-element `array[float]` load went from 34.9 ms to 40.5 ms, about +16%
for an 8 MB payload. No timing assertion entered the harness. See DG-1-28-A.

**The text writer's long-row branch is deleted rather than tested.** Its
`n > TEXT_BUFFER` arm had one caller, the row flush, and `savetxt` emits one cell
per call, so reaching it needed a row wider than 65 536 bytes - some 3 300
columns from one `append` loop. The append now copies in block-sized chunks,
flushing as it goes; the bytes on disk are unchanged and every row length takes
one path. See DG-1-28-C.

**The fixture generator grew the writing half of the vocabulary its reader
already walked, and it found a defect that killed the program.** `1-18F` handed
damaged frames to one shape, a `list[list[int]]`. The generator now builds
descriptors and payloads for `RECORD` (with its name pool), `SET`, `DARRAY` over
`STR`, `TUPLE` and `FIXSTR` from a composable node spec walked in the compiler's
own preorder with the compiler's own name-pool discipline - and each of the five
descriptors is byte-identical to what the compiler emits for the corresponding
BUCHAR type, built without reading it. Twenty-three fixtures were added: one
valid per shape plus the damage set each shape's encoding admits - a torn
element, an invented count, an overstated frame, and an unknown presence tag
where a heap-managed node exists to carry one. A `TUPLE` and a bare `FIXSTR`
have none, so they get three each, and `FIXSTR`'s fourth is its own: a length
past its capacity.

That last one was the defect. The witness moved a `FIXSTR`'s u32 length and its
capacity block as one raw run of `4 + capacity` bytes, which is exactly what
those bytes are, so a file stating length 9 in a `string[8]` had it installed
verbatim and the load reported `io_success`. The destination then claimed nine
characters in an eight-byte buffer; the same file with a length of one megabyte
killed the program at the first operation that trusted the length. `1-28` adds
`bucle_bud_walk_fixstr`, which takes the compile-time capacity, moves the length,
refuses it against the capacity in both directions, and only then moves the
block - a bound the frame cannot express, because a record may well have room
for bytes this type does not. The boundary is strict: a fixed string filled to
exactly its capacity round-trips. See DG-1-28-D.

**The read side of the identity table is gone.** `1-18F` made the container
decline every back-reference on read, so nothing had consulted the read-side
table since - yet the emitted witness still registered every collection of every
record, and `bucle_bud_walk_shared_at` had no caller at all. Both entry points
and the read-arm call are removed; `--heaptrc` on `1-18E`'s aggregate program
shows 27 allocations where it showed 28, balanced in both. The write-side table
stays: it is what detects a repeat and reports `io_invalid` rather than following
a shared graph forever.

**Files changed**

- `src/compiler/backend/runtime/fragments/bucle_text_rt.c` - `text_line_cells`
  serves both passes; `text_line_width` takes an element class;
  `text_writer_bytes` chunks and loses its unreachable arm.
- `src/compiler/backend/runtime/fragments/bucle_bud_rt.c` -
  `bud_verify_payload`; `bud_read_one_record` verifies then re-reads;
  `bucle_bud_walk_fixstr`; `bucle_bud_walk_shared_at` and
  `bucle_bud_walk_shared_note` deleted.
- `src/compiler/lowering/ops/lower_ops.cpp` - the `FixedString` witness arm
  calls `bucle_bud_walk_fixstr`; the read arm no longer registers a leaf.
- `src/compiler/backend/runtime/runtime_fragment.cpp`,
  `src/compiler/backend/runtime/bucle_abi.json` - the selection key and the ABI
  description follow.
- `tests/buchar/fixtures/bud/generate_bud_fixtures.py` - composable descriptor
  and payload builders, three damage helpers, twenty-three fixtures.
- `tests/buchar/cases/compile/t1023_text_failed_load_destination/`,
  `tests/buchar/cases/compile/t1024_bud_walked_shapes_refused/` - new.
- `tests/runtime/runtime_abi_baseline.json` - re-harvested.
- `docs/references/architecture/bud_format_reference.md` - the two-pass rule
  beside the obligations, and the reader keeping no identity table.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-1-28-A..D.

**Generated files regenerated**

None. `bucle gen` was run for all three languages before the first Dev build of
the phase, per the stale-`out/generated` rule, and idempotence reports all 66
indexed BUCHAR files still matching the stable tree: nothing under
`languages/<lang>/` changed, so no `bucle submit` was required.

**Validated**

- Dev build clean, no warnings.
- BUCHAR compile parity: 1004 passed, 0 failed (`--strategy parity --build dev`).
- BUCHAR frontend parity: 2 passed. PASCALLI compile parity: 102 passed. BUBAS
  compile parity: 18 passed. BUBAS frontend parity: 16 passed.
- `test.py idempotence --language buchar --build dev`: OK, Dev/Stable
  equivalence OK.
- `generate_bud_fixtures.py --check`: committed fixtures match; `--verify` on
  each of the 23 new fixtures reports the one obligation it was written for, and
  accepts the compiler's own output for all five shapes.
- `check_bud_fast_path.py --build dev`: 6 values, every one selecting its
  strategy - the dense fast path is still a single bulk transfer.
- `check_runtime_abi.py`: 490 described symbols agree with the 488-symbol
  baseline. `check_runtime_fragments.py` and
  `bucle run --check-runtime-fragments`: hold, 60/60 externals resolve under
  JIT. `check_runtime_ownership.py`: holds.
- ABI baseline moves by exactly `bucle_bud_walk_shared_at` and
  `bucle_bud_walk_shared_note` removed and `bucle_bud_walk_fixstr` added.
- `t1023` and `t1024` run from a shell as well as under the harness, in both the
  JIT and EXE lanes, with matching stdout and `--heaptrc` balanced (81/81 and
  115/115) - `bucle run` returns 0 from a subprocess for a teardown crash, which
  is how two of `1-18F`'s three defects would have stayed invisible.
- Each of the three fixed read paths was reproduced against the pre-change
  Stable binary and confirmed fixed against the new Dev one, rather than
  asserted from the code.

**Remaining risk**

- The two-pass dense read costs about +16% on a load whose file is in the page
  cache. A load from cold storage pays a second physical pass, which was not
  measured; the number above is the optimistic end.
- `bucle_bud_walk_fixstr` is one ABI symbol more than the phase specification
  anticipated ("two leave and none arrives"). It was added on the maintainer's
  answer to a gate raised when the fixtures found the defect, and the
  alternative - asserting the bound in emitted IR through
  `bucle_bud_walk_bound`'s negative-count arm - is recorded under DG-1-28-D.
- `char`'s narrow arm remains unreachable and untested, as the specification
  intended; the constraint is carried under `1-31`.
- Found and NOT fixed, because it is `1-30`'s subject and its null-handle policy
  is a gate the maintainer holds: a `tuple` whose element is a collection stores
  null for that element. `var t: tuple[int, list[int]] = (7, [1, 2]);` emits a
  null store where the list handle belongs, and both unpacking it and `savebin`
  of it segfault. No `.bud` call is involved - a three-line program with no I/O
  crashes - so it is not this phase's write set. It is why `1-28`'s `TUPLE`
  fixtures are `tuple[int, string]`: a fixture over the broken shape could not
  have a destination to load into.
