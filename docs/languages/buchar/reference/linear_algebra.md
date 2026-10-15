<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Linear Algebra Reference

This page is the lookup reference for BUCHAR's implemented dense and sparse
linear-algebra surface. It gives exact signatures, shape rules, dimension
rules, and failure channels.

## Conventions

A signature such as `vector[float, 1]` uses `1` as a rank marker. It means any
rank-1 `float` vector, not specifically a one-element vector. The vector's real
length is runtime state read with `.dimensions(0)`. Likewise,
`matrix[float, 1, 1]` means any rank-2 matrix. A rank-1 `view` may be used where
a builtin below says vector, including as a `ref` destination. Operators take
owning vectors and matrices rather than views.

Unless an entry says otherwise, numeric operands may use `int`, any narrower
integer type, `float`, `complex`, or a physical quantity. Mixed plain numeric
domains widen through integer, real, then complex. A complex value and a
physical quantity cannot be combined because complex-valued quantities are not
supported. Runtime-sized extents are checked when the operation runs; two
different compile-time extents are rejected before execution.

Destination builtins return `void`. Their explicit `ref` argument names mutable
caller-owned storage and makes the write visible at the call site. Omitting
`ref` is an error at that argument: `axpy(2., x, y)` reports `'axpy' writes
its destination, argument 3, and requires 'ref'`. The destination is reused
rather than replaced, so it must already have the required length and element
type.

## Dense kernel builtins

### `dot`

**Signature.** `dot(a: vector[float, 1], b: vector[float, 1]) -> float`

**Arguments.** `a` and `b` are the two vectors to contract. Rank-1 views are
accepted.

**Result.** The sum of pairwise products. For complex elements, the left
operand is conjugated, so this is a Hermitian inner product. Integer/real/
complex inputs produce the joined numeric domain.

**Extent rule.** Both vectors must have one length. A known mismatch reports
`'dot' needs vectors of one length: N and M`; a runtime mismatch stops the
program with the same conformance requirement.

**Dimension rule.** The result dimension is the product of the two element
dimensions.

**Rejects.** Non-vectors report `'dot' takes vector argument(s)`. A sparse
matrix reports `'dot' does not accept a sparse matrix yet - the operators '*',
'+' and '-' carry the sparse kernels`.

```buchar
var a: vector[float, 3] = [1., 2., 3.];
var b: vector[float, 3] = [4., 5., 6.];
print(dot(a, b));                         # 32
```

### `norm`

**Signature.** `norm(a: vector[float, 1]) -> float`

**Argument.** `a` is the vector whose Euclidean 2-norm is requested. A rank-1
view is accepted.

**Result.** A real value even for integer or complex elements. For a complex
vector it is `sqrt(sum(abs2(a[i])))`. `norm(z)` also accepts a complex scalar
and equals `abs(z)`.

**Extent rule.** There is no cross-operand conformance rule. The empty vector
has norm zero.

**Dimension rule.** A dimensioned vector returns a quantity with its element
dimension; otherwise the result is `float`.

**Non-finite rule.** Any NaN element makes the result NaN. Otherwise any
infinite element makes the result infinite. Otherwise the result is the finite
2-norm. In current BUCHAR, `x != x` detects a NaN; equivalently, a NaN is the
value for which both `x < 1.` and `x >= 1.` are false.

**Rejects.** A matrix reports `'norm' takes vector argument(s)`. A sparse
matrix reports `'norm' does not accept a sparse matrix yet - the operators '*',
'+' and '-' carry the sparse kernels`.

```buchar
var zero: float = 0.;
let nan: float = zero / zero;
let inf: float = 1. / zero;
var a: vector[float, 3] = [inf, 4., nan];
let n: float = norm(a);
print(n != n);                            # true
```

### `outer`

**Signature.** `outer(a: vector[float, 1], b: vector[float, 1]) -> matrix[float, 1, 1]`

**Arguments.** `a` supplies the result rows and `b` the result columns. Rank-1
views are accepted.

**Result.** A dense matrix with `result[i, j] = a[i] * b[j]`. Complex operands
are multiplied without conjugation. This is the callable form of `a >< b`.

**Extent rule.** No extents contract: lengths `N` and `M` produce an `N` by
`M` matrix.

**Dimension rule.** The result element dimension is the product of the two
operand element dimensions.

**Rejects.** Both arguments must be vectors. A sparse argument is rejected;
the operation always builds a dense matrix.

