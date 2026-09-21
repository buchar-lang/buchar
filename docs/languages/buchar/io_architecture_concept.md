<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR I/O Architecture Concept

## 1. Goals

BUCHAR I/O should prioritize:

- **speed** — bulk memory transfers, buffered text parsing/formatting, minimal per-element overhead;
- **robustness** — explicit formats, validation, recoverable append files, deterministic resource handling;
- **grammatical simplicity** — I/O is a runtime/library facility, not new language syntax;
- **semantic explicitness** — raw bytes, portable binary data, and text data are distinct operations;
- **scientific workloads** — efficient dense and sparse array storage, especially long-running FEM/FDM simulations.

No new lexer keywords are required.

---

## 2. Architectural layers

```text
                    convenience API
          savebin / loadbin / savetxt / loadtxt
                         |
              +----------+----------+
              |                     |
          binwriter              textwriter
          binreader              textreader
              |                     |
              +----------+----------+
                         |
                        file
                         |
                        OS
```

The architecture separates:

1. **raw byte I/O**;
2. **typed binary serialization**;
3. **numeric text I/O**;
4. **external scientific formats**.

`print()` and `input()` remain convenience routines above the text layer.

---

## 3. Core runtime types

### `file`

Opaque low-level file handle.

Responsibilities:

- open/close;
- seek/tell;
- flush;
- file size;
- EOF state;
- buffering and OS error propagation.

Conceptual API:

```buchar
var f: file = open("data.bin", write);
flush(f);
close(f);
```

Modes:

```text
read
write
append
readwrite
```

Do not create an inheritance hierarchy such as `istream`, `ostream`, `ifstream`, etc.

### `binwriter`

Persistent structured binary writer.

It owns the state required for repeated appends:

```text
file handle
schema
record count
next write offset
record size, if fixed
buffering state
format version
```

Primary use: time-dependent simulations.

```buchar
var out := binwriter("u.bud", u);

for step in range(steps):
    solve_step(ref u);
    out.append(u);
::

out.close();
```

### `binreader`

Persistent structured binary reader.

Supports:

- sequential reading;
- direct record access when offsets are known;
- schema validation;
- reconstruction of dynamic extents.

### `textwriter` / `textreader`

Persistent buffered numeric text streams.

They retain the file handle and large conversion buffer across many records.

```buchar
var out := textwriter("energy.dat");

for step in range(steps):
    out.append(t, energy);
::

out.close();
```

---

## 4. Raw I/O

Raw I/O means direct movement of memory bytes with no metadata or conversion.

```buchar
readbytes(f, ref buffer);
writebytes(f, buffer);

readraw(f, ref data);
writeraw(f, data);
```

`dynarray[uint8, n]` is sufficient as the initial byte-buffer type. No separate `bytes` type is required initially.

`readraw` / `writeraw` should support contiguous numeric storage:

```text
numeric scalar
array
dynarray
vector
matrix
contiguous view
```

A non-contiguous strided `view` must either be rejected or use an explicit slower path.

Raw format properties:

- native memory representation;
- no dimensions;
- no type metadata;
- no portability guarantee;
- maximum speed.

---

## 5. Native BUCHAR binary format

Portable structured binary I/O is distinct from raw I/O.

```buchar
savebin("field.bud", field);
loadbin("field.bud", ref field);
```

The format should contain a compact header:

```text
magic
format version
storage class
element type
rank
dimensions
record layout
```

Recommended representation:

- fixed-width integer fields;
- IEEE-754 floating-point;
- defined little-endian storage;
- explicit versioning.

On little-endian machines, dense numeric payloads should still use direct bulk writes.

---

## 6. Dense arrays

Dense `array`, `dynarray`, `vector`, and `matrix` payloads are written in their native row-major order.

A single snapshot should require approximately:

```text
write small header
write one contiguous payload
```

No per-element serializer should exist on the fast path.

Loading into a target preserves BUCHAR's static rank model:

```buchar
var u: dynarray[float, 0, 0, 0];
loadbin("u.bud", ref u);
```

Contract:

- element type must match;
- rank must match;
- dynamic extents may be obtained from the file;
- fixed extents must match exactly.

Do not introduce dynamic-rank arrays merely for I/O.

---

## 7. Appendable record streams

Scientific output should be modeled as a **persistent appendable sequence of fixed-schema records**.

For a time-dependent rank-2 field:

```text
record[0] = u(t0)
record[1] = u(t1)
record[2] = u(t2)
...
```

Logically this forms:

```text
[n_records, nx, ny]
```

without changing the BUCHAR type of each submitted snapshot.

The writer keeps:

```text
recordCount
nextOffset
schema
recordBytes
```

between `append()` calls.

### Fixed-size dense records

For a dense fixed-schema record:

```text
offset(k) = dataStart + k * recordBytes
```

Benefits:

- pure sequential writes;
- no per-record index;
- O(1) random access;
- trivial recovery after interruption.

The writer must not seek back and rewrite the main header after every record.

### Reopening for append

```buchar
var out := binwriter("u.bud", append);
out.append(u);
```

The writer reconstructs:

```text
schema
record count
next offset
```

once when opening the file.

For fixed-size records:

```text
recordCount = floor((fileSize - dataStart) / recordBytes)
```

The file size therefore remains an independent recovery source.

---

## 8. Multi-field records

A record should not be restricted to one array.

Typical simulation output is:

```text
time
displacement
temperature
...
```

Conceptually:

```buchar
out.append(t, displacement, temperature);
```

The schema is fixed when the writer is created and all later records must match it.

A fixed record can remain physically contiguous:

```text
time
displacement payload
temperature payload
```

This is preferable to opening separate files for quantities belonging to the same timestep.

---

## 9. Sparse data

BUCHAR's sparse storage classes should map directly to their natural binary representations.

### `sparsearray`

`Sparsearray` is an assembly representation and should use COO-like storage:

```text
rank
dimensions
nnz
coordinates
values
```

Duplicates are preserved.

Bulk blocks should be written instead of serializing each entry independently.

### `sparsematrix`

`Sparsematrix[..., csr]` should be stored directly as CSR:

```text
rows
columns
nnz
row_ptr
column_index
values
```

Binary reload should reconstruct CSR directly without:

- sorting;
- duplicate resolution;
- COO assembly;
- CSR conversion.

### Variable-size sparse records

Time-dependent sparse matrices may have changing `nnz`, so records are variable length.

Each record should be framed:

```text
record marker
record number
payload size
nnz
payload
```

The writer maintains record offsets while running.

On clean close, an offset index may be written to the file footer:

```text
HEADER
RECORDS...
INDEX
FOOTER
```

This preserves fast sequential writes and later random access.

---

## 10. Crash robustness

Long-running simulation output must remain usable after interruption.

### Dense fixed-size records

A partial tail can be detected from:

```text
(fileSize - dataStart) % recordBytes
```

Only complete records are retained.

### Variable-size records

Each record should contain sufficient framing to validate completeness.

On recovery:

```text
last complete record
partial tail -> discard
append resumes after last complete record
```

The main header should not need mutation after every append.

Optional final metadata and indexes are written on clean `close()`.

---

## 11. Text I/O

Text I/O has two distinct roles.

### Numeric table text

For interoperability:

```buchar
loadtxt("data.dat", ref a);
savetxt("data.dat", a);
```

Initial formats:

```text
whitespace
CSV
TSV
```

Primary targets:

```text
vector
matrix
rank-1/2 array
rank-1/2 dynarray
```

### Self-describing BUCHAR text

Rank-N arrays need a simple numeric format with metadata rather than nested BUCHAR source literals.

Conceptually:

```text
# buchar-data 1
dense float 3 100 200 50
<data>
```

Do not use nested `[ ... ]` BUCHAR literals as the high-volume storage representation.

For sparse text, coordinate form is natural:

```text
# buchar-data 1
coo float 2
100000 100000
412356

0 0 1.5
0 17 -3.2
...
```

Text export of `sparsematrix` should normally use mathematical coordinate data rather than expose CSR internals.

---

## 12. Fast text implementation

Numeric text parsing must not be implemented as repeated formatted stream extraction.

Preferred path:

```text
file
 -> large byte buffer
 -> scan token spans
 -> parse number directly
 -> write into final storage
```

Avoid allocating a temporary BUCHAR `string` for every numeric token.

Text output:

```text
numeric value
 -> format into large output buffer
 -> flush buffer in large writes
```

`textwriter.append(...)` must not reopen the file for every record.

---

## 13. Compiler/runtime specialization

BUCHAR's static type system should eliminate reflective serialization.

For:

```buchar
savebin("data.bud", a);
```

with:

```buchar
array[float, 1000, 1000]
```

the compiler already knows:

```text
element type
rank
extents
storage class
contiguity
payload byte count
```

Lower to specialized runtime calls such as:

```text
buchar_write_dense_f64(...)
buchar_write_csr_f64(...)
```

rather than a generic runtime serializer that inspects every element.

The same principle applies to readers and persistent writers.

---

## 14. API naming

Avoid an overloaded generic:

```text
read
write
```

because the cost and representation would be ambiguous.

Prefer explicit names:

```text
readbytes / writebytes
readraw   / writeraw

loadbin   / savebin
loadtxt   / savetxt
```

Persistent interfaces:

```text
binwriter.append(...)
binreader.next(...)
binreader.read(...)

textwriter.append(...)
textreader.next(...)
```

The names should expose whether the operation is raw, binary-serialized, or textual.

---

## 15. `print()` and `input()`

Existing convenience syntax remains:

```buchar
print(42);
let line: string = input();
```

They are implemented above the buffered text subsystem.

They must not form the implementation basis of `savetxt()` / `loadtxt()`.

---

## 16. Error model

The first implementation can follow BUCHAR's existing runtime-contract model.

I/O failures should report:

```text
path
operation
OS error
expected type
actual type
expected rank
actual rank
expected dimensions where applicable
```

Do not introduce exceptions solely for I/O.

Non-fatal `try...` forms can be added later without changing the underlying architecture.

---

## 17. External scientific formats

Native I/O comes first.

Recommended later adapters:

1. **Matrix Market** — natural interchange for sparse matrices;
2. **NumPy `.npy`** — simple dense-array interoperability;
3. **HDF5** — later, as an external library integration rather than a core runtime dependency.

These adapters should sit above the same internal dense/COO/CSR transfer primitives.

---

## 18. Initial implementation skeleton

### Phase A — low-level infrastructure

Implement:

```text
file
open / close / flush / seek / tell / size

readbytes / writebytes
readraw / writeraw
```

Requirements:

- large buffered operations;
- direct contiguous transfers;
- deterministic errors.

### Phase B — native binary snapshots

Implement:

```text
savebin / loadbin
```

for:

```text
array
dynarray
vector
matrix
sparsearray
sparsematrix[csr]
```

Define and version the `.bud` format.

### Phase C — persistent append streams

Implement:

```text
binwriter
binreader
append
sequential read
indexed record read
reopen-for-append
crash-tail recovery
```

Optimize fixed-size dense records first.

Then implement framed variable-size sparse records and footer indexes.

### Phase D — text streams

Implement:

```text
textwriter
textreader
savetxt / loadtxt
```

Use dedicated buffered numeric parsers and formatters.

### Phase E — interoperability

Add:

```text
Matrix Market
NPY
later HDF5
```

---

## 19. Core design rules

1. I/O introduces **no new BUCHAR grammar**.
2. The low-level abstraction is `file`.
3. Raw I/O and serialization are different operations.
4. Dense numeric data moves in contiguous bulk transfers.
5. Scientific simulation output uses persistent **appendable record streams**.
6. Fixed-schema dense records are the principal optimized path.
7. `sparsearray` maps naturally to COO; `sparsematrix` maps naturally to CSR.
8. Append state belongs to `binwriter`, not to repeated `savebin()` calls.
9. The format must tolerate an incomplete final record after interruption.
10. Text parsing/formatting uses large buffers and no per-value string allocation.
11. BUCHAR's static type information selects specialized I/O implementations.
12. General reflection-based serialization is unnecessary.
13. Native formats are simple and fast; external scientific formats are adapters.
14. Explicit operation names are preferred over overloaded I/O semantics.

## Conclusion

The core BUCHAR I/O abstraction should be a small low-level `file` facility plus stateful `binwriter` / `binreader` and `textwriter` / `textreader` objects. One-shot `save...` and `load...` routines are conveniences above them.

For numerical workloads, the critical fast path is:

```text
typed contiguous storage
 -> one schema check
 -> one large sequential transfer
 -> OS
```

For long-running FEM/FDM computations, the critical persistent path is:

```text
open once
append fixed-schema records repeatedly
close once
```

This architecture keeps the BUCHAR grammar unchanged, makes data representation explicit, preserves the distinction between dense, sparse assembly, and CSR computation storage, and gives the runtime enough state to make append-heavy scientific output both fast and robust.
