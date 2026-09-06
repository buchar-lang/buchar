#!/usr/bin/env python3
"""Generate and verify the committed `.bud` byte fixtures.

BUCHAR/1-18B. `docs/references/architecture/bud_format_reference.md` is the
canonical authority for these bytes; this script is a second, independent
implementation of it, and that is the point of writing it at all.

Two jobs, and the second is the one that pays
---------------------------------------------
`--write` emits the fixture set: one valid file and thirteen malformed ones,
each corrupting exactly one property so that a failing case names one reader
obligation rather than "the file is bad". A malformed fixture is derived from
the valid file by a single documented mutation, so the set cannot drift apart.

`--verify FILE` reads a `.bud` the way the specification says a reader must,
in the specification's order, and reports the first obligation the file fails.
Run against the compiler's own output it is an independent check that the C
runtime and the document agree - which no golden comparing the runtime to
itself can ever be. A divergence found here is a defect in whichever of the two
the document does not describe.

Nothing here imports the compiler, and nothing here is generated from it.

Usage:
    python tests/buchar/fixtures/bud/generate_bud_fixtures.py --write
    python tests/buchar/fixtures/bud/generate_bud_fixtures.py --write --out DIR
    python tests/buchar/fixtures/bud/generate_bud_fixtures.py --check
    python tests/buchar/fixtures/bud/generate_bud_fixtures.py --verify FILE
"""

import argparse
import struct
import sys
import zlib
from pathlib import Path

HERE = Path(__file__).resolve().parent

MAGIC = bytes([0x89, 0x42, 0x55, 0x44, 0x0D, 0x0A, 0x1A, 0x0A])
REC_MAGIC = 0x01434552          # "REC" 0x01
FOOTER_MAGIC = 0x46445542       # "BUDF"

HEADER_BYTES = 64
FRAME_PROLOGUE = 20
FRAME_EPILOGUE = 8
FOOTER_TRAILER = 24

VERSION_MAJOR = 1
VERSION_MINOR = 0

FLAG_COUNT_VALID = 0x00000001
FLAG_FIXED_RECORDS = 0x00000002
FLAG_FOOTER_INDEX = 0x00000004
FLAG_SHARED_LEAVES = 0x00000008
KNOWN_FLAGS = (FLAG_COUNT_VALID | FLAG_FIXED_RECORDS
               | FLAG_FOOTER_INDEX | FLAG_SHARED_LEAVES)

KIND_SNAPSHOT = 0
KIND_STREAM = 1
KNOWN_KINDS = {KIND_SNAPSHOT: "SNAPSHOT", KIND_STREAM: "STREAM"}

# Type codes. Only the ones this slice writes are given a width; a code with a
# width of None is either a composite or reserved for a later slice.
SCALAR_WIDTH = {
    0x01: 1, 0x02: 2, 0x03: 4, 0x04: 8,     # I8 I16 I32 I64
    0x05: 1, 0x06: 2, 0x07: 4, 0x08: 8,     # U8 U16 U32 U64
    0x10: 4, 0x11: 8,                       # F32 F64
    0x18: 8, 0x19: 16,                      # C64 C128
    0x20: 1, 0x21: 1,                       # BOOL CHAR
}
CODE_NAME = {
    0x01: "I8", 0x02: "I16", 0x03: "I32", 0x04: "I64",
    0x05: "U8", 0x06: "U16", 0x07: "U32", 0x08: "U64",
    0x10: "F32", 0x11: "F64", 0x18: "C64", 0x19: "C128",
    0x20: "BOOL", 0x21: "CHAR", 0x22: "ENUM", 0x30: "FIXSTR", 0x40: "STR",
    0x50: "SARRAY", 0x51: "DARRAY", 0x52: "LIST", 0x53: "SET",
    0x54: "COO", 0x55: "CSR", 0x60: "RECORD", 0x61: "TUPLE",
    0x70: "VARIANT", 0x71: "ASSOC",
}

SARRAY, DARRAY, COO, CSR = 0x50, 0x51, 0x54, 0x55
STR, FIXSTR, ENUM = 0x40, 0x30, 0x22
LIST, SET, RECORD, TUPLE = 0x52, 0x53, 0x60, 0x61
F64, F32, I64, CHAR = 0x11, 0x10, 0x04, 0x21

# BUCHAR/1-18E's back-reference marker, where a heap leaf's payload would begin.
BACKREF = 0xF0

# The presence tag every WALKED heap-managed node carries ahead of its payload.
# The reference's payload table describes the leaf itself; this byte says
# whether one is there at all, and 1-18F adds it to the document beside them.
LEAF_ABSENT, LEAF_PRESENT = 0x00, 0x01


def crc(data: bytes) -> int:
    return zlib.crc32(data) & 0xFFFFFFFF


# == encoding ================================================================

def dense_descriptor(rank: int, extents, elem_code: int,
                     storage: int = SARRAY) -> bytes:
    """A descriptor block holding one dense node over a scalar element.

    An extent of 0 is dynamic and carried per record; a nonzero extent is fixed
    and part of the schema.
    """
    assert len(extents) == rank
    nodes = struct.pack("<BB", storage, rank)
    for extent in extents:
        nodes += struct.pack("<Q", extent)
    nodes += struct.pack("<B", elem_code)
    return struct.pack("<II", 2, 0) + nodes


def nested_list_descriptor(depth: int, elem_code: int) -> bytes:
    """`depth` nested LIST nodes over one scalar, as a descriptor block.

    The walked vocabulary's simplest member, and the one BUCHAR/1-18F's shared
    fixtures are written in: two nested lists carry a leaf that can legitimately
    be shared, which no dense node can.
    """
    nodes = bytes([LIST] * depth) + bytes([elem_code])
    return struct.pack("<II", depth + 1, 0) + nodes


