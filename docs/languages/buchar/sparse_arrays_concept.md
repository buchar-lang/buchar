# Sparse storage formats: CSR, CSC, COO, LIL, and BSR

## Status (2026-08-11)

This is a survey of the format space, not the plan. The design it fed into is
DG-5-C in `design_visions_and_plans.md`; phases are `5-8a` and `5-8b`.

**Adopted:** COO as the universal assembly representation and CSR as the
finalised compute representation — the document's own "first implementation
stage" and final recommendation. The lifecycle it argues for is type-level:
`sparsearray[T, n1…nN]` assembles, `sparsematrix[T, n, m]` computes.

**Adopted with a different spelling:** finalisation. `builder.finalize(format=csr,
merge=sum, dropzeros=true)` is not writable — BUCHAR has no keyword arguments
(DG-5-D open). It is instead the explicit collection-conversion constructor
`sparsematrix[T,n,m](K)`, and sorting, duplicate merging, zero dropping and
coordinate validation are that conversion's defined semantics rather than
options. Likewise `Matrix[T, storage=S]`, `dynsparsearray`, `sparsebuilder`,
`@canonical_storage` and `sparseconvert` name no type or operator: the resolved
model splits by role, and dense linear algebra is `dynarray`.

**Deferred, in this document's own priority order:** CSC and CSR↔CSC conversion
(stage 2), BSR and block assembly (stage 3), LIL (optional stage). The
`sparsematrix` storage tag reserves the position for all three. §8's index-width
argument is accepted but unimplemented — indices are i64 uniformly, because
BUCHAR's `int` is i64.

**Not adopted:** §9's "finalised sparse array could reject insertion by default".
Whether a coordinate is structurally present is data-dependent, so it cannot be
a compile-time decision at all; `A[i,j] = v` on a finalised matrix is rejected
unconditionally instead (DG-5-AB).

---

A fundamental distinction should be made first:

> **CSR, CSC, LIL, and BSR are principally sparse matrix formats. COO generalizes naturally to arbitrary-rank sparse arrays.**

For a general BUCHAR type:

```buchar
sparsearray[T, n1, n2, ... nN]
```

COO is the most natural universal representation. For rank-2 arrays used as linear systems, CSR, CSC, and BSR are optimized computational representations. LIL is primarily a mutable construction representation.

A practical architecture is therefore:

```text
Mutable construction:
    COO or LIL

Finalization:
    sort indices
    merge duplicates
    remove explicit zeros

Numerical computation:
    CSR by default
    CSC for column-oriented/direct-solver workloads
    BSR for regular block systems
```

---

# 1. CSR — Compressed Sparse Row

## Overview

CSR stores all nonzero values row by row.

For a matrix:

[
A =
\begin{pmatrix}
10 & 0 & 20 & 0 \
0 & 30 & 0 & 40 \
50 & 0 & 60 & 70
\end{pmatrix},
]

CSR can be represented as:

```text
values      = [10, 20, 30, 40, 50, 60, 70]
columnIndex = [ 0,  2,  1,  3,  0,  2,  3]
rowOffset   = [ 0,  2,  4,  7]
```

`rowOffset` has `rows + 1` entries.

For row `r`, its stored entries occupy:

```text
k = rowOffset[r] ..< rowOffset[r + 1]
```

and each entry is:

```text
column = columnIndex[k]
value  = values[k]
```

## Internal representation

Conceptually:

```text
CSRMatrix<T, Index>:
    rows: Index
    columns: Index
    nonzeros: Index

    rowOffsets: array[Index, rows + 1]
    columnIndices: array[Index, nonzeros]
    values: array[T, nonzeros]
```

Possible invariants:

```text
rowOffsets[0] == 0
rowOffsets[rows] == nonzeros
rowOffsets[r] <= rowOffsets[r + 1]

0 <= columnIndices[k] < columns
```

A canonical CSR representation usually also requires:

* column indices sorted within every row;
* no duplicate `(row,column)` coordinates;
* no explicitly stored zero values unless requested.

## Matrix-vector multiplication

For:

[
y=Ax,
]

the implementation is straightforward:

```text
for row in 0 ..< rows:
    sum = 0

    for k in rowOffsets[row] ..< rowOffsets[row + 1]:
        sum += values[k] * x[columnIndices[k]]

    y[row] = sum
```

Complexity:

[
O(nnz)
]

where `nnz` is the number of explicitly stored nonzero entries.

