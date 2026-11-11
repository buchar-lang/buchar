<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Where BUCHAR says it

BUCHAR {{VERSION}}. **Search this file; do not read it whole.**

Every line that names a place names it as `file:first-last`, the lines of one
section of a file beside this one. Read exactly those lines: with a file tool,
offset = first and limit = last - first + 1; in PowerShell,
`(Get-Content file)[(first - 1)..(last - 1)]`. Read several sections in one
step when you need several. The line numbers are those of the files
as shipped, so they hold until a file is edited or replaced by another
release's.

BUCHAR resembles Python closely enough that its *logic* transfers, and its
names do not. Searching the reference for `dictionary`, `lambda`, `hash map`,
`list comprehension` or `root finding` returns nothing at all, because BUCHAR
spells those `assoc`, a function value, `for ... where` and `@solve`. The
tables below are the bridge: search this file for the word you would use, and
read the range the row names. Every section of every file is listed after the
tables, one line each, so a search for a BUCHAR name finds its range too.

## Start here

Before writing a program, read `buchar_ai_essentials.md` whole: the rules
every line obeys, whole programs with their output, the mistakes the compiler
refuses, the comparison with Python and what this release does not have. Come
back here for anything it does not show.

## Data and collections

| You want | BUCHAR calls it | Read |
| --- | --- | --- |
| dictionary, hash map, key-value store, `dict` | `assoc` | § **Assoc** |
| list, `ArrayList`, growable sequence | `list`, and `dynarray` for a resizable array | § **List**, § **Dynamic array** |
| set, unique collection | `set` | § **Set** |
| struct, class, dataclass, `namedtuple` | `record` | § **Record and constructor** |
| enum, symbolic constant | `enum` | § **Enumeration** |
| tagged union, sum type, `Union[...]` | `variant` | § **Variant** |
| tuple unpacking, multiple return values | tuple return | § **Tuple return and unpacking** |
| NumPy array, `ndarray`, matrix | `vector` and `matrix` | § **Vector and matrix** |
| slice, view, `a[2:5]` without copying | `view` | § **View — non-owning strided slice** |
| string slice, substring, `s[2:5]` | `string[a..b]` | § **String slicing and byte indexing** |
| string concat, join, `f"..."`, format | string operations | § **String operations** |
| fixed-width string, `char[16]` | `string[N]` | § **Fixed-capacity string** |
| `int32`, `int64`, unsigned, overflow | integer widths | § **Integer widths** |
| complex numbers, `1j`, `cmath` | `complex` | § **Complex numbers** |

## Control flow and procedures

| You want | BUCHAR calls it | Read |
| --- | --- | --- |
| list comprehension, `filter()`, guarded loop | `for ... where` | § **For with a filter — `where`** |
| lambda, closure, callback, function pointer | a function value | § **Function type and function value** |
| `switch`, `case`, pattern match | `match` | § **Match with else** |
| pass by reference, out parameter, mutate an argument | `ref` and `own` | § **Parameter modes — `ref` and `own`** |
| `try`/`except`, exceptions | there are none — calls return a status value you must use | § **The handle carries its own status** |

## Symbolic work — happens while compiling, not at run time

| You want | BUCHAR calls it | Read |
| --- | --- | --- |
| derivative, differentiate, gradient, `sympy.diff` | `@d` | § **`@d` — differentiation** |
| solve an equation, roots of a quadratic, a linear system, `sympy.solve` | `@solve` | § **`@solve`** |
| numeric root finding, `fsolve`, a nonlinear system | not built in: `@solve` refuses it; write the iteration, with `@d` for the derivative | § **Symbolic solving**, § **`@d` — differentiation** |
| integral, antiderivative, `sympy.integrate` | `@integrate` | § **`@integrate`** |
| Taylor series, expansion, limit | `@limit` and `@series` | § **`@limit` and `@series`** |
| expand, collect, factor, simplify | `@expand`, `@collect`, `@simplify` | § **`@expand`, `@collect`, `@coefficient`** |
| substitute a value into an expression, `subs` | `@substitute` | § **`@substitute`** |
| print an expression, `str(expr)`, pretty-print | `@text` | § **`@text`** |

## Numerics

| You want | BUCHAR calls it | Read |
| --- | --- | --- |
| sparse matrix, `scipy.sparse`, CSR | `sparsematrix` | § **Sparse matrix — computation** |
| linear solve, `np.linalg.solve`, CG, GMRES | `linsolve_*` | § **Sparse iterative solvers** |
| LU factorisation reused across right-hand sides | persistent direct factors | § **BUCHAR AI Guide › Persistent direct factors** |
| dot, norm, transpose, outer product | vector and matrix functions | § **Vector and matrix functions** |
| finite differences, PDE, stencil, Jacobian | the FDM module | § **BUCHAR Finite-Difference Reference** |
| units, dimensions, SI, dimensional analysis | `quantity` and `dim` | § **Dimensions and units** |
| unit conversion, metres to feet | conversion rules | § **Conversion rules** |

## Input, output and the outside world

| You want | BUCHAR calls it | Read |
| --- | --- | --- |
| `print`, `input`, stdout | output and input | § **Output and input** |
| open a file, read bytes, write bytes | `open` and the file handle | § **Opening a file** |
| pickle, serialise, save an array | `savebin` / `loadbin` | § **Saving and reloading a value** |
| CSV, text table, `savetxt` | `savetxt` / `loadtxt` | § **Saving numbers as text** |
| write rows one at a time, streaming output | `textwriter` | § **Writing a row at a time** |
| plot, chart, matplotlib | `io.plot` | § **BUCHAR AI Guide › Plotting computed data** |
| socket, server, HTTP | `listener` and `connection` | § **Listening on a socket** |
| `sys.argv`, command-line arguments | `argc()` and `argv(i)` | § **Command-line arguments** |
| `time.time()`, timing a run, benchmark | `now()` | § **Clocks** |
| `int(x)`, `float(s)`, parsing a number | conversions | § **Conversions** |
| `abs`, `sqrt`, `sin`, `exp`, maths functions | numeric and mathematical | § **Numeric and mathematical** |
| `import`, module, package | `import` and `module` | § **Import**, § **Module and exported declaration** |

## When you cannot find it here

**Assume it does not exist before assuming it is spelled differently.**
§ **Current BUCHAR limits** is the list of what this release does not do, and
it is short enough to read whole. A construct that is in neither this file nor
the reference is not in the language, and writing it because Python has it
produces a program that does not compile.

If the compiler refuses something, its message names a code such as `B0023`,
and `buchar explain B0023` prints that code's page - a refused program, the
message, why, and the repair. § **Diagnostics and error codes** lists every
code; `buchar_ai_anthology.md` carries each page as the section named after
its code.
