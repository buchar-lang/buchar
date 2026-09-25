<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# What BUCHAR calls it

BUCHAR {{VERSION}}. **Read this before searching the documentation.**

BUCHAR resembles Python closely enough that its *logic* transfers, and its
names do not. Searching the guide for `dictionary`, `lambda`, `hash map`,
`list comprehension` or `root finding` returns nothing at all, because BUCHAR
spells those `assoc`, a function value, `for ... where` and `@solve`. This
table is the bridge. Find the row for what you want, then read the section it
names — the pages are beside this file under `../markdown/`.

`G` is the language guide,
`../markdown/languages/buchar/overview/buchar_ai_guide.md`. Everything else is
named in full.

## Data and collections

| You want | BUCHAR calls it | Read |
| --- | --- | --- |
| dictionary, hash map, key-value store, `dict` | `assoc` | G#assoc |
| list, `ArrayList`, growable sequence | `list`, and `dynarray` for a resizable array | G#list, G#dynamic-array |
| set, unique collection | `set` | G#set |
| struct, class, dataclass, `namedtuple` | `record` | G#record-and-constructor |
| enum, symbolic constant | `enum` | G#enumeration |
| tagged union, sum type, `Union[...]` | `variant` | G#variant |
| tuple unpacking, multiple return values | tuple return | G#tuple-return-and-unpacking |
| NumPy array, `ndarray`, matrix | `vector` and `matrix` | G#vector-and-matrix |
| slice, view, `a[2:5]` without copying | `view` | G#view--non-owning-strided-slice |
| string slice, substring, `s[2:5]` | `string[a..b]` | G#string-slicing-and-byte-indexing |
| string concat, join, `f"..."`, format | string operations | G#string-operations |
| fixed-width string, `char[16]` | `string[N]` | G#fixed-capacity-string |
| `int32`, `int64`, unsigned, overflow | integer widths | G#integer-widths |
| complex numbers, `1j`, `cmath` | `complex` | G#complex-numbers |

## Control flow and procedures

| You want | BUCHAR calls it | Read |
| --- | --- | --- |
| list comprehension, `filter()`, guarded loop | `for ... where` | G#for-with-a-filter--where |
| lambda, closure, callback, function pointer | a function value | G#function-type-and-function-value |
| `switch`, `case`, pattern match | `match` | G#match-with-else |
| pass by reference, out parameter, mutate an argument | `ref` and `own` | G#parameter-modes--ref-and-own |
| `try`/`except`, exceptions | there are none — calls return a status value you must use | G#the-handle-carries-its-own-status |

## Symbolic work — happens while compiling, not at run time

| You want | BUCHAR calls it | Read |
| --- | --- | --- |
| derivative, differentiate, gradient, `sympy.diff` | `@d` | G#d--differentiation |
| solve an equation, root finding, `fsolve` | `@solve` | G#solve |
| integral, antiderivative, `sympy.integrate` | `@integrate` | G#integrate |
| Taylor series, expansion, limit | `@limit` and `@series` | G#limit-and-series |
| expand, collect, factor, simplify | `@expand`, `@collect`, `@simplify` | G#expand-collect-coefficient |
| substitute a value into an expression, `subs` | `@substitute` | G#substitute |
| print an expression, `str(expr)`, pretty-print | `@text` | G#text |

## Numerics

| You want | BUCHAR calls it | Read |
| --- | --- | --- |
| sparse matrix, `scipy.sparse`, CSR | `sparsematrix` | G#sparse-matrix--computation |
| linear solve, `np.linalg.solve`, CG, GMRES | `linsolve_*` | G#sparse-iterative-solvers |
| LU factorisation reused across right-hand sides | persistent direct factors | G#persistent-direct-factors |
| dot, norm, transpose, outer product | vector and matrix functions | G#vector-and-matrix-functions |
| finite differences, PDE, stencil, Jacobian | the FDM module | `../markdown/languages/buchar/reference/finite_differences.md` |
| units, dimensions, SI, dimensional analysis | `quantity` and `dim` | G#dimensions-and-units |
| unit conversion, metres to feet | conversion rules | G#conversion-rules |

## Input, output and the outside world

| You want | BUCHAR calls it | Read |
| --- | --- | --- |
| `print`, `input`, stdout | output and input | G#output-and-input |
| open a file, read bytes, write bytes | `open` and the file handle | G#opening-a-file |
| pickle, serialise, save an array | `savebin` / `loadbin` | G#saving-and-reloading-a-value |
| CSV, text table, `savetxt` | `savetxt` / `loadtxt` | G#saving-numbers-as-text |
| write rows one at a time, streaming output | `textwriter` | G#writing-a-row-at-a-time |
| plot, chart, matplotlib | `io.plot` | G#plotting-computed-data |
| socket, server, HTTP | `listener` and `connection` | G#listening-on-a-socket |
| `sys.argv`, command-line arguments | `argc()` and `argv(i)` | G#command-line-arguments |
| `time.time()`, timing a run, benchmark | `now()` | G#clocks |
| `int(x)`, `float(s)`, parsing a number | conversions | G#conversions |
| `abs`, `sqrt`, `sin`, `exp`, maths functions | numeric and mathematical | G#numeric-and-mathematical |
| `import`, module, package | `import` and `module` | G#import, G#module-and-exported-declaration |

## When you cannot find it here

**Assume it does not exist before assuming it is spelled differently.**
`../markdown/languages/buchar/user/current_limits.md` is the list of what this
release does not do, and it is short enough to read whole. A construct that is
in neither this table nor the guide is not in the language, and writing it
because Python has it produces a program that does not compile.

If the compiler refuses something,
`../markdown/languages/buchar/user/diagnostics_and_pitfalls.md` covers the
common refusals and their repairs.