```buchar
var a: vector[float, 2] = [2., 3.];
var b: vector[float, 3] = [10., 20., 30.];
var m: matrix[float, 2, 3] = outer(a, b);
print(m[0, 2], m[1, 0]);                  # 60 30
```

### `hadamard`

**Signature.** `hadamard(a: vector[float, 1], b: vector[float, 1]) -> vector[float, 1]`

**Arguments.** `a` and `b` are paired element by element. Rank-1 views are
accepted.

**Result.** A new dense vector with `result[i] = a[i] * b[i]`. This is
elementwise multiplication; `a * b` is an inner product instead.

**Extent rule.** Both vectors must have one length. A known mismatch reports
`'hadamard' needs vectors of one length: N and M`.

**Dimension rule.** Each result element has the product of the input element
dimensions.

**Rejects.** Non-vectors report `'hadamard' takes vector argument(s)`. Sparse
matrices are rejected by name rather than converted to dense storage.

```buchar
var a: vector[float, 3] = [1., 2., 3.];
var b: vector[float, 3] = [4., 5., 6.];
var p: vector[float, 3] = hadamard(a, b);
print(p[0], p[2]);                        # 4 18
```

### `transpose`

**Signature.** `transpose(a: matrix[float, 1, 1]) -> matrix[float, 1, 1]`

**Argument.** `a` is a dense matrix or finalised sparse matrix.

**Result.** A new matrix with swapped axes. A dense input stays dense and a
sparse CSR input produces canonical CSR with swapped extents. Complex values
are not conjugated; use `adjoint` when conjugation is wanted.

**Extent rule.** An `R` by `C` input produces a `C` by `R` result.

**Dimension rule.** Element dimensions and numeric domains are unchanged.

**Rejects.** Anything other than a rank-2 dense or sparse matrix reports
`'transpose' takes a matrix`. Rank-2 views are not accepted.

```buchar
var a: matrix[float, 2, 3] = [1., 2., 3., 4., 5., 6.];
var t: matrix[float, 3, 2] = transpose(a);
print(t[0, 1], t[2, 0]);                  # 4 3
```

## Destination builtins

### `axpy`

**Signature.** `axpy(factor: float, source: vector[float, 1], ref destination: vector[float, 1]) -> void`

**Arguments.** `factor` scales `source`; `destination` is both an input and the
mutable output.

**Result.** Performs `destination[i] = destination[i] + factor * source[i]` in
place.

**Extent rule.** Source and destination lengths must match. A known mismatch
reports `'axpy' needs vectors of one length: N and M`.

**Dimension rule.** `factor * source` must have the destination element
dimension, and the destination domain must hold the update without narrowing.

**Rejects.** A non-scalar factor, non-vector operands, a missing destination
`ref`, an incompatible dimension, or a narrowing destination is rejected.

```buchar
var x: vector[float, 3] = [1., 2., 3.];
var y: vector[float, 3] = [4., 5., 6.];
axpy(10., x, ref y);
print(y[0], y[2]);                        # 14 36
```

### `scale_into`

**Signature.** `scale_into(factor: float, source: vector[float, 1], ref destination: vector[float, 1]) -> void`

**Arguments.** `factor` and `source` are read; `destination` receives their
product.

**Result.** Writes `destination[i] = factor * source[i]`.

**Extent rule.** The source determines the number of values written, and its
length must match the destination length.

**Dimension rule.** The destination element dimension and numeric domain must
exactly match the product. Integer-to-real or real-to-complex widening is not
silently selected by the destination kernel: declare the product domain.

**Rejects.** The primary shape diagnostic is `'scale_into' takes a scalar, a
vector, and 'ref' vector destination`; length, dimension, and domain mismatches
have separate diagnostics.

```buchar
var x: vector[float, 3] = [1., 2., 3.];
var y: vector[float, 3];
scale_into(2., x, ref y);
print(y[0], y[2]);                        # 2 6
```

### `hadamard_into`

**Signature.** `hadamard_into(a: vector[float, 1], b: vector[float, 1], ref destination: vector[float, 1]) -> void`

**Arguments.** `a` and `b` are read; `destination` receives their elementwise
product.

**Result.** Writes `destination[i] = a[i] * b[i]` without allocating a result
vector.

**Extent rule.** Both operands and the destination must have one length.

**Dimension rule.** The destination element dimension and domain must exactly
match the product of the operand element types.

**Rejects.** Non-vectors, missing `ref`, unequal lengths, or an incompatible
destination report a specific `hadamard_into` diagnostic.