## Access complexity

| Operation                           |                  Typical cost |
| ----------------------------------- | ----------------------------: |
| Iterate one row                     |         (O(nnz_{\text{row}})) |
| Matrix-vector multiplication        |                      (O(nnz)) |
| Find `A[i,j]` with unsorted columns |                    (O(nnz_i)) |
| Find `A[i,j]` with sorted columns   |               (O(\log nnz_i)) |
| Iterate one column                  |                      (O(nnz)) |
| Insert a new structural entry       |          potentially (O(nnz)) |
| Change an existing value            | (O(nnz_i)) or (O(\log nnz_i)) |
| Transpose to CSC                    |              (O(nnz + R + C)) |

## Advantages

* Excellent default format for CPU sparse matrix-vector multiplication.
* Efficient row access.
* Low metadata overhead.
* Good cache locality for matrix values and column indices.
* Natural format for many iterative solvers:

  * conjugate gradient;
  * GMRES;
  * BiCGSTAB;
  * Jacobi;
  * many row-oriented preconditioners.
* Rows can be processed independently, which facilitates parallelization.
* Compatible with many sparse numerical libraries.

## Disadvantages

* Structural insertion is expensive.
* Column access is inefficient.
* Incremental FEM assembly directly into finalized CSR is awkward.
* Repeatedly changing the nonzero pattern may require reallocation and shifting.
* Sparse triangular solution may require additional analysis and ordering.
* Indirect reads from `x[columnIndex[k]]` can reduce cache efficiency.
* Scalar CSR does not exploit regular dense blocks well.

## Best uses

CSR is generally the best final representation for:

```text
iterative sparse linear solvers
row-oriented sparse operations
FDM matrices after construction
FEM global matrices after assembly
CPU sparse matrix-vector multiplication
```

## Recommendation for BUCHAR

CSR should be the default finalized rank-2 sparse representation:

```buchar
let A = builder.finalize(format=csr);
```

It should not normally be the primary mutable assembly representation.

---

# 2. CSC — Compressed Sparse Column

## Overview

CSC is the column-oriented analogue of CSR.

The same matrix can be represented as:

```text
values     = [10, 50, 30, 20, 60, 40, 70]
rowIndex   = [ 0,  2,  1,  0,  2,  1,  2]
columnOffset = [0, 2, 3, 5, 7]
```

For column `c`, entries occupy:

```text
k = columnOffset[c] ..< columnOffset[c + 1]
```

## Internal representation

```text
CSCMatrix<T, Index>:
    rows: Index
    columns: Index
    nonzeros: Index

    columnOffsets: array[Index, columns + 1]
    rowIndices: array[Index, nonzeros]
    values: array[T, nonzeros]
```

Canonical CSC normally uses sorted row indices within each column.

## Access complexity

| Operation                      |             Typical cost |
| ------------------------------ | -----------------------: |
| Iterate one column             | (O(nnz_{\text{column}})) |
| Find `A[i,j]` with sorted rows |          (O(\log nnz_j)) |
| Iterate one row                |                 (O(nnz)) |
| Matrix-vector multiplication   |                 (O(nnz)) |
| Transposed multiplication      |     particularly natural |
| Insert structural entry        |     potentially (O(nnz)) |
| Transpose to CSR               |         (O(nnz + R + C)) |

## Matrix-vector multiplication

CSC can compute:

[
y = Ax
]

using:

```text
initialize y to zero

for column in 0 ..< columns:
    scale = x[column]

    for k in columnOffsets[column] ..< columnOffsets[column + 1]:
        y[rowIndices[k]] += values[k] * scale
```

This has (O(nnz)) arithmetic complexity, but writes to `y` are scattered. Parallel execution may require:

* atomics;
* thread-private output buffers;
* column partitioning with reduction.

By contrast, CSR assigns one output row per loop iteration and is usually more convenient for ordinary SpMV.

## Advantages

* Efficient column access.
* Natural for:

  * column elimination;
  * sparse direct factorization;
  * sparse QR;
  * some LU and Cholesky implementations;
  * operations with (A^T);
  * extracting variables or matrix columns.
* Often required or preferred by sparse direct solver libraries.
* Good representation for column-oriented algebraic transformations.

## Disadvantages

* Inefficient row access.
* Less convenient than CSR for ordinary parallel `y = A*x`.
* Structural mutation is expensive.
* Scattered updates to `y` can complicate parallel SpMV.
* Not the most natural representation for typical row-wise FEM/FDM operations.

