<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Builtin lookup

This page lists the global builtin names accepted by BUCHAR. Member operations
such as `list.append`, `assoc.put`, and stream `.read` are documented with their
types in the [language guide](../overview/buchar_ai_guide.md#built-ins).

`T` means the operand's type, `N` a numeric type, `V[T,n]` a dense vector or
rank-one view, and `M[T,r,c]` a dense or sparse matrix where stated. Dimension
checks happen before lowering; destination operations also require compatible
shape and an explicit `ref`.

## Scalar, conversion, and process builtins

| Call | Result and dimension rule | Failure |
| --- | --- | --- |
| `print(values...)` | `void`; values keep their normal display units | Unsupported value or arity |
| `input()` / `input(prompt)` | `string` | More than one argument |
| `int(x)` | `int`; numeric or boolean conversion, or a string read whole as one base-10 integer | Unsupported source; checked narrowing where applicable; at runtime, a string that is not wholly one integer, or one outside the `int` range |
| `int8(x)` | `int8` | Runtime value outside the destination range |
| `int16(x)` | `int16` | Runtime value outside the destination range |
| `int32(x)` | `int32` | Runtime value outside the destination range |
| `int64(x)` | `int64` | Runtime value outside the destination range |
| `uint8(x)` | `uint8` | Negative or out-of-range runtime value |
| `uint16(x)` | `uint16` | Negative or out-of-range runtime value |
| `uint32(x)` | `uint32` | Negative or out-of-range runtime value |
| `uint64(x)` | `uint64` | Negative or out-of-range runtime value |
| `float(x)` | `float`; integer widens, a string is read whole as one number | Unsupported source; at runtime, a string that is not wholly one number |
| `complex(real, imag)` | `complex`; arguments are dimensionless numeric values | Wrong arity or nonnumeric argument |
| `bool(x)` | `bool` | Unsupported source |
| `str(x)` | `string` | Unsupported source |
| `ord(x)` | `int` ordinal of an enum value, or the byte value of a `char` | Neither an enum nor a `char` |
| `pred(x)` | Same enum type | No predecessor at runtime |
| `succ(x)` | Same enum type | No successor at runtime |
| `len(x)` | `int`; string or collection length | Unsupported value |
| `abs(x)` | Same real type/dimension; complex gives real magnitude | Nonnumeric argument |
| `abs2(x)` | `float`; squared magnitude and squared dimension | Nonnumeric argument |
| `real(z)` | `float`; preserves a complex quantity's dimension | Non-complex argument |
| `imag(z)` | `float`; preserves a complex quantity's dimension | Non-complex argument |
| `conj(z)` | `complex`; preserves dimension | Non-complex argument |
| `arg(z)` | Dimensionless `float` angle | Non-complex argument |
| `min(a,b)` | Common numeric type; dimensions must match | Wrong arity/type/dimension |
| `max(a,b)` | Common numeric type; dimensions must match | Wrong arity/type/dimension |
| `round(x)` | `int` | Nonnumeric or dimensioned argument |
| `floor(x)` | `float` | Nonnumeric or dimensioned argument |
| `ceil(x)` | `float` | Nonnumeric or dimensioned argument |
| `trunc(x)` | `int` | Nonnumeric or dimensioned argument |
| `sqrt(x)` | `float`; halves every dimension exponent | Invalid type; ordinary floating domain behavior applies |
| `sin(x)` | Dimensionless `float` | Argument is not dimensionless |
| `cos(x)` | Dimensionless `float` | Argument is not dimensionless |
| `tan(x)` | Dimensionless `float` | Argument is not dimensionless |
| `asin(x)` | Dimensionless `float` | Argument is not dimensionless |
| `acos(x)` | Dimensionless `float` | Argument is not dimensionless |
| `atan(x)` | Dimensionless `float` | Argument is not dimensionless |
| `atan2(y,x)` | Dimensionless `float`; `y` and `x` must have equal dimensions | Wrong arity or unequal dimensions |
| `exp(x)` | Dimensionless `float` | Argument is not dimensionless |
| `expm1(x)` | Dimensionless `float` | Argument is not dimensionless |
| `ln(x)` | Dimensionless `float` | Argument is not dimensionless; ordinary floating domain behavior applies |
| `log1p(x)` | Dimensionless `float` | Argument is not dimensionless; ordinary floating domain behavior applies |
| `log2(x)` | Dimensionless `float` | Argument is not dimensionless; ordinary floating domain behavior applies |
| `log10(x)` | Dimensionless `float` | Argument is not dimensionless; ordinary floating domain behavior applies |
| `now()` | Monotonic seconds as `float` | Any argument |
| `cycles()` | Processor cycle counter as `int` | Any argument |
| `unix_ms()` | UTC epoch milliseconds as `int` | Any argument |
| `local_time()` | Local time as ISO 8601 `string`, `2026-11-13T14:05:09.123+01:00` | Any argument |
| `getenv(name)` | Environment variable as `string`, `""` when unset | Nonstring name |
| `argc()` | Number of program arguments as `int` | Any argument |
| `argv(index)` | Program path at 0, argument text at 1..`argc()`, otherwise empty | Index is not exactly `int` |

## Strings

| Call | Result | Failure |
| --- | --- | --- |
| `concat(a,b)` | New `string` | Arguments are not strings |
| `copy(text,start,count)` | New `string` | Wrong types or runtime range |
| `pos(needle,text)` | `int` position | Arguments are not strings |
| `insert(text,ref target,index)` | `void`; mutates target | Missing `ref`, immutable target, or invalid index |
| `delete(ref target,index,count)` | `void`; mutates target | Missing `ref`, immutable target, or invalid range |

## Dense and sparse numerical operations

| Call | Result and dimension rule | Failure |
| --- | --- | --- |
| `dot(x,y)` | Scalar dot product; vector lengths match, dimensions multiply | Wrong rank/extent/type |
| `norm(x)` | `float` with the element dimension | Wrong rank/type |
| `outer(x,y)` | Matrix; dimensions multiply | Either operand is not a vector |
| `hadamard(x,y)` | Vector with common shape; dimensions multiply | Shape/type mismatch |
| `transpose(a)` | Matrix with exchanged axes | Argument is not a matrix |
| `adjoint(a)` | Conjugate transpose | Argument is not a matrix |
| `sum(x)` | Element type and dimension; empty sum is zero | Argument is not a vector |
| `minimum(x)` | Element type and dimension | Empty vector at runtime or wrong type |
| `maximum(x)` | Element type and dimension | Empty vector at runtime or wrong type |
| `fill_into(value,ref dst)` | `void`; broadcasts one scalar | Missing `ref`, nonscalar value, or incompatible element type |
| `copy_into(src,ref dst)` | `void`; copies a vector | Missing `ref`, wrong rank, extent, type, or dimension |
| `scale_into(scale,src,ref dst)` | `void`; `dst = scale*src` | Missing `ref` or incompatible length/type/dimension |
| `divide_into(src,scale,ref dst)` | `void`; `dst = src/scale` | Missing `ref`, incompatible shape/type, integer zero divisor |
| `abs_into(src,ref dst)` | `void`; elementwise absolute value | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `sqrt_into(src,ref dst)` | `void`; elementwise square root | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `sin_into(src,ref dst)` | `void`; elementwise sine | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `cos_into(src,ref dst)` | `void`; elementwise cosine | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `tan_into(src,ref dst)` | `void`; elementwise tangent | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `asin_into(src,ref dst)` | `void`; elementwise inverse sine | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `acos_into(src,ref dst)` | `void`; elementwise inverse cosine | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `atan_into(src,ref dst)` | `void`; elementwise inverse tangent | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `exp_into(src,ref dst)` | `void`; elementwise exponential | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `expm1_into(src,ref dst)` | `void`; elementwise `expm1` | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `ln_into(src,ref dst)` | `void`; elementwise natural logarithm | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `log1p_into(src,ref dst)` | `void`; elementwise `log1p` | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `log10_into(src,ref dst)` | `void`; elementwise base-10 logarithm | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `floor_into(src,ref dst)` | `void`; elementwise floor | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `ceil_into(src,ref dst)` | `void`; elementwise ceiling | Missing `ref`, incompatible vectors, or the scalar function's dimension rule |
| `hadamard_into(x,y,ref dst)` | `void`; elementwise product | Missing `ref` or incompatible shapes/types/dimensions |
| `axpy(scale,x,ref y)` | `void`; `y += scale*x` | Missing `ref` or incompatible vectors/dimensions |
| `axpby_into(x,scale,y,ref dst)` | `void`; `dst = x + scale*y` | Missing `ref` or incompatible vectors/dimensions |
| `swap(ref a,ref b)` | `void`; exchanges owning collections | Missing `ref`, unequal types, a view, or non-owning/value operand |
| `spmv_into(a,x,ref y)` | `void`; sparse matrix-vector product | Shape/type mismatch or missing `ref` |
| `spmv_transpose_into(a,x,ref y)` | `void`; transposed sparse product | Shape/type mismatch or missing `ref` |
| `scale_rows(a,s)` | Row-scaled matrix | Incompatible scale-vector extent/type |
| `scale_columns(a,s)` | Column-scaled matrix | Incompatible scale-vector extent/type |
| `permute_rows(a,p)` | Row-permuted matrix | Invalid permutation or extent |
| `permute_columns(a,p)` | Column-permuted matrix | Invalid permutation or extent |
| `inverse_permutation(p)` | Integer permutation vector | Invalid permutation |

## Sparse factor and triangular kernels

These destination operations return a native integer status. Convert it with
the status helper supplied by `math.sparse` when a `numerical_status` is more
convenient.

| Call | Operation | Failure channel |
| --- | --- | --- |
| `ilu0_into(a,ref factor)` | ILU(0) factorization | Native status; type/shape/ref mismatch is semantic |
| `ic0_into(a,ref factor)` | Incomplete Cholesky | Native status; requires a compatible symmetric matrix |
| `ilu0_apply_into(factor,b,ref x)` | Apply ILU(0) | Native status and shape checks |
| `ic0_apply_into(factor,b,ref x)` | Apply IC(0) | Native status and shape checks |
| `sptrsv_lower_into(a,b,ref x)` | Lower triangular solve | Native status and shape checks |
| `sptrsv_upper_into(a,b,ref x)` | Upper triangular solve | Native status and shape checks |
| `sptrsv_unit_lower_into(a,b,ref x)` | Unit-lower solve | Native status and shape checks |
| `sptrsv_diagonal_into(a,b,ref x)` | Diagonal solve | Native status and shape checks |
| `sptrsv_lower_transpose_into(a,b,ref x)` | Transposed lower solve | Native status and shape checks |
| `sptrsv_upper_transpose_into(a,b,ref x)` | Transposed upper solve | Native status and shape checks |
| `sptrsv_unit_lower_transpose_into(a,b,ref x)` | Transposed unit-lower solve | Native status and shape checks |
| `sptrsv_diagonal_transpose_into(a,b,ref x)` | Transposed diagonal solve | Native status and shape checks |

## Persistent direct factors

| Call | Result | Failure |
| --- | --- | --- |
| `direct_analyze_into(a,ref analysis)` | Native status; fills structural analysis | Wrong matrix type, missing `ref`, unavailable provider, or provider status |
| `direct_factor_into(analysis,a,ref factor)` | Native status; fills numeric factor | Mismatched analysis/matrix, missing `ref`, provider status |
| `direct_solve_into(factor,b,ref x)` | Native status; writes rank-one/rank-two result | Shape/type/ref mismatch or provider status |
| `direct_release(ref resource)` | Native status; releases analysis or factor | Wrong resource or missing `ref` |

## Files and typed data

File operations return `io_status` unless the row says otherwise. A returned
status must be used.

| Call | Result / signature | Failure |
| --- | --- | --- |
| `open(path,mode)` | File resource | Mode must be a literal supported spelling; runtime open status is on the resource |
| `exists(path)` | `bool`: anything is at `path`, file or directory | Nonstrings are rejected |
| `isdir(path)` | `bool` | Nonstrings are rejected |
| `isfile(path)` | `bool` | Nonstrings are rejected |
| `remove(path)` | `io_status` | Filesystem status |
| `mkdir(path)` | `io_status`; one level | `io_exists` when anything is already there |
| `mkpath(path)` | `io_status`; every missing parent | `io_exists` when a file is in the way |
| `rename(from,to)` | `io_status` | `io_exists` when `to` exists; `io_invalid` across volumes |
| `listdir(path,ref names)` | `io_status`; `names: list[string]` gets the names, sorted | Missing `ref`, not a `list[string]`, `io_invalid` for a file |
| `sha256(text)` | 64 lowercase hex digits as `string` | Nonstring argument |
| `sha256_file(path,ref hex)` | `io_status`; `hex: string` gets the digest, `""` on failure | Missing `ref`, not a `string`, filesystem status |
| `savebin(path,value)` | `io_status` | Unsupported transferable type or filesystem status |
| `loadbin(path,ref value)` | `io_status` | Missing `ref`, schema/checksum/shape mismatch, or filesystem status |
| `savetxt(path,value[,delimiter[,digits]])` | `io_status` | Nonnumeric value, invalid literal delimiter, or filesystem status |
| `loadtxt(path,ref value[,delimiter[,comment]])` | `io_status` | Missing `ref`, invalid delimiter or comment prefix, parse/shape/filesystem status |
| `binwriter(path,prototype[,mode])` | `binwriter`; prototype fixes record schema | Unsupported record schema, invalid literal mode, or open status |
| `binreader(path)` | `binreader` | Runtime open/schema status on the resource |
| `textwriter(path[,delimiter[,digits]])` | `textwriter` | Invalid literal options or open status |
| `textreader(path[,delimiter[,comment]])` | `textreader` | Invalid literal delimiter or comment prefix, or open status |

A delimiter is `"whitespace"`, `"csv"`, `"tsv"` or one printable character
other than a space, a quote, a letter, a digit, `+`, `-` or `.`. A comment
prefix is one to eight characters, `"#"` when omitted.

The stream resources expose their own `append`, `read`/`next`, `status`,
`clearstatus`, `count`, and `close` members. Their exact call forms are in the
language guide's binary- and text-stream sections.