```buchar
var a: vector[float, 3] = [1., 2., 3.];
var b: vector[float, 3] = [4., 5., 6.];
var p: vector[float, 3];
hadamard_into(a, b, ref p);
print(p[0], p[2]);                        # 4 18
```

### `spmv_into`

**Signature.** `spmv_into(a: sparsematrix[float, 1, 1], x: vector[float, 1], ref destination: vector[float, 1]) -> void`

**Arguments.** `a` is a finalised rank-2 sparse matrix, `x` is read, and
`destination` receives the matrix-vector product.

**Result.** Writes `destination = a * x` without allocating a result vector.

**Extent rule.** For an `R` by `C` matrix, `x` must have length `C` and the
destination length `R`. A mismatch reports `'spmv_into' operand and destination
lengths do not match the matrix`.

**Dimension rule.** The destination element dimension and domain must exactly
match the matrix-element/vector-element product.

**Rejects.** A dense matrix, non-vector operand, missing destination `ref`, or
incompatible destination is rejected. Rank-1 views are accepted for `x` and
the destination.

```buchar
var build: sparsearray[float, 2, 2];
build.add(0, 0, 2.); build.add(1, 1, 3.);
let a: sparsematrix[float, 2, 2] = sparsematrix[float, 2, 2](build);
var x: vector[float, 2] = [4., 5.];
var y: vector[float, 2];
spmv_into(a, x, ref y);
print(y[0], y[1]);                        # 8 15
```

### `fill_into`

**Signature.** `fill_into(value: float, ref destination: vector[float, 1]) -> void`

**Arguments.** `value` is one scalar to broadcast; `destination` supplies both
the length and writable storage.

**Result.** Replaces every destination element with `value`. This is setting,
not multiplication: `fill_into(0., ref destination)` clears NaNs and
infinities as well as finite values.

**Extent rule.** This is the only destination builtin here with no source
vector. It writes the destination's current runtime length, including after a
resize.

**Dimension rule.** The value dimension must equal the destination element
dimension. Its numeric domain may widen into the destination but may not narrow.

**Rejects.** A vector first argument reports `'fill_into' broadcasts one scalar
value over every element of the destination; to copy a vector into another
vector use 'copy_into'`. Other wrong shapes report `'fill_into' takes a scalar
value and a 'ref' vector destination`.

```buchar
var zero: float = 0.;
let nan: float = zero / zero;
var work: vector[float, 3] = [1. / zero, nan, 5.];
fill_into(0., ref work);
print(work[0], work[1], work[2]);          # 0 0 0
```

### `copy_into`

**Signature.** `copy_into(source: vector[float, 1], ref destination: vector[float, 1]) -> void`

**Arguments.** `source` is copied element by element into `destination`.

**Result.** An exact value copy. It neither scales nor changes non-finite
values.

**Extent rule.** Source and destination lengths must match. A mismatch reports
`'copy_into' source and destination lengths must match`.

**Dimension rule.** Element dimensions must match. The source domain may widen
into the destination but may not narrow.

**Rejects.** A scalar first argument reports `'copy_into' copies a vector into
another vector; to set every element to one scalar value use 'fill_into'`.
Other wrong shapes report `'copy_into' takes a vector and a 'ref' vector
destination`.

```buchar
var source: vector[int, 3] = [7, 8, 9];
var destination: vector[int, 3];
copy_into(source, ref destination);
print(destination[0], destination[2]);    # 7 9
```

## Linear-algebra operators

### `+`

**Signatures.** `vector + vector -> vector` and `matrix + matrix -> matrix`.
Two sparse matrices also produce a sparse matrix.

**Arguments.** The operands are added element by element.

**Result.** A new collection of the same rank and storage family. Numeric
domains widen to their join.

**Extent rule.** Ranks and every axis extent must match. Diagnostics identify a
rank mismatch or the first unequal axis.

**Dimension rule.** Operand element dimensions must be identical; the result
keeps that dimension.

**Rejects.** Dense and sparse matrices cannot be mixed: the compiler will not
silently densify one or compress the other. A mismatch reports `cannot combine
a sparse matrix and a matrix directly - convert one to the other's storage
first`.

```buchar
var a: vector[float, 3] = [1., 2., 3.];
var b: vector[float, 3] = [4., 5., 6.];
var sum: vector[float, 3] = a + b;
print(sum[1]);                             # 7
```

### `-`

**Signatures.** `vector - vector -> vector` and `matrix - matrix -> matrix`.
Two sparse matrices also produce a sparse matrix.

