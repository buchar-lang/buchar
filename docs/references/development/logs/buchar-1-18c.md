<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-18C - persistent record streams, and a file that survives its writer

**Commit:** `8fcaf114` (2026-08-30)

`binwriter` and `binreader` over the `.bud` container's `STREAM` kind: append
without a header rewrite, sequential and indexed reads, a clean-close footer
index, recovery from a file whose writer died, and partial-tail reporting. The
container gained not one byte - `STREAM`, the footer index and the trailing
length were written into the format reference before either handle existed,
which is what DG-1-18-B bought by requiring the document first.

## The two open items DG-1-18-C left to this slice

**The prototype is schema-only.** `binwriter("u.bud", u)` fixes the record type
and writes nothing, so `count` is 0 until the first `append`. The alternative -
the constructor's argument as record zero - makes `count` mean two things at
once, one of them a record the program never asked to write, and shifts every
append-count assertion by one for no gain.

**A record is one prototype value, not a list.** The standing recommendation was
the full list, `binwriter("out.bud", t, displacement, temperature)`, and it is
deferred to `1-18E` rather than dropped. A multi-field record is a `TUPLE`
descriptor root over children, which is precisely the node `1-18E` introduces
with its walker; building a partial tree codec here would have built it twice
and left `1-18E` subsuming its own predecessor. The surface grows by arity when
the walker lands, so nothing written against the one-value form changes.

## The roadmap's two halves had to land together, and why is the useful part

The roadmap said fixed-size records and reopen-for-append first, variable-size
records and the footer second. That ordering cannot be executed.

`FLAG_FIXED_RECORDS` and `record_fixed_bytes` have to be written at CREATION,
because they are what a crash-recovering reader multiplies by and a crash does
not come back to state them later. So only a record whose every extent is fixed
in the schema qualifies - and by the container's own rule, a heap collection's
extents are runtime state rather than a guarantee. The campaign's worked example
is a `vector[float, 3]`. **The acceptance case is a variable-size stream.** The
fixed-size half alone would have shipped a feature no example in the phase
document could use.

What came out of that is a distinction worth keeping. A stream makes two
different claims about its record sizes:

* the SCHEMA's guarantee, written at creation, true of every record that can
  ever be appended, and safe for a crash-recovering reader to trust;
* the OBSERVED one, written at close, true of the records that are actually in
  the file.

A `vector` stream is not schema-fixed and is almost always observed-uniform, so
the second claim is what makes the overwhelmingly common case cheap. Reopening
for append withdraws it - a merely uniform stream may stop being uniform on the
very next record, and a stale stride is worse than none - while keeping the
schema's, which nothing can falsify.

**The index exists exactly when the stride does not.** A clean close writes a
footer index only where neither claim gives a stride. Where one does, an index
would be eight bytes per record to answer a question multiplication already
answers, and a million-frame run would pay 8 MB for it. The format reference
permits this and now says so explicitly: `FLAG_FOOTER_INDEX` signals presence,
never that presence is mandatory.

## A partial tail is reported, and taking the prefix is a deliberate act

A file whose writer was killed mid-record is readable, and `binreader` recovers
every complete record from it - by stride where there is one, by walking the
frames where there is not. It then latches `io_format`.

Reporting rather than silently truncating is the whole point. A program that
would rather have nothing than a truncated run reads `status` before its first
record and stops; a program that wants the five hours of frames that survived
says so with `clearstatus()`. Silently rounding the tail away would have made
those two programs indistinguishable.

The frame walk validates magic, frame checksum, in-bounds length and the
trailing length - obligation 8 short of the payload checksum. That is exactly
the set a torn write breaks, and stopping short is deliberate: verifying every
payload at open would read the whole file twice to catch bit rot that reading
the record catches anyway, at the moment a program actually depends on it.

## Two categories, and which mistake each names

Appending the wrong type is `io_invalid`; reading into the wrong destination is
`io_format`. The file is identical in both cases and the difference is whose
mistake it is - the call, or the file - which is the distinction `1-18B`
introduced `io_format` for. The writer checks storage class, element class,
element width, rank and every fixed extent on each append and writes nothing on
a mismatch.

Reopening for append is stricter than loading, and had to be. A load lets a
destination reconstruct an extent it declared dynamic; an append may not,
because the records already in the file carry a shape prologue the new ones
would have to carry too. So the reopen demands an identical schema where a load
demands a compatible one.

## What the implementation shares rather than copies

The per-record read (`bud_read_one_record`) and the payload run assembly
(`bud_assemble_runs`) were factored out of `bucle_bud_save`/`bucle_bud_load`
rather than reimplemented: a snapshot IS one record, so the two paths differ
only in how they reach the frame. On the language side
`buchar_bud_describe_value` now serves five call sites - `savebin`, `loadbin`,
`append`, `next` and `read` - which is what keeps one copy of the element-code
table. Five copies of a table that must agree with the format reference is the
hand-sync trap this campaign has already had to document twice.

