<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Language Contract

This document is the human-readable contract of the BUCHAR language accepted
by the current compiler. It states observable source semantics and runtime
behaviour. The [BUCHAR AI Guide](overview/buchar_ai_guide.md) is the exhaustive,
snippet-first syntax reference; the grammar and compiler remain the executable
authority when either document is ambiguous.

## 1. Source model

- Source is UTF-8. Keywords are lowercase and identifiers are case-sensitive.
- A source file is a sequence of declarations and statements. No entry-point
  wrapper is required.
- `#` begins a line comment. `;` separates simple statements and declarations;
  a trailing semicolon is accepted.
- `:` opens a block and `::` closes it. Indentation is conventional rather
  than semantic.
- Collection indices are zero-based. Multidimensional indices are separated by
  commas.
- Type, rank, extent, arity, mutability, dimension, and fixed-capacity errors
  are diagnosed before LLVM emission.

## 2. Declarations and values

BUCHAR distinguishes immutable values, mutable storage, and symbolic
expressions at the declaration site:

```buchar
let samples: int = 8;
let tolerance := 1.e-9;
var iteration: int = 0;
expr energy := mass * velocity^2;
```

- `let` binds an immutable value.
- `var` creates mutable storage. Assignment and augmented assignment require a
  mutable destination.
- `expr` binds a compile-time symbolic expression.
- A typed declaration uses `:` and `=`. An inferred declaration uses `:=`.
- `pi`, `e`, and `I` are predefined constants. No declaration may take one of
  their names: not `let`, `var`, `def`, `type`, or `expr`, not a parameter or an
  `expr` formal, not a `for` element or index, not a `with` or `case type`
  binder, and not a symbolic range index such as the `k` of `@sum[k = a..b]`.
  A record field is a member name, not a declaration, and may take one.
- A name is declared once per scope, and no declaration hides a value already
  declared in its frame. A frame is one `def` body with its parameters, or the
  top-level code. Inside a frame, a block, loop, `with` or `case type` binding
  may not reuse the name of a value an enclosing scope of that frame declared
  before it. Sibling scopes may reuse a name, and a `def`'s parameters and
  locals may reuse a top-level name. An `expr` formal and a symbolic range index
  are dummy variables of a compile-time term: they may share a value's name.
- Parenthesised names support grouped and tuple declarations.
- `type` introduces aliases and named aggregate types.
- Integer arithmetic wraps at the declared width. It is never undefined.
- A provable integer division by zero is a compile-time error; a zero integer
  divisor reached at runtime stops the program. Floating-point division follows
  IEEE behaviour and may produce infinities or `nan`.
- An integer raised to an integer is the repeated product, wrapped like `*`. A
  negative exponent truncates the exact reciprocal toward zero. Zero raised to
  a provably negative power is a compile-time error; reached at runtime, it
  stops the program.

## 3. Control flow

The accepted control constructs are:

- `if` / `else`;
- `while`;
- `for` over `range(...)`, with an optional integer step, or a collection;
- `at` to bind the current iteration index;
- `where` to filter a collection iteration;
- `ref` iteration when the loop body mutates collection elements;
- `with` for a block-local binding scope;
- `match` with one or more `case` arms and an optional `else` arm;
- `break`, `continue`, and `return`.

The condition of an `if` or a `while` and a `where` filter are `bool`. No other
type, an integer included, is tested for truth; write the comparison, as
`n != 0`, or the conversion `bool(n)`.

Numeric iteration uses `range`. The `..` token denotes a closed bound in view
slices and symbolic bounds; it is not the numeric-loop spelling.

## 4. Procedures and calls

Functions use `def`, typed parameters, and `->` for a return type. A function
may return one value, a tuple, or `void`. Function types and function values are
first-class.

Parameters have three ownership modes:

- an unqualified parameter is an immutable, non-escaping borrow;
- `ref` aliases caller storage and permits mutation;
- `own` gives the callee an independent local value.

A call must match parameter count, parameter modes, types, ranks, dimensions,
and result use. Tuple results may be unpacked directly into a tuple declaration.