def walked_list(elements, present: bool = True) -> bytes:
    """One walked LIST payload: the presence tag, the count, then the elements.

    `elements` are already-encoded payloads, so a caller nests these to build a
    list of lists and substitutes `backref` for an element to share one.
    """
    if not present:
        return bytes([LEAF_ABSENT])
    return (bytes([LEAF_PRESENT]) + struct.pack("<Q", len(elements))
            + b"".join(elements))


def backref(leaf_id: int) -> bytes:
    """A back-reference where a heap leaf's payload would begin (DG-1-18-J1)."""
    return bytes([BACKREF]) + struct.pack("<Q", leaf_id)


def i64s(*values) -> bytes:
    return b"".join(struct.pack("<q", v) for v in values)


def header(descriptor: bytes, flags: int, container_kind: int,
           record_fixed_bytes: int, record_count: int) -> bytes:
    buf = bytearray(HEADER_BYTES)
    buf[0:8] = MAGIC
    struct.pack_into("<HH", buf, 8, VERSION_MAJOR, VERSION_MINOR)
    struct.pack_into("<I", buf, 12, HEADER_BYTES)
    struct.pack_into("<I", buf, 16, flags)
    struct.pack_into("<I", buf, 20, len(descriptor))
    struct.pack_into("<Q", buf, 24, HEADER_BYTES)
    struct.pack_into("<I", buf, 32, crc(descriptor))
    struct.pack_into("<I", buf, 36, container_kind)
    struct.pack_into("<Q", buf, 40, record_fixed_bytes)
    struct.pack_into("<Q", buf, 48, record_count)
    struct.pack_into("<I", buf, 56, 0)
    struct.pack_into("<I", buf, 60, crc(bytes(buf[0:60])))
    return bytes(buf)


def frame(payload: bytes) -> bytes:
    prologue = struct.pack("<IQ", REC_MAGIC, len(payload))
    return (prologue
            + struct.pack("<I", crc(prologue))
            + struct.pack("<I", crc(payload))
            + payload
            + struct.pack("<Q", len(payload)))


def snapshot(descriptor: bytes, payload: bytes) -> bytes:
    head = header(descriptor,
                  FLAG_COUNT_VALID | FLAG_FIXED_RECORDS,
                  KIND_SNAPSHOT, len(payload), 1)
    return head + descriptor + frame(payload)


def walked_snapshot(descriptor: bytes, payload: bytes,
                    shared: bool = False) -> bytes:
    """A snapshot whose payload a per-type witness produced (BUCHAR/1-18E).

    FLAG_FIXED_RECORDS is never claimed: a walked payload's size is a property
    of the VALUE and not of the schema, so the one record here would prove
    nothing about a record a later writer appended. FLAG_SHARED_LEAVES is
    claimed exactly when a back-reference is present, which is what lets a
    reader that does not implement them refuse the file at its header rather
    than read 0xF0 as a length byte.
    """
    flags = FLAG_COUNT_VALID | (FLAG_SHARED_LEAVES if shared else 0)
    return (header(descriptor, flags, KIND_SNAPSHOT, 0, 1)
            + descriptor + frame(payload))


def stream(descriptor: bytes, payloads, clean_close: bool = True) -> bytes:
    """A record stream, closed cleanly or abandoned mid-run.

    BUCHAR/1-18C. The index exists exactly when the stride does not: records that
    all share a payload size are located by multiplication, and only records that
    do not get a footer index. A writer that did not close cleanly claims
    neither, so its file is recovered from what is actually on the disk.
    """
    sizes = {len(p) for p in payloads}
    uniform = len(sizes) <= 1
    fixed = len(payloads[0]) if payloads else 0

    # Is every record the same size BY SCHEMA rather than by observation? Only a
    # dense node with no dynamic extent guarantees it, and only that guarantee
    # may be written at CREATION - which is what a crash-recovering reader needs,
    # and a crash does not come back to state it later.
    root = parse_descriptor(descriptor)
    schema_fixed = (root["code"] in (SARRAY, DARRAY)
                    and dynamic_count(root) == 0)

    if not clean_close:
        # A writer that died claims nothing it could have falsified: no count and
        # no index, and a stride only where the schema itself guarantees one.
        flags = FLAG_FIXED_RECORDS if schema_fixed else 0
        head = header(descriptor, flags, KIND_STREAM,
                      fixed if schema_fixed else 0, 0)
        return head + descriptor + b"".join(frame(p) for p in payloads)

    flags = FLAG_COUNT_VALID
    if uniform and payloads:
        flags |= FLAG_FIXED_RECORDS
    body = b"".join(frame(p) for p in payloads)
    if uniform:
        head = header(descriptor, flags, KIND_STREAM,
                      fixed if payloads else 0, len(payloads))
        return head + descriptor + body

    # Varying sizes: the offsets are explicit, and the trailer sits at the very
    # end so a reader seeks 24 bytes back from it and reaches the array in one
    # further seek.
    first = HEADER_BYTES + len(descriptor)
    offsets = []
    at = first
    for payload in payloads:
        offsets.append(at)
        at += FRAME_PROLOGUE + len(payload) + FRAME_EPILOGUE
    index = b"".join(struct.pack("<Q", off) for off in offsets)
    trailer = (struct.pack("<QQ", at, len(payloads))
               + struct.pack("<I", crc(index))
               + struct.pack("<I", FOOTER_MAGIC))
    head = header(descriptor, flags | FLAG_FOOTER_INDEX, KIND_STREAM, 0,
                  len(payloads))
    return head + descriptor + body + index + trailer