The fragment stopped being stateless and allocation-free, and both changes stay
inside DG-1-18-D: every byte of a stream's state lives in that handle's own ARC
payload, and the one allocation - the footer index of a non-uniform stream -
takes RUNTIME-8's checked door. The file header records why that is not a breach
of DG-1-18-C3, which is about I/O failures rather than about an exhausted heap.

## `at` is a keyword, so the indexed read is `read`

The natural spelling for an indexed read is `at`, and `at` is already a BUCHAR
keyword: it introduces the index clause of a for header, `for v at i in xs`. A
member name has to be an identifier, so `r.at(...)` is a syntax error before
semantics ever sees it. `r.read(index, ref target)` is the spelling, and it
pairs with `next` better than `at` would have.

## A defensive fix the review found rather than a test

Reopening a file that carried a footer index discards it, and this writer has no
truncate door. If such a stream came back observed-uniform, the close would
write no new index and the discarded one's tail bytes would survive after the
last record - which the next reader counts as a partial tail. Our own writer
cannot produce it, because it writes an index only for a stream whose records
differ in size and such a stream comes back from the frame walk. Another writer
of this format can, so the reopen rebuilds the index from the stride and forces
one at close, which is always at least as long as the one it replaced.

## Validated

BUCHAR compile **928/928 parity** (`--strategy parity --jobs auto --build dev`),
with the eight new cases passing in both modes; **923/923 under
`--execution jit --jobs 4`** with the five `exe_only` fixture cases reported as
skips; BUCHAR frontend 2/2. PASCALLI 101/101 and 36/36; BUBAS 17/17 and 15/15.

`check_runtime_fragments.py` reports *runtime fragment mechanism holds* across
its 70 per-fragment and per-program checks, and **no CRT name was added**: the
`bucle_bud_rt` external set gained only `realloc` and `memset`, both already
`ALLOWED_CRT` doors, so that list is untouched. The ABI baseline gained **exactly the twenty new symbols and lost
none**, with every harvested signature matching the description.
`idempotence --language buchar` idempotent, 66 indexed files matching the stable
tree after `submit`.

The five heap-balance cases were verified NOT to be vacuous. Deleting the body
of `bud_offsets_free` and rebuilding made `t945` fail with
`HEAPTRC: memory leak: 2 block(s) still allocated at exit (allocs=57, frees=55)`,
which is the footer index of the two sparse streams - so the probe observes this
allocation rather than passing over it. The change was reverted and the case
re-passes.

The fixture generator was extended to a second implementation of the stream
half: `--verify` now locates the footer index, validates its trailer, checksum
and every offset against the frames it walked, and cross-checks
`FLAG_COUNT_VALID` and `FLAG_FIXED_RECORDS` against what the file actually
holds. It accepts the compiler's own uniform, varying, static-array and sparse
streams, and the six new committed fixtures each fail exactly one obligation.

## Remaining risk

The record vocabulary is `1-18B`'s and no wider: a multi-field record and a
record containing a string, list or set are `1-18E`'s, and each is refused with a
DEFERRAL naming it. A bare scalar record is refused for a smaller reason - the
descriptor codec accepts a composite node over a scalar and not a lone scalar
root - and `1-18E` retires that with the same widening `savebin` needs.

An append that fails mid-record leaves the file with a torn frame; the reader
recovers the prefix and reports it, and nothing rewrites the file in place. A
`binwriter` whose open failed is a live handle in the closed state, so every
later call on it reports `io_closed` rather than terminating.

**Files changed.** `src/compiler/backend/runtime/fragments/bucle_bud_rt.c`,
`src/compiler/backend/runtime/bucle_abi.json`,
`src/compiler/backend/runtime/runtime_fragment.cpp`,
`include/bucle/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp`,
`languages/buchar/sem/buchar_sem.json`,
`languages/buchar/sem/src/json_hooks.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`,
`docs/references/architecture/bud_format_reference.md`,
`docs/references/phases/buchar-1-18.md`,
`docs/languages/buchar/overview/language_ai_guide.md`, `docs/todo.md`,
`docs/done.md`, `tests/buchar/fixtures/bud/generate_bud_fixtures.py`,
`tests/runtime/runtime_abi_baseline.json`, six new committed `.bud` fixtures,
and cases `t943`-`t950`.

**Generated files regenerated.** `bucle gen --language buchar` and
`bucle submit --language buchar --what all`, 66 files promoted;
`languages/buchar/sem/src/package.cpp` is the one whose content changed.