**Arguments.** The right operand is subtracted element by element from the
left.

**Result.** A new collection of the same rank and storage family. Numeric
domains widen to their join.

**Extent rule.** Ranks and every axis extent must match. Diagnostics identify a
rank mismatch or the first unequal axis.

**Dimension rule.** Operand element dimensions must be identical; the result
keeps that dimension.

**Rejects.** The same rank, extent, dimension, numeric, and storage mismatches
as `+` are rejected with the shared add/subtract diagnostics.

```buchar
var a: vector[float, 3] = [1., 2., 3.];
var b: vector[float, 3] = [4., 5., 6.];
var difference: vector[float, 3] = b - a;
print(difference[2]);                      # 3
```

### `*`

**Signatures.** `scalar * collection -> collection`, `collection * scalar ->
collection`, `vector * vector -> scalar`, `matrix * vector -> vector`, `vector
* matrix -> vector`, and `matrix * matrix -> matrix`.

**Arguments.** A scalar scales. Two collections contract the last axis of the
left operand with the first axis of the right operand. A complex contraction
conjugates the left operand.

**Result.** Uncontracted axes survive in order. A sparse matrix times a dense
vector is dense. Two sparse matrices produce a sparse matrix; dense matrix
participation produces a dense matrix.

**Extent rule.** The two contracted extents must match. A known mismatch
reports `cannot multiply: the contracted axis is N on the left but M on the
right`.

**Dimension rule.** Result elements have the product of the operand element
dimensions.

**Rejects.** Sparse-matrix/dense-matrix mixing is rejected. The only mixed
storage exception is sparse matrix times dense vector. A collection power is
not multiplication and remains unsupported.

```buchar
var a: matrix[float, 2, 3] = [1., 2., 3., 4., 5., 6.];
var x: vector[float, 3] = [1., 1., 1.];
var y: vector[float, 2] = a * x;
print(y[0], y[1]);                        # 6 15
```

### `><`

**Signature.** `vector >< vector -> matrix`

**Arguments.** The left vector supplies rows and the right vector supplies
columns.

**Result.** The same dense, bilinear outer product as `outer(a, b)`. Unlike a
complex inner product, it does not conjugate either operand.

**Extent rule.** Lengths do not need to match; `N >< M` produces `N` by `M`.

**Dimension rule.** Result elements have the product of the operand element
dimensions.

**Rejects.** Both operands must be owning dense vectors. Scalars or wrong ranks
report `'><' is the outer product of two vectors - ... are not vectors` or
`... are not both vectors`. A sparse operand reports that `><` builds a dense
matrix out of two dense vectors.

```buchar
var a: vector[int, 2] = [2, 3];
var b: vector[int, 3] = [10, 20, 30];
var m: matrix[int, 2, 3] = a >< b;
print(m[0, 2], m[1, 0]);                  # 60 30
```

## Sparse assembly and matrices

### `sparsearray` and `.add`

**Signature.** `sparsearray[T, n1, ..., nN]`; for rank `N`,
`assembly.add(i1, ..., iN, value) -> void`.

**Arguments.** Each index is an integer coordinate. `value` must be compatible
with `T`; a narrow integer literal must fit its declared width.

**Result.** `.add` appends a coordinate/value contribution to an unsorted COO
assembly buffer. Duplicate coordinates are deliberately retained. `.nnz` is
the number of appended contributions, including duplicates.

**Extent rule.** At least one non-negative integer extent is required. Indices
are checked against those runtime extents when the assembly is finalised.

**Dimension rule.** `T` must be numeric: any integer width, `float`, `complex`,
or a physical quantity. Added values must have the element dimension.

**Rejects.** A bare type, non-integer extent, nonnumeric element, wrong `.add`
arity, non-integer index, or incompatible value is rejected. A `sparsearray`
cannot be indexed or iterated because duplicate contributions have no single
value or final traversal order.

```buchar
var build: sparsearray[float, 3, 3];
build.add(0, 0, 1.5);
build.add(0, 0, 4.0);
build.add(2, 1, 2.5);
print(build.dimensions(0), build.nnz);     # 3 3
```

### `sparsematrix` construction

**Signatures.** `sparsematrix[T, rows, columns]` and
`sparsematrix[T, rows, columns, csr]`; finalisation is
`sparsematrix[T, rows, columns](assembly)`.

**Argument.** `assembly` must be a rank-2 `sparsearray` with a compatible
element type. With no argument, the constructor produces an empty matrix.