## Best uses

```text
sparse direct solvers
column-oriented algorithms
factorization libraries
operations dominated by transpose or column traversal
```

## Recommendation for BUCHAR

CSC should be supported as an explicit final format or generated automatically for a backend that requires it:

```buchar
let Acsc = sparseconvert(A, format=csc);
```

The conversion should be explicit or solver-controlled because it requires (O(nnz)) work and additional memory.

For example:

```buchar
let solver = linearsolver(
    A,
    method=sparse_lu
);
```

The solver could internally convert CSR to CSC when necessary.

---

# 3. COO — Coordinate format

## Overview

COO stores every nonzero entry independently as a coordinate-value tuple:

```text
(row, column, value)
```

For the example matrix:

```text
rowIndex    = [0, 0, 1, 1, 2, 2, 2]
columnIndex = [0, 2, 1, 3, 0, 2, 3]
values      = [10,20,30,40,50,60,70]
```

The entries do not necessarily have to be sorted.

COO naturally generalizes to rank (N):

```text
indices[entry, dimension]
values[entry]
```

For a rank-3 sparse array:

```text
(i, j, k, value)
```

This makes COO the most natural general representation for:

```buchar
sparsearray[T, n1, n2, ... nN]
```

## Internal representation: structure of arrays

For a matrix:

```text
COOMatrix<T, Index>:
    rows
    columns
    nonzeros

    rowIndices: array[Index, nonzeros]
    columnIndices: array[Index, nonzeros]
    values: array[T, nonzeros]
```

For rank (N):

```text
COOArray<T, Index, Rank>:
    shape: array[Index, Rank]
    nonzeros: Index

    coordinates: array[Index, nonzeros, Rank]
    values: array[T, nonzeros]
```

Alternatively, use one coordinate array per dimension:

```text
indices0[nonzeros]
indices1[nonzeros]
...
indicesN[nonzeros]
values[nonzeros]
```

The latter structure-of-arrays layout is usually better for sorting and vectorized processing.

## Duplicate entries

COO can naturally contain duplicates:

```text
(10, 20, 2.5)
(10, 20, 3.0)
```

During finalization, they can be merged:

```text
(10, 20, 5.5)
```

This is extremely useful for FEM, because multiple finite elements contribute to the same global matrix coefficient.

For example:

```text
element 1 adds K[10,20] += 2.5
element 2 adds K[10,20] += 3.0
```

The assembly phase can append both contributions without searching for an existing entry.

## Finalization algorithm

Typical conversion from COO to CSR:

1. Validate coordinates.
2. Remove entries equal to zero if desired.
3. Sort by `(row,column)`.
4. Merge duplicate coordinates by addition.
5. Count entries per row.
6. Build `rowOffsets`.
7. Copy columns and values into CSR arrays.

Conceptually:

```text
sort entries lexicographically by row, then column

for each equal coordinate group:
    value = sum(group.values)

construct CSR from grouped entries
```

Sorting complexity is normally:

[
O(nnz \log nnz)
]

although counting or radix sorting can reduce this when indices are bounded integers.

## Access complexity

| Operation                    |                                        Typical cost |
| ---------------------------- | --------------------------------------------------: |
| Append entry                 |                                    amortized (O(1)) |
| Random lookup                |                            (O(nnz)), unless indexed |
| Matrix-vector multiplication |                   (O(nnz)), but less cache-friendly |
| Sort/finalize                |                                    (O(nnz\log nnz)) |
| Convert to CSR/CSC           | (O(nnz\log nnz)) or (O(nnz + R + C)) after ordering |
| Merge duplicates             |                             efficient after sorting |

## Advantages

* Simplest sparse representation.
* Very easy to construct.
* Natural for parallel assembly using thread-local triplet buffers.
* Duplicate contributions are easy to represent.
* Natural generic format for rank-(N) sparse arrays.
* Easy import/export interchange format.
* Easy to concatenate assembly contributions.
* No need to know row nonzero counts in advance.

## Disadvantages

* Stores two indices per matrix entry rather than one index plus compressed offsets.
* Higher memory consumption than CSR or CSC.
* Poor random lookup.
* Unsorted COO has weak locality.
* Direct SpMV may require scattered output updates.
* Duplicate entries complicate direct computation.
* Usually inferior to CSR/CSC as the finalized solver format.

## Best uses