A function body may call any function of its file, wherever that function is
defined, including itself. Top-level code runs in source order: there, and
earlier in an enclosing body than a nested definition, a call ahead of its
callee's definition is a compile-time error at the call.

## 5. Scalar and aggregate types

### 5.1 Scalars

The scalar types are:

- signed integers `int`, `int8`, `int16`, `int32`, and `int64`;
- unsigned integers `uint8`, `uint16`, `uint32`, and `uint64`;
- `float`;
- `complex`;
- `bool`;
- `char`;
- `void` as the no-value function result.

`int` is the ordinary exact integer type and `float` is the ordinary real
type. Numeric conversion follows the conversions exposed by the language; an
operation never changes a stored value's declared type implicitly.

`complex(re, im)` constructs a complex value. Complex arithmetic, magnitude,
conjugation, real and imaginary projections, elementary complex functions,
complex collections, and complex linear algebra are supported. Equality and
inequality are defined; ordering comparisons are rejected. `transpose` swaps
axes without conjugating, while `adjoint` is the conjugate transpose. `dot` is
Hermitian and `outer` is bilinear.

`char` is one byte-oriented character. A character literal contains exactly
one character. `ord` and `chr` convert between characters and byte values.

### 5.2 Strings

- `str` and `string` denote dynamic strings.
- `string[N]` has fixed capacity `N`; an assignment or conversion that exceeds
  the capacity is rejected.
- Strings are byte sequences. `s[i]` reads one byte as `char`.
- `string[a..b](s)` copies an inclusive byte slice into a new dynamic string.
- String slicing checks runtime bounds and stops the program on an invalid
  bound.
- Dynamic and fixed strings concatenate with strings and numeric values.
- `insert` and `delete` change the string they are given, which the call
  writes with `ref`.
- `int(s)` and `float(s)` read the whole string, surrounding spaces aside, as
  one number, and stop the program on any other text.

### 5.3 Named and structural aggregates

- A `tuple` is positional.
- A `record` has named fields and a constructor.
- An `enum` is a closed set of named values.
- A `variant` stores one value selected from its declared alternatives and may
  be inspected through type-based matching.
- A type alias preserves the aliased type's semantics.

## 6. Collections and storage

BUCHAR provides owning collections and non-owning aliases:

- `array[T, ...]` has extents in its type.
- `dynarray[T, ...]` owns runtime-sized dense storage and may be resized.
- `vector[T, n]` and `matrix[T, r, c]` are dense numerical collections.
- A `dynarray`, `vector`, `matrix` or `sparsematrix` type may state its rank
  and no extent, with one whole-axis `..` per axis: `dynarray[T, .., ..]`.
  `vector[T]`, `matrix[T]` and `sparsematrix[T]` state it by their name. Such a
  type takes an array of that rank and any extents, and declares an empty one.
- `list[T]` is an ordered dynamic collection.
- `set[T]` stores unique values.
- `assoc[K, V]` maps keys to values; lookup and iteration do not promise a
  source-visible order.
- `sparsearray[T, ...]` is an assembly representation that retains coordinates
  and values.
- `sparsematrix[T, r, c]` is the compressed computational representation.
- `view[T, ...]` is a non-owning strided slice of existing dense storage.
- `ref[T]` aliases existing storage.

Collection literals copy their values. A bracket literal takes its type from
the slot it fills - a declaration, a tuple element, a record field, a
parameter, or a collection element. Where nothing supplies one, in a `:=`
declaration or a `for` range, it is a `list` of its unified element type.
Anywhere else - an operator's operand, or a builtin's argument - it has no
type, and is a semantic error.
Every collection element follows the numeric rule of every other slot: a wider
integer needs a cast, and an integer literal must lie in the element type's
range. A `ref` never points into storage a `list` or `dynarray` owns, however
deep in a field or element chain, because a structural operation may move that
storage. Conversions between collection kinds
preserve the element type and validate rank and extents. A rank-1 view is
accepted by vector functions, including writable `ref` destinations. Owning
collections participate in `swap(ref a, ref b)` when their types agree; views
and value aggregates do not.