def reindex(blob: bytes, entry: int, delta: int) -> bytes:
    """Move one footer index entry and re-checksum the index.

    A STRUCTURAL edit, unlike `flip`: the index is well-formed and correctly
    checksummed, and what it states is wrong. That separates the two failures a
    reader must keep apart - an index that rotted on the disk from one a writer
    got wrong - and it is why this recomputes the CRC instead of leaving it
    stale.
    """
    index_at, count = struct.unpack_from("<QQ", blob, len(blob) - FOOTER_TRAILER)
    offsets = list(struct.unpack_from("<" + "Q" * count, blob, index_at))
    offsets[entry] += delta
    index = b"".join(struct.pack("<Q", off) for off in offsets)
    trailer = (struct.pack("<QQ", index_at, count)
               + struct.pack("<I", crc(index))
               + struct.pack("<I", FOOTER_MAGIC))
    return blob[:index_at] + index + trailer


def patch(blob: bytes, offset: int, data: bytes) -> bytes:
    return blob[:offset] + data + blob[offset + len(data):]


def flip(blob: bytes, offset: int) -> bytes:
    """Flip one bit of one byte: bit rot, not a structural edit."""
    return patch(blob, offset, bytes([blob[offset] ^ 0x01]))


# == the fixture set =========================================================

VECTOR3 = dense_descriptor(1, [3], F64)
VECTOR3_PAYLOAD = struct.pack("<ddd", 1.0, 2.0, 3.0)
GOOD = snapshot(VECTOR3, VECTOR3_PAYLOAD)

# The same three values written by a heap collection, whose extents are runtime
# state rather than a guarantee: the schema says "one dynamic axis" and the
# record carries the actual extent ahead of the payload.
DYNAMIC_DESC = dense_descriptor(1, [0], F64, storage=DARRAY)
DYNAMIC = snapshot(DYNAMIC_DESC, struct.pack("<Q", 3) + VECTOR3_PAYLOAD)

FIRST_RECORD = HEADER_BYTES + len(VECTOR3)
PAYLOAD_AT = FIRST_RECORD + FRAME_PROLOGUE


# BUCHAR/1-18C. A heap collection's record carries its extent ahead of its
# elements, which is what makes a stream of them variable-size and what the
# footer index and the frame walk exist for.
def dyn_record(values) -> bytes:
    return (struct.pack("<Q", len(values))
            + struct.pack("<" + "d" * len(values), *values))


# BUCHAR/1-18F. A `list[list[int]]`, which is the smallest BUCHAR value whose
# reload can OBSERVE sharing: two elements that held one pointer before the save
# must hold one pointer after the load, and appending through the first is what
# makes the difference visible in a program's own output.
#
# The reader's identity ordinals are positional and are assigned in the order the
# walk registers leaves: the outer list registers itself before its elements, so
# it is 0 and the first inner list is 1. The writer registers in the same order
# for the same reason, which is what makes an ordinal mean the same thing on both
# sides without travelling in the file.
LIST_OF_LIST = nested_list_descriptor(2, I64)
INNER_12 = walked_list([i64s(1), i64s(2)])

SHARED_PAYLOAD = walked_list([INNER_12, backref(1)])
DISTINCT_PAYLOAD = walked_list([INNER_12, INNER_12])



def overstated_frame() -> bytes:
    """A walked snapshot whose frame states a payload the file does not hold.

    Every checksum is honest - the prologue CRC covers the inflated length, so
    the file passes the corruption checks and fails on the one property this
    fixture exists for. That separates a frame that ROTTED from one a writer
    stated wrongly, which is the same distinction `reindex` draws for the footer
    index.
    """
    payload = DISTINCT_PAYLOAD
    stated = 1 << 30
    prologue = struct.pack("<IQ", REC_MAGIC, stated)
    frame_bytes = (prologue
                   + struct.pack("<I", crc(prologue))
                   + struct.pack("<I", crc(payload))
                   + payload
                   + struct.pack("<Q", stated))
    return (header(LIST_OF_LIST, FLAG_COUNT_VALID, KIND_SNAPSHOT, 0, 1)
            + LIST_OF_LIST + frame_bytes)