```text
FEM assembly
import/export
construction from coordinate data
generic rank-N sparse arrays
parallel collection of local contributions
intermediate conversion format
```

## Recommendation for BUCHAR

COO is the strongest candidate for the universal construction representation:

```buchar
var builder: sparsebuilder[float, n, n];

builder.add(i, j, value);
builder.add_block(rows, columns, localMatrix);

let A = builder.finalize(format=csr);
```

Internally, `sparsebuilder` can store COO triplets.

For a general rank-(N) sparse array, COO could also be a directly supported finalized format:

```buchar
let tensor: dynsparsearray[float, nx, ny, nz, format=coo];
```

However, linear solvers should normally consume a compressed rank-2 representation.

---

# 4. LIL — List of Lists

## Overview

LIL stores each matrix row as a separate mutable list of entries.

Conceptually:

```text
rows[0] = [(0,10), (2,20)]
rows[1] = [(1,30), (3,40)]
rows[2] = [(0,50), (2,60), (3,70)]
```

A more efficient implementation uses two arrays per row:

```text
columnIndices[row] = [...]
values[row]        = [...]
```

For example:

```text
columns[0] = [0,2]
values[0]  = [10,20]

columns[1] = [1,3]
values[1]  = [30,40]
```

## Internal representation

A straightforward implementation:

```text
LILMatrix<T, Index>:
    rows: Index
    columns: Index

    rowColumns: array[DynamicArray<Index>, rows]
    rowValues: array[DynamicArray<T>, rows]
```

A more memory-efficient compiled implementation could use:

* small-vector optimization;
* chunked row buffers;
* per-row capacities;
* arena allocation;
* sorted or unsorted row lists.

## Insertion

To insert or update `A[i,j]`:

1. Access row `i`.
2. Search its column list for `j`.
3. If found, update the value.
4. Otherwise append or insert a new column/value pair.

If row indices are unsorted:

* append: amortized (O(1));
* lookup: (O(nnz_i)).

If rows remain sorted:

* search: (O(\log nnz_i));
* insertion into an array-backed row: (O(nnz_i)) due to shifting.

A hash table per row can improve lookup but significantly increases memory overhead and complexity.

## Access complexity

| Operation                    |                             Typical cost |
| ---------------------------- | ---------------------------------------: |
| Access row                   |                                   (O(1)) |
| Append unsorted row entry    |                         amortized (O(1)) |
| Search row                   |            (O(nnz_i)) or (O(\log nnz_i)) |
| Insert into sorted row array |                               (O(nnz_i)) |
| Matrix-vector multiplication |           (O(nnz)), with poorer locality |
| Convert to CSR               | (O(nnz)) if rows sorted and deduplicated |
| Column access                |                                 (O(nnz)) |

## Advantages

* Convenient mutable representation.
* Natural arbitrary insertion by row.
* Efficient when assembly is strongly row-oriented.
* Easy row replacement and deletion.
* Easier random structural modification than CSR.
* Conversion to CSR is straightforward.
* Avoids a global sort when each row is already sorted and deduplicated.

## Disadvantages

* High per-row memory overhead.
* Many dynamic allocations unless specialized allocation is used.
* Poor locality compared with contiguous CSR arrays.
* Fragmentation can become significant.
* Not ideal for GPU transfer or vectorized sparse computation.
* Column access remains inefficient.
* Parallel assembly into shared rows requires synchronization.
* Less natural than COO for accepting duplicate contributions from many elements.
* Does not generalize elegantly to arbitrary rank-(N) sparse arrays.

## LIL versus COO for FEM assembly

### LIL

```text
find global row
find or insert global column
update accumulated value
```

Advantages:

* duplicates can be merged immediately;
* no global duplicate-merging phase.

Disadvantages:

* each insertion requires searching or indexing the row;
* concurrent elements may modify the same row;
* locking or partitioning is required.

### COO

```text
append contribution triplet
```

Advantages:

* no search during assembly;
* thread-local buffers are easy;
* parallel assembly is simple.

Disadvantages:

* duplicates must be merged later;
* global sorting/finalization is required.

For highly parallel FEM assembly, COO is often simpler. For incremental interactive matrix editing, LIL is often more convenient.

## Best uses

```text
incremental row-oriented construction
interactive sparse matrix editing
algorithms repeatedly replacing rows
small to medium sparse matrices
construction where row sizes are predictable
```

## Recommendation for BUCHAR