**Result.** Finalisation sorts coordinates, sums duplicates, drops values that
become zero, and creates canonical CSR. Reading an unstored coordinate returns
the element zero.

**Extent rule.** A sparse matrix always has exactly two non-negative integer
extents. Assembly coordinates must be in range. The optional tag is a storage
format; `csr` is the only implemented format.

**Dimension rule.** Integer assembly values may widen to `float` or `complex`,
and `float` may widen to `complex`; dimensions must remain compatible.

**Rejects.** Wrong rank reports `'sparsematrix' has rank 2`. A non-COO source
reports `a 'sparsematrix' is finalised from a 'sparsearray'`. A higher-rank COO
reports that only rank 2 finalises. Out-of-range coordinates stop finalisation.

```buchar
var build: sparsearray[float, 3, 3];
build.add(0, 0, 1.5); build.add(0, 0, 4.0); build.add(2, 1, 2.5);
let a: sparsematrix[float, 3, 3] = sparsematrix[float, 3, 3](build);
print(a.nnz, a[0, 0], a[1, 1]);           # 2 5.5 0
```

### `.update`

**Signature.** `matrix.update(row: int, column: int, value: T) -> void`

**Arguments.** `row` and `column` select an existing stored entry; `value` is
compatible with the matrix element type.

**Result.** Replaces the value without changing the fixed CSR structure.

**Extent rule.** Both coordinates must be in range and already stored.

**Dimension rule.** The value must match the matrix element dimension and may
not narrow its numeric domain.

**Rejects.** Wrong arity or argument types are compile errors. An unstored
coordinate stops the program. Indexed assignment is rejected with `assignment
cannot change the structure of a finalised 'sparsematrix' - use '.update(i, j,
v)' to overwrite an existing nonzero`. A `sparsearray` has no `.update` because
duplicates have not yet been merged.

```buchar
var build: sparsearray[float, 2, 2];
build.add(0, 1, 3.);
var a: sparsematrix[float, 2, 2] = sparsematrix[float, 2, 2](build);
a.update(0, 1, 7.25);
print(a[0, 1]);                            # 7.25
```

### `.dimensions`

**Signature.** `value.dimensions(axis: int) -> int`

**Argument.** `axis` selects an extent: any declared axis on a `sparsearray`,
or zero/one on a `sparsematrix`.

**Result.** The current runtime extent of that axis.

**Extent and dimension rule.** This reads shape, not a physical dimension.

**Rejects.** Missing or extra arguments and a non-integer axis are compile
errors. An out-of-range axis stops the program.

```buchar
var build: sparsearray[float, 2, 3];
let a: sparsematrix[float, 2, 3] = sparsematrix[float, 2, 3](build);
print(a.dimensions(0), a.dimensions(1));   # 2 3
```

### `.nnz`

**Signature.** `value.nnz -> int`

**Argument.** None; `.nnz` is a property.

**Result.** On `sparsearray`, the number of appended contributions. On
`sparsematrix`, the number of stored nonzero entries after duplicates are
merged and zeros dropped.

**Extent and dimension rule.** None.

**Rejects.** Calling it as a method or using it on a nonsparse value is invalid.

```buchar
var build: sparsearray[float, 2, 2];
build.add(0, 0, 1.); build.add(0, 0, -1.); build.add(1, 1, 2.);
let a: sparsematrix[float, 2, 2] = sparsematrix[float, 2, 2](build);
print(build.nnz, a.nnz);                   # 3 1
```

### Stored-entry iteration

**Signature.** `for value at row, column in matrix: ... ::`

**Result.** Visits each stored CSR entry once, by value, with its row and column.

**Rejects.** Both coordinate bindings are required. `for ref` is rejected
because the yielded value is a copy; use `.update`. A COO `sparsearray` cannot
be iterated before finalisation.

```buchar
var build: sparsearray[float, 2, 3];
build.add(0, 2, 4.5); build.add(1, 0, -2.);
let a: sparsematrix[float, 2, 3] = sparsematrix[float, 2, 3](build);
for value at row, column in a:
    print(row, column, value);              # 0 2 4.5 / 1 0 -2
::
```

### Sparse operators

Finalised sparse matrices accept scalar `*` and `/`, sparse-sparse `+`, `-`,
and `*`, and sparse-matrix/dense-vector `*`. A sparse pair remains sparse; a
sparse matrix times a dense vector is dense. `transpose` also accepts sparse
matrices. The dense-only builtins `dot`, `norm`, `outer`, and `hadamard` reject
sparse operands by name. Sparse assembly buffers accept none of these operators.