def build():
    """Every fixture, as (name, bytes, what a reader must say about it)."""
    # Built here rather than at module scope because `stream` asks
    # `parse_descriptor` whether the schema fixes every extent, and that reader
    # is defined below.
    uniform_stream = stream(DYNAMIC_DESC, [dyn_record([1.0, 2.0, 3.0]),
                                           dyn_record([4.0, 5.0, 6.0])])
    varying_stream = stream(DYNAMIC_DESC, [dyn_record([1.0, 2.0, 3.0]),
                                           dyn_record([4.0, 5.0]),
                                           dyn_record([6.0, 7.0, 8.0, 9.0])])
    varying_index_at = struct.unpack_from("<Q", varying_stream,
                                          len(varying_stream) - FOOTER_TRAILER)[0]
    items = [
        ("good_dense_f64_3.bud", GOOD,
         "valid: one record, three f64, fixed extent 3"),

        ("good_dense_f64_dyn.bud", DYNAMIC,
         "valid: one record, rank 1 dynamic extent, three f64 in the record"),

        ("bad_magic.bud", patch(GOOD, 1, b"X"),
         "step 1: not a .bud file"),

        ("forward_version.bud", rebuild_header(GOOD, version_major=2),
         "step 2: written by a newer version of the format"),

        ("forward_minor.bud", rebuild_header(GOOD, version_minor=1),
         "step 2: written by a newer minor version"),

        ("unknown_flag.bud",
         rebuild_header(GOOD, flags=FLAG_COUNT_VALID | FLAG_FIXED_RECORDS | 0x10),
         "step 3: unknown flag bit 0x10"),

        ("header_crc.bud", patch(GOOD, 40, struct.pack("<Q", 999)),
         "step 4: the header is corrupt (record_fixed_bytes edited, CRC stale)"),

        ("unknown_container_kind.bud", rebuild_header(GOOD, container_kind=7),
         "step 4b: unknown container kind"),

        ("stream_not_snapshot.bud",
         stream(VECTOR3, [VECTOR3_PAYLOAD, VECTOR3_PAYLOAD]),
         "step 4b: written as a record stream; open it with the stream reader"),

        ("descriptor_crc.bud", flip(GOOD, HEADER_BYTES + 8),
         "step 5: the descriptor is corrupt"),

        ("schema_elem_f32.bud",
         snapshot(dense_descriptor(1, [3], F32), struct.pack("<fff", 1.0, 2.0, 3.0)),
         "step 7: element type is F32 where the destination holds F64"),

        ("schema_extent_4.bud",
         snapshot(dense_descriptor(1, [4], F64), struct.pack("<dddd", 1., 2., 3., 4.)),
         "step 7: fixed extent 4 where the destination holds 3"),

        ("schema_rank_2.bud",
         snapshot(dense_descriptor(2, [2, 3], F64), struct.pack("<" + "d" * 6, *range(6))),
         "step 7: rank 2 where the destination holds rank 1"),

        ("frame_crc.bud", patch(GOOD, FIRST_RECORD + 4, struct.pack("<Q", 1 << 40)),
         "step 8: the frame length is corrupt, caught before it is used"),

        ("payload_crc.bud", flip(GOOD, PAYLOAD_AT + 3),
         "step 8: bit rot in the payload"),

        ("trailing_length.bud",
         patch(GOOD, len(GOOD) - FRAME_EPILOGUE, struct.pack("<Q", 16)),
         "step 8: the trailing length disagrees with the leading one"),

        ("truncated_payload.bud", GOOD[:PAYLOAD_AT + 8],
         "step 8: the file ends inside a payload"),

        ("truncated_header.bud", GOOD[:32],
         "step 1: shorter than a header"),

        ("partial_tail.bud",
         stream(VECTOR3, [VECTOR3_PAYLOAD] * 3, clean_close=False)[:-12],
         "recovery: two complete records and a torn third"),

        # BUCHAR/1-18C - the record stream, and the two ways a reader locates a
        # record in one. The index exists exactly when the stride does not.
        ("stream_uniform.bud", uniform_stream,
         "valid stream: two records of one size, located by stride"),

        ("stream_varying.bud", varying_stream,
         "valid stream: three records of three sizes, located by footer index"),

        ("stream_torn_var.bud",
         stream(DYNAMIC_DESC, [dyn_record([1.0, 2.0, 3.0])] * 3,
                clean_close=False)[:-14],
         "recovery: variable-size, no clean close, torn third record"),

        ("stream_footer_crc.bud", flip(varying_stream, varying_index_at + 2),
         "footer: bit rot in the offset index"),

        ("stream_footer_offset.bud", reindex(varying_stream, 1, -1),
         "footer: a well-formed index whose second entry misses the frame"),

        ("stream_count_overstates.bud",
         rebuild_header(uniform_stream, record_count=3),
         "header: record_count claims three records where the file holds two"),

        # BUCHAR/1-18F - the walked encoding, and DG-1-18-J1's back-reference.
        #
        # THESE FILES ARE WELL-FORMED AND THE CONTAINER DECLINES SOME OF THEM,
        # which is not a contradiction and is worth stating once. This script
        # implements the FORMAT, where the back-reference is a reserved and
        # fully specified encoding. The container implements a READER, and that
        # reader cannot keep the promise the encoding makes - a collection is
        # rebuilt through the owning language's insertion, an insertion copies
        # in, and a copy-in deep-clones a collection leaf, so two elements
        # installed from one object come back as two objects. It reports
        # io_format rather than returning a value the file does not describe.
        #
        # So `--verify` accepts a back-reference and `t981` expects a refusal,
        # and both are right about different things.
        ("walked_list_distinct.bud",
         walked_snapshot(LIST_OF_LIST, DISTINCT_PAYLOAD),
         "valid walked: list[list[int]], two independent inner lists"),

        ("shared_leaves.bud",
         walked_snapshot(LIST_OF_LIST, SHARED_PAYLOAD, shared=True),
         "valid walked: the second element is a back-reference to the first"),

        ("shared_backref_range.bud",
         walked_snapshot(LIST_OF_LIST, walked_list([INNER_12, backref(7)]),
                         shared=True),
         "J1: a back-reference names leaf 7, and the record registered two"),

        ("shared_flag_missing.bud",
         walked_snapshot(LIST_OF_LIST, SHARED_PAYLOAD),
         "J1: a back-reference is present and FLAG_SHARED_LEAVES is clear"),

        ("shared_flag_spurious.bud",
         walked_snapshot(LIST_OF_LIST, DISTINCT_PAYLOAD, shared=True),
         "J1: FLAG_SHARED_LEAVES is claimed over a payload holding none"),

        # The self-reference: leaf 0 is the OUTER list, so this file asks the
        # reader to install a `list[list[int]]` where a `list[int]` belongs. It
        # is a cyclic graph and a type confusion at once, and the identity
        # table's ordinals carry nothing that would catch either.
        ("shared_backref_self.bud",
         walked_snapshot(LIST_OF_LIST, walked_list([INNER_12, backref(0)]),
                         shared=True),
         "J2: a back-reference to the record's own root leaf"),

        # A count no payload of this length can hold. The bytes after it are
        # honest; the count is the lie, and a reader that acts on it before
        # bounding it rebuilds a collection the file never contained.
        # Obligation 8 for a walked record. The dense path meets a truncated
        # file at its own arithmetic, because it predicts a payload's length
        # from the schema; a walked payload has no predicted length, and its
        # DECLARED length is what every count inside it is bounded against - so
        # a frame claiming more than the file holds would turn that bound into a
        # fiction. Checked before the walk, where a reader can still say why.
        ("walked_frame_overruns.bud", overstated_frame(),
         "step 8: the frame claims a gigabyte and the file holds a payload of "
         "59 bytes"),

        ("walked_count_overruns.bud",
         walked_snapshot(LIST_OF_LIST,
                         bytes([LEAF_PRESENT]) + struct.pack("<Q", 1 << 40)
                         + INNER_12),
         "J2: the outer count claims 2^40 elements in a 27-byte payload"),
    ]
    return items