LIL should probably be an internal or optional builder format rather than the principal sparse array representation:

```buchar
var builder = sparsebuilder[float, n, n](format=lil);
```

A general BUCHAR user should not need a nominal `lilarray` type unless direct control over assembly format is required.

---

# 5. BSR — Block Sparse Row

## Overview

BSR is a block version of CSR.

Instead of storing individual scalar values, BSR divides the matrix into fixed-size dense blocks and stores only nonzero blocks.

Suppose each mesh node has three displacement degrees of freedom:

```text
u_x, u_y, u_z
```

Then a finite-element elasticity matrix naturally contains (3\times3) blocks coupling node pairs.

A BSR matrix with block size (3\times3) stores:

```text
blockRowOffsets
blockColumnIndices
blockValues[nnzBlocks][3][3]
```

## Internal representation

For fixed block dimensions (B_r \times B_c):

```text
BSRMatrix<T, Index, Br, Bc>:
    rows
    columns

    blockRows = ceil(rows / Br)
    blockColumns = ceil(columns / Bc)

    blockRowOffsets: array[Index, blockRows + 1]
    blockColumnIndices: array[Index, nonzeroBlocks]
    blockValues: array[T, nonzeroBlocks * Br * Bc]
```

The blocks are normally stored densely, even when some values inside a stored block are zero.

For a square (3\times3) block:

```text
blockValues[k] =
[
    a00, a01, a02,
    a10, a11, a12,
    a20, a21, a22
]
```

## Block matrix-vector multiplication

For every stored block:

[
y_{blockRow} \mathrel{+}= A_{block} x_{blockColumn}.
]

Conceptually:

```text
for blockRow in 0 ..< blockRows:
    yBlock = zero

    for k in blockRowOffsets[blockRow]
             ..< blockRowOffsets[blockRow + 1]:

        blockColumn = blockColumnIndices[k]
        yBlock += blockValues[k] * x.block(blockColumn)

    store yBlock
```

The inner dense block operation can be:

* unrolled;
* SIMD-vectorized;
* mapped to small dense kernels;
* efficiently executed on GPUs.

## Access complexity

At the block level, BSR has complexity similar to CSR:

| Operation                     |                   Typical cost |
| ----------------------------- | -----------------------------: |
| Traverse block row            |         (O(nnzb_{\text{row}})) |
| Block SpMV                    |        (O(nnzb \cdot B_r B_c)) |
| Insert block in finalized BSR |                      expensive |
| Extract scalar entry          | locate block, then local index |
| Convert CSR to BSR            |  (O(nnz)), plus block analysis |

Here `nnzb` means the number of stored nonzero blocks.

## Advantages

* Lower index overhead when many scalar entries share the same block coordinate.
* Better cache locality.
* Better SIMD utilization.
* Better GPU performance for suitable block structures.
* Efficient for PDE systems with multiple unknowns per node:

  * elasticity;
  * electromagnetics;
  * fluid velocity components;
  * coupled thermomechanical systems;
  * multiphysics block systems.
* Supports block Jacobi, block ILU, and block smoothers.
* Dense local algebra kernels can be highly optimized.

## Disadvantages

* Stores complete dense blocks, including zero values inside those blocks.
* Poor memory efficiency when blocks are only partially populated.
* Requires a regular fixed block size.
* Less useful for scalar PDEs with one degree of freedom per node.
* Awkward when different nodes have different numbers of degrees of freedom.
* Boundary conditions and constrained degrees of freedom may break the block structure.
* Edge dimensions may require padding or special partial blocks.
* Choosing the wrong block size can make it slower than CSR.
* Structural insertion remains expensive after finalization.

## Memory comparison

For scalar CSR, every stored scalar needs:

```text
one value
one column index
```

For BSR with (b \times b) dense blocks, every stored block needs:

```text
b² values
one block-column index
```

The index cost per scalar becomes approximately:

[
\frac{1}{b^2}
]

of the scalar CSR index cost.

But this is beneficial only when most values inside each stored block are meaningful.

For example, with (3\times3) blocks:

* one block column index describes nine scalar entries;
* but if only two of those nine entries are nonzero, seven stored zeros waste memory.

## Best uses

```text
vector-valued FEM
multiple degrees of freedom per mesh node
regular block couplings
block preconditioners
SIMD and GPU sparse kernels
```

## Recommendation for BUCHAR

BSR should be added after CSR, once BUCHAR supports multi-component FEM systems:

```buchar
let A = builder.finalize(format=bsr[3,3]);
```

or:

```buchar
let A = builder.finalize(
    format=bsr,
    blockshape=[3,3]
);
```

It should not be the universal default because its efficiency depends strongly on the problem’s block structure.

A future variable-block format may be useful for mixed FEM spaces, but it is substantially more complex than fixed-block BSR.

---

# 6. Comparative summary

| Format | Main purpose                               |    Mutable construction |                      SpMV |         Row access | Column access |       Memory overhead |
| ------ | ------------------------------------------ | ----------------------: | ------------------------: | -----------------: | ------------: | --------------------: |
| CSR    | Final row-oriented matrix                  |                    Poor |                 Excellent |          Excellent |          Poor |                   Low |
| CSC    | Final column-oriented matrix               |                    Poor |                      Good |               Poor |     Excellent |                   Low |
| COO    | Assembly/interchange/general sparse tensor |        Excellent append |                      Fair |               Poor |          Poor |                  High |
| LIL    | Incremental row editing                    |                    Good |                 Fair/Poor |               Good |          Poor |                  High |
| BSR    | Final block-structured matrix              | Poor after finalization | Excellent when blocks fit | Excellent by block |          Poor | Low when blocks dense |

---

# 7. Approximate storage requirements

Let:

* (m) = number of rows;
* (n) = number of columns;
* (z = nnz);
* (s_T) = bytes per value;
* (s_I) = bytes per index.

## CSR

[
z,s_T + z,s_I + (m+1)s_I
]

## CSC

[
z,s_T + z,s_I + (n+1)s_I
]

## COO

[
z,s_T + 2z,s_I
]

for rank 2.

For rank (N):

[
z,s_T + Nz,s_I.
]

## LIL

At minimum:

[
z,s_T + z,s_I
]

plus substantial overhead from:

* per-row descriptors;
* dynamic-array capacities;
* unused reserved capacity;
* allocator metadata;
* pointer alignment;
* fragmentation.

## BSR

For blocks (B_r\times B_c) and `nnzb` stored blocks:

[
nnzb(B_rB_c)s_T
+
nnzb,s_I
+
(blockRows+1)s_I.
]

---

# 8. Index-width design

BUCHAR should separate value type from index type.

For example:

```text
SparseStorage<T, Index>
```

Possible index widths:

```text
uint32
uint64
```

Using 32-bit indices saves substantial memory and bandwidth when the matrix dimensions and `nnz` fit within 32 bits.

A sparse matrix should not automatically use 64-bit indices merely because the host machine is 64-bit.

Possible API:

```buchar
let A = builder.finalize(
    format=csr,
    indextype=uint32
);
```

The compiler or runtime can reject finalization if dimensions exceed the selected range.

An automatic mode may choose the smallest safe index representation.

---

# 9. Structural mutation versus numerical mutation

BUCHAR should distinguish two kinds of matrix changes.

## Numerical mutation

Changing the value of an already stored entry:

```buchar
A.values[k] = newValue;
```

or semantically:

```buchar
A.set_existing(i, j, newValue);
```

The sparsity pattern does not change.

This is relatively cheap for compressed formats once the entry is found.

## Structural mutation

Adding a coordinate that was previously absent:

```buchar
A[i, j] = value;
```

when `(i,j)` is not represented.

This may require:

* growing arrays;
* shifting subsequent entries;
* updating row or column offsets;
* reallocating storage.

Structural mutation is expensive for CSR, CSC, and BSR.

Therefore the language should distinguish:

```buchar
builder.add(i, j, value);     # construction phase
A.update(i, j, value);        # existing structural entry
```

A finalized sparse array could reject insertion by default:

```text
error: assignment changes finalized sparse structure
```

Users could explicitly reopen or rebuild it when necessary.

---

# 10. Canonical versus noncanonical representations

A sparse structure may temporarily contain:

* unsorted indices;
* duplicate coordinates;
* explicit zeros.

This is useful during assembly but undesirable for computation.

A finalized canonical representation should normally enforce:

```text
indices sorted within each compressed row/column
duplicates merged
out-of-range coordinates rejected
explicit zeros removed
offset arrays validated
```

Possible lifecycle:

```buchar
var B = sparsebuilder[float, n, n];

B.add(i, j, a);
B.add(i, j, b);               # duplicate contribution allowed

let A = B.finalize(
    format=csr,
    merge=sum,
    dropzeros=true
);
```