Dense numerical operations include elementwise arithmetic, matrix-vector and
matrix-matrix products, outer and Hadamard products, reductions, norms,
transpose, adjoint, and destination-reusing `*_into` operations. Destination
operations require compatible lengths and dimensions and write through an
explicit `ref` argument.

Sparse matrices support assembly, finalisation, transpose/adjoint,
matrix-vector products, incomplete factors, persistent direct factors, and the
iterative solvers exposed by the guide. Numerical operations report through
`numerical_status`; singularity, invalid input, convergence failure, and
provider failure are values rather than undefined behaviour. A returned
`numerical_status` must be consumed by the program, as an `io_status` must.

## 7. Operators

The language defines:

- arithmetic `+`, `-`, `*`, `/`, integer division `//`, remainder `%`, and
  power `^`;
- linear-algebra and collection operators documented in the guide, including
  the outer-product spelling `><`;
- comparisons `=`, `!=`, `<`, `<=`, `>`, and `>=` where the operand type has an
  ordering;
- `and`, `or`, `xor`, `nand`, and `not`, logical on `bool` and bitwise on
  integers, and the shifts `shl`/`<<` and `shr`/`>>` on integers; on `bool`,
  `and`, `or` and `nand` evaluate their right operand only when the left one
  leaves the answer open;
- assignment and augmented assignment to mutable destinations;
- calls, member access, and subscripts.

Operators are type-directed. Unsupported operand pairs are semantic errors;
they do not fall through to backend diagnostics.

A comparison between a `uint64` and a signed integer is exact, as `min` and
`max` are: a negative value is below, and unequal to, every `uint64`, and two
non-negative values compare by magnitude.

## 8. Physical dimensions and units

The dimension system is part of static typing.

- `basedim` declares an independent base dimension.
- `dim` declares a dimension derived from base dimensions.
- `prefix` and `unit` declare named scales.
- `using` selects the unit scope used by source quantities.
- `quantity` carries a magnitude and dimension.
- `rebase` converts representation to another compatible unit basis.
- `show` selects display units without changing physical meaning.

Addition, subtraction, comparison, assignment, function calls, and collection
operations require compatible dimensions. Multiplication, division, and power
derive result dimensions. Mathematical functions enforce their dimensional
domains: functions such as logarithms and exponentials require dimensionless
arguments, while operations such as square root transform the dimension. The
magnitudes `abs` and `norm` keep their argument's dimension, and the squared
magnitude `abs2` squares it.

Views and collections retain their element dimension. Reductions return the
element dimension except where the mathematical operation defines a different
one.

## 9. Modules

- `module` names a compilation unit.
- `import` brings an exported unit into scope.
- Exported declarations form the unit's public surface.
- An imported value keeps its declaration's mutability: the importer may write
  an exported `var` in every form its module can, and may not write an exported
  `let`, whether named directly or through an alias.
- `initialization` runs when the unit is brought into a program.
- `finalization` runs during orderly program shutdown.

Imports are resolved through the compiler's module search roots. A program and
all imported units share one runtime instance and one set of runtime state.

## 10. Compile-time symbolic expressions

Symbolic expressions are eliminated during compilation and never become a
runtime symbolic object.

- `expr` declares a symbolic value.
- `derive` declares a replayable compile-time recipe.
- `@select` chooses a compile-time branch.
- `@d` differentiates and produces scalar, gradient, or Jacobian shapes from
  the operand and differentiation variables.
- `@simplify` and `@canonical` normalise expressions.
- `@text` and `@latex` render an expression; `@log` emits compile-time text.
- `@snapshot`, `@save`, and `@load` preserve and reapply a symbolic form.
- `@substitute` replaces named free symbols; `@replace` rewrites by shape.
- `@expand`, `@collect`, `@coefficient`, `@numerator`, `@denominator`, and
  `@together` expose algebraic structure.
- `@polar` and complex expansion operate on complex symbolic values.
- `@limit` and `@series` compute supported limits and truncated series.
- Symbolic listings support `@table`, `@sum`, `@product`, `@part`, `@length`,
  and `@slice`.
