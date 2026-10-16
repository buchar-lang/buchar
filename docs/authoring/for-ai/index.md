<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# What BUCHAR calls it

BUCHAR {{VERSION}}. **Read this before searching the documentation.**

BUCHAR resembles Python closely enough that its *logic* transfers, and its
names do not. Searching the guide for `dictionary`, `lambda`, `hash map`,
`list comprehension` or `root finding` returns nothing at all, because BUCHAR
spells those `assoc`, a function value, `for ... where` and `@solve`. This
table is the bridge. Find the row for what you want, then read the section it
names.

Every § names a heading of `buchar-for-ai.md`, the file beside this one,
exactly as it is written there: search the file for that text. **A › B** is
heading B inside the section A, where B alone occurs more than once. A line
that starts with `#` inside a code block is a BUCHAR comment, not a heading;
the contents list at the top of `buchar-for-ai.md` names every section.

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
| solve an equation, root finding, `fsolve` | `@solve` | § **`@solve`** |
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
it is short enough to read whole. A construct that is in neither this table
nor the guide is not in the language, and writing it because Python has it
produces a program that does not compile.

If the compiler refuses something, § **Diagnostics and error codes** lists
the codes a message can carry. Each code has a page - a refused program, the
message, why, and the repair - which `buchar explain B0023` prints, and which
`buchar-examples-for-ai.md` carries as the section named after the code.