After finalization:

```text
A[i,j] == a + b
```

This explicit lifecycle is especially suitable for FEM.

---

# 11. Parallel assembly implications

## COO

Best fit for embarrassingly parallel assembly:

```text
thread 0 → local triplets
thread 1 → local triplets
thread 2 → local triplets
...
merge → sort → reduce → CSR
```

No shared writes are necessary during local element assembly.

## LIL

Parallel assembly is more difficult because several threads may update the same row:

```text
thread A modifies row 120
thread B modifies row 120
```

This requires:

* row locks;
* graph coloring;
* row ownership;
* thread-local LIL matrices followed by merging.

## CSR

Direct assembly requires the sparsity pattern to be known in advance.

A high-performance two-pass approach is possible:

1. determine the sparsity graph;
2. allocate exact CSR structure;
3. build a coordinate-to-position map;
4. accumulate values into predetermined slots.

This can outperform COO for repeated assemblies with the same mesh topology, but it is significantly more complex.

## BSR

The same principle applies at the block level. It is especially effective when node connectivity determines a stable block sparsity pattern.

---

# 12. Recommended BUCHAR implementation model

## Public general-purpose type

```buchar
dynsparsearray[T, n1, n2, ... nN]
```

Its generic construction/interchange representation can be COO-like.

For rank 2, allow optimized formats:

```buchar
dynsparsearray[float, rows, columns, format=csr]
dynsparsearray[float, rows, columns, format=csc]
dynsparsearray[float, rows, columns, format=coo]
dynsparsearray[float, rows, columns, format=lil]
dynsparsearray[float, rows, columns, format=bsr[3,3]]
```

The exact syntax may instead use constructor arguments so these names do not enter the grammar.

## Builder

```buchar
var K: sparsebuilder[float, ndof, ndof];

for element in mesh:
    let Ke: array[float, ldof, ldof] =
        element_stiffness(element);

    K.add_block(element.dofs, element.dofs, Ke);
::

let A = K.finalize(format=csr);
```

Default builder storage:

```text
COO
```

Optional row-oriented builder:

```buchar
var K = sparsebuilder[float, n, n](format=lil);
```

## Solver dispatch

```buchar
let result = linsolve(A, b);
```

Possible automatic behavior:

| Input storage                     | Solver action                       |
| --------------------------------- | ----------------------------------- |
| CSR + iterative solver            | use directly                        |
| CSC + sparse direct solver        | use directly                        |
| CSR + CSC-oriented direct solver  | convert or transpose representation |
| COO                               | finalize to CSR/CSC first           |
| LIL                               | finalize to CSR/CSC first           |
| BSR + compatible iterative solver | use block kernel                    |
| BSR + unsupported backend         | convert to CSR                      |

---

# 13. Recommended priority for implementation

## First implementation stage

1. **COO builder**
2. **CSR finalized matrix**
3. COO → CSR conversion
4. sparse matrix-vector multiplication
5. CG and GMRES integration

This provides the highest practical value for the lowest implementation complexity.

## Second stage

1. CSC representation
2. CSR ↔ CSC conversion
3. sparse direct solver integration
4. transpose and adjoint operations

## Third stage

1. BSR
2. block assembly
3. block Jacobi and block ILU
4. vector-valued FEM optimization

## Optional stage

LIL can be added when BUCHAR needs:

* interactive sparse editing;
* frequent row replacement;
* incremental construction without global sorting.

For compiler-oriented FEM/FDM workflows, COO plus CSR may make LIL nonessential initially.

---

# Final recommendation

For BUCHAR, the five representations should not be treated as five equivalent competing types. They occupy different phases and workloads:

```text
COO:
    universal assembly and general rank-N sparse representation

LIL:
    optional mutable row-oriented construction representation

CSR:
    default finalized sparse matrix for iterative numerical computation

CSC:
    alternative finalized representation for column-oriented and direct methods

BSR:
    specialized finalized representation for regular block PDE systems
```

The most practical initial pipeline is:

```text
FEM/FDM contributions
        ↓
COO sparsebuilder
        ↓
sort + merge duplicates
        ↓
CSR
        ↓
linsolve
```

For block-valued FEM:

```text
element block contributions
        ↓
block-aware builder
        ↓
BSR
        ↓
block iterative solver/preconditioner
```

This avoids unnecessary public type proliferation while preserving explicit control over storage format where it has real performance consequences.