def rebuild_header(blob: bytes, **overrides) -> bytes:
    """Re-emit a file's header with one field replaced, CRC recomputed.

    A structural edit, unlike `flip`: the file is well-formed and states
    something the reader must refuse, rather than being corrupt.
    """
    descriptor_bytes = struct.unpack_from("<I", blob, 20)[0]
    descriptor = blob[HEADER_BYTES:HEADER_BYTES + descriptor_bytes]
    fields = {
        "version_major": struct.unpack_from("<H", blob, 8)[0],
        "version_minor": struct.unpack_from("<H", blob, 10)[0],
        "flags": struct.unpack_from("<I", blob, 16)[0],
        "container_kind": struct.unpack_from("<I", blob, 36)[0],
        "record_fixed_bytes": struct.unpack_from("<Q", blob, 40)[0],
        "record_count": struct.unpack_from("<Q", blob, 48)[0],
    }
    fields.update(overrides)
    buf = bytearray(HEADER_BYTES)
    buf[0:8] = MAGIC
    struct.pack_into("<HH", buf, 8, fields["version_major"], fields["version_minor"])
    struct.pack_into("<I", buf, 12, HEADER_BYTES)
    struct.pack_into("<I", buf, 16, fields["flags"])
    struct.pack_into("<I", buf, 20, descriptor_bytes)
    struct.pack_into("<Q", buf, 24, HEADER_BYTES)
    struct.pack_into("<I", buf, 32, crc(descriptor))
    struct.pack_into("<I", buf, 36, fields["container_kind"])
    struct.pack_into("<Q", buf, 40, fields["record_fixed_bytes"])
    struct.pack_into("<Q", buf, 48, fields["record_count"])
    struct.pack_into("<I", buf, 56, 0)
    struct.pack_into("<I", buf, 60, crc(bytes(buf[0:60])))
    return bytes(buf) + blob[HEADER_BYTES:]


# == the independent reader ==================================================

class Refusal(Exception):
    """A reader obligation the file fails, named by its step."""


def parse_descriptor(block: bytes):
    """Return the node tree, or raise. Mirrors reader obligation 6."""
    if len(block) < 8:
        raise Refusal("6: the descriptor block is shorter than its own header")
    node_count, name_bytes = struct.unpack_from("<II", block, 0)
    pos = 8
    pool_at = len(block) - name_bytes
    if pool_at < pos:
        raise Refusal("6: the name pool does not fit the descriptor block")

    def name_ref():
        nonlocal pos
        offset, length = struct.unpack_from("<IH", block, pos)
        pos += 6
        if pool_at + offset + length > len(block):
            raise Refusal("6: a name reference lies outside the name pool")
        return block[pool_at + offset:pool_at + offset + length].decode("utf-8")

    def node():
        nonlocal pos
        if pos >= pool_at:
            raise Refusal("6: the node stream ends inside a node")
        code = block[pos]
        pos += 1
        if code in SCALAR_WIDTH:
            return {"code": code, "children": []}
        if code == STR:
            return {"code": code, "children": []}
        if code == FIXSTR:
            capacity = struct.unpack_from("<I", block, pos)[0]
            pos += 4
            return {"code": code, "capacity": capacity, "children": []}
        if code == ENUM:
            width = block[pos]
            pos += 1
            return {"code": code, "width": width, "name": name_ref(),
                    "children": []}
        if code in (LIST, SET):
            return {"code": code, "children": [node()]}
        if code == RECORD:
            field_count = struct.unpack_from("<H", block, pos)[0]
            pos += 2
            names = [name_ref() for _ in range(field_count)]
            return {"code": code, "names": names,
                    "children": [node() for _ in range(field_count)]}
        if code == TUPLE:
            element_count = struct.unpack_from("<H", block, pos)[0]
            pos += 2
            return {"code": code,
                    "children": [node() for _ in range(element_count)]}
        if code in (SARRAY, DARRAY, COO):
            rank = block[pos]
            pos += 1
            extents = list(struct.unpack_from("<" + "Q" * rank, block, pos))
            pos += 8 * rank
            return {"code": code, "rank": rank, "extents": extents,
                    "children": [node()]}
        if code == CSR:
            rows, cols = struct.unpack_from("<QQ", block, pos)
            pos += 16
            return {"code": code, "rank": 2, "extents": [rows, cols],
                    "children": [node()]}
        raise Refusal(f"6: type code 0x{code:02X} is not implemented by this reader")

    root = node()
    seen = 1 + count_nodes(root) - 1
    if seen != node_count:
        raise Refusal(f"6: node_count says {node_count}, the stream holds {seen}")
    if pos != pool_at:
        raise Refusal("6: the node stream does not end where the name pool begins")
    return root