```buchar
var build: sparsearray[float, 2, 2];
build.add(0, 0, 2.); build.add(1, 1, 3.);
let a: sparsematrix[float, 2, 2] = sparsematrix[float, 2, 2](build);
let b: sparsematrix[float, 2, 2] = a + a;
var x: vector[float, 2] = [4., 5.];
var y: vector[float, 2] = a * x;
print(b[1, 1], y[0]);                      # 6 8
```

## Sparse solver types

The following names are exported by `import math.sparse;`.

### `solver_options`

**Signature.** `solver_options(max_iterations: int = 100, tolerance: float = 1.e-10, restart: int = 30)`

`max_iterations` is the iteration budget and may be zero. `tolerance` is an
absolute stopping tolerance and must be greater than zero. `restart` is the
Krylov restart width and must be greater than zero. Every solver validates all
three fields, including methods that do not otherwise read `restart`.

```buchar
import math.sparse;
let options: solver_options = solver_options(max_iterations=50,
    tolerance=1.e-9, restart=8);
print(options.max_iterations, options.restart); # 50 8
```

### `numerical_status`

**Signature.** `numerical_status = enum[...]`

The values, in ordinal order, are:

1. `ns_success` — the stopping test succeeded.
2. `ns_iteration_limit` — the budget ended first.
3. `ns_breakdown` — a recurrence denominator or equivalent invariant failed.
4. `ns_invalid_input` — shapes or options violate the entry contract.
5. `ns_singular` — a required pivot or diagonal is zero.
6. `ns_not_positive_definite` — an SPD method observed a non-positive form.
7. `ns_provider_unavailable` — a requested external direct-solver provider is absent.
8. `ns_provider_incompatible` — the provider ABI is incompatible.
9. `ns_provider_capability_missing` — the provider lacks the requested operation.

The ordinals are zero through eight respectively.

```buchar
import math.sparse;
print(ord(ns_success), ord(ns_invalid_input), ord(ns_not_positive_definite)); # 0 3 5
```

## Sparse solver entry points

Except where an entry says rectangular, a solver requires square `a`,
`b.dimensions(0) == a.dimensions(1)`, and
`solution.dimensions(0) == b.dimensions(0)`. It validates `solver_options`,
clears `solution`, starts from zero, and returns `numerical_status`, which must
be used: a call whose status is neither bound nor tested is a compile-time
error, and `let ignored := ...;` discards it deliberately. Invalid
input is detected before clearing the destination. Preconditioned methods also
require their factor `m` to have the same shape as `a`.

Every short solver snippet below continues from this executed fixture:

```buchar
import math.sparse;
var build: sparsearray[float, 2, 2];
build.add(0, 0, 4.); build.add(1, 1, 3.);
let a: sparsematrix[float, 2, 2] = sparsematrix[float, 2, 2](build);
var b: vector[float, 2] = [8., 9.];
var x: vector[float, 2];
let options: solver_options = solver_options(max_iterations=50,
    tolerance=1.e-9, restart=2);
var ic: sparsematrix[float, 2, 2] = a;
var ilu: sparsematrix[float, 2, 2] = a;
print(ord(sparse_status_from_native(ic0_into(a, ref ic)).status),
      ord(sparse_status_from_native(ilu0_into(a, ref ilu)).status)); # 0 0
```

### `jacobi_precondition`

**Signature.** `jacobi_precondition(a: sparsematrix[float, 1, 1], ref inverse_diagonal: vector[float, 1]) -> numerical_status`

**Arguments.** `a` supplies the diagonal; `inverse_diagonal` is the mutable
destination.

**Result.** Writes each reciprocal diagonal entry and returns `ns_success`. A
zero found after earlier rows may leave those earlier elements written.

**Extent and dimension rule.** `a` must be `N` by `N`; the destination length
is `N`. The exported solver is float-monomorphic and dimensionless.

**Rejects.** A shape mismatch returns `ns_invalid_input`; a zero diagonal
returns `ns_singular`. Wrong written types or a missing `ref` are compile errors.

```buchar
var inverse: vector[float, 2];
print(jacobi_precondition(a, ref inverse) == ns_success, inverse[0]); # true 0.25
```

### `linsolve_cg`

