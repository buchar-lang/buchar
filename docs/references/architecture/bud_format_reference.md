<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUD Format Reference - version 1

`.bud` is BUCLE's portable native binary container. It carries a value of a
BUCLE language's type - one value for a snapshot, a sequence of them for a
stream - together with a structural description of that type, so a reader can
say what a file holds and refuse a file that holds something else.

This document is the canonical authority for the bytes. Runtime output is
evidence, never the contract: a disagreement between an emitted file and this
document is a defect in the runtime.

Approved by DG-1-18-B and DG-1-18-I. Written before implementation rather than
derived from it, because a format version bump after files exist is the one
thing a scientific format may not casually do.

## Source Files

* `src/compiler/backend/runtime/fragments/bucle_bud_rt.c`
* `src/compiler/backend/runtime/fragments/bucle_io_rt.c`
* `src/compiler/backend/runtime/fragments/bucle_rt_platform.h`
* `docs/references/architecture/runtime_abi.schema.json`

## Ownership

The format is BUCLE's, not any one language's (DG-1-18-I). Its vocabulary is
defined in terms of storage classes and scalar widths, never in terms of a
language's spelling: nothing below says `vector`, `float`, or `savebin`. A
BUCHAR-written file is readable by any BUCLE language whose types match
structurally, and a language acquires `.bud` by adding a surface over this
container rather than by adding a second format.

Layout knowledge stays where it already lives. The runtime that writes these
bytes receives a neutral block - a base pointer, a rank, an extent vector, an
element width and an element class - assembled at the call site by the language
that owns the collection. No BUCLE runtime declares a language collection
struct, and no language declares a byte of this format.

## Design rules

Seven rules decide every byte below. Each is a DG-1-18-B answer, restated as the
property a reader can check.

1. **Little-endian fixed-width metadata.** Every multi-byte field is stored
   little-endian, whatever the host is. Version 1 defines no big-endian mode; a
   big-endian host byte-swaps on the way in and out rather than writing its own
   order.
2. **No ABI struct dumps, ever.** No field below is `sizeof` or `offsetof` of
   anything in the compiler or in a language runtime. Padding is never written.
   A struct that gains a field does not change a single byte of an existing
   file.
3. **One canonical dense representation.** Row-major, element after element, no
   per-element framing and no alignment padding.
4. **Framed records with a committed length.** Every record states its payload
   length before the payload and repeats it after, so a reader can walk forward
   from the header and backward from the end, and can tell a truncated tail from
   a complete file.
5. **A checksum on every record, always.** Framing detects truncation; it cannot
   detect bit rot. Simulation output sits on spinning storage for months, which
   is the failure this costs four bytes and one pass to catch.
6. **A descriptor tree from version 1, carrying names as well as structure.** A
   reader says which field was renamed, moved or retyped, not merely that the
   shapes disagree.
7. **Hard refusal of a forward file.** An unknown major version, an unknown
   minor version, or an unknown flag bit is refused before a single payload byte
   is interpreted. A newer writer's file is not guessed at.

## Conventions

```text
u8  u16  u32  u64    unsigned little-endian integers of 1, 2, 4, 8 bytes
i64                  signed two's-complement little-endian, 8 bytes
f32  f64             IEEE-754 binary32 / binary64, little-endian
```

Offsets are byte offsets from the start of the file. Nothing in this format is
alignment-constrained: every transfer is a byte copy, so a reader may read a
payload straight into its destination at any file offset. Padding therefore
never appears, which removes a whole class of encoder bug.

`crc32` is the IEEE 802.3 CRC-32 used by zlib, gzip and PNG: reflected input and
output, polynomial `0xEDB88320`, initial value `0xFFFFFFFF`, final XOR
`0xFFFFFFFF`. It is chosen over a faster non-standard hash for two practical
reasons - a fixture can be verified with `zlib.crc32` in three lines of Python,
and every hex editor and archive tool already knows it - and over CRC-32C
because the fragment compiles at the portable baseline, where the hardware
instruction that makes CRC-32C attractive is unavailable anyway.

## File layout