def count_nodes(node) -> int:
    return 1 + sum(count_nodes(c) for c in node["children"])


def payload_bytes_for(node, dynamic, nnz=None) -> int:
    """Predicted payload size, consuming dynamic extents in axis order.

    `nnz` is the nonzero count read from a sparse record's own prologue; a dense
    node never uses it.
    """
    code = node["code"]
    if code in SCALAR_WIDTH:
        return SCALAR_WIDTH[code]

    prologue = 0
    extents = []
    for extent in node.get("extents", []):
        if extent == 0:
            extents.append(dynamic.pop(0))
            prologue += 8
        else:
            extents.append(extent)

    if code in (SARRAY, DARRAY):
        count = 1
        for extent in extents:
            count *= extent
        return prologue + count * payload_bytes_for(node["children"][0], dynamic)

    width = payload_bytes_for(node["children"][0], dynamic)
    if code == COO:
        rank = node["rank"]
        return prologue + 8 + 8 * nnz * rank + nnz * width
    if code == CSR:
        rows = extents[0]
        return prologue + 8 + 8 * (rows + 1) + 8 * nnz + nnz * width
    raise Refusal(f"9: this reader cannot size 0x{code:02X}")


def dense_capable(node) -> bool:
    """Is this root the BULK encoding's, rather than the walked one's?

    The container derives the same answer from the parsed tree
    (`bud_dense_dest`): a dense or sparse storage class over a scalar whose
    canonical width is the language's in-memory width moves as one contiguous
    run and carries no per-node framing.

    CHAR is the one code where the file alone cannot say. Its canonical width is
    1 and BUCHAR holds it in eight bytes, because `char` is outside the integer
    family and takes `bir_type`'s i64 arm, so a BUCHAR file of them is always
    walked. This reader describes BUCHAR files, so it states that here rather
    than guessing from a length.
    """
    if node["code"] not in (SARRAY, DARRAY, COO, CSR):
        return False
    elem = node["children"][0]
    return elem["code"] in SCALAR_WIDTH and elem["code"] != CHAR


class Walk:
    """The reader's per-record state for a walked payload.

    `leaves` is DG-1-18-J1's identity table. It holds one entry per heap-managed
    node the walk has entered, in the order it entered them, because that is how
    a back-reference's ordinal is resolved on both sides without travelling in
    the file.
    """

    def __init__(self, payload: bytes):
        self.buf = payload
        self.pos = 0
        self.leaves = []
        self.shared = False

    def take(self, count: int, what: str) -> bytes:
        if self.pos + count > len(self.buf):
            raise Refusal(f"9: the payload ends inside {what}")
        out = self.buf[self.pos:self.pos + count]
        self.pos += count
        return out

    def u64(self, what: str) -> int:
        value = struct.unpack("<Q", self.take(8, what))[0]
        if value >> 63:
            raise Refusal(f"9: {what} is negative as a signed count")
        return value

    def remaining(self) -> int:
        return len(self.buf) - self.pos


def walk_value(node, walk: Walk) -> None:
    """Consume one walked value, in the descriptor tree's preorder.

    The walked encoding is the reference's payload table plus one byte the dense
    encoding has no use for: a heap-managed node is a POINTER in the language, so
    its payload begins with a presence tag saying whether there is a leaf there
    at all, and that tag is where a back-reference is substituted.
    """
    code = node["code"]
    if code in SCALAR_WIDTH:
        walk.take(SCALAR_WIDTH[code], CODE_NAME[code])
        return
    if code == ENUM:
        walk.take(node["width"], "an ENUM ordinal")
        return
    if code == FIXSTR:
        length = struct.unpack("<I", walk.take(4, "a FIXSTR length"))[0]
        if length > node["capacity"]:
            raise Refusal(f"9: a FIXSTR of capacity {node['capacity']} "
                          f"states length {length}")
        walk.take(node["capacity"], "a FIXSTR payload")
        return
    if code == STR:
        # A string is written BY VALUE and never takes an identity-table entry:
        # it is immutable, so a shared one and a copied one behave identically
        # and the sharing is unobservable.
        length = walk.u64("a STR length")
        walk.take(length, "a STR payload")
        return
    if code in (RECORD, TUPLE):
        for child in node["children"]:
            walk_value(child, walk)
        return
    if code == SARRAY:
        count = 1
        for extent in node["extents"]:
            if extent == 0:
                raise Refusal("9: a walked SARRAY carries a dynamic extent")
            count *= extent
        for _ in range(count):
            walk_value(node["children"][0], walk)
        return
    if code in (LIST, SET, DARRAY):
        tag = walk.take(1, "a heap leaf's presence tag")[0]
        if tag == BACKREF:
            leaf_id = walk.u64("a back-reference ordinal")
            if leaf_id >= len(walk.leaves):
                raise Refusal(f"J1: a back-reference names leaf {leaf_id}, "
                              f"and {len(walk.leaves)} have been registered")
            # An ordinal is positional, so nothing in it says what KIND of leaf
            # it named. A file may therefore ask for an object of one type where
            # another belongs - the outer list installed as one of its own
            # elements, say - which is a type confusion and a cycle at once. The
            # descriptor node each entry was registered for is what settles it,
            # and it costs the table one field.
            if walk.leaves[leaf_id] is not node:
                raise Refusal(
                    f"J1: a back-reference to leaf {leaf_id} names a "
                    f"{describe(walk.leaves[leaf_id])} where a "
                    f"{describe(node)} is being read")
            walk.shared = True
            return
        if tag == LEAF_ABSENT:
            return
        if tag != LEAF_PRESENT:
            raise Refusal(f"J1: 0x{tag:02X} is not a presence tag")
        # Registered BEFORE its elements, so a back-reference from inside this
        # collection to the collection itself resolves to it - which is the one
        # ordering both directions have to agree on.
        walk.leaves.append(node)
        if code == DARRAY:
            count = 1
            for _ in node["extents"]:
                count *= walk.u64("a DARRAY extent")
        else:
            count = walk.u64(f"a {CODE_NAME[code]} count")
        # Obligation 9's bound, applied to a count before it is acted on: every
        # element costs at least one byte, so a count past the bytes left in this
        # frame describes a payload the file does not contain.
        if count > walk.remaining():
            raise Refusal(f"9: a {CODE_NAME[code]} of {count} elements in a "
                          f"payload with {walk.remaining()} bytes left")
        for _ in range(count):
            walk_value(node["children"][0], walk)
        return
    raise Refusal(f"9: this reader cannot walk 0x{code:02X}")