**Signature.** `linsolve_cg(a: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `b` the right-hand side, `solution` the
mutable result, and `options` the stopping policy.

**Result.** Conjugate gradients for a symmetric positive-definite matrix.

**Extent rule.** Uses the shared square-system shape contract above.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid shapes/options return `ns_invalid_input`; non-positive
curvature returns `ns_not_positive_definite`; recurrence failure returns
`ns_breakdown`.

```buchar
print(linsolve_cg(a, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_jacobi`

**Signature.** `linsolve_jacobi(a: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `b` the right-hand side, `solution` the
mutable result, and `options` the stopping policy.

**Result.** Jacobi diagonal iteration.

**Extent rule.** Uses the shared square-system shape contract above.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid shapes/options return `ns_invalid_input`; a zero diagonal
returns `ns_singular`; failure to reach tolerance returns `ns_iteration_limit`.

```buchar
print(linsolve_jacobi(a, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_pcg`

**Signature.** `linsolve_pcg(a: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `b` the right-hand side, `solution` the
mutable result, and `options` the stopping policy.

**Result.** Conjugate gradients with the reciprocal diagonal as a Jacobi
preconditioner.

**Extent rule.** Uses the shared square-system shape contract above.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid shapes/options return `ns_invalid_input`; a zero diagonal
returns `ns_singular`; a non-positive diagonal or form returns
`ns_not_positive_definite`; recurrence failure returns `ns_breakdown`.

```buchar
print(linsolve_pcg(a, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_bicgstab`

**Signature.** `linsolve_bicgstab(a: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `b` the right-hand side, `solution` the
mutable result, and `options` the stopping policy.

**Result.** BiCGSTAB for a general nonsymmetric square matrix.

**Extent rule.** Uses the shared square-system shape contract above.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid shapes/options return `ns_invalid_input`; vanishing
recurrence scalars return `ns_breakdown`; an exhausted budget returns
`ns_iteration_limit`.

```buchar
print(linsolve_bicgstab(a, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_gmres`

**Signature.** `linsolve_gmres(a: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `b` the right-hand side, `solution` the
mutable result, and `options` supplies the stopping policy and Arnoldi restart
width.

**Result.** Restarted GMRES for a general nonsymmetric square matrix.

**Extent rule.** Uses the shared square-system shape contract above.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid shapes/options return `ns_invalid_input`; recurrence
failure returns `ns_breakdown`; an exhausted budget returns
`ns_iteration_limit`.

```buchar
print(linsolve_gmres(a, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_minres`

**Signature.** `linsolve_minres(a: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `b` the right-hand side, `solution` the
mutable result, and `options` the stopping policy.

**Result.** MINRES for a symmetric square matrix, including a symmetric
indefinite one.

**Extent rule.** Uses the shared square-system shape contract above.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid shapes/options return `ns_invalid_input`; recurrence
failure returns `ns_breakdown`; an exhausted budget returns
`ns_iteration_limit`.

```buchar
print(linsolve_minres(a, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_tfqmr`

**Signature.** `linsolve_tfqmr(a: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `b` the right-hand side, `solution` the
mutable result, and `options` the stopping policy.

**Result.** TFQMR for a general nonsymmetric square matrix.

**Extent rule.** Uses the shared square-system shape contract above.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid shapes/options return `ns_invalid_input`; vanishing
recurrence scalars return `ns_breakdown`; an exhausted budget returns
`ns_iteration_limit`.

```buchar
print(linsolve_tfqmr(a, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_iccg`

**Signature.** `linsolve_iccg(a: sparsematrix[float, 1, 1], m: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `m` the factor produced by
`ic0_into(a, ref m)`, `b` the right-hand side, `solution` the mutable result,
and `options` the stopping policy.

**Result.** IC(0)-preconditioned conjugate gradients.

**Extent rule.** Uses the shared square-system contract; `m` must match `a`.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid shapes/options return `ns_invalid_input`; factor-apply
statuses propagate; non-positive forms return `ns_not_positive_definite`;
recurrence failure returns `ns_breakdown`.

```buchar
print(linsolve_iccg(a, ic, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_icminres`

**Signature.** `linsolve_icminres(a: sparsematrix[float, 1, 1], m: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `m` the factor produced by
`ic0_into(a, ref m)`, `b` the right-hand side, `solution` the mutable result,
and `options` the stopping policy.

**Result.** IC(0)-preconditioned MINRES for a symmetric operator with a
positive-definite preconditioner. Its convergence estimate uses the
preconditioned norm.

**Extent rule.** Uses the shared square-system contract; `m` must match `a`.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid shapes/options return `ns_invalid_input`; factor-apply
statuses propagate; a non-positive preconditioned form returns
`ns_not_positive_definite`; recurrence failure returns `ns_breakdown`.

```buchar
print(linsolve_icminres(a, ic, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_ilubicgstab`

**Signature.** `linsolve_ilubicgstab(a: sparsematrix[float, 1, 1], m: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `m` the factor produced by
`ilu0_into(a, ref m)`, `b` the right-hand side, `solution` the mutable result,
and `options` the stopping policy.

**Result.** Right-preconditioned BiCGSTAB for a general matrix.

**Extent rule.** Uses the shared square-system contract; `m` must match `a`.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid shapes/options return `ns_invalid_input`; factor-apply
statuses propagate; recurrence failure returns `ns_breakdown`; an exhausted
budget returns `ns_iteration_limit`.

```buchar
print(linsolve_ilubicgstab(a, ilu, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_pgmres`

**Signature.** `linsolve_pgmres(a: sparsematrix[float, 1, 1], m: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `m` a fixed factor from `ilu0_into`, `b`
the right-hand side, `solution` the mutable result, and `options` the stopping
and restart policy.

**Result.** Restarted GMRES with one fixed right ILU(0) preconditioner.

**Extent rule.** Uses the shared square-system contract; `m` must match `a`.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid shapes/options return `ns_invalid_input`; factor-apply
statuses propagate; recurrence failure returns `ns_breakdown`; an exhausted
budget returns `ns_iteration_limit`.

```buchar
print(linsolve_pgmres(a, ilu, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_fgmres`

**Signature.** `linsolve_fgmres(a: sparsematrix[float, 1, 1], m: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `m` an ILU(0) factor for the inner solves,
`b` the right-hand side, `solution` the mutable result, and `options` the outer
stopping and restart policy.

**Result.** Flexible GMRES. Each outer basis vector is preconditioned by a short
ILU(0)-preconditioned BiCGSTAB solve, so the effective preconditioner may vary.

**Extent rule.** Uses the shared square-system contract; `m` must match `a`.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid shapes/options return `ns_invalid_input`; inner-solve or
recurrence failures return their numerical status; an exhausted outer budget
returns `ns_iteration_limit`.

```buchar
print(linsolve_fgmres(a, ilu, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_lsqr`

**Signature.** `linsolve_lsqr(a: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the rectangular operator, `b` the right-hand side,
`solution` the mutable least-squares result, and `options` the stopping policy.

**Result.** LSQR seeks a least-squares solution without forming normal
equations and accepts success when either the residual or normal-equation
residual reaches tolerance.

**Extent rule.** For `a` of shape `R` by `C`, `b` has length `R` and
`solution` length `C`.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid rectangular shapes/options return `ns_invalid_input`;
recurrence failure returns `ns_breakdown`; an exhausted budget returns
`ns_iteration_limit`.

```buchar
print(linsolve_lsqr(a, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve_lsmr`

**Signature.** `linsolve_lsmr(a: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the rectangular operator, `b` the right-hand side,
`solution` the mutable least-squares result, and `options` the stopping policy.

**Result.** LSMR minimizes the normal-equation residual monotonically.

**Extent rule.** For `a` of shape `R` by `C`, `b` has length `R` and
`solution` length `C`.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** Invalid rectangular shapes/options return `ns_invalid_input`;
recurrence failure returns `ns_breakdown`; an exhausted budget returns
`ns_iteration_limit`.

```buchar
print(linsolve_lsmr(a, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

### `linsolve`

**Signature.** `linsolve(a: sparsematrix[float, 1, 1], b: vector[float, 1], ref solution: vector[float, 1], options: solver_options) -> numerical_status`

**Arguments.** `a` is the operator, `b` the right-hand side, `solution` the
mutable result, and `options` the stopping policy.

**Result.** Delegates directly to `linsolve_cg`, so it selects conjugate
gradients.

**Extent rule.** Uses the shared square-system shape contract above.

**Dimension rule.** All matrix and vector elements are dimensionless `float`.

**Rejects.** It has the same invalid-input, non-positive-definite, breakdown,
and iteration-limit statuses as `linsolve_cg`.

```buchar
print(linsolve(a, b, ref x, options) == ns_success, x[0], x[1]); # true 2 3
```

All solver entries above reject non-`float` matrices/vectors through their
written signatures, invalid option values with `ns_invalid_input`, and shape
mismatches with `ns_invalid_input`. They return a status rather than raising a
language error for numerical nonconvergence or breakdown.