```text
+--------------------------+  offset 0
| file header    64 bytes  |
+--------------------------+  descriptor_offset
| descriptor block         |
+--------------------------+  first record offset
| record 0                 |
| record 1                 |
| ...                      |
+--------------------------+  index_offset      (present only at clean close)
| footer index             |
| footer trailer 24 bytes  |
+--------------------------+  end of file
```

The first record begins immediately after the descriptor block. There is no
padding between the three regions.

### File header

Exactly 64 bytes, at offset 0.

| Offset | Size | Field | Notes |
| --- | --- | --- | --- |
| 0 | 8 | `magic` | `89 42 55 44 0D 0A 1A 0A` |
| 8 | 2 | `version_major` | 1 |
| 10 | 2 | `version_minor` | 0 |
| 12 | 4 | `header_bytes` | 64 |
| 16 | 4 | `flags` | see below |
| 20 | 4 | `descriptor_bytes` | length of the descriptor block |
| 24 | 8 | `descriptor_offset` | 64 in version 1 |
| 32 | 4 | `descriptor_crc` | `crc32` of the descriptor block |
| 36 | 4 | `container_kind` | 0 snapshot, 1 stream; see below |
| 40 | 8 | `record_fixed_bytes` | payload size of every record, or 0 when records vary |
| 48 | 8 | `record_count` | authoritative only when `FLAG_COUNT_VALID` is set |
| 56 | 4 | `reserved1` | 0 |
| 60 | 4 | `header_crc` | `crc32` of bytes 0 through 59 |

The magic is PNG's trick and it earns its eight bytes. `0x89` fails a 7-bit
transfer. `BUD` identifies the container to a human and to `file(1)`. `0D 0A`
detects a CRLF translation, which is precisely what would corrupt a `.bud`
opened in text mode on this platform. `0x1A` stops a DOS `type` from spilling
binary over a terminal. The trailing `0A` detects the reverse translation.

