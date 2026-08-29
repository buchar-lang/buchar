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
F64, F32 = 0x11, 0x10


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


def stream(descriptor: bytes, payloads, clean_close: bool = True) -> bytes:
    fixed = len(payloads[0])
    assert all(len(p) == fixed for p in payloads)
    flags = FLAG_FIXED_RECORDS
    if clean_close:
        flags |= FLAG_COUNT_VALID
    head = header(descriptor, flags, KIND_STREAM, fixed,
                  len(payloads) if clean_close else 0)
    return head + descriptor + b"".join(frame(p) for p in payloads)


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


def build():
    """Every fixture, as (name, bytes, what a reader must say about it)."""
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

    def node():
        nonlocal pos
        if pos >= pool_at:
            raise Refusal("6: the node stream ends inside a node")
        code = block[pos]
        pos += 1
        if code in SCALAR_WIDTH:
            return {"code": code, "children": []}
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

    records = []
    pos = end
    while pos < len(blob):
        if pos + FRAME_PROLOGUE > len(blob):
            raise Refusal("8: the file ends inside a frame prologue")
        magic, length = struct.unpack_from("<IQ", blob, pos)
        if magic != REC_MAGIC:
            raise Refusal(f"8: record {len(records)} has no frame magic")
        if crc(blob[pos:pos + 12]) != struct.unpack_from("<I", blob, pos + 12)[0]:
            raise Refusal(f"8: record {len(records)}'s frame header is corrupt")
        payload_at = pos + FRAME_PROLOGUE
        payload_end = payload_at + length
        if payload_end + FRAME_EPILOGUE > len(blob):
            raise Refusal(f"8: record {len(records)} is truncated")
        payload = blob[payload_at:payload_end]
        if crc(payload) != struct.unpack_from("<I", blob, pos + 16)[0]:
            raise Refusal(f"8: record {len(records)}'s payload is corrupt")
        trailing = struct.unpack_from("<Q", blob, payload_end)[0]
        if trailing != length:
            raise Refusal(f"8: record {len(records)}'s trailing length disagrees")

        dyn_n = dynamic_count(root)
        dynamic = list(struct.unpack_from("<" + "Q" * dyn_n, blob, payload_at))             if dyn_n else []
        nnz = None
        if root["code"] in (COO, CSR):
            nnz = struct.unpack_from("<Q", blob, payload_at + 8 * dyn_n)[0]
        predicted = payload_bytes_for(root, list(dynamic), nnz)
        if predicted != length:
            raise Refusal(f"9: record {len(records)} is {length} bytes, "
                          f"its schema predicts {predicted}")
        records.append(payload)
        pos = payload_end + FRAME_EPILOGUE

    return {"kind": KNOWN_KINDS[kind], "flags": flags, "records": len(records),
            "root": describe(root)}


def dynamic_count(node) -> int:
    n = sum(1 for e in node.get("extents", []) if e == 0)
    return n + sum(dynamic_count(c) for c in node["children"])


def describe(node) -> str:
    name = CODE_NAME.get(node["code"], f"0x{node['code']:02X}")
    if "extents" in node:
        shape = ",".join("dyn" if e == 0 else str(e) for e in node["extents"])
        return f"{name}[{shape}] of {describe(node['children'][0])}"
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