def verify(blob: bytes, expect_kind=None):
    """Walk the reader obligations in the specification's order."""
    if len(blob) < HEADER_BYTES:
        raise Refusal("1: shorter than a header")
    if blob[0:8] != MAGIC:
        raise Refusal("1: not a .bud file")

    major, minor = struct.unpack_from("<HH", blob, 8)
    if major != VERSION_MAJOR:
        raise Refusal(f"2: version_major {major}, this reader implements {VERSION_MAJOR}")
    if minor > VERSION_MINOR:
        raise Refusal(f"2: version_minor {minor}, this reader implements {VERSION_MINOR}")

    flags = struct.unpack_from("<I", blob, 16)[0]
    unknown = flags & ~KNOWN_FLAGS
    if unknown:
        raise Refusal(f"3: unknown flag bit 0x{unknown:08X}")

    stated_crc = struct.unpack_from("<I", blob, 60)[0]
    if crc(blob[0:60]) != stated_crc:
        raise Refusal("4: the header is corrupt")

    kind = struct.unpack_from("<I", blob, 36)[0]
    if kind not in KNOWN_KINDS:
        raise Refusal(f"4b: unknown container kind {kind}")
    if expect_kind is not None and kind != expect_kind:
        raise Refusal(f"4b: container kind is {KNOWN_KINDS[kind]}, "
                      f"this operation reads {KNOWN_KINDS[expect_kind]}")

    descriptor_bytes = struct.unpack_from("<I", blob, 20)[0]
    descriptor_offset = struct.unpack_from("<Q", blob, 24)[0]
    end = descriptor_offset + descriptor_bytes
    if end > len(blob):
        raise Refusal("5: the descriptor lies outside the file")
    descriptor = blob[descriptor_offset:end]
    if crc(descriptor) != struct.unpack_from("<I", blob, 32)[0]:
        raise Refusal("5: the descriptor is corrupt")

    root = parse_descriptor(descriptor)

    # BUCHAR/1-18C. The records stop where the footer index starts, and the
    # trailer is at the very end - so the index is located before the record walk
    # rather than stumbled into by it.
    records_end = len(blob)
    footer = None
    if flags & FLAG_FOOTER_INDEX:
        if len(blob) < end + FOOTER_TRAILER:
            raise Refusal("footer: the file is too short to hold a trailer")
        index_offset, index_count = struct.unpack_from("<QQ", blob,
                                                       len(blob) - FOOTER_TRAILER)
        index_crc, footer_magic = struct.unpack_from("<II", blob,
                                                     len(blob) - FOOTER_TRAILER + 16)
        if footer_magic != FOOTER_MAGIC:
            raise Refusal("footer: the trailer has no BUDF magic")
        if index_offset < end:
            raise Refusal("footer: the index starts before the first record")
        if index_offset + 8 * index_count != len(blob) - FOOTER_TRAILER:
            raise Refusal("footer: the index does not fill the space to the trailer")
        index = blob[index_offset:index_offset + 8 * index_count]
        if crc(index) != index_crc:
            raise Refusal("footer: the index is corrupt")
        footer = list(struct.unpack_from("<" + "Q" * index_count, index, 0))             if index_count else []
        records_end = index_offset

    records = []
    offsets = []
    shared_records = 0
    pos = end
    while pos < records_end:
        offsets.append(pos)
        if pos + FRAME_PROLOGUE > records_end:
            raise Refusal("8: the file ends inside a frame prologue")
        magic, length = struct.unpack_from("<IQ", blob, pos)
        if magic != REC_MAGIC:
            raise Refusal(f"8: record {len(records)} has no frame magic")
        if crc(blob[pos:pos + 12]) != struct.unpack_from("<I", blob, pos + 12)[0]:
            raise Refusal(f"8: record {len(records)}'s frame header is corrupt")
        payload_at = pos + FRAME_PROLOGUE
        payload_end = payload_at + length
        if payload_end + FRAME_EPILOGUE > records_end:
            raise Refusal(f"8: record {len(records)} is truncated")
        payload = blob[payload_at:payload_end]
        if crc(payload) != struct.unpack_from("<I", blob, pos + 16)[0]:
            raise Refusal(f"8: record {len(records)}'s payload is corrupt")
        trailing = struct.unpack_from("<Q", blob, payload_end)[0]
        if trailing != length:
            raise Refusal(f"8: record {len(records)}'s trailing length disagrees")

        if dense_capable(root):
            dyn_n = dynamic_count(root)
            dynamic = list(struct.unpack_from("<" + "Q" * dyn_n, blob, payload_at))                 if dyn_n else []
            nnz = None
            if root["code"] in (COO, CSR):
                nnz = struct.unpack_from("<Q", blob, payload_at + 8 * dyn_n)[0]
            predicted = payload_bytes_for(root, list(dynamic), nnz)
            if predicted != length:
                raise Refusal(f"9: record {len(records)} is {length} bytes, "
                              f"its schema predicts {predicted}")
        else:
            # A walked payload's length is a property of the VALUE rather than
            # of the schema, so it cannot be predicted from the descriptor. It
            # is walked instead, and the walk having consumed exactly the frame
            # is obligation 9 stated for a shape no schema fixes.
            walk = Walk(payload)
            walk_value(root, walk)
            if walk.pos != length:
                raise Refusal(f"9: record {len(records)} is {length} bytes and "
                              f"its walk consumed {walk.pos}")
            if walk.shared:
                shared_records += 1
        records.append(payload)
        pos = payload_end + FRAME_EPILOGUE

    # BUCHAR/1-18C. What the header CLAIMS, against what the file actually
    # holds. Each of these is a claim a reader is entitled to act on without
    # walking - which is exactly why a file that states one wrongly has to be
    # refused rather than tolerated.
    if footer is not None and footer != offsets:
        raise Refusal("footer: an index entry does not point at a record frame")
    if flags & FLAG_COUNT_VALID:
        stated = struct.unpack_from("<Q", blob, 48)[0]
        if stated != len(records):
            raise Refusal(f"header: record_count says {stated}, "
                          f"the file holds {len(records)}")
    if flags & FLAG_FIXED_RECORDS:
        stated = struct.unpack_from("<Q", blob, 40)[0]
        odd = [i for i, r in enumerate(records) if len(r) != stated]
        if odd:
            raise Refusal(f"header: FLAG_FIXED_RECORDS says {stated} bytes, "
                          f"record {odd[0]} holds {len(records[odd[0]])}")

    # BUCHAR/1-18F. The two directions of FLAG_SHARED_LEAVES are not symmetric,
    # and the asymmetry is the flag's purpose rather than an oversight. A file
    # that USES a back-reference without claiming one breaks the promise the
    # flag exists to make - that a reader without back-reference support refuses
    # the file at its header instead of reading 0xF0 as a length byte - so it is
    # refused. A file that claims one and carries none breaks no promise and
    # costs a reader nothing, so it is reported and accepted.
    if shared_records and not (flags & FLAG_SHARED_LEAVES):
        raise Refusal("J1: a payload holds a back-reference and the header "
                      "does not set FLAG_SHARED_LEAVES")

    return {"kind": KNOWN_KINDS[kind], "flags": flags, "records": len(records),
            "index": "footer" if footer is not None else
                     ("stride" if flags & FLAG_FIXED_RECORDS else "walk"),
            "shared": (f"{shared_records} record(s) carry a back-reference"
                       if shared_records else
                       ("claimed by the header, carried by no record"
                        if flags & FLAG_SHARED_LEAVES else "none")),
            "root": describe(root)}