- `@factor`, `@integrate`, and `@solve` either produce a checked result within
  their documented domains or issue a source-located diagnostic.
- `@init` materialises a compile-time result into a runtime value after every
  free symbol has been resolved.

Several symbolic outputs may be bound at once. Operator parameters, binders,
ranges, operand arity, result shape, and result type are checked before ordinary
semantic analysis continues. A parameter written `name = a..b` binds `name`
over the range within the operand; a bare parameter such as the `x` of `@d[x]`
names a free symbol and binds nothing. A symbolic result must become an ordinary
source-compatible value before lowering.

## 11. Files and persistent data

### 11.1 File handles and status

`file(path, mode)` opens a byte-oriented handle. Handles expose `status`,
`open`, `oserror`, `statustext`, `clearstatus`, and `close`. Reads and writes
operate on byte buffers; seeking is 64-bit. `exists` returns `bool` and
`remove` returns `io_status`.

I/O failures are status values. A returned `io_status` must be consumed by the
program. The status set is `io_success`, `io_not_found`, `io_permission`,
`io_exists`, `io_closed`, `io_invalid`, `io_full`, `io_device`, and
`io_format`.

### 11.2 Binary values and records

- `savebin` and `loadbin` transfer one complete value with type and shape
  information.
- Scalars, strings, supported collections, tuples, records, associations, and
  variants round-trip when every contained value is serialisable.
- Views, references, resource handles, symbolic expressions, and function
  values are rejected.
- Fixed arrays require exact extents. Dynamic dense collections resize to the
  stored extents. Sparse values retain their sparse shape and representation.
- `binwriter` and `binreader` write and read typed record sequences, support
  append, indexed reads, and recovery of complete records before a torn tail.

`readraw` and `writeraw` transfer the platform memory representation without
portable type, shape, or byte-order metadata.

### 11.3 Text data

- `savetxt` and `loadtxt` transfer rank-1 or rank-2 dense numeric values.
- `textwriter` and `textreader` stream rows of numeric, character, and string
  columns; records represent rows with mixed column types.
- Whitespace, CSV, and TSV separators are supported. CSV and TSV quoting follows
  the conventional doubled-quote form.
- Failed reads leave fixed destinations unchanged. Dynamic destinations resize
  only after the input has been validated.

## 12. Networking

BUCHAR exposes non-blocking loopback servers.

- `listen(port, backlog)` returns a `listener` bound to `127.0.0.1`.
- `listener.accept()` returns immediately with a `connection` or
  `net_would_block`.
- A `connection` receives into byte buffers, receives text, sends byte ranges,
  sends text from an offset, shuts down its sending side, and closes.
- Partial sends are successful progress; the caller advances the offset and
  sends again.
- `listener` and `connection` are distinct resource types. Only a listener
  accepts, and only a connection transfers data.

Network operations report `net_ok`, `net_invalid`, `net_would_block`,
`net_closed`, `net_in_use`, `net_refused`, `net_unavailable`, or
`net_platform`. A returned `net_status` must be consumed.

## 13. Standard-library plotting

`io.plot.listplot` constructs plots from vectors already computed by the
program. A plot may contain multiple styled curves, data-coordinate annotations,
linear or decade axes, explicit or data-derived ranges, and clipping. The
library writes SVG or an HTML page and can emit a refreshing HTML page for a
running computation. Plot writes return `svg_status`.

## 14. Diagnostics and failure contract

- Syntax errors identify the source form the parser could not accept.
- Semantic errors are source-located and occur before lowering.
- A type error never relies on LLVM verification as its diagnostic.
- Bounds, integer division by zero, and other runtime precondition failures
  stop the program with an operation-specific diagnostic.
- I/O, numerical, plotting, and networking operations that have status types
  report recoverable failure through those values.
- Status results whose purpose is to expose failure may not be discarded as a
  bare statement. Deliberate discard is explicit in source.

This contract describes the compiler as it exists. Design rationale belongs in
`decisions.md`; implementation scheduling and phase history do
not form part of the language contract.