`record_count` is a hint unless `FLAG_COUNT_VALID` says otherwise, and this is
what lets a stream append without rewriting its header. A writer sets the flag
and the count only at a clean close, or at the single write of a snapshot. A
reader that finds the flag clear recovers the count as described under
[Recovery](#recovery).

### Flags

| Bit | Name | Meaning |
| --- | --- | --- |
| `0x00000001` | `FLAG_COUNT_VALID` | `record_count` is authoritative |
| `0x00000002` | `FLAG_FIXED_RECORDS` | every record has `record_fixed_bytes` payload bytes |
| `0x00000004` | `FLAG_FOOTER_INDEX` | a footer index and trailer are present |
| `0x00000008` | `FLAG_SHARED_LEAVES` | a payload may contain a back-reference |
| others | reserved | must be zero |

**A reader refuses a file with any unknown bit set**, naming the bit. This is
the growth room that lets a later slice extend the container without adding a
header field or bumping the version: an older reader meets a file it genuinely
cannot interpret and says so, instead of reading a payload it will misparse.

### Container kind

| Value | Name | Written by | Read by |
| --- | --- | --- | --- |
| 0 | `SNAPSHOT` | the one-shot whole-value writer | the one-shot whole-value reader |
| 1 | `STREAM` | the appendable record writer | the record reader |
| others | reserved | - | refused |

Every surface built on this container comes in a complementary pair, and a
canonical program reads a file with the complement of whatever wrote it. This
field is what lets the container enforce that instead of hoping for it: a
snapshot reader meeting a thousand-record stream reports *this file was written
as a record stream, open it with the stream reader* rather than silently
returning the first record, and a stream reader meeting a snapshot says the
reverse.

Record count cannot serve in its place. A stream that appended exactly one
record and closed cleanly is byte-indistinguishable from a snapshot in every
other header field, so the one case where the mistake is most likely to go
unnoticed is exactly the one a count-based check cannot catch.

The field is fixed at creation and never rewritten. An unknown value is refused
with the forward-file diagnostic, for the reason under
[Flags](#flags): a container kind this reader does not implement is a file it
cannot interpret, not one to guess at.

### Descriptor block

The type of one record, as a tree.

```text
+--------------------------+
| node_count      u32      |
| name_bytes      u32      |
| node stream              |   preorder, node_count nodes
| name pool                |   name_bytes of UTF-8, no separators
+--------------------------+
```

A name is referenced as `u32 name_offset` into the pool plus `u16 name_length`,
never as an inline string, so an identical field name spelled in twenty records
is stored once.

#### Node stream

Nodes appear in preorder: a node, then its children in order. Every node begins
with a `u8` type code, and its remaining fields are fixed by that code.

| Code | Name | Fields after the code | Children |
| --- | --- | --- | --- |
| `0x01` | `I8` | - | 0 |
| `0x02` | `I16` | - | 0 |
| `0x03` | `I32` | - | 0 |
| `0x04` | `I64` | - | 0 |
| `0x05` | `U8` | - | 0 |
| `0x06` | `U16` | - | 0 |
| `0x07` | `U32` | - | 0 |
| `0x08` | `U64` | - | 0 |
| `0x10` | `F32` | - | 0 |
| `0x11` | `F64` | - | 0 |
| `0x18` | `C64` | - | 0 |
| `0x19` | `C128` | - | 0 |
| `0x20` | `BOOL` | - | 0 |
| `0x21` | `CHAR` | - | 0 |
| `0x22` | `ENUM` | `u8 width`, `u32 name_offset`, `u16 name_length` | 0 |
| `0x30` | `FIXSTR` | `u32 capacity` | 0 |
| `0x40` | `STR` | - | 0 |
| `0x50` | `SARRAY` | `u8 rank`, `rank x u64 extents` | 1 element |
| `0x51` | `DARRAY` | `u8 rank`, `rank x u64 extents` | 1 element |
| `0x52` | `LIST` | - | 1 element |
| `0x53` | `SET` | - | 1 element |
| `0x54` | `COO` | `u8 rank`, `rank x u64 extents` | 1 element |
| `0x55` | `CSR` | `u64 rows`, `u64 cols` | 1 element |
| `0x60` | `RECORD` | `u16 field_count`, `field_count x (u32 name_offset, u16 name_length)` | `field_count` |
| `0x61` | `TUPLE` | `u16 element_count` | `element_count` |
| `0x70` | `VARIANT` | `u16 alternative_count` | `alternative_count`, in tag order |
| `0x71` | `ASSOC` | - | 2: key, then value |

The codes are deliberately not a compiler enumeration's ordinals. `TypeKind` is
an internal enum whose members are inserted where they read best; a file written
last year may not be reordered by that. The mapping between the two is a table
in the writer, and a code is never reused for a different meaning.

An extent of `0` in `SARRAY`, `DARRAY`, `COO` or a `CSR` dimension means the
extent is **dynamic**: it is not part of the schema and its actual value is
carried in each record. A nonzero extent is **fixed**: it is part of the schema
and a record never repeats it. This is what makes "dynamic extents may be
reconstructed; fixed extents must match" a property of the container rather than
a rule the reader has to be told.

Which of the two a writer chooses is a property of the source type, and the test
is whether the extent is a *guarantee* or a *starting value*. A compile-time
shaped array guarantees its extents for the life of the value, so they are the
schema and a file that disagrees is refused. A heap collection whose extents are
runtime state does not, even where its declaration names a size - it can be
resized, and its type says only how many axes it has - so its extents are
dynamic and travel with each record. Writing the declared size into the schema
there would refuse a legitimately resized value, which is a false refusal rather
than a strict one.

`C64` and `C128` are complex scalars: two components in `(real, imaginary)`
order, `f32` each and `f64` each respectively. They are scalars here for the
same reason they are scalars in the semantic model - the pair is a
representation, not a source-visible aggregate.

`STR`, `ASSOC` and `VARIANT` are part of version 1's vocabulary and are not
written by the dense slice. Reserving them here in advance is the point, and
version 1 now holds every code it named: the general serializer and both
halves of BUCHAR/1-36 added their nodes without a header field and without a
format version, because there was nothing left for any of them to add.

#### Structural digest

`descriptor_crc` in the header is `crc32` over the whole descriptor block. It
answers "is this the same schema?" in one comparison. It never answers "what
changed" - that is the reader's structural walk, which produces the specific
diagnostic and is the reason names are carried at all.

### Record frame

```text
+--------------------------+
| REC magic       u32      |  0x01434552  ("REC" 0x01)
| payload_bytes   u64      |
| frame_crc       u32      |  crc32 of the 12 bytes above
| payload_crc     u32      |  crc32 of the payload
| payload                  |  payload_bytes bytes
| payload_bytes   u64      |  repeated
+--------------------------+
```

The prologue is 20 bytes and the epilogue is 8, so a record occupies
`28 + payload_bytes`.

`frame_crc` covers the length before the length is used. Without it a corrupt
length field sends the reader to an arbitrary offset, and the payload checksum
then validates the wrong bytes. The repeated trailing length is what makes a
backward walk possible and what makes a partial tail detectable without a footer
index: a complete record's trailing length agrees with its leading one and lands
exactly on the next record's magic or on end of file.

### Payload encoding

A payload is the descriptor tree's preorder encoding of one value.

| Node | Payload |
| --- | --- |
| scalar | its fixed width, little-endian |
| `BOOL` | one byte, `0` or `1` |
| `CHAR` | one byte |
| `ENUM` | its ordinal, at the declared width |
| `FIXSTR` | `u32 length`, then `capacity` bytes with unused bytes zeroed |
| `STR` | `u64 length`, then `length` bytes; or a back-reference |
| `SARRAY`, `DARRAY` | dynamic extents in axis order as `u64`, then the elements row-major |
| `LIST`, `SET` | `u64 count`, then the elements |
| `COO` | dynamic extents, `u64 nnz`, `nnz x rank` coordinates as `i64` interleaved by entry, then `nnz` values |
| `CSR` | dynamic dimensions, `u64 nnz`, `rows + 1` row offsets as `i64`, `nnz` column indices as `i64`, then `nnz` values |
| `RECORD`, `TUPLE` | its children in order |
| `ASSOC` | `u64 count`, then `count` key/value payload pairs, interleaved |
| `VARIANT` | `u64 tag`, then the payload of the alternative that tag names |

`VARIANT` is `TUPLE`'s node shape and `LIST`'s payload discipline, which is the
point of it: a reader that implements those two implements this. **The tag is
an INDEX into the node's children**, counting from 0 in the order the
descriptor states them, so a file says which alternative it holds without
naming a type and without a reader learning one language's spelling for it.

A tag no child answers is refused, and it must be checked before it is used to
select anything: a fabricated tag that reached a jump would read one
alternative's bytes as another's, which is a type confusion the checksums
cannot see. Alternative names are deliberately absent - an alternative is a
type and its node code already spells it - so a `VARIANT` interns nothing in
the name pool.

The tag is a `u64` like every other count in this format, rather than the one
byte four alternatives need. Seven saved bytes per variant is not worth a
second width rule, and a narrow tag would need either a width field or a
reader that guesses.

**A `VARIANT` carries no presence tag.** It is an inline value like a `RECORD`,
not a pointer, so there is nothing there that can be absent; whether an
ALTERNATIVE is heap-managed is that alternative's own business and its own
payload's tag.

An `ASSOC` pair is a key payload immediately followed by its value payload,
rather than a run of keys followed by a run of values. Interleaving is what
lets a reader hand one completed pair at a time to the owning language's own
insertion, which is how `LIST` and `SET` are already rebuilt; two runs would
oblige a reader to hold one of them entire before it could insert anything,
and nothing in this format seeks backwards. A future dense map over a
POD key and a POD value wants the opposite layout and may have a code of its
own; it may not reuse this one.

**A repeated key is applied in file order, and the last occurrence wins.** No
writer of this format emits one - a writer walks the occupied slots of a hash
table, where a key appears once - so a file carrying a duplicate was written
by something else. It is admitted rather than refused because it can be
rebuilt faithfully under a stated rule, which is the line this container
draws everywhere: a shared leaf is refused because rebuilding it would
silently lose the identity the encoding promises, while a duplicate key loses
nothing a rule cannot state. A reader must therefore use an insert-or-replace
operation, never a strict insert that fails or aborts on a key already
present.

A heap-managed node - `LIST`, `SET`, `ASSOC`, and a `DARRAY` reached inside a
walked value - is a POINTER in the owning language, so its payload begins with one
more byte than the table above states:

| Tag | Meaning |
| --- | --- |
| `0x00` | the leaf is absent; nothing follows |
| `0x01` | the leaf's payload follows, as the table states |
| `0xF0` | a back-reference follows, in place of the payload |

**Which encoding a record uses is decided by its root, and the descriptor says
which.** A root whose storage class is dense or sparse over a scalar carries the
bulk encoding, with no presence tag anywhere in it: the value is one contiguous
run and there is nothing in it that can be absent. Every other root is walked,
and every heap-managed node inside it carries the tag. A reader derives the same
answer the writer did, from the descriptor alone, with one exception a file
cannot state: a scalar whose canonical width here is not the language's
in-memory width is walked rather than bulk-transferred, because a run of them is
not a contiguous run of its own encoding. `CHAR` is the only such code today,
and only for a language that holds a character wider than one byte.

Neither half of that case is reachable, and both halves have to be for it to be
exercised: `char` is not a BUCHAR type, and PASCALLI, which has one, has no
`.bud` surface. The converting primitive is therefore written and unexercised,
so whoever makes the pair reachable owns the round-trip case. A narrow INTEGER
used to look like the same situation and was not - it is stored at its declared
width and encoded at that width, so it takes the bulk path like any other
scalar; the codes that said otherwise were a defect, fixed by BUCHAR/1-31.

**The dense fast path is a property of this encoding, not a special case.** When
a `SARRAY` or `DARRAY` element is a scalar whose canonical encoding equals its
in-memory representation, the elements are one contiguous run of
`count x width` bytes and the transfer is a single bulk copy in both directions.
No per-element work is performed and none is permitted: a walker that visits a
million doubles one at a time is a defect here even though it produces identical
bytes.

`COO` preserves duplicate coordinates rather than merging them, because merging
is a semantic operation the owning collection performs at finalisation and a
container must not perform it silently. `CSR` reconstructs directly from the
three stored arrays; it is never rebuilt through a coordinate list.

#### Back-reference

Reserved by DG-1-18-J1 and defined here so that the slice which emits it adds
nothing to the container. Where a `STR`, `LIST`, `SET` or other heap-managed
leaf's payload would begin, a writer may instead emit:

```text
u8  0xF0
u64 leaf_id
```

`leaf_id` is the ordinal of the leaf's first appearance in this file's payload
stream, counting from 0 and counting only leaves the writer entered into its
identity table. A file containing any back-reference sets `FLAG_SHARED_LEAVES`,
so a reader that does not implement them refuses the file at the header rather
than misreading `0xF0` as a length byte.

**Reserved, and declined by the reader in this repository.** The encoding is
specified here in full and is not written or read by BUCLE today, and the reason
is a property of the reader rather than of the format. A collection is rebuilt
through the owning language's own insertion, an insertion copies in, and a
copy-in deep-clones a collection leaf - so two elements installed from one
object come back as two objects whatever the file said, and the promise the
encoding exists to keep would be silently broken. The container therefore
reports `BUCLE_IO_FORMAT` on meeting `0xF0`, and reports `BUCLE_IO_INVALID`
rather than emitting one for a value that shares a leaf, so that no writer of
this implementation can produce a file it will not read.

Delivering the promise needs an insertion that can adopt a leaf rather than copy
it, which is a language capability and not a container one. The encoding stays
reserved for the phase that adds it; a file written by some other implementation
that does have it is refused here by name rather than misread.

**The reader in this repository therefore keeps no identity table at all.**
Since nothing consults one - every `0xF0` is refused where it is met - a table
built on read would be a per-record allocation with no reader, so the read
direction registers nothing. The WRITE direction keeps its table: it is what
detects a repeat and reports `BUCLE_IO_INVALID` instead of following a shared
graph forever. The phase that delivers the promise restores the read half with
the semantics it decides on.

The identity table's ordinals are positional and carry no type, so a reader that
does implement them owes one check this document did not previously state: the
leaf an ordinal names must be the same descriptor node as the node being read.
Without it a file can install a value of one type where another belongs, which
is a type confusion the checksums cannot see.

### Footer index

Written only at a clean close, and only for a stream. Its presence is
`FLAG_FOOTER_INDEX`, and presence is a writer's choice rather than an
obligation: a stream whose records all have one payload size is located by
`FLAG_FIXED_RECORDS` and `record_fixed_bytes` arithmetically, so an index there
would cost eight bytes per record to answer a question multiplication already
answers. **The index exists exactly when the stride does not.** A reader must
therefore handle both, and must not infer from a missing index that a stream was
abandoned - `FLAG_COUNT_VALID` is what says a close was clean.

```text
+--------------------------+  index_offset
| record_count x u64       |  offset of each record frame
+--------------------------+
| index_offset    u64      |
| record_count    u64      |
| index_crc       u32      |  crc32 of the offset array
| BUDF magic      u32      |  0x46445542  ("BUDF")
+--------------------------+  end of file
```

The trailer is 24 bytes at the very end of the file, so a reader seeks 24 bytes
back from the end, checks the magic, and reaches the index in one further seek.
An indexed reader answers "record 40 000" with one seek rather than 40 000.

## Reader obligations

Validation is ordered, and the order is the contract. Each step's failure is a
distinct diagnostic; none of them is a trap, and every one of them reports a
category in the neutral `BUCLE_IO_*` vocabulary of `bucle_rt_platform.h` and
latches it on the handle exactly as any other I/O failure does. A structural
failure - every step below except 1 and 5's bounds check - reports
`BUCLE_IO_FORMAT`: the file was reached and read, and what it contains is not
what it claims. How a language spells that category on its own surface is the
language's business, not this container's.

1. The file is at least 64 bytes, and `magic` matches. Otherwise: not a `.bud`
   file.
2. `version_major` is 1 and `version_minor` is not greater than the reader's.
   Otherwise: written by a newer version of the format.
3. No unknown `flags` bit is set. Otherwise: written by a newer writer, naming
   the bit.
4. `header_crc` matches. Otherwise: the header is corrupt.
4b. `container_kind` is one this reader implements, and is the one this
   operation reads. Otherwise: the file was written by the complementary
   writer, named in the diagnostic.
5. `descriptor_offset` and `descriptor_bytes` lie inside the file, and
   `descriptor_crc` matches. Otherwise: the descriptor is corrupt.
6. The descriptor parses: `node_count` nodes are consumed exactly, every name
   reference lies inside the pool, and no unknown type code appears.
7. The descriptor is structurally compatible with the destination type. A
   mismatch names the path and both sides - the field, its position, what the
   file says and what the destination expects.
8. Per record: the frame magic matches, `frame_crc` matches, `payload_bytes` fits
   inside the file, `payload_crc` matches, and the trailing length agrees with
   the leading one.
9. Per record: each dynamic extent is non-negative and the payload length is
   exactly what the descriptor and those extents predict. A payload longer or
   shorter than its own schema is refused rather than truncated.

9a. For a walked record, whose length no schema predicts: the walk consumes the
   frame exactly, no primitive reads past the declared payload length, and every
   count and extent is bounded by the bytes the record has left before anything
   is built from it. Every element costs at least one payload byte, so a larger
   count describes a payload the file does not contain. The bound is on the
   count rather than on the allocation it leads to, because the allocation
   belongs to the language, whose checked doors abort a program that asked for
   too much - which is the right answer for a program and the wrong one for a
   file that lied.

9b. For `COO` and `CSR`, the index blocks describe a well-formed structure.
   Every COO coordinate lies inside its extent. A CSR's row offsets begin at 0,
   never decrease, and end at `nnz`; its column indices lie inside the column
   count and strictly ascend within a row.

Nothing is allocated and nothing in the destination is mutated before step 9
passes for the record being read. A failed load leaves its destination as it
found it.

**The dense payload is therefore READ TWICE, and that is a requirement rather
than an implementation detail.** A dense transfer reads straight into the
destination, so a checksum computed on the way in is computed after the bytes
have already landed - and a heap destination has been resized before that, so
its previous contents are gone whatever the verdict. A reader streams the
payload once through a fixed scratch to compute `payload_crc`, compares it,
seeks back, and only then sizes the destination and performs the single bulk
transfer, with no checksum arithmetic on that pass. The cost is one extra
sequential read; the alternatives are a payload-sized temporary buffer, which
gives up the property the fast path exists for, or a promise this document does
not keep. A walked record needs no second pass: it reconstructs into a
temporary the language supplies and commits on `BUCLE_IO_OK`.

The record reader is one function, so a record stream inherits the second pass
exactly as a snapshot does: `binreader.read(40000)` verifies before it writes,
and its cost is the same one extra read of that record's payload alone.

Step 9b runs last, after the checksums, and the order carries information. A
checksum proves a file arrived as it was written; it says nothing about whether
what was written is a well-formed structure. A CSR whose row offsets do not
ascend would load intact and then break a reader's binary search at the first
query - a crash arbitrarily far from the load that caused it - so the structure
is checked while the file can still be refused. Running it after the checksums
keeps the two diagnoses apart: an index block that fails its checksum is
*corrupt*, and reporting it as *malformed* would send a reader looking for a
writer defect that is not there.

This is not the container knowing a language's layout. `COO` and `CSR` are
storage classes of this format, and these are the properties this document says
they have. A duplicate coordinate is not among them: COO preserves duplicates,
because merging them is the owning collection's finalisation step and a
container that did it silently would change the value it was asked to restore.
CSR cannot represent one, which is what the strict ascent within a row also
rules out.

The structural comparison in step 7 is the serialized form of the same question
`areTypesStructurallyEquivalent` asks of two live types: same kind, same
children in order, same extents where fixed. Names participate in the
*diagnostic*, not in the verdict - a renamed field with an identical layout is a
compatible file with a warning-grade explanation available, and whether the
surface treats it as an error is a language decision, not the container's.

## Recovery

A file whose writer did not close cleanly has no footer index and no valid
`record_count`. It is still readable.

**Fixed-size records.** `FLAG_FIXED_RECORDS` and `record_fixed_bytes` give a
frame stride of `28 + record_fixed_bytes`. The count is
`(file_length - first_record_offset) / stride` and the remainder must be zero. A
nonzero remainder is a partial tail: the complete prefix is readable and the
tail is refused, never rounded away.

**Variable-size records.** The reader walks forward from the first record,
validating each frame as in step 8 above. The walk stops at the first frame that
fails, and everything before it is the recovered prefix. This is what the
committed length marker and the per-record checksum exist for: a torn write
produces a frame whose checksum or trailing length disagrees, and the reader
knows precisely where the good data ends.

A recovered file is never rewritten in place by a reader.

## Worked example

The canonical fixture: a rank-1 compile-time-shaped array of three `f64`,
written as one record - the byte-level form of a snapshot of `[1.0, 2.0, 3.0]`.
Its extent is fixed because the source type guarantees it; a heap collection
holding the same three values writes `DARRAY`, a dynamic extent, and a shape
prologue of one `u64` ahead of the payload.

```text
offset 0x0000   file header, 64 bytes
  89 42 55 44 0D 0A 1A 0A       magic
  01 00                         version_major = 1
  00 00                         version_minor = 0
  40 00 00 00                   header_bytes = 64
  03 00 00 00                   flags = FLAG_COUNT_VALID | FLAG_FIXED_RECORDS
  13 00 00 00                   descriptor_bytes = 19
  40 00 00 00 00 00 00 00       descriptor_offset = 64
  B3 65 FD 6A                   descriptor_crc = 0x6AFD65B3
  00 00 00 00                   container_kind = SNAPSHOT
  18 00 00 00 00 00 00 00       record_fixed_bytes = 24
  01 00 00 00 00 00 00 00       record_count = 1
  00 00 00 00                   reserved1
  F3 E9 4C 30                   header_crc = 0x304CE9F3

offset 0x0040   descriptor block, 19 bytes
  02 00 00 00                   node_count = 2
  00 00 00 00                   name_bytes = 0
  50                            SARRAY
  01                            rank = 1
  03 00 00 00 00 00 00 00       extent[0] = 3, fixed
  11                            F64

offset 0x0053   record 0, 52 bytes
  52 45 43 01                   REC magic
  18 00 00 00 00 00 00 00       payload_bytes = 24
  2F 35 22 C1                   frame_crc = 0xC122352F
  24 E8 25 5B                   payload_crc = 0x5B25E824
  00 00 00 00 00 00 F0 3F       1.0
  00 00 00 00 00 00 00 40       2.0
  00 00 00 00 00 00 08 40       3.0
  18 00 00 00 00 00 00 00       payload_bytes, repeated

135 bytes.
```

Three properties of that dump are the whole design in miniature.

The payload carries no extent prologue. The single extent is fixed in the
schema, so it is stated once in the descriptor and never repeated per record -
which is what makes a stream of ten thousand frames pay 19 bytes for its shape
rather than 80 000.

The three doubles are one contiguous run at offset `0x67`. A reader loads them
with one copy directly into the destination buffer; nothing walks them.

Every one of the four checksums is an ordinary `zlib.crc32`, so the fixture is
verifiable without the compiler:

```python
import zlib, struct
blob = open("u.bud", "rb").read()
assert zlib.crc32(blob[0:60]) == struct.unpack_from("<I", blob, 60)[0]
```


## What later slices add, and what they may not

The container is finished. The slices that follow add surface and payload
vocabulary, and each of them is already accounted for above.

| Slice | Adds | Uses |
| --- | --- | --- |
| dense snapshots | `SARRAY`, `DARRAY`, `COO`, `CSR` and the scalar codes | `SNAPSHOT`, one record, `FLAG_COUNT_VALID` and `FLAG_FIXED_RECORDS` |
| record streams | append without a header rewrite, the footer index, recovery | `STREAM`, the index, the trailing length, `FLAG_FOOTER_INDEX` |
| general aggregates | `STR`, `LIST`, `SET`, `RECORD`, `TUPLE`, the back-reference | `FLAG_SHARED_LEAVES` |
| associative containers | `ASSOC`, its interleaved pairs, the last-wins duplicate rule | code `0x71`, the presence tag |
| variant | `VARIANT`, its `u64` tag, the tag-is-an-index rule | code `0x70` |

None of them may add a header field, change a flag's meaning, reuse a type code,
add a container kind whose reader is not its writer's complement, or increment
`version_major`. If one has to, this document got the container
wrong and that is the finding, not the workaround.

**The general-aggregate slice added none of them, which is what the row above
was predicting.** Three consequences of building it are worth recording here,
because each is a property a reader of this document would otherwise have to
infer from an implementation.

**A descriptor block is built by the compiler, not by the runtime.** A
descriptor describes a TYPE, and a type is a compile-time fact, so the language
walks it once while compiling and hands the finished bytes to the container. The
container parses a block, compares two of them, and decides from the parse alone
whether a shape can be bulk-transferred. Nothing in the container knows what a
`record` is - only that node code `0x60` has children and that its children's
names live in the pool. The dense vocabulary encodes identically either way, so
files written before and after the change are byte-compatible.

**A walked record's payload is streamed, and obligation 9 still holds in full.**
The dense path predicts a payload's length from the descriptor and the record's
extents, so it can check that length before it allocates. A walked payload's
length is data - a string's bytes, a list's count - and cannot be predicted, so
its checksum is verifiable only after the walk has already built the value. The
container therefore reconstructs into a value the language supplies as a
temporary, and the language commits it to the destination only on
`BUCLE_IO_OK`, releasing a half-built one otherwise. *A failed load leaves its
destination as it found it* is exactly as true for a walked record as for a
dense one, and it costs no payload buffer. The write direction is the mirror
image: a frame's length and checksums are written as placeholders, the payload
is streamed, and the prologue is patched from the walk's own totals rather than
measured by walking the value twice.

**A back-reference is written for a mutable heap leaf and not for a string.**
The encoding permits either - a writer *may* emit one where a heap leaf's
payload would begin - and the reason to distinguish is the one this document
already gives for why sharing matters at all. A string is immutable, so a shared
one and a copied one are indistinguishable to a program and the sharing is not
worth a table entry. A `list` or a `set` is mutable and shared by retain, so
writing it twice would split one object into two on reload and change program
meaning. The identity table is per RECORD rather than per file, which is a
deliberate narrowing of "counting from 0 across this file's payload stream": a
stream's records are independently addressable, and a back-reference reaching
into an earlier record would make a seekable format sequential.