def dynamic_count(node) -> int:
    n = sum(1 for e in node.get("extents", []) if e == 0)
    return n + sum(dynamic_count(c) for c in node["children"])


def describe(node) -> str:
    name = CODE_NAME.get(node["code"], f"0x{node['code']:02X}")
    if "extents" in node:
        shape = ",".join("dyn" if e == 0 else str(e) for e in node["extents"])
        return f"{name}[{shape}] of {describe(node['children'][0])}"
    if node["code"] == RECORD:
        fields = ", ".join(f"{n}: {describe(c)}"
                           for n, c in zip(node["names"], node["children"]))
        return f"{name}({fields})"
    if node["code"] == TUPLE:
        return f"{name}({', '.join(describe(c) for c in node['children'])})"
    if node["children"]:
        return f"{name} of {describe(node['children'][0])}"
    return name


# == entry point =============================================================

def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--write", action="store_true", help="emit the fixture set")
    group.add_argument("--check", action="store_true",
                       help="re-emit and compare against the committed bytes")
    group.add_argument("--verify", metavar="FILE",
                       help="read one .bud against the specification's obligations")
    parser.add_argument("--out", type=Path, default=HERE,
                        help="destination directory (default: beside this script)")
    args = parser.parse_args()

    if args.verify:
        blob = Path(args.verify).read_bytes()
        try:
            report = verify(blob)
        except Refusal as refusal:
            print(f"REFUSED  {args.verify}\n  obligation {refusal}")
            return 1
        print(f"OK  {args.verify}")
        for key, value in report.items():
            print(f"  {key}: {value}")
        return 0

    failures = 0
    args.out.mkdir(parents=True, exist_ok=True)
    for name, blob, note in build():
        path = args.out / name
        if args.check:
            existing = path.read_bytes() if path.is_file() else None
            if existing != blob:
                print(f"DRIFT  {name}")
                failures += 1
            continue
        path.write_bytes(blob)
        print(f"{name:32} {len(blob):5} bytes  {note}")

    if args.check:
        print("committed fixtures match" if not failures
              else f"{failures} fixture(s) differ from this generator")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
