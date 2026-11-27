<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR AI Guide

Self-contained syntax guide for BUCHAR. Unless marked **syntax/AST only**,
snippets are derived from semantic/lowering coverage; executable forms are
derived from compile/runtime cases.

## Principles and rules

- Keywords are lowercase; identifiers are case-sensitive.
- A program is a sequence of top-level declarations/statements; no entry-point
  wrapper is required.
- `;` separates simple statements and declarations. A trailing `;` is accepted.
- `:` opens a block and `::` closes it. Indentation is conventional only.
- `#` starts a line comment; newlines do not terminate statements by themselves.
- `let` declares an immutable value; `var` declares mutable storage; `expr`
  declares a symbolic expression. One keyword per kind — a declaration's first
  token says what it is.
- A `let`/`var` either annotates its type (`let x: int = 1;`) or infers with
  `:=` (`let x := 1;`). A bare `=` without an annotation does not parse.
- Function return types use `->`; integer division is `//`.
- Integer arithmetic wraps around on overflow; it is never undefined.
- Collection indices are zero-based. Multidimensional indices are comma-separated.
- Numeric loops are written `range(...)`. The `..` token is a **closed** bound
  and appears only in view slice specifiers and symbolic bounds.
- Type, rank, arity, mutability, dimension, and capacity errors are rejected
  before LLVM emission.

## Control flow

### If

```buchar
if x > 5:
    result = 1;
::
```

### If-else

```buchar
if x >= 0:
    print(x);
else:
    print(-x);
::
```

### While

```buchar
while i < 5:
    i += 1;
::
```

### For with range

```buchar
for i in range(5):
    print(i);
::
for j in range(2, 8):
    print(j);
::
```
```buchar
for v in range(0, 7, 3):               # 0, 3, 6
    print(v);
::
for v in range(3, 0, -1):              # 3, 2, 1
    print(v);
::
```
```buchar
for a in range(0, 10, 0):              # error: 'range' step is zero
    print(a);
::
```

- A third argument is an integer step, downward when negative. A zero step that
  is only known at run time stops the program.

`range(...)` is only the source of a `for`; it is not a value.

```buchar
let r := range(3);                              # error: 'range' only feeds a 'for'
```

### For over a collection

```buchar
for x in values:
    print(x);
::
```

A bare bracket literal is iterated as the `list` that `:=` infers from it:

```buchar
var total: int = 0;
for x in [7, 8, 9]:
    total += x;
::
print(total);           # 24
```

### Nested loops and multidimensional index

```buchar
for i in range(3):
    for j in range(2):
        table[i, j] = i * 2 + j;
    ::
::
```

### For with an index — `at`

```buchar
var xs: array[int, 4] = [10, 20, 30, 40];
for v at i in xs:
    print(i, v);            # 0 10 / 1 20 / 2 30 / 3 40
::

var m: array[int, 2, 3] = [1, 2, 3, 4, 5, 6];
for v at i, j in m:         # one index name per rank
    print(i, j, v);
::

var s: string = "AZ";
for c at i in s:
    print(i, c);
::
```

The index names are visible only in the loop body, and their count must match
the source's rank. Sources include `array`, `dynarray`, `list`, and `string`.

A finalised sparse matrix requires row and column bindings and visits stored
entries only:

```buchar
var build: sparsearray[float, 2, 3];
build.add(0, 2, 4.5);
build.add(1, 0, -2.);
let a: sparsematrix[float, 2, 3] = sparsematrix[float, 2, 3](build);
for value at row, col in a:
    print(row, col, value);  # 0 2 4.5 / 1 0 -2
::
```

Sparse iteration is by value. Use `.update(row, col, value)` to replace an
existing stored entry; `for ref` and iteration over an assembly `sparsearray`
are rejected.

`assoc[K, T]` iteration binds each value and its key:

```buchar
var names: assoc[int, string] = [(1, "one"), (2, "two")];
for name at id in names:
    print(id, name);
::
# Visits every association once; order is unspecified.
# The key and value are immutable borrows.
# `for ref`, an omitted key binding, and structural mutation are rejected.
```

### For with a filter — `where`

```buchar
var points: array[int, 5] = [1, 2, 3, 4, 5];
var sum: int = 0;
for x in points where x > 2:
    sum = sum + x;
::
print(sum);                 # 12
```

The predicate is evaluated per element and must be `bool`. It combines with
`at`: `for v at i in xs where v > 2:`.

### For that mutates — `ref`

```buchar
var xs: array[int, 4] = [10, 20, 30, 40];
for ref x in xs:
    x = x * 2;
::
print(xs[0], xs[1]);        # 20 40

var texts: array[string, 3] = ["and", "array", "cat"];
for ref t in texts where pos("a", t) > 0:
    insert("!", ref t, 1);
::
```

Without `ref` the loop variable is an immutable borrow. A `ref` loop needs a
mutable source and cannot iterate a `set`, whose elements are keys.

### With — block scope with bindings

```buchar
var x: int = 10;

with a := 5:
    print(a);               # 5
    print(x + a);           # 15
::
print(x);                   # 10

with a := 5; b := a + 1; c := b * 2:   # ';' separated, sequential visibility
    print(a);               # 5
    print(b);               # 6   — sees `a`
    print(c);               # 12  — sees `b`
::
```

Each binding is immutable and uses `:=`. A later binding sees the earlier ones.
The separator is `;`, since `,` is reserved for co-equal item lists. The
bindings end at `::`, and none may reuse the name of a value already declared
(see *Names are not masked*).

### Break and continue

```buchar
while true:
    i += 1;
    if i == 3: continue; ::
    if i == 6: break; ::
::
```

### Match with else

```buchar
match value:
    case 1:
        print(10);
    case 2:
        print(20);
    else:
        print(99);
::
```

### Match with multiple selectors and empty arm

```buchar
match value:
    case 1, 3, 5:
        print(1);
    case 2, 4, 6:
    else:
        print(0);
::
```

## Procedures

### Typed function

```buchar
def double(n: int) -> int:
    return n * 2;
::
let result: int = double(21);
```

### A `def` and the file's top-level values

There are no closures. A `let`/`var` at the top level of the file has *program*
lifetime, so a `def` may read and write it, in a program and in a `module` file
alike:

```buchar
let factor: int = 3;
var calls: int = 0;

def scale(n: int) -> int:
    calls = calls + 1;      # write is visible to the program afterwards
    return n * factor;      # read sees the top-level value
::

print(scale(7));            # 21
print(calls);               # 1
```

An initializer runs where it is written, in declaration order, so a top-level
value may depend on a statement above it. A **`view`** (or `ref`) borrows into
the frame that declares it, stays a frame local, and a `def` cannot read it —
pass it as a parameter.

A `def` is declared only at the top level, never inside another block:

```buchar
def outer(n: int) -> int:
    def inner(k: int) -> int:           # error: a 'def' cannot be declared inside a 'def' block; declare 'inner' at the top level
        return k + 1;
    ::
    return inner(n);
::
```

### Void function and empty return

```buchar
def show_value(value: int) -> void:
    print(value);
    return;
::
```

### Inferred symbolic-style function

```buchar
expr product(x, y) = x * y;
let result: float = product(3.0, 4.0);
```

A symbolic declaration takes no annotation on either side. Its dimension comes
from the body under the actual arguments and is checked at the slot being
initialised.

### Parameter modes — `ref` and `own`

```buchar
def multiplier(ref x: int, factor: int) -> void:
    x *= factor;
::
var value: int = 5;
multiplier(ref value, 2);       # `ref` is written at the call too
print(value);                   # 10

def clobber(own s: string[15]) -> string[15]:
    s = "clobbered";
    return s;
::
var who: string[15] = "alice";
print(clobber(who));            # clobbered
print(who);                     # alice — the callee mutated its own copy
```
```buchar
def grow(l: list[int]) -> void:
    l.append(4);    # error: cannot call mutating method '.append' on immutable parameter 'l'
::
```

A plain parameter is an immutable, non-escaping borrow. `ref` aliases the
caller's storage and is spelled at both the declaration and the call. `own`
gives the callee an independent value from a checked copy, so the argument may
be a literal or a value of a different fixed capacity.

A `ref` changes no representation, so it aliases storage of exactly its own
type: a `ref float` does not accept an `int`.

```buchar
def halve(ref x: float) -> void:
    x = x / 2.;
::

var whole: int = 3;
halve(ref whole);                               # error: a 'ref float' aliases only a float
```

### Tuple return and unpacking

```buchar
def divmod(a: int, b: int) -> tuple[int, int]:
    return a // b, a % b;
::
var q: int = 0;
var r: int = 0;
q, r = divmod(17, 5);
```

The tuple value of a `return`, an unpacking assignment, or an unpacking
declaration may be written without parentheses.

```buchar
var low: int = 9;
var high: int = 4;
low, high = high, low;                   # the whole value is read first
print(low);                              # 4
print(high);                             # 9

var (x, y) := 1.5, 2;                    # same as (1.5, 2)
print(x + y);                            # 3.5
```

A tuple literal takes the types of the slots it fills, so an unpacking
declaration's annotation or an unpacking assignment's targets widen its
elements.

```buchar
var (u, v): tuple[int, float] = (6, 7);
print(v / 4);                                   # 1.75

var total: float = 0.5;
var count: int = 0;
count, total = 3, 4;
print(total / 8);                               # 0.5
```

A tuple held in a variable or returned by a function is copied as it is
stored, so its element types must match the slots exactly. Unpacking targets
are written without parentheses.

```buchar
var pair := (6, 7);
var (u, v): tuple[int, float] = pair;           # error: the elements are not converted
```
```buchar
var low: int = 9;
var high: int = 4;

(low, high) = (high, low);                      # error: write 'low, high = high, low'
```

### Functions defined later

```buchar
def area_sum(n: int) -> float:
    return square(n) + square(n + 1);    # square is defined below
::

def square(n: int) -> float:
    return 1. * n * n;
::

def fib_pair(n: int) -> tuple[int, int]:
    if n <= 1:
        return 1, 0;
    ::
    let (a, b) := fib_pair(n - 1);       # a function may unpack its own call
    return a + b, a;
::

print(area_sum(2));                      # 13
let (f, g) := fib_pair(10);
print(f);                                # 55
print(g);                                # 34
```
```buchar
let x := later(3);    # error: 'later' is called before its definition; define it above this use
```

A function body may call any function of its file, itself included. Top-level
code runs in order and calls only functions defined above it.

### Function type and function value

```buchar
def my_sin(x: float) -> float:
    return sin(x);
::
type FloatFn = def(float) -> float;
let f: FloatFn = my_sin;
print(f(0.0));
```

### No-argument function type

```buchar
type VoidFn = def() -> void;
var action: VoidFn = show_status;
action();
```

## Data types

### Scalar values and inference

```buchar
let i: int = 42;
let f: float = 3.5;
let ok: bool = true;
let text: string = "hello";
let inferred := 7;
```

Integer type names are `int`, `int8`, `int16`, `int32`, `int64`, `uint8`,
`uint16`, `uint32`, and `uint64`. Other primitive types are `bigint`, `float`,
`complex`, `bool`, `variant`, `string`, and `void`.

A number written with a decimal point or an exponent is a `float`, and one
written with digits alone is an `int`, which holds it exactly up to
9223372036854775807. A declared type decides instead: a literal whose value is a
whole number fills an integer slot it fits, so `1.5e3` initialises an `int` as
1500, while `1.5` is refused. An integer literal larger than 9223372036854775807
is a `bigint` where a `bigint` is expected, and an error anywhere else.

```buchar
let big: int = 9223372036854775807;
print(big);                    # 9223372036854775807
let inferred := 1e3;           # a point or an exponent spells a float
print(inferred / 16);          # 62.5
let count: int = 1.5e3;        # a declared integer type reads a whole number
print(count);                  # 1500
let tiny: int8 = -1.28e2;
print(tiny);                   # -128
```
```buchar
let half: int = 1.5;           # error: type mismatch: cannot initialize 'int' from 'float'
```
```buchar
let huge: int = 9223372036854775808;   # error: integer literal 9223372036854775808 is out of range (the largest is 9223372036854775807)
```

### Dividing by zero

```buchar
let bad := value // zero;       # error: division by zero: the divisor of '//' is zero
```
```buchar
print(value // divisor);        # runtime error: '//' divisor is zero
```

- A provable integer divisor of zero — a literal, or a folded `let` — is
  rejected; the rest is a runtime error.
- A real divisor is never rejected: `1. / 0.` is an infinity, `0. / 0.` a `nan`.

### Comparing reals and detecting a `nan`

```buchar
var zero: float = 0.;
let nan: float = zero / zero;

print(nan != nan);              # true  — this is the `nan` test
print(nan == nan);              # false
print(nan < 1.);                # false
print(nan >= 1.);               # false
```

- `!=` is the exact negation of `==` for every value, `nan` included.
- `<`, `<=`, `>` and `>=` are all false when either side is a `nan`.

### Complex numbers

`complex` is a numeric scalar holding a real and an imaginary component, both
`float`. Build one with `complex(re, im)`.

```buchar
let z: complex = complex(1., 2.);
let w := complex(3., -4.);
print(z);                  # 1+2i
print(w);                  # 3-4i
print(complex(0., 1.));    # 0+1i
```

An `int` or a `float` widens to `complex` wherever one is expected — at a
declaration, an assignment, an argument, and a result. The imaginary component
of a widened value is zero. The reverse direction is an error.

```buchar
def scale(z: complex) -> complex:
  return z;
::

let a: complex = 5;        # 5+0i
let b: complex = 2.5;      # 2.5+0i
print(scale(7));           # 7+0i
```
```buchar
let bad: float = a;        # error: cannot initialize 'float' from 'complex'
```

Each constructor argument widens independently, and both are required.

```buchar
let c: complex = complex(1, 2.);   # 1+2i
```
```buchar
let d: complex = complex(1.);      # error: 'complex' expects 2 arguments (real, imaginary), got 1
```

`I` is the imaginary unit, a predefined constant beside `pi` and `e`. Names are
case-sensitive, so the lowercase `i` stays free as an ordinary identifier.

```buchar
print(I);                  # 0+1i
let a: complex = 1. + 2. * I;
let b := 3. - 4. * I;
print(a);                  # 1+2i
print(b);                  # 3-4i
for i in range(3):
  print(i);                # 0, then 1, then 2
::
```

No declaration may take the name of a predefined constant: not `let`, `var`,
`def`, `type` or `expr`, not a parameter, not a `for` element or index, not a
`with` or `case type` binder, and not a symbolic range index such as the `k` of
`@sum[k = 1..n]`. A record field may take one, since it is a member name.

```buchar
let e: float = 2.;   # error: 'e' is a reserved builtin constant and cannot be redeclared
```
```buchar
for pi in xs:        # error: 'pi' is a reserved builtin constant and cannot be redeclared
    print(pi);
::
```
```buchar
match o:
    case type int I: # error: 'I' is a reserved builtin constant and cannot be redeclared
        print(I);
    else:
        print(0);
::
```
```buchar
def scale(e: float) -> float:   # error: 'e' is a reserved builtin constant and cannot be redeclared
    return e * 2.;
::
```

`+`, `-`, `*`, and `/` work on complex values, and mixing a complex with an
`int` or a `float` widens the other operand.

```buchar
let z: complex = complex(1., 2.);
let w: complex = complex(3., -4.);
print(z + w);              # 4-2i
print(z - w);              # -2+6i
print(z * w);              # 11+2i
print(z / w);              # -0.2+0.4i
print(-z);                 # -1-2i
print(z + 1);              # 2+2i
print(2 * z);              # 2+4i
```

`==` and `!=` compare both components. Ordering operators are not defined for
complex values, because the complex numbers are not ordered.

```buchar
print(z == complex(1., 2.));   # true
print(z != w);                 # true
```
```buchar
let bad := z < w;              # error: no operator '<' between 'complex' and 'complex'
```

`z ^ n` raises a complex value to an integer power, including a negative one.
A fractional or complex exponent is an error.

```buchar
print(z ^ 2);              # -3+4i
print(z ^ 0);              # 1+0i
print(z ^ -1);             # 0.2-0.4i
print(I ^ 2);              # -1+0i
```
```buchar
let bad := z ^ 2.5;        # error: '^' with a 'complex' base needs an integer exponent, got 'float'
```

The augmented assignments `+=`, `-=`, `*=`, and `/=` follow the same rules.

```buchar
var acc: complex = complex(1., 2.);
acc += complex(3., -4.);
print(acc);                # 4-2i
acc *= 2;
print(acc);                # 8-4i
```

`//` and `%` are not defined for complex values.

Components, conjugation, magnitude, and phase are functions. `norm(z)` is the
same 2-norm as `abs(z)`; `abs2(z)` is the squared magnitude.

```buchar
let z := complex(3., 4.);
print(real(z));             # 3
print(imag(z));             # 4
print(conj(z));             # 3-4i
print(abs(z));              # 5
print(abs2(z));             # 25
print(norm(z));             # 5
print(arg(z));              # 0.927295
print(str(z));              # 3+4i
```

Complex elementary functions use principal values.

```buchar
print(sqrt(complex(3., 4.)));    # 2+1i
print(exp(complex(0., 0.)));     # 1+0i
print(ln(complex(1., 0.)));      # 0+0i
print(sin(complex(0., 1.)));     # 0+1.1752i
print(cos(complex(0., 1.)));     # 1.54308-0i
print(tan(complex(0., 1.)));     # 0+0.761594i
```

Complex values can be stored in records, tuples, and fixed arrays. Integer and
real values widen to complex when they initialize one of these typed positions.

```buchar
type Sample = record:
    value: complex = 2.;
::

let sample: Sample = Sample();
let pair: tuple[complex, int] = (3, 4);
let (pair_value, pair_tag) := pair;
var roots: array[complex, 2] = [1., complex(0., 1.)];
print(sample.value);             # 2+0i
print(pair_value);               # 3+0i
print(roots[1]);                 # 0+1i
```

### Integer widths

A narrow integer name is a promise about storage: `int8` occupies one byte,
`uint16` two. An operation between two operands of the same width produces that
width, and a literal takes the width of the operand it is written against, so
`n + 1` on an `int8` is an `int8` and lands back in `n`. Mixing two different
widths promotes to the wider one and says so, which keeps an operand from being
truncated by the operation itself. The unsigned names carry the same arithmetic,
ordering, and equality as the signed ones.

```buchar
var small: int8 = 100;
var big: int64 = small;    # widening is implicit
print(small + big);        # 200 — arithmetic is 64-bit
```

A narrow result wraps at its width wherever it is read:

```buchar
var b: uint8 = 200;
var c: int8 = 100;
print(b * 2, b + b, c + c, c * 3);       # 144 144 -56 44
print(b * 2 > 255, str(b + b));          # false 144
var wide: int = b * 2;
print(wide, int(b) * 2);                 # 144 400
```

A `uint64` holds every value up to 18446744073709551615, including those past
the largest `int`, and prints, divides, and compares them as the unsigned
numbers they are. A negative signed value is below, and unequal to, every
`uint64`.

```buchar
let half: uint64 = 4611686018427387904;
let big: uint64 = half + half;   # past the largest int
print(big);                      # 9223372036854775808
print(big // 3, big % 10);       # 3074457345618258602 8
print(big > half);               # true
let none: uint64 = 0;
print(none - 1);                 # 18446744073709551615
let below: int = -1;
print(below < none, none == below);  # true false
```

A literal must fit the type it is declared with.

```buchar
var ok: int8 = 127;
```
```buchar
var bad: int8 = 200;       # error: value 200 is out of range for 'int8' (-128 to 127)
```

Narrowing never happens by itself. Write the target type as a conversion, which
asserts that the value fits and reports it if not.

```buchar
var wide: int64 = 5;
var fine: int8 = int8(wide);     # 5
```
```buchar
var narrow: int8 = wide;         # error: cannot initialize 'int8' from 'int64'
```

`int8(x)` … `uint64(x)` check the value rather than discarding bits. A constant
that does not fit is a compile error; a runtime value that does not fit stops the
program.

```buchar
var n: int64 = 300;
var b: uint8 = uint8(n);   # runtime error: value 300 is out of range for 'uint8' (0 to 255)
```

### Arbitrary-precision integer — `bigint`

```buchar
let googol: bigint = 10000000000000000000000000000000000000000000000000;
var count: int = 7;
print(googol // count);         # 1428571428571428571428571428571428571428571428571
print(-googol % count);         # -3
print(bigint(2) ^ 70);          # 1180591620717411303424
print(googol > count);          # true
print(int64(googol // googol)); # 1
print(float(googol));           # 1e+49
print(len(str(googol)));        # 50
```

- `+ - * // % ^` and the six comparisons take a `bigint` beside a `bigint` or
  beside any integer width. `//` and `%` truncate as they do for `int`.
- Every integer widens into a `bigint` by itself; `int64(x)` … `uint8(x)` check
  the value, and `float(x)` rounds to the nearest double.
- A `bigint` has no `/`, no bitwise words or shifts, and does not mix with
  `float` or `string`.

```buchar
let inferred := 18446744073709551616;         # error: integer literal 18446744073709551616 is out of range
```

### Mutable and immutable declarations

```buchar
let answer: int = 42;
var counter: int = 0;
counter = counter + 1;
```

### Names are not masked

A name is declared once per scope, and an inner declaration never hides a value.
Inside one `def` body with its parameters, or inside the top-level code, a
block, loop, `with` or `case type` binding may not reuse the name of a value
declared before it in an enclosing scope. Sibling scopes may reuse a name, and a
`def`'s parameters and locals may reuse a top-level name:

```buchar
def tally(xs: list[int]) -> int:
    var total: int = 0;
    for x in xs:                   # a sibling loop may reuse `x`
        total += x;
    ::
    for x in xs:
        total += x * 10;
    ::
    return total;
::

def offset(g: int) -> int:         # a parameter may reuse a top-level name
    return g + 1;
::
```
```buchar
var count: int = 1;
if count > 0:
    var count: int = 2;   # error: 'count' would hide the 'count' declared at line 10; an inner declaration may not reuse an outer name
::
```
```buchar
with count := 5:          # error: 'count' would hide the 'count' declared at line 10; an inner declaration may not reuse an outer name
    print(count);
::
```
```buchar
var count: int = 3;       # error: 'count' is already declared in this scope at line 10
```

An `expr` formal and a symbolic range index are dummy variables of a
compile-time term, so they may share a value's name.

### Grouped declaration

```buchar
var a, b, c: int = 1, 2, 3;
let x, y: float = 1.0, 2.0;
```

### Tuple declaration and literal

```buchar
var pair: tuple[float, int] = (3.14, 42);
let (left, right) := (7, 8);
var a, b: int = 0, 0;
a, b = (1, 2);
```

### Type alias

```buchar
type Count = int;
let n: Count = 4;
```

### Variant

`variant` holds one `int`, `float`, `complex`, or `string` and defaults to
`int(0)`.

```buchar
var observation: variant;
print(observation, observation.typename);       # 0 int

observation = 2.5;
print(observation is float);                    # true
if observation is float:
    print((observation as float) / 2.);          # 1.25
::
```

`is` tests the exact alternative; `as` exposes it without conversion and stops
on a mismatch. A type alias may name the alternative.

```buchar
type Whole = int;
var value: variant = 7;
print(value is Whole);                          # true
print((value as Whole) + 1);                    # 8
```

A type-pattern binds the native static type. List all four, or add `else`.

```buchar
match observation:
    case type int n:
        print(n + 1);
    case type float f:
        print(f / 2.);
    case type complex z:
        print(abs(z));
    case type string s:
        print(s);
::
```

Equality requires the same alternative and equal payload. Records, tuples,
`array`, and `list` may store variants; numerical collections and `set` reject
them.

A `variant` parameter accepts whatever a `variant` variable accepts. A
`ref variant` parameter aliases the caller's storage, so its argument must
already be a variant.

```buchar
def describe(v: variant) -> void:
    print(v, v.typename);
::

describe(7);                                    # 7 int
describe(2.5);                                  # 2.5 float
describe("lit");                                # lit string
```
```buchar
def reset(ref v: variant) -> void:
    v = 0;
::

var whole: int = 3;
reset(ref whole);                               # error: a 'ref variant' aliases only a variant
```

### Enumeration

```buchar
type Direction = enum[North, East, South, West];
type Heading = Direction;

var heading: Heading = East;
print(ord(heading));                 # 1
print(pred(heading) == North);       # true
print(succ(heading) == South);       # true
print(North < West);                 # true
```

- Enumerators are unqualified constants; separately declared enums never mix.
- Use `ord` before arithmetic. `pred`/`succ` do not check the enum bounds.

### Character

```buchar
let c: char = 'A';
print(c);                       # A
print(ord(c));                  # 65
print(chr(66));                 # B
print(str(c), str(c).len);      # A 1

let d: char = "b";              # a one-character string literal also fills a char
print(d);                       # b

print('a' < 'z', 'a' == 'a');   # true true
print(succ('a'), pred('b'));    # b a
print("x" + c, c + "y");        # xA Ay

var s: string = "AZ";
for ch at i in s:
    print(i, ch);               # 0 A then 1 Z
::
print(s[0], s[1]);              # A Z

var letters: array[char, 3] = ['a', 'b', 'c'];
var joined: string = "";
for ch in letters:
    joined = joined + ch;
::
print(joined);                  # abc

def is_digit(ch: char) -> bool:
    return (ch >= '0') and (ch <= '9');
::
print(is_digit('4'), is_digit('x'));   # true false
```

- `char` is one byte. It is what `for c in s` and `s[i]` yield.
- A character literal uses single quotes and holds exactly one character. A
  one-character string literal fills a `char` too.
- A backslash protects the next character, as it does in a string: `'\''` is the
  quote and `'\\'` the backslash. No escape is decoded anywhere in BUCHAR, so
  `chr(10)` is how a newline is named.
- It is an ordinal, not an arithmetic type. `ord`, `chr` and `str` are the only
  conversions; `pred` and `succ` step by one and do not check 0 and 255.
- The operators are `==`, `!=`, `<`, `<=`, `>`, `>=`, and concatenation with a
  string. `char + char` and `string == char` are refused.
- It goes wherever a scalar goes: a record field, an `array`/`dynarray`/`list`
  element, a `tuple` element, a `set` element, an `assoc` key, a parameter, a
  return value, a `match` selector, a `.bud` container.
- A `char` fills a `string` wherever a whole `string` value goes, as the
  one-character string; a `ref string` and a `string[n]` take none.

```buchar
let nl: string = chr(10);              # a one-character string
print(nl.len);                         # 1
```

```buchar
let two: char = 'ab';       # error: a character literal holds one character
```
```buchar
let sum: int = c + 1;       # error: no operator '+' between 'char' and 'int'
```
```buchar
let big: char = chr(300);   # error: 'chr' takes a byte value in 0..255
```

A string is not writable through a byte; build a new one from slices.

```buchar
s[0] = c;                   # error: a string byte cannot be assigned
```

### Fixed-capacity string

```buchar
type Name = string[32];
var name: Name = "alpha";
var buf: string[256 * 2];             # constant integer arithmetic
```
```buchar
var short: string[3] = "123456789";   # error: exceeds capacity 3
```
```buchar
var bad: string[0];                   # error: capacity must be positive
```

A write that overflows at run time stops the program:

```buchar
var source: string = "overflow";
var destination: string[3] = source;   # stops: runtime error: fixed-string capacity exceeded (length=8, capacity=3)
```

### Record and constructor

```buchar
type Point = record:
    x: float = 0.0;
    y: float = 0.0;
::
let p: Point = Point(x=1.0, y=2.0);
print(p.x);
```

Named fields may be omitted when defaults exist. Unknown fields are errors.

### Static array and literal

```buchar
var values: array[int, 4] = [10, 20, 30, 40];
var cube: array[float, 2, 3, 4];
values[1] = 99;
let n: int = 3;
var wide: array[int, n + 1];       # extent folds to 4
```

A static-array extent may be any expression over compile-time constants.

### Generic array constructor — syntax/AST only

```buchar
let values := array[int](1, 2, 3);
```

The constructor parses and has an AST/lowering placeholder; use declared
`array[T, extents]` or `dynarray[T, extents]` literals for executable code.

### Dynamic array

```buchar
var grid: dynarray[int, 2, 3];
grid[1, 2] = 12;
print(grid.rank);
print(grid.dimensions(1));
```

### Runtime-sized dynamic array and resize

```buchar
var n: int = 3;
var data: dynarray[int, n];
data.resize(5);
var grid: dynarray[int, 2, 4];
grid.resize(3, 2);
var wide: dynarray[int, n + 1];    # extent read at run time
```

Ranks must match across assignment/resize. Dimensions must be integers.
A `dynarray` extent may be any integer expression; it need not be constant.

### Rank-only array types

```buchar
# `..` states one axis and no extent, so the type states the rank alone.
def total(v: dynarray[float, ..]) -> float:              # rank 1, any length
    var s: float = 0.0;
    for i in range(0, v.dimensions(0)):
        s = s + v[i];
    ::
    return s;
::

def unit_matrix(n: int) -> matrix[float]:                # matrix[T] is matrix[T, .., ..]
    var m: matrix[float];                                # empty: 0 x 0
    m.resize(n, n);
    for i in range(0, n):
        m[i, i] = 1.0;
    ::
    return m;
::

def clear(ref f: dynarray[float, .., .., ..]) -> void:   # rank 3, any extents
    f.resize(f.dimensions(0), f.dimensions(1), f.dimensions(2));
::

type Mesh = record:
    weights: vector[float];                              # vector[T] is vector[T, ..]
    field: dynarray[float, .., .., ..];
::

var a: vector[float, 3] = [1., 2., 3.];
var b: vector[float, 5];
print(total(a), total(b));                               # 6 0
let u := unit_matrix(4);
print(u.dimensions(0), u[3, 3]);                         # 4 1

var mesh: Mesh;
print(mesh.weights.dimensions(0), mesh.field.rank);      # 0 3
mesh.weights = a;                                        # takes the extents of `a`
mesh.field.resize(2, 2, 2);
clear(ref mesh.field);
print(mesh.weights.dimensions(0), mesh.field.dimensions(2));   # 3 2

var grid: dynarray[int, .., ..] = [];                    # `[]`: the same empty array
grid.resize(2, 3);
grid = [[1, 2, 3], [4, 5, 6]];                           # refills the shape it has
print(grid[1, 2]);                                       # 6

def rows(a: sparsematrix[float]) -> int:                 # sparsematrix[T, .., ..]
    return a.dimensions(0);
::
var coo: sparsearray[float, 3, 3];
coo.add(0, 0, 1.0);
var none: sparsematrix[float];                           # empty: 0 x 0
print(rows(sparsematrix[float, 3, 3](coo)), rows(none)); # 3 0
```

- A parameter, return type or record field written with `..` takes an array of
  that rank and any extents; a declaration makes an empty one.
- Every axis is `..` or every axis is an extent.
- Write "any extent" this way, never as placeholder extents (`vector[float, 1]`).

```buchar
var a: dynarray[int];                 # error: bare 'dynarray[T]' requires at least one dimension
var b: dynarray[int, 3, ..];          # error: '..' cannot be mixed with an extent
var c: matrix[int, ..];               # error: 'matrix' has rank 2
var d: vector[int] = [1, 2, 3];       # error: 'vector[int, ..]' states no extent
let made := vector[int](src);         # error: states a rank and no extent, so it cannot be constructed
let s := sparsematrix[float](coo);    # error: states a rank and no extent, so it cannot be constructed
```

### Array literal value copy

```buchar
var data: dynarray[int, 3] = [1, 2, 3];
data = [4, 5, 6];
```

### Bracket literal rules

One set of rules covers `array`, `dynarray`, `vector`, `matrix`, `list` and
`set`, at every position a value goes: declaration, assignment, argument, return.

```buchar
var a: matrix[float, 2, 3] = [1., 2., 3., 4., 5., 6.];      # flat
var b: matrix[float, 2, 3] = [[1., 2., 3.], [4., 5., 6.]];  # one level per dimension
var c: matrix[float, 2, 3] = [];                            # all zeros
print(a[1, 1]);             # 5
print(b[1, 1]);             # 5
print(c[1, 1]);             # 0
```

A literal for a rank-*N* target is written either flat, with one value per
element, or nested one level per dimension with every level matching its declared
extent. Anything between is an error:

```buchar
var wrong: matrix[float, 2, 3] = [[1., 2.], [3., 4.], [5., 6.]];  # 3 rows, not 2
var ragged: matrix[float, 2, 3] = [[1.], [2., 3., 4., 5., 6.]];   # unequal rows
var short: matrix[float, 2, 3] = [1., 2., 3.];                    # 3 of 6
```

- The element count must be exact. `[]` is the one shorthand and means zeroed.
- A `dynarray` whose extent is a runtime expression is checked when it runs, and
  stops the program on a mismatch.
- `list` and `set` take the values they are given — there is no count to match.
  A `set` literal deduplicates: `set[int] = [1, 2, 2]` has length 2.
- A sparse type is built by `.add(...)` and `sparsematrix[...](k)`, never by a
  bracket literal.

### Numbers convert one way

```buchar
var x: float = 5;                      # widening is implicit
var z: complex = 2.5;                  # float widens to complex
var m: matrix[float, 2, 3] = [1, 2, 3, 4, 5, 6];
var lst: list[float] = [];
lst.append(3);
print(x);                   # 5

var samples: dynarray[complex, 3] = [1, 2., complex(3., 4.)];
var roots: list[complex] = [5, complex(0., 1.)];
print(samples[0]);          # 1+0i
print(roots[1]);            # 0+1i

var y: int = int(5.7);      # narrowing is written
print(y);                   # 5
```

An integer fills a `float` or `complex` slot anywhere a value goes, and a
`float` fills a `complex` slot: variables, array elements, list elements,
arguments, and returns all follow the same rule. Conversion never runs in the
other direction on its own: `var y: int = 5.7;` and `s.add(1.5)` on a `set[int]`
are errors, and `int(...)` is how a value is narrowed.

### View — non-owning strided slice

`view[T, n1, …, nN]` is a rank-N *borrowed* window onto an `array` or a
`dynarray`. It copies nothing and owns nothing. Each `n` may be any integer
expression.

```buchar
var t: dynarray[int, 3, 4] = [[0, 1, 2, 3], [10, 11, 12, 13], [20, 21, 22, 23]];

var row:   view[int, 4]    = view[int, 1, ..](t);       # fix axis 0 -> rank 1
var col:   view[int, 3]    = view[int, .., 2](t);       # fix axis 1 -> rank 1
var block: view[int, 2, 2] = view[int, 1..2, 1..2](t);  # crop both axes
```

Write one specifier per **source** axis. Result rank = specifier count minus the
number of fixed indices:

| Form | Meaning | Axis |
| --- | --- | --- |
| `i` | fix index `i` | dropped (rank reduction) |
| `a..b` | crop, **`b` included** | kept |
| `a..` | crop at the start | kept |
| `..b` | crop at the end | kept |
| `..` | whole axis | kept |

`.rank` and `.dimensions(i)` read the view's own shape; subscripting and
`for … in` work as on any collection, and writes go through to the source:

```buchar
col[0] = 77;        # t[0, 2] is now 77
for x in col:
    print(x);
::
```

Sources are `array` and `dynarray` only; a `list` or `set` has no dense strided
layout. **Lifetime is not checked** — a later `.resize(…)` on the source, or the
source leaving its scope, leaves the view dangling.

### Ref — an alias for existing storage

```buchar
var value: int = 5;
var hook: ref[int] = ref value;   # `ref <lvalue>` takes the alias
hook *= 2;
print(value);                     # 10 — the write goes through

type Pair = record:
    a: int = 1;
    b: int = 2;
::
var p: Pair = Pair();

var xs: array[int, 3] = [1, 2, 3];
var slot: ref[int] = ref xs[1];   # an element
var fld: ref[int] = ref p.a;      # a record field
print(slot + 0);                  # reads are transparent
```

A `ref[T]` is initialised where it is declared and aliases mutable storage: a
`let`, a literal, or a whole container is not addressable this way. Like `view`
it stays a frame local, so pass it as a parameter rather than reading it from a
`def`.

### Conversion between collections

```buchar
let tab: array[int, 3, 2] = [[11, 12], [12, 22], [13, 23]];
let lst: list[int]        = list[int](tab);       # flattens row-major
let st: set[int]          = set[int](lst);
let back: array[int, 3, 2] = array[int, 3, 2](lst);
let dyn: dynarray[int, 4]  = dynarray[int, 4](list[int](1, 2, 3, 4));
```

Every conversion is an explicit constructor call; BUCHAR has no implicit
conversion between collections. Element types must agree, and a fixed-extent
target whose count differs from a dynamic-length source traps at run time.

### List

```buchar
var empty: list[int];
var made: list[int] = list[int](10, 20, 30);
var literal: list[int] = [10, 20, 30];
```

### Set

```buchar
var ids: set[int] = set[int]();
var names: set[string] = set[string]();
var seen: set[int] = [1, 2, 2, 3];
print(seen.len);            # 3 — a set literal deduplicates
```

Sets accept scalar, string, tuple, list, and record keys where hash/equality are
implemented. A set cannot be a set key.

### Assoc

`assoc[K, T]` owns one value of type `T` for each key of type `K`. It can be
default-constructed, written as a bracket literal of `(key, value)` pairs, or
constructed explicitly:

```buchar
var empty: assoc[int, string];
var literal: assoc[int, string] = [(1, "one"), (2, "two")];
var made: assoc[string, int] =
    assoc[string, int](("left", 10), ("right", 20));
print(empty.len, literal[1], made["right"]);  # 0 one 20
```

Every literal entry has exactly two items, and duplicate constant keys are an
error. Keys follow the same hash/equality rules as `set` keys; values may be
managed values such as strings, lists, records, variants, and other
associations, but not `ref[T]` aliases.

Insertion, replacement, and insert-or-replace are distinct operations:

```buchar
var values: assoc[int, string];
values.insert(1, "one");
print(values.put(1, "uno"));       # false — replaced the existing value
print(values.put(2, "two"));       # true — inserted a new association
values[2] = "dos";                 # replaces an existing value
values.remove(99);                 # a missing key is ignored
print(values[1], values[2]);       # uno dos
print(values.contains(2));         # true
values.clear();
print(values.len);                 # 0
```

`.insert(key, value)` stops the program when the key already exists. Lookup and
subscript assignment stop the program when the key is absent. `.put(key,
value)` handles either case and returns `true` only for insertion.

### Vector and matrix

```buchar
var v: vector[int, 3];
var m: matrix[int, 2, 3];
v[0] = 5;
m[1, 2] = 7;
print(v.rank);              # 1
print(m.rank);              # 2
v.resize(5);
print(v.dimensions(0));     # 5
```

`vector[T, n]` is a rank-1 dynamic array and `matrix[T, n, m]` a rank-2 one, so
every `dynarray` member and behaviour applies. `vector` takes exactly one extent
and `matrix` exactly two; `vector[T]` and `matrix[T]` state the rank alone. With
extents, both also work as constructors:

```buchar
let src: list[float] = [1., 2., 3., 4., 5., 6.];
var mm: matrix[float, 2, 3] = matrix[float, 2, 3](src);
print(mm[1, 1]);            # 5
```

### Sparse array — assembly

```buchar
var k: sparsearray[float, 4, 4];
k.add(0, 0, 1.5);
k.add(2, 3, 2.5);
k.add(0, 0, 4.0);           # duplicate: allowed
print(k.rank);              # 2
print(k.dimensions(0));     # 4
print(k.nnz);               # 3
k.clear();
print(k.nnz);               # 0
```

A `sparsearray` holds coordinate/value pairs of any rank. Duplicates are kept
and summed when it is converted. It cannot be indexed.

An extent may be any integer expression, here as in every collection type:
`sparsearray[float, n + 1, n]`.

### Sparse matrix — computation

```buchar
var k: sparsearray[float, 4, 4];
k.add(0, 0, 1.5);
k.add(0, 0, 4.0);
k.add(2, 3, 2.5);
var a: sparsematrix[float, 4, 4] = sparsematrix[float, 4, 4](k);
print(a.nnz);               # 2
print(a[0, 0]);             # 5.5
print(a[1, 1]);             # 0
a.update(2, 3, 7.25);
print(a[2, 3]);             # 7.25

var ci: sparsearray[int, 2, 2];
ci.add(0, 1, 3);
var cm: sparsematrix[complex, 2, 2] =
    sparsematrix[complex, 2, 2](ci);
print(cm[0, 1]);            # 3+0i

var wi: sparsearray[uint8, 2, 2];
wi.add(0, 0, 200);
wi.add(0, 0, 100);
var wm: sparsematrix[uint8, 2, 2] = sparsematrix[uint8, 2, 2](wi);
print(wm[0, 0]);            # 44 - merged, then wrapped at eight bits
```

`sparsematrix[T, n, m]` is rank 2 and stores rows in compressed form. Writing
`sparsematrix[T, n, m](k)` converts a rank-2 `sparsearray`: entries are sorted,
duplicates summed, zeros dropped.

- Reading a coordinate that is not stored yields zero.
- `a[i, j] = v` is an error; use `.update(i, j, v)` on a stored entry.
- `.update` at an unstored coordinate stops the program.
- A storage format may be written last: `sparsematrix[float, 4, 4, csr]`. `csr`
  is the one available.
- `sparsematrix[T]` is `sparsematrix[T, .., ..]`, a rank-only type as above.
- Elements are any integer width, `float`, `complex`, or a dimension; a narrow
  width is the storage, and a merged duplicate wraps there. Finalization may
  widen integer entries to `float` or `complex`, and float entries to `complex`.

### Persistent direct factors

- An analysis is reusable after values change, while the sparse pattern does not.
- Inputs are dimensionless `float`. Matrix columns are separate right-hand sides.
- A failure leaves destinations unchanged.
- Scope exit releases resources; `direct_release` releases early.

```buchar
import math.sparse;

var build: sparsearray[float, 2, 2];
build.add(0, 0, 4.); build.add(0, 1, 1.);
build.add(1, 0, 1.); build.add(1, 1, 3.);
var a: sparsematrix[float, 2, 2] = sparsematrix[float, 2, 2](build);

var analysis: direct_analysis;
var factor: direct_factor;

# A factor class and a provider policy, in that order.
let analyzed := sparse_status_from_native(
    direct_analyze_into(a, dfc_llt, dfp_native, ref analysis));
let factored := sparse_status_from_native(
    direct_factor_into(analysis, a, ref factor));
var b: vector[float, 2] = [6., 7.];
var x: vector[float, 2] = [0., 0.];
let solved := sparse_status_from_native(
    direct_solve_into(factor, b, ref x));
print(ord(solved.status));  # 0
print(x[0]);                # 1
print(x[1]);                # 2

direct_release(ref factor);
direct_release(ref analysis);
```

`sparse_status_from_native` names the returned pair as `.status` and
`.position`. The status is a `numerical_status`:

```buchar
print(ord(ns_success), ord(ns_iteration_limit), ord(ns_breakdown));
                                              # 0 1 2
print(ord(ns_invalid_input), ord(ns_singular), ord(ns_not_positive_definite));
                                              # 3 4 5
print(ord(ns_provider_unavailable), ord(ns_provider_incompatible),
      ord(ns_provider_capability_missing));   # 6 7 8
```

Factor classes: `dfc_llt`, `dfc_ldlt`, `dfc_lu` take a square matrix, `dfc_qr`
a square or tall one.

```buchar
var probe: direct_analysis;
var wide_build: sparsearray[float, 2, 3];
wide_build.add(0, 0, 1.); wide_build.add(1, 1, 1.);
var wide: sparsematrix[float, 2, 3] = sparsematrix[float, 2, 3](wide_build);
print(ord(sparse_status_from_native(
    direct_analyze_into(wide, dfc_qr, dfp_dense_reference, ref probe)).status));
                                              # 3 — ns_invalid_input
```

Provider policies. An external provider is installed beside the program, never
named in source:

```buchar
# dfp_native — the compiled-in solver, never an external provider.
print(ord(sparse_status_from_native(
    direct_analyze_into(a, dfc_lu, dfp_native, ref probe)).status));      # 0
direct_release(ref probe);

# dfp_dense_reference — the dense reference, and the only policy serving dfc_qr.
print(ord(sparse_status_from_native(
    direct_analyze_into(a, dfc_qr, dfp_dense_reference, ref probe)).status));
                                                                          # 0
direct_release(ref probe);
print(ord(sparse_status_from_native(
    direct_analyze_into(a, dfc_qr, dfp_native, ref probe)).status));      # 8

# dfp_auto — an installed external provider, the compiled-in solver otherwise.
print(ord(sparse_status_from_native(
    direct_analyze_into(a, dfc_lu, dfp_auto, ref probe)).status));        # 0
direct_release(ref probe);

# dfp_external_required — an external provider or its status; never falls back.
print(ord(sparse_status_from_native(
    direct_analyze_into(a, dfc_lu, dfp_external_required, ref probe)).status));
                                              # 6 when none is installed
```

### Quantity and expression declarations

```buchar
using SI:
    let force: quantity[newton] = 5.0;
    var forces: vector[newton, 3];
::
expr product(x, y) = x * y;
```

`expr` is a declaration keyword, not a type, and no type names a symbolic
expression. Ordinary numeric execution uses `float` or a concrete
dimension/`quantity[D]` type. Quantity arrays use `vector[D, n]`;
`quantity[D, n]` is rejected.

A reciprocal dimension is written as a quotient:

```buchar
import physics.units.si_units;

using SI:
    let k: quantity[1 / meter] = 0.02;  # a drag coefficient, per metre
    let x: meter = 50.;
    print(k * x);                       # 1 [dimensionless]
::
```

## Operators

### Arithmetic and power

```buchar
let sum := a + b;
let difference := a - b;
let product := a * b;
let quotient := a / b;
let integer_quotient := a // b;
let remainder := a % b;
let power := a ^ 2;
```

An integer raised to an integer is an exact `int`. Past `int64` it wraps, as
`*` does. A negative exponent truncates toward zero. A `float` operand gives a
`float` power.

```buchar
var n: int = 3;
print(n ^ 39);                   # 4052555153018976267
print(2 ^ 63, n ^ 40);           # -9223372036854775808 -6289078614652622815
print(2 ^ -1, -1 ^ -3, 1 ^ -5);  # 0 -1 1
print(2. ^ 63);                  # 9.22337e+18
```

An integer zero raised to a negative power is a compile error where the source
states both, and stops the program otherwise:

```buchar
print(0 ^ -1);       # error: zero raised to a negative power: the exponent of '^' is -1
```
```buchar
var z: int = 0;
var n: int = 1 - 3;
print(z ^ n);   # runtime error: '^' raises zero to a negative power
```

### Linear algebra

```buchar
var v: vector[float, 3] = [1., 2., 3.];
var w: vector[float, 3] = [4., 5., 6.];
var a: matrix[float, 2, 3] = [1., 2., 3., 4., 5., 6.];
var b: matrix[float, 3, 2] = [1., 0., 0., 1., 1., 1.];

let inner := v * w;                       # 32 — two vectors give a scalar
var mv: vector[float, 2] = a * v;         # [14, 32]
var vm: vector[float, 2] = v * b;         # [4, 5]
var mm: matrix[float, 2, 2] = a * b;      # [4, 5, 10, 11]
var scaled: vector[float, 3] = 2. * v;    # [2, 4, 6]
var halved: vector[float, 3] = v / 2.;    # [0.5, 1, 1.5]
var summed: vector[float, 3] = v + w;     # [5, 7, 9]
var diffed: vector[float, 3] = w - v;     # [3, 3, 3]
```

`*` contracts the last axis of the left operand with the first axis of the
right, which covers the inner product, both matrix-vector products, and the
matrix product; a scalar operand scales instead. `+` and `-` are elementwise.

`+`, `-` and scaling by a scalar work at any rank, so a `dynarray` with three or
more axes takes them:

```buchar
var g: dynarray[int, 2, 2, 2] = [1, 2, 3, 4, 5, 6, 7, 8];
var h: dynarray[int, 2, 2, 2] = [1, 1, 1, 1, 1, 1, 1, 1];
g += h;
print(g[1, 1, 1]);         # 9
g *= 2;
print(g[1, 1, 1]);         # 18
```

`*` and `/` between two collections are defined over rank 1 and rank 2 only:

```buchar
let bad1 := a * b;   # error: '*' between two collections is defined over rank 1 and rank 2
```

Integer, real, and complex elements mix by widening to the broadest input
domain. Complex vector contraction is Hermitian: it conjugates the left
operand. `dot` and rank-1 `*` therefore agree.

```buchar
var z: vector[complex, 2] = [complex(1., 1.), 2];
var w: vector[complex, 2] = [3, complex(4., -1.)];
print(dot(z, w));                 # 11-5i
print(z * w);                     # 11-5i

var integers: matrix[int, 2, 2] = [1, 2, 3, 4];
var mixed: vector[complex, 2] = integers * z;
print(mixed[0]);                  # 5+1i
print(mixed[1]);                  # 11+3i
```

`><` is the outer product of two vectors. It has multiplicative precedence and
is left associative:

```buchar
var dyad: matrix[float, 3, 3] = v >< w;   # [4, 5, 6, 8, 10, 12, 12, 15, 18]
print(dyad[1, 2]);                        # 12
var chain: vector[float, 3] = v >< w * v; # (v >< w) * v
print(chain[0]);                          # 32
print(chain[2]);                          # 96
```

```buchar
var q: matrix[float, 2, 2] = a / b;    # error: '/' between two collections is not defined
```
```buchar
var p: matrix[float, 2, 2] = a ^ 2;    # error: matrix power is not supported
```
```buchar
var o: matrix[float, 3, 3] = v >< a;   # error: '><' is the outer product of two vectors
```
```buchar
var c: vector[float, 3] = b * v;       # error: cannot multiply: the contracted axis is 2 on the left but 3 on the right
```
```buchar
var s: vector[float, 3] = v + mv;      # error: cannot add/subtract: axis 0 has extent 3 on the left and 2 on the right
```

Dimensions propagate through the ordinary quantity algebra: an outer product's
element dimension is the product of its operands', exactly as for `*`.

```buchar
basedim SI = meter kilogram second;
dim force = kilogram * meter / second^2;
dim work = kilogram * meter^2 / second^2;

using SI:
    var d: vector[meter, 2] = [3., 4.];
    var f: vector[force, 2] = [10., 20.];
    let effort: work = d * f;                # 110 [work]
    var couple: matrix[work, 2, 2] = d >< f;
    print(couple[0, 1]);                     # 60 [work]
::
```

A sparse matrix carries `+`, `-` and `*`; a sparse pair stays sparse, and a
sparse matrix times a dense vector is dense. Storage classes are never mixed:

```buchar
var k: sparsearray[float, 3, 3];
k.add(0, 0, 2.); k.add(1, 1, 3.); k.add(2, 2, 4.);
let s: sparsematrix[float, 3, 3] = sparsematrix[float, 3, 3](k);
let t: sparsematrix[float, 3, 3] = sparsematrix[float, 3, 3](k);
var u: vector[float, 3] = [1., 1., 1.];
var m: matrix[float, 3, 3] = [1., 0., 0., 0., 1., 0., 0., 0., 1.];

let total: sparsematrix[float, 3, 3] = s + t;
print(total[0, 0]);                       # 4
let joined: sparsematrix[float, 3, 3] = s * t;
print(joined[1, 1]);                      # 9
let bigger: sparsematrix[float, 3, 3] = 2. * s;
print(bigger[2, 2]);                      # 8
var y: vector[float, 3] = s * u;
print(y[1]);                              # 3
```
```buchar
var mixed: matrix[float, 3, 3] = s + m;   # error: cannot combine sparse and dense storage directly
```

Sparse kernels use the same widening and fixed-result rule. A mixed operation
does not rewrite either input collection; it creates a result whose element
domain is the joined domain.

```buchar
var build: sparsearray[int, 2, 2];
build.add(0, 0, 2);
build.add(1, 1, 3);
let s: sparsematrix[int, 2, 2] = sparsematrix[int, 2, 2](build);
var z: vector[complex, 2] = [complex(1., 1.), 2];
var y: vector[complex, 2] = s * z;
print(y[0]);                              # 2+2i
print(y[1]);                              # 6+0i
```

### Unary and boolean

```buchar
let positive := +x;
let negative := -x;
let inverse := not flag;
let both := left and right;
let either := left or right;
```
```buchar
let s: string = "ab";
let k: int = 2;
if k < s.len and s[k] == 'x':          # s[k] is not read: k < s.len is false
    print("never");
::
```

- On `bool`, `and`, `or` and `nand` evaluate the right operand only when the
  left one leaves the answer open.

### Comparison

```buchar
let eq := a == b; let ne := a != b;
let lt := a < b;  let le := a <= b;
let gt := a > b;  let ge := a >= b;
```

Strings compare for equality only; a `char` is ordered:

```buchar
let a: string = "apple";
let b: string = "banana";
print(a == b, a != b);          # false true - strings compare for equality only
print(a[0] < b[0]);             # true - a char is ordered, so compare byte by byte
```
```buchar
let a: string = "apple";
let b: string = "banana";
print(a < b);                   # error: no operator '<' between 'string' and 'string'
```

### Bitwise words and shifts

```buchar
var flags: int = 12;
print(flags and 10, flags or 3, flags xor 5, not flags);  # 8 15 9 -13
print(flags nand 4, true xor false, true nand true);      # -5 true false
var bits: uint8 = 200;
print(not bits, bits shl 1);                              # 55 144
print(1 shl 10, 1 << 10, 1024 shr 3, 1024 >> 3);          # 1024 1024 128 128
print(-8 shr 1, -7 shr 1, -7 // 2);                       # -4 -4 -3
var n: int = 64;
print(1 shl n, -1 shr n);                                 # 0 -1
var x: int = 5;
print(x > 0 and x < 10, not x > 10);                      # true true
print((x and 1) == 1, 1 shl x + 1);                       # true 64
```

- `and`, `or`, `xor`, `nand`, `not` are logical on `bool`, bitwise on integers;
  integer operands are both evaluated, and an integer never mixes with a `bool`.
- `shr` keeps a signed value's sign and shifts zeros into an unsigned one. A
  count of 64 or more gives 0, or -1 for a negative value shifted right.
- Loosest to tightest: `or`, `xor`, `and` `nand`, `not`, comparisons, `is`,
  `shl` `shr`, `+ -`, `* / // % ><`, `^`.

```buchar
let alternatives := x == 1 or 2;  # error: no operator 'or' between 'bool' and 'int'
```
```buchar
let shifted := 1.5 shl 1;         # error: no operator 'shl' between 'float' and 'int'
```
```buchar
let negative := x shl -1;         # error: negative shift count: the count of 'shl' is -1
```
```buchar
print(1 shl count);               # runtime error: 'shl' shift count is negative
```

### Assignment and augmented assignment

```buchar
x = value;
x += 5; x -= 3; x *= 2; x /= 4; x %= 3;
```

`a op= b` means `a = a op b`, so an augmented assignment is accepted exactly
where its binary spelling is and refused exactly where that is refused. `s += t`
concatenates two strings, and `s -= t` is refused because `s - t` is. It carries
no conversion of its own: `i += 2.5` on an `int` is refused for the same reason
`i = i + 2.5` is, while `n += 2` on an `int8` is accepted because `n + 2` is
itself an `int8` operation. The target may be a variable, an element, or a field.

### Calls, members, and subscripts

```buchar
let value := function_name(arg1, arg2);
record_value.field = value;
array_value[i] = value;
matrix[i, j] = value;
```

## Keywords

Declarations/modules: `let`, `var`, `expr`, `derive`, `def`, `type`, `module`,
`import`, `initialization`, `finalization`.

Control: `if`, `else`, `while`, `for`, `at`, `where`, `in`, `match`, `case`,
`with`, `return`, `break`, `continue`.

Types/literals: `int`, `int8`, `int16`, `int32`, `int64`, `uint8`, `uint16`,
`uint32`, `uint64`, `float`, `complex`, `bool`, `str`, `string`, `void`,
`record`, `tuple`,
`enum`, `array`, `dynarray`, `view`, `ref`, `list`, `set`, `quantity`, `true`,
`false`.

Parameter modes: `ref` (by-reference alias), `own` (independent callee-local
copy). A parameter with neither is an immutable, non-escaping borrow.

Dimensions/rules: `basedim`, `dim`, `unit`, `prefix`, `using`, `rules`, `rule`,
`rebase`, `show`.

Operators: `and`, `nand`, `or`, `xor`, `not`, `shl`, `shr`.

## Built-ins

### Output and input

```buchar
print(42);
print("value", 42, true);
write("no line end yet");
flush();
let line: string = input();
let named: string = input("name: ");
```

`print` writes integers, `float`, `bool`, strings, `char`, enumerations (as
their ordinal), quantities, `complex` and `variant`, separated by one space and
followed by a newline. A tuple, record, array, collection, view or function
value has no printed form; print its parts.

```buchar
let pair := (3, 4);
var xs: list[int] = [10, 20, 30];

let (left, right) := pair;
print(left, right);                     # 3 4
for x in xs:
    print(x);                           # 10, then 20, then 30
::
```
```buchar
let pair := (3, 4);
print(pair);          # error: 'print' cannot print a value of type 'tuple[int, int]'
```

`write` takes what `print` takes and leaves the line open. Output reaches a pipe
or a file only when its buffer fills or the program ends; `flush()` sends it now.

```buchar
write("x =", 42);
write(",", 2.5, true);
print(" end");                          # x = 42, 2.5 true end
for i in range(3):
    write(str(i) + " ");
    flush();                            # sent now, even through a pipe
::
print("|");                             # 0 1 2 |
write("done");
print();                                # ends the open line: done
print();                                # an empty line
```

### Conversions

```buchar
let i: int = int(3.7);
let truth: int = int(true);       # 1
let f: float = float(3);
let s: string = str(42);
let word: string = str(false);    # false
let b: bool = bool(1);
```

`int(s)` and `float(s)` read the whole string as one number, with surrounding
spaces allowed. Any other text stops the program, and so does the empty string
`input()` returns past the end of input.

```buchar
print(int("42"), int(" -17 "), float("2.5"), float("-1e3"));   # 42 -17 2.5 -1000
```
```buchar
print(int("12abc"));   # runtime error: "12abc" is not an integer
```

### Numeric and mathematical

```buchar
let a := abs(-5);
let exact: int = min(2, 3);       # 2
let mixed: float = max(2, 3.5);   # 3.5
let rounded := round(3.7);
let down := floor(3.7);
let up := ceil(3.2);
let root := sqrt(9);              # integer arguments widen to float
let trig := sin(pi) + cos(0.0) + tan(0.0);
let inverse: float = asin(0.5) + acos(0.5) + atan(1.0);
let logs := exp(1.0) + ln(e) + log2(8.0) + log10(100.0);   # 3. and 2. of those
let safe := expm1(1.e-13) + log1p(1.e-13);

# atan2(y, x) answers over the full circle, -pi to pi, and takes exactly two
# arguments. atan(y / x) cannot: the division discards the signs that choose
# the quadrant, so these two differ while atan of their ratio does not.
let second := atan2(1.0, -1.0);   # 2.35619
let fourth := atan2(-1.0, 1.0);   # -0.785398
let ratio  := atan(1.0 / -1.0);   # -0.785398, for both
```

`min` and `max` take exactly two numeric arguments. Two `int` arguments produce
an exact `int`; if either argument is a `float`, the result is a `float`.

`pi` and `e` are values, not callable functions. `expm1(x)` is `exp(x) - 1` and
`log1p(x)` is `ln(1 + x)`, computed without forming the difference or sum that
would cost the answer its digits near zero; `@simplify` rewrites into them.
`log2` and `log10` are one step each, not a quotient of two logarithms.

### Clocks

```buchar
let started: float = now();      # seconds, never runs backwards
let spun: int = cycles();        # processor cycles, uncalibrated
let stamp: int = unix_ms();      # milliseconds since 1970-01-01 UTC
```

```buchar
var t0: float = now();
var c0: int = cycles();
var total: float = 0.;
for i in range(100000):
    total = total + float(i);
::
print(now() - t0 >= 0.);            # true
print(cycles() > c0);               # true
print(unix_ms() > 1700000000000);   # true
print(total > 0.);                  # true — see the note below
```

`now()` has no specified zero point: a difference is meaningful, the value alone
is not. `cycles()` is not time — a cycle is not a fixed duration on a machine
whose clock rate varies. `unix_ms()` is the calendar, and the only one of the
three that can jump, because setting the machine's clock moves it either way.

All three take no arguments; passing one is an error.

```buchar
print(now(1));   # error: 'now' expects no arguments, got 1
```

Two `now()` calls around a computation nobody uses may measure nothing, because
the computation itself can be removed. Print the result, as above, and it stays.

### Command-line arguments

```buchar
# started as:  program.exe alpha "two words"
print(argc());              # 2
print(argv(1));             # alpha
print(argv(2));             # two words
print(len(argv(0)) > 0);    # true
print(argv(3) == "");       # true
```

`argc()` is the number of arguments after the program name. `argv(i)` returns
argument `i` as a `string`: `1` to `argc()` are the arguments, `0` is the
program's own path, and any other index gives an empty string. Quotes group
words into one argument, and non-ASCII text arrives as UTF-8.

```buchar
var i: int = 1;
while i <= argc():
    print(argv(i));
    i = i + 1;
::
```

`argc` takes no arguments and `argv` takes one `int`; anything else is an error.

```buchar
print(argc(1));    # error: 'argc' expects no arguments, got 1
```
```buchar
print(argv(1.));   # error: 'argv' requires an 'int' index, got 'float'
```

### Vector and matrix functions

```buchar
var v: vector[float, 3] = [1., 2., 3.];
var w: vector[float, 3] = [4., 5., 6.];
var a: matrix[float, 2, 3] = [1., 2., 3., 4., 5., 6.];

let d := dot(v, w);                         # 32 — the same value as v * w
let n := norm(v);                           # 3.74166
var o: matrix[float, 3, 3] = outer(v, w);   # the same matrix as v >< w
var h: vector[float, 3] = hadamard(v, w);   # [4, 10, 18] — elementwise
var t: matrix[float, 3, 2] = transpose(a);  # [1, 4, 2, 5, 3, 6]
var ah: matrix[float, 3, 2] = adjoint(a);   # same as transpose for real elements
axpy(10., v, ref w);                        # w = w + 10. * v, in place
print(w[0]);                                # 14

var work: vector[float, 3];
scale_into(2., v, ref work);                 # work is [2, 4, 6]
divide_into(v, 2., ref work);                # work is [0.5, 1, 1.5]
hadamard_into(v, w, ref work);               # writes elementwise product
axpby_into(v, 2., w, ref work);              # work = v + 2.*w, in one pass
```

For complex matrices, `transpose` only swaps axes and never changes values.
`adjoint` is the separate conjugate transpose. The outer product is plain
bilinear, while `dot` is Hermitian.

```buchar
var a: matrix[complex, 2, 2] = [complex(1., 2.), 3,
                                4, complex(5., -6.)];
var t: matrix[complex, 2, 2] = transpose(a);
var h: matrix[complex, 2, 2] = adjoint(a);
print(t[0, 0]);                    # 1+2i
print(h[0, 0]);                    # 1-2i
print(t[0, 1]);                    # 4+0i
print(h[0, 1]);                    # 4-0i
```

`axpby_into(x, s, y, ref d)` writes `d = x + s*y` in a single pass, which is
what `copy_into` followed by `axpy`, or `scale_into` followed by `axpy`, spelled
in two:

```buchar
var r: vector[float, 3] = [10., 10., 10.];
var p: vector[float, 3] = [1., 2., 3.];
var out: vector[float, 3];
axpby_into(r, -1., p, ref out);              # out = r - p, so [9, 8, 7]
print(out[2]);                               # 7

axpby_into(p, 2., out, ref out);             # the destination may be an operand
print(out[0]);                               # 19
```

`sum`, `minimum` and `maximum` reduce a whole vector to one element, beside
`dot` and `norm`:

```buchar
var z: vector[float, 5] = [3., 1., 4., 1., 5.];
print(sum(z));                               # 14
print(minimum(z));                           # 1
print(maximum(z));                           # 5

var counts: vector[int, 3] = [7, -2, 5];
print(sum(counts));                          # 10 - an int, and it wraps as + does
```

`divide_into` divides; it is not `scale_into` with a reciprocal. `x * (1/s)` and
`x / s` differ in the last bits, so reach for the one that says what you mean:

```buchar
var q: vector[int, 3] = [7, 8, 9];
var r: vector[int, 3];
divide_into(q, 2, ref r);                    # 3 4 4 — truncating, like 7 / 2
print(r[0]);                                 # 3
```

Setting and copying are separate functions, and they differ in what the first
argument is:

```buchar
var work: vector[float, 3];

fill_into(0., ref work);                     # a NUMBER, written to every element
print(work[1]);                              # 0
fill_into(1.5, ref work);                    # every element becomes 1.5
print(work[0]);                              # 1.5

copy_into(v, ref work);                      # a VECTOR, copied element by element
print(work[2]);                              # 3

var counts: vector[int, 4];
fill_into(7, ref counts);                    # the element type decides the value
print(counts[3]);                            # 7
```

```buchar
var source: vector[float, 3] = [1., 2., 3.];
var target: vector[float, 3];
```
```buchar
fill_into(source, ref target);   # error: 'fill_into' broadcasts one scalar value
```
```buchar
copy_into(2.5, ref target);      # error: 'copy_into' copies a vector
```

A rank-1 `view` goes wherever a `vector` goes, read or written, and nothing is
copied — a row or a column of a matrix is worked on where it lies:

```buchar
var m: matrix[float, 3, 4] = [1., 2., 3., 4., 5., 6., 7., 8., 9., 10., 11., 12.];
var u: vector[float, 4] = [1., 1., 1., 1.];
var c: vector[float, 3] = [1., 1., 1.];

var row: view[float, 4] = view[float, 1, ..](m);    # 5 6 7 8
var col: view[float, 3] = view[float, .., 2](m);    # 3 7 11

print(dot(u, row));                  # 26
print(dot(c, col));                  # 21
axpy(2., row, ref u);                # u = [11, 13, 15, 17]
print(u[3]);                         # 17
fill_into(0., ref col);              # writes through to m
print(m[1, 2]);                      # 0
```

- Vector functions take dense vectors or rank-1 views. `transpose` and
  `adjoint` also accept a sparse matrix and return a sparse matrix.
- A rank-1 `view` is a vector argument everywhere, including the `ref`
  destination; a rank-2 one is not, and the operators (`*`, `+`, `-`, `><`)
  take collections rather than views.
- `norm(v)` is `float`, or the element's own dimension for a dimensioned vector.
  `norm` of a single number or quantity is its `abs`.
- `dot`, `outer` and `hadamard` need two vectors; `transpose` and `adjoint`
  need a matrix.
- `scale_into`, `divide_into`, `hadamard_into`, `spmv_into`, `copy_into`,
  `axpby_into` and `axpy` reuse the destination named by their explicit `ref`
  argument.
- `axpby_into(x, s, y, ref d)` is `d = x + s*y`; `d` may be `y`, which is how an
  in-place update is spelled. Both operands and the destination must be one
  length, and `s * y` must have `x`'s dimension.
- `sum`, `minimum` and `maximum` answer the element's own type - a sum of `int`
  is an `int`, a minimum of `vector[meter]` is a `meter` - and none of them
  widens. `sum` of an empty vector is `0`; `minimum` and `maximum` of one is a
  runtime error, having no answer to give.
- A `nan` anywhere makes `sum`, `minimum`, `maximum`, `min(a, b)` and
  `max(a, b)` all answer `nan`.
- `scale_into(s, v, ref d)` takes the scalar first and `divide_into(v, s, ref d)`
  the vector, each in the order the operation reads: `d = s * v` and `d = v / s`.
  `divide_into` follows `/` exactly — truncating for `int`, IEEE for `float`.
- `fill_into(value, ref d)` takes one number; `copy_into(source, ref d)` takes a
  vector. Each rejects the other's first argument.
- `fill_into` is the one that needs no source, so its length is the
  destination's own and it stays correct after `d.resize(n)`. Every other
  destination function requires the lengths to match.
- Setting and copying are not arithmetic: `fill_into(0., ref d)` clears `d`
  whatever it held, where multiplying by zero would leave a `nan` or an
  infinity in place.

### Swapping two collections

`swap(ref a, ref b)` exchanges two collection variables without touching a
single element - what moves is the handle, so the cost is the same whether the
collections hold three values or three million:

```buchar
var a: vector[float, 3] = [1., 2., 3.];
var b: vector[float, 3] = [10., 20., 30.];
swap(ref a, ref b);
print(a[0]);                                 # 10
print(b[2]);                                 # 3

var first: list[string] = ["ada", "grace"];
var second: list[string] = ["alan"];
swap(ref first, ref second);
print(first[0]);                             # alan
print(second.len);                           # 2
```

- Both arguments are `ref`, because both variables are rewritten.
- The two must be the same type: same kind, same element, same rank. Their
  lengths need not match, since a swap writes no element.
- Works on every owning collection - `string`, `vector`, `matrix`, `dynarray`,
  `list`, `set`, `sparsearray`, `sparsematrix`. A `view` borrows rather than
  owns and is rejected; so is a value type such as a number, a record or an
  `array`, which would be copied rather than exchanged.
- A three-way rotation is two swaps, and the vector left holding the displaced
  value is only safe to reuse once it has been written whole again.

### Sparse iterative solvers

```buchar
import math.sparse;

var solution: vector[float, 3];
let options: solver_options = solver_options(
    max_iterations=100, tolerance=1.e-10, restart=20);
let status: numerical_status =
    linsolve_cg(a, b, ref solution, options);
print(status == ns_success);                 # true
```

- `linsolve_cg`, `linsolve_pcg` — symmetric positive definite; PCG preconditions
  with the Jacobi diagonal.
- `linsolve_minres` — symmetric indefinite.
- `linsolve_bicgstab`, `linsolve_gmres`, `linsolve_tfqmr` — general nonsymmetric.
- `linsolve_jacobi` — the diagonal iteration; a zero diagonal is `ns_singular`.
- `linsolve` selects CG.
- Every solver overwrites the caller-owned solution from a zero initial guess and
  reports through `numerical_status`, which must be used:

```buchar
let ignored := jacobi_precondition(a, ref inverse);   # discarded deliberately
jacobi_precondition(a, ref inverse);   # error: the numerical_status must be used
```

```buchar
print(linsolve(a, b, ref solution, options) == ns_success);         # true
print(linsolve_jacobi(a, b, ref solution, options) == ns_success);  # true

var inverse_diagonal: vector[float, 3];
print(jacobi_precondition(a, ref inverse_diagonal) == ns_success);  # true
```

A preconditioned method takes the factor as an argument, so one factorisation
serves many right-hand sides:

```buchar
import math.sparse;

var factor: sparsematrix[float, 3, 3] = a;
print(ord(sparse_status_from_native(ic0_into(a, ref factor)).status));  # 0
let converged: numerical_status =
    linsolve_iccg(a, factor, b, ref solution, options);
print(converged == ns_success);              # true

# linsolve_fgmres preconditions with a short inner solve rather than one
# application of the factor, so its preconditioner varies from step to step.
print(linsolve_fgmres(a, factor, b, ref solution, options) == ns_success);
```

`linsolve_iccg` and `linsolve_icminres` take an IC(0) factor from `ic0_into`,
which exists only for a symmetric positive-definite matrix.
`linsolve_ilubicgstab`, `linsolve_pgmres`, and `linsolve_fgmres` take an ILU(0)
factor from `ilu0_into` and accept a general matrix. A factor whose shape
differs from the matrix it approximates is `ns_invalid_input`.

`linsolve_lsqr` and `linsolve_lsmr` accept a rectangular matrix: the right-hand
side has one entry per row, the solution one per column. When no solution makes
the residual zero, they minimise it.

```buchar
import math.sparse;

var build: sparsearray[float, 4, 2];
build.add(0, 0, 1.); build.add(1, 0, 1.); build.add(1, 1, 1.);
build.add(2, 1, 1.); build.add(3, 0, 1.); build.add(3, 1, 2.);
let m: sparsematrix[float, 4, 2] = sparsematrix[float, 4, 2](build);
var rhs: vector[float, 4] = [1., 0., 1., 0.];
var fit: vector[float, 2];
print(linsolve_lsqr(m, rhs, ref fit, options) == ns_success);  # true
# No x solves these four equations exactly, so the residual stays non-zero.
print(norm(rhs - m * fit) > 0.1);            # true
```

### String operations

```buchar
let n := len(text);
let joined: string = concat(text, "-x");
let part: string = copy(text, 2, 3);
let at_index := pos("ph", text);
insert("!", ref mutable_text, 3);
delete(ref mutable_text, 2, 2);
```
```buchar
insert("x", text, 1);       # error: 'insert' writes its target and requires 'ref'
```

String/numeric concatenation is accepted with dynamic and fixed strings.

A string is a value. `insert` and `delete` change only the variable they name;
a copy made earlier by assignment, or kept in a collection, keeps its text.

```buchar
var text: string = "cat";
var saved: string = text;
var names: list[string] = [];
names.append(text);
insert("s", ref text, 4);
delete(ref text, 1, 1);
print(text, saved, names[0]);    # ats cat cat
```

### String slicing and byte indexing

A string is a sequence of bytes. `string[a..b](s)` copies the bytes from index
`a` to index `b`, both included, into a new `string`; `s[i]` reads one byte as
a `char`. Indices start at 0 and the bounds may be computed at run time.

```buchar
let s: string = "hello world";
print(string[0..4](s));         # hello
print(string[6..](s));          # world — an omitted upper bound is s.len - 1
print(string[..4](s));          # hello — an omitted lower bound is 0
print(string[..](s));           # hello world
print(string[3..2](s).len);     # 0 — an inverted range is empty
print(string[s.len..](s).len);  # 0 — so is the suffix after the last byte
print(s[0], s[s.len - 1]);      # h d — one byte each, as a char

var fixed: string[16] = "abcdef";
let tail: string = string[2..](fixed);   # a fixed-capacity source gives a string
print(tail);                    # cdef

for i in range(0, 3):
    print(string[i..i + 1](s)); # he, el, ll — one per line
::
```

A bound outside the string stops the program: `from` must be between 0 and
`s.len`, and `to` between -1 and `s.len - 1`.

```buchar
print(string[5..100](s));   # stops: runtime error: string slice [5..100] out of range for a string of length 11
```
```buchar
print(s[11]);               # stops: runtime error: string index 11 out of range for a string of length 11
```
```buchar
let bad := string[3](s);    # error: a string slice needs a range 'a..b', 'a..', '..b' or '..'
```

### Array and dynamic-array members

```buchar
var data: dynarray[int, 2, 3] = [1, 2, 3, 4, 5, 6];
var fixed: array[int, 4] = [10, 20, 30, 40];

print(data.rank);              # 2
print(data.dimensions(0));     # 2
data.resize(3, 4);
print(fixed.rank);             # 1 — the same members read a static array
print(fixed.dimensions(0));    # 4
```

### List members

```buchar
var items: list[int] = list[int](10, 20, 30);
var other: list[int] = list[int](40, 50);

items.append(value);
items.insert(index, value);
items.remove(value);
let last := items.pop();
let picked := items.pop(index);
items.extend(other);
items.reverse();
items.clear();
print(items.len);
print(items.capacity);
```

### Set members

```buchar
var values: set[int] = set[int]();

values.add(item);
values.remove(item);
print(values.contains(item));
print(values.len);
```

### Assoc members

```buchar
var values: assoc[int, string];

values.insert(key, value);
let inserted: bool = values.put(key, value);
values[key] = value;
values.remove(key);
print(values[key]);
print(values.contains(key));
print(values.len);
values.clear();
```

## Dimensions and units

### Base dimensions and derived dimensions

```buchar
basedim SI = meter kilogram second;
dim velocity = meter / second;
dim force = kilogram * meter / second^2;
```

### Prefix and unit

```buchar
prefix kilo = 1e3;
prefix milli = 1e-3;
unit kilometer = kilo * meter;
unit gram = milli * kilogram;
```

### Using scope and source unit

```buchar
using SI:
    var distance: meter = 5.0 in kilometer;
    print(distance);
::
```
```buchar
let d: length = 2.5;            # error: 'd' is a quantity, and a quantity is defined only inside a 'using <system>:' block
```

A `def` signature may name quantities; a `def` body binds one inside `using`:

```buchar
def twice(x: length) -> length:
    return 2. * x;
::

def work(f: quantity[kilogram*meter/second^2], s: length) -> quantity[kilogram*meter^2/second^2]:
    using SI:
        let w := f * s;
        return w;
    ::
::

def ratio(a: length, b: length) -> float:
    return float(a / b);
::
```

A `def` is declared only at the top level, never inside `using`:

```buchar
using SI:
    let d: length = 2.5;
    def twice(x: length) -> length:     # error: a 'def' cannot be declared inside a 'using' block; declare 'twice' at the top level
        return 2. * x;
    ::
    print(twice(d));
::
```

A source unit belongs to a declaration; an assignment or a comparison takes a
quantity declared with one:

```buchar
import physics.units.si_units;

using SI:
    var d: meter = 3.;
    d = 2. in kilometer;            # error: Unexpected token. Expected '::', got 'in'.
    print(d);
::
```
```buchar
import physics.units.si_units;

using SI:
    var d: meter = 3.;
    let step: meter = 2. in kilometer;  # the source unit sits on a declaration
    d = step;
    let limit: meter = 0.5 in kilometer;
    if d > limit:
        print(d, "is over", limit);     # 2000 [meter] is over 500 [meter]
    ::
::
```

### Dimensions in mathematical functions

```buchar
basedim SI = meter kilogram second;
dim length = meter;
dim time   = second;

using SI:
    let tau: time   = 2.;
    let t:   time   = 1.;
    let dy:  length = 3.;
    let dx:  length = -4.;
    let area: meter^2 = 16.;

    # sin cos tan asin acos atan exp ln log2 log10 expm1 log1p: the argument
    # must be dimensionless. A ratio of like quantities already is - it stays a
    # quantity, carrying an empty dimension - so it needs no cast.
    print(exp(t / tau));           # 1.64872

    # atan2 instead requires its two arguments to AGREE, because only y / x has
    # to cancel; the angle it returns carries no dimension either way. min and
    # max require the same agreement and keep the dimension they were given:
    # of two lengths, a length. A plain number is dimensionless, so it agrees
    # with a ratio of like quantities, and the answer keeps the ratio's type.
    print(atan2(dy, dx));          # 2.49809
    print(min(dy, dx));            # -4 [meter]
    print(max(t / tau, 1.));       # 1 [dimensionless]

    # sqrt takes a dimensioned argument and halves its exponents.
    print(sqrt(area));             # 4 [meter]

    # abs and norm keep the dimension; abs2, the squared magnitude, squares it.
    print(abs(dx));                # 4 [meter]
    print(norm(dx));               # 4 [meter]
    print(abs2(dx));               # 16 [meter^2]
::
```
```buchar
    print(exp(t));                 # error: argument to 'exp' must be dimensionless
```
```buchar
    print(atan2(dy, t));           # error: arguments to 'atan2' must have the same dimension
```
```buchar
    print(min(dy, t));             # error: arguments to 'min' must have the same dimension
```
```buchar
basedim SI = meter kilogram second;
dim time = second;

# An `expr` body follows the same rules, under the dimension of each argument.
expr root(x)       = sqrt(x);
expr root_cubed(x) = x^(3/2);
expr growth(x, y)  = exp(x / y);
expr energy(k, x)  = (1/2)*k*x^2;    # 1/2 is the fraction one half

using SI:
    let area: meter^2 = 16.;
    let tau:  time    = 2.;
    let t:    time    = 1.;
    print(root(area));             # 4 [meter]
    print(root_cubed(area));       # 64 [meter^3]
    print(growth(t, tau));         # 1.64872
    print(energy(2., 3.));         # 9
::
```
```buchar
    print(growth(t));              # error: argument to 'exp' must be dimensionless
```

### Quantity metadata and views

```buchar
print(distance.dim);
print(distance.unit);
print(distance.baseunit);
print(distance.basemag);
print(distance.mag[kilometer]);
print(distance.view[meter]);
```

### Conversion rules

```buchar
rules SI -> CGS:
    rule centimeter = 1/100 * SI.meter;
    rule gram = 1/1000 * SI.kilogram;
    rule second = SI.second;
::
```

### Rebase and show

```buchar
using SI:
    rebase CGS:
        print(distance);
    ::
    show CGS:
        print(distance);
    ::
::
```

## Modules

### Import

```buchar
import mathutil;               # direct exports are unqualified
print(scale(4));

import constants as c;         # aliased exports are qualified-only
print(c.answer);             # 42

# Alias/value and duplicate-alias collisions are compile errors.
```

```buchar
import physics.units.si_units;   # physics/units/si_units.bu: beside this file, else under each BUCLE_MODULE_PATH root, else in the standard library
import math.sparse as sp;        # math/sparse.bu, qualified through sp

import alpha.shapes;             # alpha/shapes.bu
```
```buchar
import math.nosuch;              # error: module not found: math.nosuch
```
```buchar
import beta.shapes;              # error: same file name as module 'alpha.shapes'
```

### Module and exported declaration

```buchar
module mathutil;
var log: file = open("run.log", "write");  # opened at init, released at final
var _spare: file;                          # never opened; reads as io_invalid
def scale(x: int) -> int:
    return x * 4;
::
def _private_helper(x: int) -> int:
    return x + 1;
::
```

```buchar
module physics.units.si_units;   # in physics/units/si_units.bu; a different path is a compile error
```

A module declares the path it is imported by. Leading-underscore declarations
are private. Composite globals, parameters, and return values are supported for
arrays, tuples, records, strings, lists, sets, dynarrays, and resource handles.

```buchar
import tally;       # tally.bu: var count: int = 0;  let limit: int = 10;
import tally as t;
count += 1;         # an imported 'var' is writable
t.count += 1;       # the same storage: count is now 2
limit = 5;          # error: assignment to immutable binding 'limit'
```

An imported `var` accepts every write its module can make; an imported `let`
accepts none.

### Module lifecycle

```buchar
module greeter;
initialization:
    print(100);
::
finalization:
    print(200);
::
```

## Symbolic syntax

```buchar
expr dl(l)   = l - L0;          # formals are bare untyped names
expr sq(x)   = x*x;             # meter^2 for a meter, second^2 for a second
expr f(x)    = x + 1.;          # dimensions are not required
expr k       = 3.;              # formal list optional: a symbolic constant

using SI:
    let L0: meter  = 5.;
    let L: meter   = 5.2;
    var dln: meter = dl(L);     # 0.2 [meter]
::
print(f(0.5));                  # 1.5
```
```buchar
expr bad(l): meter = l - L0;    # error: no result annotation
```
```buchar
expr bad(l: meter) = l - L0;    # error: no formal annotation
```
```buchar
let typed: expr = dl;           # error: `expr` is not a type
```

- The dimension is inferred from the body under the actual arguments.
- It is checked where the result is used, and nowhere else.
- A symbolic call goes anywhere an expression goes.
- Differentiating `b^e` needs a numeric constant `e`.

### `derive` — a replayable recipe

```buchar
derive Grad(U, x) -> (slope):
    expr slope = @d[wrt = x](U);
    @log("slope = " + @text(slope)); # slope = m * v
::

expr dEdv(m, v) = Grad(0.5 * m * v^2., v);
print(dEdv(2., 3.));            # 6

expr w(U, x) = Grad(U, x);      # accepted: the result is 0

derive Bad(U, x) -> (s):
    expr s = U;
::
```
```buchar
expr z(m, v) = Grad(m * v);     # error: 'Grad' expects 2 argument(s), got 1
```
```buchar
    let t := 1.;                # error: a derive body does not admit `let`
```
```buchar
    expr a = Loop(U, x);        # error: defined in terms of itself
```
```buchar
derive Legendre(U, x, y) -> (dual, potential):
    expr ev(s)     = y * s - U;     # a helper; only this recipe applies it
    expr dual      = @d[wrt = x](U);
    expr potential = ev(x);         # y * x - U
::

expr {pd(m, v), pot(m, v, p)} = Legendre(0.5 * m * v^2., v, p);
print(pot(2., 3., 6.));         # 9
print(pd(2., 3.));              # 6
```
```buchar
derive Legendre(U, x, y) -> (potential):
    expr h(zz)     = y * x - U + zz;
    expr potential = h;     # error: write 'h(...)' with 1 argument(s)
::
```

- `def` runs at run time; `derive` is replayed at compile time.
- Body binds `expr`; standalone `@log` and `@dimcheck` effects are also legal.
- A body `expr` with formals is a helper that only later body lines can apply.
- No `let`, `var`, `return`, or run-time statement is legal in the body.
- `->` names the exported bindings; `::` closes the declaration.
- Pass the expression, not a placeholder name: a bare name differentiates to zero.
- Take variables through `@d[wrt = x]`; `@d[x]` names the literal symbol `x`.

### Several outputs at once

```buchar
derive Legendre(U, x, y) -> (dual, primal, potential):
    expr dual      = @d[wrt = x](U);
    expr primal    = x;
    expr potential = y * x - U;
::

expr {pm(m, v), vv(v), ham(m, v, p)} = Legendre(0.5 * m * v^2., v, p);
print(pm(2., 3.));              # 6
print(vv(3.));                  # 3
print(ham(2., 3., 6.));         # 9
```
```buchar
expr {one(m, v)} = Legendre(m * v, v, p);   # error: names 1 target, produces 3
```
```buchar
derive Hamiltonian(L, v, p) -> (H, momentum):
    expr {pm, vv, Hp} = Legendre(L, v, p);
    expr H        = Hp;
    expr momentum = pm;
::

expr {ham(m, v, p), mom(m, v)} = Hamiltonian(0.5 * m * v^2., v, p);
print(ham(2., 3., 6.));         # 9
print(mom(2., 3.));             # 6
```

- Targets match outputs one for one, in order.
- Inside a `derive` body, a group binding unpacks another recipe into locals.
- Body targets take no formals; top-level targets must name them.
- A result may omit a target formal or capture a symbol outside its formals.

### `@select` — choosing while compiling

```buchar
expr two_way(a, b)   = @select(1. < 2., a, b);
expr n_way(a, b, c)  = @select(1. > 2., a, 2. == 2., b, c);
expr defaulted(a, b) = @select(1. == 2., a, b);
expr lazy(a)         = @select(1. == 1., a, {1., 2.});

print(two_way(10., 20.));       # 10
print(n_way(10., 20., 30.));    # 20
print(defaulted(10., 20.));     # 20
print(lazy(42.));               # 42
```
```buchar
expr no_d(a, b) = @select(1. == 2., a, 2. == 3., b);
                                # error: no condition held and there is no default
```
```buchar
expr bare(a, b) = @select(1., a, b);   # error: needs a comparison as its condition
```

```buchar
derive Legendre(U, x, y, convention) -> (potential):
    expr F_of_y    = U;
    expr potential = @select(convention == dual_minus_source,
                             y * x - F_of_y,
                             F_of_y - y * x);
::

expr mech(m, v, p)   = Legendre(0.5 * m * v^2., v, p, dual_minus_source);
expr thermo(m, v, p) = Legendre(0.5 * m * v^2., v, p, source_minus_dual);
print(mech(2., 3., 5.));        # 6
print(thermo(2., 3., 5.));      # -6
```

- Operands alternate condition and value; an odd count makes the last the default.
- Only the chosen branch is used, so an unchosen one may hold a listing.
- Compare with `==`, `!=`, `<`, `<=`, `>`, `>=`.
- `<` and friends need numbers; `==` and `!=` also compare plain names.
- `@table`, `@sum` and `@product` cover compile-time iteration — recipes need no loop.

### The one symbolic form

```text
@<name> [ '[' <params> ']' ] '(' <operands> ')'

<param> = <name> [ ('=' | ':') <expr> [ '..' <expr> ] ]
```

- Operand parentheses are mandatory: `@d[x](a) + b` differs from `@d[x](a + b)`.
- Bare name binds positionally, `=` binds a value, `:` binds a count.
- `..` makes the value a closed range.

### `@d` — differentiation

```buchar
basedim SI = meter kilogram second;
dim newton = kilogram * meter / second^2;
dim joule  = newton * meter;

using SI:
    let k: newton / meter = 10.;
    let x: meter = 4.;

    expr energy(xx) = k * xx * xx;               # 10*4*4 = 160
    expr force(xx)  = @simplify(@d[xx](energy)); # 2*k*xx =  80

    let e1: joule  = energy(x);
    let f1: newton = force(x);
    print(e1);                                   # 160 [joule]
    print(f1);                                   # 80 [newton]
::

expr g(x, y) = x^2. * y;
@text(@d[x:2](g));         # 2 * y
@text(@d[x, y](g));        # 2 * x
@text(@d[x:2, y:1](g));    # 2
@text(@d[x](sin(x)));      # cos(x)
@text(@d[x](exp(2.*x)));   # 2 * exp(2 * x)

expr a(x, y) = x + y;
@text(@d[x](a));           # 1     — reference: the whole operand
@text(a(p, q));            # p + q — application
```
```buchar
@text(a * 3.);             # error: a reference cannot stand as a plain symbol
```

- A reference leaves formals free; an application is arity-checked.
- Names resolve lexically. An operator's operand may name an `expr` declared
  below it; anywhere else, an `expr` must be declared before its use.

### `@simplify` and `@canonical`

```buchar
@simplify(xx + xx);              # 2 * xx
@simplify(xx * xx);              # xx^2
@simplify(xx + xx - xx);         # xx
@simplify((x + y) - (x + y));    # 0
@simplify(x * (y + 1.) - x * y); # x
@simplify((x + y)^2);            # (x + y) * (x + y)
@simplify(3. * (x + y));         # 3 * (x + y)

@simplify(sin(x)^2. + cos(x)^2.);          # 1
@simplify(a*sin(x)^2. + a*cos(x)^2. + b);  # a + b
@simplify(sin(2.*x)^2. + cos(x + x)^2.);   # 1
@simplify(sin(x)^2. + 2.*cos(x)^2.);       # sin(x)^2 + 2 * cos(x)^2

@simplify(1./0.);                # undefined
@simplify(1.0e308 * 1.0e308);    # undefined
@simplify(0. * (1./0.));         # undefined

@text(@canonical((x + y)^2));            # 2 * x * y + x^2 + y^2
@text(@canonical(x^2 + 2.*x*y + y^2));   # 2 * x * y + x^2 + y^2
```

- `@canonical` is the expanded normal form, so it is the equivalence test.
- `@simplify` ranks candidate spellings and returns the first.
- A result that is not a finite number is `undefined`: `@text` shows it, and
  compiling it is an error.

### `@simplify[goal = ...]`

```buchar
@simplify[goal = speed]((x + 1.) * (x - 1.));      # x * x - 1
@simplify[goal = accuracy]((x + 1.) * (x - 1.));   # (x - 1) * (x + 1)
@simplify[goal = structure]((x + 1.) * (x - 1.));  # x^2 - 1

@simplify(a*x^3. + b*x^2. + c*x + d);   # ((a * x + b) * x + c) * x + d
@simplify(1. / x^3.);                   # 1 / (x * x * x)
@simplify(x^0.5);                       # sqrt(x)

@simplify[goal = accuracy](1. - cos(x));             # 2 * sin(0.5*x) * sin(0.5*x)
@simplify[goal = accuracy](sqrt(x + 1.) - sqrt(x));  # 1 / (sqrt(x + 1) + sqrt(x))
@simplify(exp(x) - 1.);                              # expm1(x)
@simplify(ln(1. + x));                               # log1p(x)
```
```buchar
@simplify[goal = fastest](x + x);       # error: goal is speed, accuracy or structure
```

- `accuracy` is the default.
- `goal` ranks candidates; it does not select a rewrite set.
- `structure` is the only spelling returning an `^`-bearing form.

### `@text`

```buchar
expr energy(k, x) = (1/2)*k*x^2;
expr force(k, x)  = -@d[x](energy(k,x));

let force_text: string = @text[mode=plain](force(k, x));
print(force_text);                    # -k * x

@text(x + x);                         # x + x
@text(@simplify(x + x));              # 2 * x

using SI:
    expr force_si(xx) = @simplify(@d[xx](energy));
    @text[mode=plain](force_si(x));   # 2 * k * x
    @text[mode=units](force_si(x));   # 2 * k * x [newton]
::
```
```buchar
@text[mode="plain"](x + x);           # x + x
```
```buchar
@text[mode=units](2. + 2.);           # error: units needs a physical quantity
```

- Renders at compile time and compiles to a string literal.
- Applies no simplification of its own.
- Term order is deterministic, not the source spelling.
- `mode` defaults to `plain`; `units` appends one result-unit suffix.
- Labels: a named dim, else the coherent base formula, else `[dimensionless]`.

### `@latex`

```buchar
expr quotient(a, b, c) = -a / (b * c);
expr identity(x)       = x;

@latex(quotient(a, b, c));           # -\frac{a}{b \cdot c}
@latex((a + b)^2);                    # \left(a + b\right)^{2}
@latex(sin(x) + sqrt(x));             # \sin\left(x\right) + \sqrt{x}
@latex(identity(long_name));          # \mathit{long\_name}
@latex(x + x);                        # x + x
@latex(@simplify(x + x));             # 2 \cdot x
```

- Produces a LaTeX math fragment without `$` delimiters.
- Uses mathematical fractions, powers, products, functions, and delimiters.
- Preserves identifier spelling; `_` stays a literal underscore, not a subscript.
- Applies no simplification of its own.

### `@log`

```buchar
@log("starting");                       # starting
@log[tag="trace"]("differentiate");    # [trace] differentiate
@log[date, time]("stamped");            # [YYYY-MM-DD] [HH:MM:SS] stamped
@log(@text(@simplify(x + x)));           # 2 * x
@log[file="build.log", rewrite]("one"); # writes "one" to a new build.log
@log[file="build.log"]("two");          # appends "two" to build.log
```

```buchar
derive Trace(U) -> (out):
    @log[when=declaration]("Trace declared"); # Trace declared
    @log[when=both]("U = " + @text(U));       # U = U; later U = x

    expr out = @simplify(U + U);
    @log("out = " + @text(out));              # out = 2 * x
::

expr doubled(x) = Trace(x);
```

```buchar
@log[when=replay]("never");           # error: replay is only for a derive body
```
```buchar
let s: string = @log("x");            # error: @log has no result
```
```buchar
@log[type="trace"]("m");              # error: use tag="trace"
```
```buchar
@log(counter);                        # error: counter is not readable while compiling
```

- Outside `derive`, the default is `when=declaration`.
- Inside `derive`, the default is `when=replay`.
- `declaration` runs once; `replay` runs once per expansion; `both` does both.
- Legal only as a statement of its own.
- `rewrite` truncates on the site's first emission to a file; later emissions append.
- No form runs at run time.

### `@snapshot`, `@save`, `@load`

```buchar
expr energy(k, x) = (1/2)*k*x^2;

expr force(k, x) = @snapshot[file="force.buex"](-@d[x](energy(k, x)));
@save[file="energy.buex"](energy);

expr again(k, x)   = @load[file="force.buex"](k, x);   # same formals
expr renamed(a, b) = @load[file="force.buex"](a, b);   # renamed
expr applied(t)    = @load[file="force.buex"](2, t + 1);
@text(applied(t));                                     # -2 * (t + 1)
```
```buchar
@save[file="force.bu"](energy);       # error: the extension must be .buex
```
```buchar
@load[file="force.buex"](k);          # error: saved with two formals
```

A `.buex` file is ordinary BUCHAR source, read back by the real parser:

```buchar
module force;

let _buex_version: int = 1;
let _buex_key: string = "M(N-1,Sk,Sx)";

expr force(k, x) = -k * x;
```

- `@snapshot` keeps what it saves and belongs in a value slot.
- `@save` discards it and belongs in a statement slot.
- `@load`'s operands bind the saved formals positionally.
- `_buex_key` is checked on load, over the normal form.
- One save per path per compile.
- Free names that are not formals re-bind lexically at the load site.
- `name="..."` overrides the saved name; `provenance` adds a timestamp.

### `@substitute`

```buchar
expr energy(k, x)            = 1/2*k*x^2;
expr energy_polar(k, R, phi) = @substitute[x = R*phi](energy);
expr torque(k, R, phi)       = -@d[phi](energy_polar);

@text(energy_polar(k, R, phi));              # k * (R * phi)^2 / 2
@text(@substitute[a = b, b = a](a - b));     # b - a
@text(@substitute[x = x + 1.](x^2.));        # (x + 1)^2
@text(@simplify(@substitute[x = 2.](x^2. + x)));   # 6
@text(@substitute[zz = 1.](x + 1.));         # x + 1  — a key binding nothing
```
```buchar
@text(@substitute[sin = cos](sin(x)));       # error: a callee is not a symbol
```
```buchar
@substitute[x = other](energy);              # error: write other(t) in value position
```

- Replaces symbols simultaneously in one pass; key order never matters.
- A replacement is never re-substituted.
- Applies no simplification.
- May introduce free symbols the operand never had — above, `R` and `phi`.

### `@replace`

```buchar
expr pair(x, y) = sin(x) + cos(y);

@text(@replace[A](pair(x, y), sin(A) == A));       # x + cos(y)
@text(@replace(pair(x, y), sin(x) == 0.));         # 0 + cos(y)
@text(@replace[A](pair(x, y), sin(A) == 1., sin(A) == 2.));  # 1 + cos(y)
@text(@replace[A](sin(x) + sin(x), A + A == A));   # sin(x)
@text(@replace[A](sin(x) + cos(y), A + A == A));   # sin(x) + cos(y)
@text(@replace[A](x + sin(y) + z, sin(A) + z == A));  # x + sin(y) + z
```
```buchar
@replace[sin(A) = A](pair(x, y));                  # error: a key is one identifier
```
```buchar
@replace[A](pair(x, y), A == 1.);                  # error: bare pattern variable
```
```buchar
@replace[A](pair(1., 2.), sin(A) == B);            # error: B is never bound
```

- Rules are tried in written order; the first match wins.
- `==` is punctuation here, never a comparison.
- Matching is syntactic, single-pass, and never descends into a replacement.
- A repeat variable must agree with itself by canonical key.
- Sums and products match by first fit, exact arity, no backtracking.
- `x + y + z` is `(x + y) + z`, so `A + B` binds `A` to the nested sum.

### `@expand`, `@collect`, `@coefficient`

```buchar
@expand((x + y) * (a + b));       # a * x + a * y + b * x + b * y
@expand((2. * x)^0.5);            # (2 * x)^0.5

@collect[x](a*x + b*x + c);       # (a + b) * x + c
@collect[x](a*x^2. + b*x + c);    # b * x + a * x^2
@collect[x, y](a*x*y + b*x*y + a*x + c);   # a * x + (a + b) * x * y + c

@coefficient[x:2](a*x^2. + b*x + c);   # a
@coefficient[x](a*x^2. + b*x + c);     # b
@coefficient[x:0](a*x^2. + b*x + c);   # c
@coefficient[x:3](a*x^2. + b*x + c);   # 0
```
```buchar
@collect[x, x](a*x + c);          # error: duplicate name
```
```buchar
@collect[sin](sin(x) + 1.);       # error: `sin` occurs only as a callee
```

- `@expand` and `@canonical` return the same term.
- `@collect` emits `(coefficient) * x^n`, powers ascending, constants last.
- The coefficient is never redistributed.

### Complex values in a symbolic expression

```buchar
@text(@simplify(I * I));                  # -1
@text(@simplify(1. / I));                 # -I
@text(@simplify(1. / (1. + I)));          # 0.5 - 0.5 * I
@text(@simplify(I * x + I * x));          # 2 * I * x
@text(@expand((1. + I) * (1. - I)));      # 2

@text(@simplify(real(3. + I * 4.)));      # 3
@text(@simplify(imag(3. + I * 4.)));      # 4
@text(@simplify(abs(I)));                 # 1
@text(@simplify(abs(z)^2.));              # abs2(z)
@text(@simplify(sqrt(abs2(z))));          # abs(z)
@text(@simplify(norm(z)));                # abs(z)

@text(@simplify(conj(conj(z))));          # z
@text(@simplify(conj(z + w)));            # conj(w) + conj(z)
@text(@simplify(conj(I)));                # -I
@text(@simplify(conj(exp(z))));           # exp(conj(z))
@text(@simplify(conj(ln(z))));            # conj(ln(z))
@text(@simplify(real(x)));                # real(x)
@text(@simplify(arg(z * w)));             # arg(w * z)

@text(@simplify(sqrt(0. - 1.)));          # undefined
@text(@simplify(sqrt(I)));                # 0.7071067811865476 + 0.7071067811865476 * I
@text(@simplify(@d[x](I * x * x)));       # 2 * I * x
@text(@integrate[x](exp(I * x)));         # -I * exp(I * x)

expr f(x) = I * x;
let z1: complex = f(2.);                  # 0+2i
expr h(w) = 1. / (1. + I * w);
let z2: complex = h(1.);                  # 0.5-0.5i
```
```buchar
@d[x](conj(x));   # error: conj is not holomorphic, so it has no derivative
```

- `I` is an exact constant: `I^2` is `-1` with no rounding, unlike `pi` and `e`,
  which stay symbolic.
- A free symbol is complex, so `real`, `imag`, `conj` and `abs2` decline on one.
- `conj` distributes over `+`, `*` and an integer power, and through `exp`,
  `sin`, `cos` and `tan`; it declines on `ln`, `sqrt` and `arg`.
- `arg(z * w)` does not split: the identity holds only modulo `2*pi`.
- The domain follows the operand: `sqrt` of a real `-1` is `undefined`, and only
  a complex operand takes a principal branch.
- `complex(re, 0.)` is left as written, because it is complex-typed at run time.
- A `complex` value crosses an `expr` in both directions; `z ^ n` there needs an
  integer exponent, as it does everywhere else.

### `@expand[form = complex]` and `@polar`

```buchar
@text(@expand[form = complex](exp(I * t)));        # cos(t) + I * sin(t)
@text(@expand[form = complex](exp(a + I * t)));    # cos(t) * exp(a) + I * exp(a) * sin(t)
@text(@expand[form = complex](1. / (2. + I)));     # 0.4 - 0.2 * I

@text(@polar(cos(t) + I * sin(t)));                # exp(I * t)
@text(@polar(3. * cos(t) + 3. * I * sin(t)));      # 3 * exp(I * t)
@text(@polar(complex(0., 2.)));                    # 2 * exp(I * 1.5707963267948966)
@text(@polar(7.));                                 # 7
```
```buchar
@polar(x + y);   # error: @polar recognises a numeric constant and cos(u) + I * sin(u)
```

- `form` is `rectangular` (the default) or `complex`.
- `form = complex` gives the Cartesian form `a + I*b` and rationalises quotients.
- `@polar` is its inverse and reports when it cannot invert the operand.
- `@polar` of a numeric constant is not re-simplified, so the form survives.

### `@limit` and `@series`

```buchar
expr sinc(x) = sin(x)/x;

@text(@limit[x = 0.](sinc));                  # 1
@text(@limit[x = 0.](sin(2.*x)/x));           # 2
@text(@series[x = 0., order = 5](sin(x)));    # x - x^3 / 6 + x^5 / 120
@text(@series[x = p, order = 2](sin(x)));
# sin(p) + cos(p) * (x - p) - sin(p) * (x - p)^2 / 2

@text(@simplify[goal = speed](@series[x = 0., order = 4](sinc)));
# (x * x / 120 - 1 / 6) * x * x + 1
```
```buchar
@limit[x = 0.](1./x);             # error: pole
```
```buchar
@limit[x = 0.](ln(x));            # error: domain
```
```buchar
@limit[x = 0.](sin(1./x));        # error: the argument diverges
```
```buchar
@limit[x = x](sinc);              # error: the point names the limit variable
```

- `@limit` resolves `0/0` and `infinity/infinity` by L'Hopital's rule.
- Substituting instead reports the form: `@substitute[x = 0.](sin(x)/x)` is `0 / 0`.
- It declines rather than guessing; one-sided and infinite limits decline too.
- `@series` is the truncated Taylor expansion, each coefficient a limit.
- Terms ascend in degree, `k!` stays an explicit divisor, zeros are dropped.
- No simplification is applied.

### `@numerator`, `@denominator`, `@together`

```buchar
expr rate(x, y) = 1./x + 1./y;

@text(@numerator((a/b) * (c/d)));      # a * c
@text(@denominator((a/b) * (c/d)));    # b * d
@text(@together(rate));                # (x + y) / (x * y)
@text(@denominator(@together(rate)));  # x * y — the singularities

@denominator(sin(x));                  # 1
@denominator(1./x + 1./y);             # 1
@denominator(x / 2.);                  # 2
@numerator(x / 2.);                    # x
@text(@together(x/y + x^2./y));        # (x^2 + x) / y
@text(@together(1./(x*y) + 1./(y*z))); # (x + z) / (x * y * z)
```

- They partition and never rewrite: `@numerator(e) / @denominator(e)` is `e`.
- They read the simplified form, where `a / b` is stored as `a * b^-1`.
- `@together` takes the LCM, works bottom-up, and does not reduce.
- It leaves a sum with no denominators alone, and `@expand` undoes it.

### `{...}` listings — `@table`, `@sum`, `@product`, `@part`, `@length`

```buchar
expr F(x) = {x^2., sin(x), 13.};

@text(F);                          # {x^2, sin(x), 13}
@text(@length(F));                 # 3
@text(@part(F, 1));                # sin(x)
@text(@sum(F));                    # sin(x) + x^2 + 13
@text(@table[i = 0..2](i * i));    # {0, 1, 4}
@text(@sum[i = 1..3](i * x));      # 6 * x
@text(@product[i = 1..4](i));      # 24
@text(@sum({}));                   # 0
@text(@product({}));               # 1

@text(@table[i = 0..1, j = 0..1](i * 10. + j));  # {{0, 1}, {10, 11}}
@text(@part(@table[i = 0..1, j = 0..1](i * 10. + j), 1, 0));  # 10

var n: int = 3;
```
```buchar
@table[i = 0..n](i);               # error: a bound must be compile-time constant
```
```buchar
@part[1](F);                       # error: the index is an operand, @part(F, 1)
```
```buchar
let bad: float = @table[i = 0..2](i);   # error: a scalar slot takes no listing
```

- A listing is a compile-time sequence, never the runtime `list[T]`.
- Braces write one; `[a, b]` is the runtime array literal.
- Ranges are closed at both ends.
- `@length` sizes real storage: `var jac: array[float, @length(F), @length(V)];`.

```buchar
expr r(x, y, z) = {x, y, z};
expr f(x, y, z) = x^2. + y^2. + z^2.;

@text(@d[wrt = r(x, y, z)[1]](f));   # 2 * y
@text(@d[wrt = r(x, y, z)](f));      # {2 * x, 2 * y, 2 * z}
@text(@d[wrt = r(p, q, s)](f));      # {0, 0, 0} — formals free under declared names
@text(@d[wrt = r(p, q, s)](f(p, q, s)));   # {2 * p, 2 * q, 2 * s}

expr grad3(v) = @d[wrt = v](f);
@text(grad3({x, y, z}));             # {2 * x, 2 * y, 2 * z}

expr F(x, y) = {x^2., x*y};
expr V(x, y) = {x, y};

@text(@d[wrt = V(x, y)](F(x, y)));            # {{2 * x, 0}, {y, x}}
@text(@length(@d[wrt = V(x, y)](F(x, y))));   # 2
@text(@d[x](F(x, y)));                        # {2 * x, y}
```
```buchar
@d[x, wrt = v](f);                   # error: @d[x] and @d[wrt] are alternatives
```

- `@d[x]` takes a name; `@d[wrt = e]` computes the variable.
- A listing in `wrt` gives the gradient; a listing operand differentiates
  elementwise; both together give the Jacobian.
- `shape(result) = shape(operand) ⊗ shape(wrt)`, `J[i][j]` being `∂F_i/∂V_j`.
- Rows are functions, columns are variables.
- A scalar on either side drops that level; the `wrt` listing stays flat.
- `@d`, `@simplify`, `@substitute`, `@replace`, `@together` map elementwise.
- `@integrate` takes one element at a time.

```buchar
expr rv(x, y, z) = {x, y, z};
expr pe(r)       = 10. * r[2];      # subscript resolves at the call
expr norm2(r)    = r[0]*r[0] + r[1]*r[1] + r[2]*r[2];

@text(pe(rv(a, b, c)));                     # 10 * c
@text(@simplify(@d[a](norm2(rv(a,b,c)))));  # 2 * a
```
```buchar
expr broken(r) = 10. * @part(r, 2);   # error: @part runs while `r` is still free
```

- Inside an `expr` body take a listing apart with `r[i]`, not `@part`.
- `u[1][0]` and `u[1, 0]` both mean `@part(u, 1, 0)`.

### Compile-time strings — `+`, `@length`, `@part`, `@slice`

```buchar
expr banner = "model_" + 3 + ".buex";
let b: string = banner;
print(b);                                    # model_3.buex

expr labelled(n) = "case_" + n;
let first: string = labelled(2 + 5);
print(first);                                # case_7

@text(@length("model_017.buex"));            # 14
@text(@part("abc", 1));                      # "b"
@text(@slice[chars = 0..2]("model_017"));    # "mod"
@text(@slice[chars = 6..8]("model_017"));    # "017"

expr rows = @table[i = 0..2]("row_" + i);
@text(@length(rows));                        # 3
@text(@part(rows, 2));                       # "row_2"
let names: list[string] = @table[i = 0..2]("row_" + i);
print(names[2]);                             # row_2

expr s = "ab";
expr f(x) = "v" + x;
```
```buchar
@length(s * 2);                    # error: '*' has no meaning on a string
```
```buchar
@length(s - "a");                  # error: a string has no arithmetic
```
```buchar
expr f(x) = "v" + x;
@text(@simplify(f));               # error: x has no value here to join
```

- `+` beside a string joins text; a number is auto-stringified.
- Either operand may be any value already known while compiling, not just a literal.
- The join folds where it is written, so `b` above is one literal in the program.
- A formal is bound where the expression is applied; join there, not before.
- `@length` counts characters, `@part` gives one as a string of length one.
- `@slice` ranges are closed: `0..2` is three characters, `@length(s) - 1` is last.
- The range is written `chars = a..b`; a bare `@slice[0..2]` does not parse.
- A string is a listing element, and a listing of strings materialises into `list[string]`.
- A string is not a number: `*`, `/`, `^`, `-` and unary `-` are all errors.
- `@d` and `@integrate` decline a string.

```buchar
@text(@substitute[x = 5](x + 1));            # 5 + 1
@text(@substitute[x = 5]("x" + 1));          # "x1"
```
```buchar
@text(@symbol("x"));               # error: there is no @symbol
```
```buchar
@text(@name("x"));                 # error: there is no @name
```
```buchar
@text(@eval("x + 1"));             # error: there is no @eval
```

- A string never becomes an identifier; the direction is one-way.
- A binding key names a symbol and never reaches inside text spelling the same.
- No operator makes a name from text, and none splices a result back as source.

### Materialising a listing into a collection

```buchar
expr F(x) = {x, 2 * x, 3 * x};
var n: int = 5;

var a: array[float, 3]   = @table[i = 0..2](i);   # 0. 1. 2.
var b: array[int, 2, 2]  = {{1, 2}, {3, 4}};
var c: list[int]         = F(n);                  # 5, 10, 15
var d: tuple[int, int]   = {7, 8};

expr ragged(a) = {{a}, {a + 1, a + 2}, {a + 3, a + 4, a + 5}};
var rag := ragged(0);                # list[list[int]], lengths 1, 2, 3


var g: list[int] = F(bump());        # bump() is called once, not three times
c = F(n + 1);                        # an assignment takes c's declared shape: 6, 12, 18
```
```buchar
var flat: array[int, 3] = ragged(0);  # error: ragged into a fixed extent
```
```buchar
expr mixed(a) = {a, {a, a}};         # error: mixed depth has no element type
let mixed_value := mixed(1.);
```

- The declared type chooses the shape.
- With no annotation you get a nested `list`, since rows may differ in length.
- Ragged lengths are legal; mixed depth is not.
- Leaf type follows the declaration, else all-integral infers `int`, else `float`.
- An argument that computes something is bound to a temporary first, so it is
  evaluated once however many elements repeat it. The temporaries are named
  `_t1`, `_t2`, ...; declaring one of those names yourself is an error.

### `@factor`

```buchar
@text(@factor(6.*x + 9.*y));            # 3 * (2 * x + 3 * y)
@text(@factor(a*sin(x) + b*sin(x)));    # sin(x) * (a + b)
@text(@factor(0.5*m*v^2. + m*g*h));     # m * (0.5 * v^2 + g * h)
@text(@factor(x^3. - 6.*x^2. + 11.*x - 6.));  # (x - 3) * (x - 2) * (x - 1)
@text(@factor(x^4. + 2.*x^2. + 1.));    # (x^2 + 1)^2
@text(@factor(x^2. - y^2.));            # (-y + x) * (x + y)
@text(@factor(x + y));                  # x + y — finished, not a decline
@text(@factor(3.*x));                   # 3 * x
@text(@factor(0.3*x + 0.6*y));          # 0.3 * x + 0.6 * y - 0.3 is not exact

@simplify(a*x + b*x);      # x * (a + b)
@simplify(6.*x + 9.*y);    # 6 * x + 9 * y
@simplify(x^2. - 1.);      # (x - 1) * (x + 1)
```
```buchar
@factor(x^2. + 1.);        # error: declines
```
```buchar
@factor(x^2. - 2.);        # error: declines - irrational factors
```

- `@expand`'s named inverse, and the only rewriting operator that can decline.
- A decline is a positioned error, not a quiet return.
- Numeric content over integral coefficients.
- Common monomial by least exponent per atom.
- Univariate square-free plus rational roots.
- Two-term difference of squares, sum or difference of cubes.
- An *atom* is anything the polynomial view cannot look inside, so `sin(x)` comes out.
- `@factor` is one of `@simplify`'s ranked candidates.

### `@integrate`

```buchar
@text(@integrate[x](2.*x + 3.));            # 3 * x + x^2
@text(@integrate[x](1./(3.*x + 1.)));       # ln(3 * x + 1) / 3
@text(@integrate[x](x*exp(x)));             # exp(x) * x - exp(x)
@text(@integrate[x](sin(2.*x)));            # -cos(2 * x) / 2
@text(@integrate[x = 0. .. 2.](2.*x + 3.)); # 10
@text(@integrate[y = 0. .. x, x = 0. .. 1.](x + y));   # 1 / 2
```
```buchar
@integrate[x](sin(x)*cos(x));               # error: declines, naming the scope
```
```buchar
@integrate[x](exp(x^2.));                   # error: not a linear argument
```
```buchar
@integrate[x = 0. .. y, y = 0. .. x](x);    # error: bound names a variable already out
```

- Linearity, the power rule, `1/u`, and `exp`/`sin`/`cos` at a linear argument.
- Integration by parts for a polynomial times one of those.
- No constant of integration.
- Every answer is verified by differentiation, so a slip declines.
- Numeric quadrature is never a silent fallback.
- Iterated integrals apply left to right, innermost first.

### `@solve`

```buchar
@text(@solve[x](2.*x - 6.));                        # 3
@text(@solve[x](2.*x == 6.));                       # 3
@text(@solve[x](x^2. - 4.));                        # {-2, 2}
@text(@solve[x](x^2. + 1.));                        # {-I, I}
@text(@solve[x](x^2. + 2.*x + 5.));                 # {-1 - 2 * I, -1 + 2 * I}
@text(@solve[x, y](x + y == 3., x - y == 1.));      # {2, 1}
@text(@solve[x, y](a*x + b*y - p, c*x + d*y - q));  # Cramer's rule

expr solve_for(vars, eqs) = @solve[wrt = vars](eqs);
@text(solve_for({x, y}, {x + y - 3., x - y - 1.}));   # {2, 1}

@text(@solve[t](exp(-t/tau) == 0.5));   # 0.6931471805599453 * tau
@text(@solve[x](sin(2.*x + 1.) - c));   # -(-asin(c) + 1) / 2
@text(@solve[x](x^3. - 8.));            # 2
```
```buchar
expr eq(x) = x == 1.;                   # an equation is a symbolic value
```
```buchar
@solve[x](x^3. + x - 1.);               # error: degree 3 declines
```
```buchar
@solve[x](abs(x) - 2.);                 # error: abs is not invertible
```
```buchar
@solve[x, x](x - 1.);                   # error: the unknown slot is a set
```
```buchar
@solve[x, y](x*y - 1., x + y - 3.);     # error: a nonlinear system declines
```

- A bare operand is a residual with `= 0` implied; `a == b` becomes `a - b`.
- Several operands are a system; a listing operand contributes its elements.
- `shape(result) = shape(branches) ⊗ shape(wrt)`, each degeneracy dropping a level.
- A quadratic returns two roots, negative branch first, complex when the
  discriminant is negative.
- `@solve[x]` names an unknown while free; `@solve[wrt = V]` waits until `V` binds.
- Not both at once.
- Scope: a linear system with as many equations as unknowns, univariate degree
  1 and 2, and isolation through a chain of invertible calls and odd powers.
- A linear system is bounded by a work budget, not a count of unknowns: dense,
  up to 13 numeric or 5 symbolic unknowns; split into small blocks, dozens.
- A system that is not square, is singular, or is nonlinear in several
  unknowns declines, with no numeric fallback.
- Isolation needs the unknown exactly once; `sin`, `cos` and `tan` give the principal branch.
- Every answer is verified by substitution, so a cleared denominator invents no root.

### Compile-time initialization

```buchar
expr expression(x, y) = x^2 + 2*y;
let evaluated := @init[x=2, y=3](expression);
print(evaluated);                              # 10
```

Every free symbol must fold away. Use `@substitute` followed by `@simplify` when
the result should remain symbolic.

An `expr` with no free symbol is already a value, so `@init` has nothing to do:

```buchar
expr area = @integrate[x = 0. .. 2.](x^3. - 2. * x - 5.);
let value: float = area;        # no free symbol remains, so it is already a value
print(value);                   # -10
```
```buchar
expr area = @integrate[x = 0. .. 2.](x^3. - 2. * x - 5.);
let value := @init(area);       # error: '@init' requires at least one parameter (substitute every free symbol and fold to a compile-time value)
print(value);
```

### Parsed and shape-checked only

```buchar
let units_form     := @units(expression);
let dimension_form := @dimension(expression);
```

These report `recognised but not supported`.

## Files and raw bytes

### Opening a file

```buchar
var f: file = open("run.bin", "write");  # binary always, on every platform
if f.status != io_success:
    print("could not open run.bin");     # and carry on: every call on a
::                                       # closed handle answers io_closed

var bytes: dynarray[uint8, 4] = [65, 66, 67, 10];
let w := f.writebytes(bytes);           # io_success
let c := f.close();                     # io_success - a dropped handle
                                        # closes too, but says nothing
```

- `open(path, mode)` answers a `file`; the mode is one of `"read"`, `"write"`,
  `"append"`, `"readwrite"`, written as a literal word at the call.
- A failed open answers a *closed* handle whose `status` says why, so nothing
  stops.

### The handle carries its own status

```buchar
var m: file = open("missing.dat", "read");
print(m.status == io_not_found);        # true

var buf: dynarray[uint8, 16];
let n := m.readbytes(ref buf);          # 0 - the handle is closed
m.clearstatus();
print(m.status == io_success);          # true

var never: file;                        # declared, never opened
print(never.status == io_invalid);      # true - never opened, not io_closed
print(never.close() == io_invalid);     # true - there is nothing to close
```

- `f.status` is the *first* failure since the handle was opened or cleared, so
  a loop may check once at the end; `f.clearstatus()` is the only reset.
- Every call on a closed handle answers `io_closed` and does nothing.
- A handle never opened answers `io_invalid`, not `io_closed`; a socket,
  `net_invalid`.

### Reading and writing bytes

```buchar
var g: file = open("run.bin", "read");
print(g.size);                          # 4 - a property, no parentheses
print(g.position);                      # 0
print(g.eof);                           # false

var buf: dynarray[uint8, 16];
let n := g.readbytes(ref buf);          # 4 - the count, not a status
print(buf.dimensions(0));               # 16 - the buffer keeps its own size

let s := g.seek(0);                     # io_success
print(g.position);                      # 0
let c := g.close();
```

- `f.readbytes(ref target)` fills a `dynarray[uint8, n]` up to its declared
  size - never resizing it - and answers how many bytes it read. A short read at
  the end of the file is ordinary, not a failure: read until it answers 0.
- `f.writebytes(value)` writes a byte buffer and answers an `io_status`;
  `f.seek(offset)` counts bytes from the start and is 64-bit.
- `f.close()` reports a deferred write failure no earlier call could see.

### `readraw` and `writeraw` are not portable

```buchar
var v: array[float, 3] = [1., 2., 3.];
var h: file = open("v.raw", "write");
let w := h.writeraw(v);                 # io_success - the machine's own bytes
let c := h.close();                     # savebin reloads it here, savetxt
                                        # hands it to another tool
```

- These move a value's memory representation, with no shape, element type or
  byte order beside it: a file written on one machine is not guaranteed to be
  readable on another, and nothing in the file says so. `readraw` is for a byte
  layout someone else already fixed.

### Files without a handle

```buchar
print(exists("run.bin"));               # true
let gone := remove("run.bin");          # io_success
print(exists("run.bin"));               # false
```

- `exists(path)` answers a `bool`; `remove(path)` answers an `io_status` you
  must use, having no handle to latch on.
- `exists` is true for a file and for a directory alike.

### Folders, listing and renaming

```buchar
print(exists("."), isdir("."), isfile("."));    # true true false
let made := mkdir("run.partial");               # io_success
let again := mkdir("run.partial");              # io_exists - one level, once
let deep := mkpath("run.partial/fields/2d");    # io_success - parents too
let more := mkpath("run.partial/fields/2d");    # io_success - already there

var a: array[float, 2] = [1.5, 2.5];
let w := savetxt("run.partial/b.txt", a);
var names: list[string] = ["stale"];
let r := listdir("run.partial", ref names);     # io_success
print(names.len, names[0], names[1]);           # 2 b.txt fields

let done := rename("run.partial", "run");       # io_success
let other := mkdir("other");
let clash := rename("other", "run");            # io_exists - never replaces
print(isdir("run"), exists("run.partial"));     # true false
```

- `isdir`, `isfile` answer a `bool`; `mkdir`, `mkpath`, `rename` and
  `listdir` answer an `io_status` that must be used.
- `listdir(path, ref names)` replaces a `list[string]` with the names in byte
  order, `.` and `..` left out; on failure the list is empty.
- `rename` stays on one volume: across volumes it answers `io_invalid`.

### Digests, local time and the environment

```buchar
print(sha256("abc"));
# ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad

var a: array[int, 2] = [1, 2];
let w := savetxt("a.txt", a);
var hex: string = "";
let s := sha256_file("a.txt", ref hex);        # io_success
print(hex.len);                                # 64
let m := sha256_file("missing.txt", ref hex);  # io_not_found
print(hex == "");                              # true

print(local_time());                # 2026-11-13T14:05:09.123+01:00
print(getenv("NO_SUCH_VARIABLE") == "");       # true
```

- `sha256_file(path, ref hex)` writes `hex` on every outcome: the digest, or
  `""` on failure.
- `local_time()` changes each call; `getenv` answers `""` for an unset or
  empty variable.

## Saving and reloading a value

### `savebin` and `loadbin`

```buchar
var u: vector[float, 3] = [1., 2., 3.];

let w := savebin("u.bud", u);           # io_success
if w != io_success:
    print("could not write u.bud");
::

var back: vector[float, 3];
let r := loadbin("u.bud", ref back);
print(back[1]);                         # 2
```

- `savebin(path, value)` writes one whole value, `loadbin(path, ref target)`
  reads it back, and both return an `io_status`.
- A load writes its destination and takes `ref`; a save does not.
- No failure here stops the program. It is a value you check.

### The status is a value, and it must be used

```buchar
let w := savebin("u.bud", u);           # bind it, then check it
if w != io_success:
    print("output is incomplete");
::

let ignored := savebin("u.bud", u);     # or discard it deliberately
```
```buchar
savebin("u.bud", u);                    # error: the io_status must be used
```

- `io_success`, `io_not_found`, `io_permission`, `io_exists`, `io_closed`,
  `io_invalid`, `io_full`, `io_device`, `io_format`.
- `io_format`: the file was read and is not what it claims - foreign, newer, a
  failed checksum, or a shape the destination cannot hold. `io_invalid`: the
  call was wrong. One sends you to the file, the other to your code.

### What round-trips

```buchar
var a: array[float, 3] = [1., 2., 3.];        # fixed extents
var v: vector[float, 4] = [1., 2., 3., 4.];   # extents from the file
var g: matrix[float, 2, 3] = [[1., 2., 3.], [4., 5., 6.]];
var k: sparsearray[float, 4, 4];
var m: sparsematrix[float, 4, 4] = sparsematrix[float, 4, 4](k);

var count: int = 42;                          # a scalar is the simplest record
var label: string = "text";
var items: list[int] = [1, 2, 3];
var pair: tuple[int, float] = {1, 2.};
print(ord(savebin("count.bud", count)));      # 0
print(ord(savebin("pair.bud", pair)));        # 0
```

- Every scalar; `string` and `string[n]`; `array`, `dynarray`, `vector`,
  `matrix`, `list` and `set` over a carried element, at any nesting; `record`
  and `tuple` whose every field is carried.
- `sparsearray` and `sparsematrix` are narrower: their entries must be a single
  numeric scalar.
- `assoc[K, T]` whenever its key and its value are themselves carried, and
  `variant` whenever its alternatives are.
- A `view`, a `ref`, a `file`, an `expr` and a function value are refused, and
  the message names what it refused.

```buchar
var grid: array[int, 3, 4] = [[1,2,3,4],[5,6,7,8],[9,10,11,12]];
var row: view[int, 4] = view[int, 1, ..](grid);
var handle: file = open("notes.txt", "write");
```
```buchar
let bad := savebin("row.bud", row);
                    # error: a view borrows strided storage; save its source
```
```buchar
let bad2 := savebin("handle.bud", handle);
                    # error: a resource handle names something outside the program
```

A reloaded `assoc` is read through a key, never through an order:

```buchar
var ages: assoc[string, int];
ages.insert("ada", 36);
ages.insert("grace", 45);
print(ord(savebin("ages.bud", ages)));        # 0

var back: assoc[string, int];
print(ord(loadbin("ages.bud", ref back)));    # 0
print(back.len, back["ada"], back["grace"]);  # 2 36 45
```

### Extents, and which ones the file may change

```buchar
var a: array[float, 3];
let fixed := loadbin("four.bud", ref a);  # io_format: 3 is part of a's type

var v: vector[float];
let r := loadbin("four.bud", ref v);    # io_success
print(v.dimensions(0));                 # 4
```

- An `array`'s extents are part of its type, so a file that disagrees is
  refused. A `vector`, `matrix` or `dynarray` is resized to what the file
  holds: its declared size is a starting value, not a guarantee.
- Element type, rank and storage kind must always match - a file of `float`
  never loads into an array of `int`.

### Sparse values keep their own shape

```buchar
var k: sparsearray[float, 2, 2];
k.add(0, 0, 1.5);
k.add(0, 0, 4.0);                       # a duplicate coordinate, on purpose
let w := savebin("k.bud", k);

var back: sparsearray[float, 2, 2];
let r := loadbin("k.bud", ref back);
print(back.nnz);                        # 2 - both entries survive
```

- A `sparsearray` travels as coordinates and values, duplicates included;
  merging them is what building a `sparsematrix` does.
- A `sparsematrix` travels as compressed rows and reloads ready to query. Only
  stored entries are written, so the file is the size of the data, not the grid.

## Writing a record at a time

### `binwriter` and `binreader`

```buchar
var u: vector[float, 3] = [1., 2., 3.];

var out: binwriter = binwriter("run.bud", u);   # u fixes the record type
for step in range(1000):
    u[0] = u[0] + 1.;
    let ignored := out.append(u);
::
if out.status != io_success:
    print("output is incomplete");
::
let c := out.close();

var r: binreader = binreader("run.bud");
print(r.count);                                 # 1000

var frame: vector[float, 3];
while r.next(ref frame):
    print(frame[0]);
::
let c2 := r.close();
```

- `savebin` writes one whole value; `binwriter` writes a sequence of them.
- The prototype fixes the record type and is **not** written: `count` is 0
  until the first `append`. `binreader` needs none - the file carries the type.
- `next(ref target)` says whether there was another record, so the loop ends by
  itself; `status` says whether anything went wrong, asked once afterwards.

### Reopening a file to add more

```buchar
var u: vector[float, 2] = [1., 2.];

var w: binwriter = binwriter("run.bud", u, "append");
print(w.count);                         # what is already there
let a := w.append(u);
let c := w.close();
```

- `"write"` is the default and truncates; `"append"` reopens and continues but
  does not create - a path that is not there reports `io_not_found`.
- The mode is a literal string, checked where you write it, and the record type
  must be exactly the file's: `io_format` and a closed handle if it is not.

### Reading one record by number

```buchar
var r: binreader = binreader("run.bud");
var frame: vector[float, 3];

let a := r.read(40, ref frame);         # io_success
print(r.index);                         # 41 - the next sequential record

let s := r.seek(0);                     # back to the start
print(r.next(ref frame));               # true

let b := r.read(r.count, ref frame);    # io_invalid - past the end
```

- `read(index, ref target)` reaches any record and leaves the cursor after it;
  `seek(index)` moves the cursor without reading.
- Past the end is `io_invalid` - your code asked for a record that is not
  there. A file that does not hold what it claims is `io_format`.

### A file whose writer never finished

```buchar
var r: binreader = binreader("killed.bud");
if r.status == io_format:
    print(r.count);                     # the records that are complete
    r.clearstatus();                    # accept the recovered prefix
::

var frame: vector[float, 3];
while r.next(ref frame):
    print(frame[0]);
::
```

- A program killed mid-run leaves a readable file: `binreader` recovers every
  complete record and reports `io_format` for the torn tail. Nothing is
  silently rounded off, and taking the prefix is a deliberate `clearstatus()`.
- `close()` states the record count and finishes the file. A handle you never
  close is finished when it goes out of scope - but only `close()` can tell you
  whether that worked.

### The record type

```buchar
var u: vector[float, 3] = [1., 2., 3.];
var w: binwriter = binwriter("run.bud", u);

var wrong: vector[int, 3] = [1, 2, 3];
let a := w.append(wrong);               # io_invalid - not this file's record

var handle: file = open("notes.txt", "write");
```
```buchar
var bad := binwriter("run.bud", handle);
                    # error: a resource handle names something outside the program
```

```buchar
var k: sparsearray[float, 4, 4];
k.add(0, 0, 1.5);

var w2: binwriter = binwriter("assembly.bud", k);
let s1 := w2.append(k);                 # one entry
k.add(1, 1, 5.0);
let s2 := w2.append(k);                 # two - records may differ in size
let c2 := w2.close();

var r2: binreader = binreader("assembly.bud");
var back: sparsearray[float, 4, 4];
let g := r2.read(0, ref back);
print(back.nnz);                        # 1
let c3 := r2.close();
```

- A record is one `array`, `dynarray`, `vector`, `matrix`, `sparsearray` or
  `sparsematrix` over a numeric element - what `savebin` accepts.
- Appending a different type is `io_invalid` and writes nothing; reading into
  one is `io_format` and leaves the destination as it was.

## Saving numbers as text

### `savetxt` and `loadtxt`

```buchar
var m: array[float, 2, 3] = [[1., 2., 3.], [4., 5., 6.]];
let w := savetxt("run.txt", m);          # io_success
```

```
1 2 3
4 5 6
```

- `savetxt(path, value)` writes one dense value, `loadtxt(path, ref target)`
  reads one back; both return an `io_status` that must be used.
- Rank 1 is one value per line; rank 2 is one line per row.
- The value is a rank-1 or rank-2 `array`, `dynarray`, `vector` or `matrix` over
  an integer or `float`.
- A float is written at seventeen significant digits, so a value read back is
  exactly the value written.

```buchar
var a: array[float, 3] = [1.5, -2.5, 3.75];
let w := savetxt("a.txt", a);
var back: array[float, 3];
let r := loadtxt("a.txt", ref back);
print(back[1] == -2.5);                  # true
```

```buchar
var m: array[int, 2, 3] = [[1, 2, 3], [4, 5, 6]];
let c := savetxt("m.csv", m, "csv");     # 1,2,3
let t := savetxt("m.tsv", m, "tsv");     # tab separated
let s := savetxt("m.txt", m, "whitespace");

var one: array[float, 1] = [0.1];
let p := savetxt("short.txt", one, "whitespace", 3);  # 0.1
```

- The separator is a literal `"whitespace"`, `"csv"`, `"tsv"` or one
  character, whitespace when omitted; the digit count is 1 to 17, and 17 when
  omitted.

```buchar
var m: array[float, 2, 2] = [[1.5, 2.0], [3.0, 4.5]];
let w := savetxt("m.txt", m, ";");              # 1.5;2 and 3;4.5
var back: dynarray[float, .., ..];
let r := loadtxt("m.txt", ref back, ";");       # io_success

# export.txt:   % x;T        then   0;293.15   and   1;296.25
let c := loadtxt("export.txt", ref back, ";", "%");    # io_success
print(back.dimensions(0), back[1, 1]);          # 2 296.25
var rd: textreader = textreader("export.txt", ";", "%");
```

- A one-character separator follows the `"csv"` rules, quoting included;
  `","` is `"csv"`. A space, a quote, a letter, a digit, `+`, `-` and `.` are
  refused.
- A reader skips lines starting with its comment prefix, `"#"` when omitted;
  the prefix is one to eight characters.

### What the destination's shape decides

```buchar
var m: array[int, 2, 3] = [[1, 2, 3], [4, 5, 6]];
let w := savetxt("m.txt", m);

var same: array[int, 2, 3];
let r1 := loadtxt("m.txt", ref same);    # io_success
var wrong: array[int, 3, 2];
let r2 := loadtxt("m.txt", ref wrong);   # io_format - not this shape

var grown: dynarray[int, .., ..];
let r3 := loadtxt("m.txt", ref grown);   # io_success - resized to 2 by 3
print(grown.dimensions(1));              # 3
```

- An `array` guarantees its extents, so they must match the file exactly.
- A `dynarray`, `vector` or `matrix` is resized to what the file holds.
- A rank-1 destination takes the file's values in order whatever its lines are.
- A failed load leaves an `array` exactly as it was.

### Reading a file something else wrote

```
# energy trace
# t      E

  0.5    1.25

  1.5    2.25
```

```buchar
var p: dynarray[float, .., ..];
let r := loadtxt("from_elsewhere.txt", ref p);
print(p.dimensions(0));                  # 2
print(p[1, 1] == 2.25);                  # true
```

- Blank lines and lines beginning with `#` are skipped.
- Lines may end with either a newline or a carriage return and newline.
- Under `"whitespace"`, a run of spaces or tabs is one separator, so aligned
  columns read correctly.
- A field that is not a number is `io_format`, and so is one too large for the
  destination's element type - it is never truncated silently.

```buchar
var small: dynarray[uint8, ..];
let r := loadtxt("three_hundred.txt", ref small);   # io_format - 300 is not a uint8
```

```buchar
var c: array[complex, 2];
var b: array[bool, 2];
```
```buchar
let e1 := savetxt("c.txt", c);           # error: no text spelling for complex
```
```buchar
let e2 := savetxt("b.txt", b);           # error: no text spelling for bool
```

- Numbers, `char`, `string` and `string[N]` travel as text.
- `complex` and `bool` do not, because a text file has no agreed spelling for
  either; `savebin` carries every type exactly.

## Writing a row at a time

### `textwriter` and `textreader`

```buchar
var log: textwriter = textwriter("energy.dat");
var step: int = 0;
while step < 1000:
    let ignored := log.append(step, energy_at(step));
    step = step + 1;
::
print(log.count);                        # 1000
let c := log.close();
```

- `textwriter(path)` creates or truncates a file and returns a handle.
- `w.append(...)` writes one row, taking one value per column.
- A column may be an integer, a `float`, a `char`, a `string` or a `string[N]`.
- The first row fixes how many columns the file has.
- `w.count` is how many rows have been written.

```buchar
var w: textwriter = textwriter("run.csv", "csv");
let a1 := w.append(1, 2);                # io_success
let a2 := w.append(1, 2, 3);             # io_invalid - the file has two columns
print(w.status == io_invalid);           # true
w.clearstatus();
let a3 := w.append(3, 4);                # io_success
let c := w.close();
```

- A row of the wrong width is rejected and nothing of it is written.
- `w.status` latches the first failure and survives `close`.
- `w.clearstatus()` is the only way to unlatch it.

```buchar
var r: textreader = textreader("run.csv", "csv");
var row: dynarray[float, 2];
while r.next(ref row):
    print(row[0]);
::
print(r.index);                          # how many rows were read
print(r.eof);                            # true
let c := r.close();
```

- `r.next(ref row)` fills one row and answers `true` while there was one.
- The row is a rank-1 value, resized if it is a `dynarray` and matched exactly
  if it is an `array`.
- A row whose columns have different types is a `record` instead; see below.
- `r.status` reports a failure the loop cannot; check it after the loop ends.
- A `textreader` has no row count; use `loadtxt` to read a file at once.
- `loadtxt` holds the whole file in memory - about twenty bytes per value
  against eight parsed - so a file too large for that wants a `textreader`.

```buchar
var w: textwriter = textwriter("out.txt");
let a := w.append(1, 2);
let c := w.close();
print(w.close() == io_closed);           # true - closing twice is safe
```

- A handle closes itself when its last reference goes away, but only `close()`
  says whether the data arrived.

### A row of mixed columns

A row such as `3.5, "copper", 7` has a column of each type, so the value that
holds it is a `record`: its fields are the columns, left to right.

```buchar
var w: textwriter = textwriter("runs.csv", "csv");
let a1 := w.append(3.5, "copper", 7);
let a2 := w.append(4.25, "zinc,alloy", 8);
let c := w.close();
```

```buchar
type Sample = record:
    x: float = 0.0;
    name: string = "";
    k: int = 0;
::
var r: textreader = textreader("runs.csv", "csv");
var row: Sample;
while r.next(ref row):
    print(row.name);                     # copper, then zinc,alloy
::
let c := r.close();
```

- The record's fields are matched to the file's columns in declaration order.
- The number of fields is the number of columns the line must have; a line with
  more or fewer is `io_format`.
- A refused line leaves the record holding the row before it.
- A record is a row of a `textwriter` and a `textreader` only. `savetxt` and
  `loadtxt` take an array of one element type.

### Text fields and the delimiter

Under `"csv"` and `"tsv"`, a field is quoted with `"` when it contains the
delimiter, a quote, a newline, or a space at either end, and a quote inside a
field is doubled. This is what a spreadsheet writes and reads, so such a file
opens elsewhere and reads back here unchanged.

```
plain,"has,comma","says ""hi""",café
```

- An empty field is written as `""`.
- A quoted field may contain newlines; the row continues to the closing quote.
- A field that is not closed by a quote is `io_format`.

Under `"whitespace"` there is no quoting, because a run of spaces or tabs is one
separator. A field that contains a space, a tab or a newline, or that is empty,
cannot be written there.

```buchar
var plain: textwriter = textwriter("notes.txt");
let ok := plain.append("copper", 7);     # io_success
let bad := plain.append("two words", 8); # io_invalid - the row is not written
let c := plain.close();
```

- The whole row is dropped, so the file keeps only the rows that were accepted.
- `w.status` latches `io_invalid`; `w.clearstatus()` unlatches it.
- Use `"csv"` or `"tsv"` for text that may contain spaces.

### Characters and fixed strings

- A `char` travels as one character, not as its number: `'A'` is written `A`.
- A field of any other length read into a `char` is `io_format`.
- A `string[N]` reads back only if the field fits in `N` bytes; a longer field
  is `io_format` and is never cut short.

## Running another program

Nothing searches: a path names the file, and a program wanting a shell names one.

### Starting one and waiting

```buchar
let code: int = run("C:\Windows\System32\cmd.exe", "/c", "echo hello");
print(code);                            # 0 - the child's own exit code
```

- `run(path, arg...)` runs the executable at `path`, waits, and answers its exit
  code. Arguments are written one per operand and arrive exactly as written.
- The child shares this program's console: nothing is redirected.

### Capturing what it wrote

```buchar
let r := run_process("C:\Windows\System32\cmd.exe", "/c", "echo hello");
print(r.status == proc_ok);             # true
print(r.code);                          # 0
print(r.output);                        # hello
print(r.error == "");                   # true
```

- `run_process(path, arg...)` captures both output directions and answers a
  `process_results`: `status`, `code`, `output` and `error`, the two strings
  being ordinary ones the record owns.
- Nothing streams: the record is complete when the call returns, so a child's
  whole output is held in memory and there is no way to ask for less.

### A child that never ran

```buchar
# proc_status: proc_ok, proc_invalid, proc_not_found, proc_not_executable,
#              proc_denied, proc_unavailable, proc_capture, proc_platform.
# proc_capture is the only failure carrying a real exit code: the child
# finished and only its text was lost.

print(run("no_such_program.exe"));      # -1

let r := run_process("no_such_program.exe");
print(r.status == proc_not_found);      # true
print(r.code);                          # -1
print(r.output == "");                  # true
```

- `run` answers `-1` when the child could not be STARTED, which a real program
  can also return — so use `run_process` and read `status` to tell them apart.
- On any failure `output` and `error` are empty strings rather than absent.
- There is no background child, no way to stop one, and an argument containing a
  NUL byte reaches the child truncated at that byte.

## Listening on a socket

A program can accept connections on the loopback interface, `127.0.0.1`. It
cannot make one: there is no dialling out, no name lookup, no encryption and no
other interface.

### Opening a listener

```buchar
var l: listener = listen(0, 8);         # 0 asks for a free port
print(l.status == net_ok);              # true
print(l.port > 0);                      # true - the port it was given
let done := l.close();                  # net_ok
```

- `listen(port, backlog)` answers a `listener`. A `port` of 0 asks for a free
  one and `l.port` reports which; a `backlog` of 0 or less asks for the
  platform's default.
- A failed listen answers a listener whose `status` says why, so nothing stops.
- `l.open` is `true` while it holds a socket. `l.close()` answers a
  `net_status`; closing twice answers `net_closed` and is not a failure.

### Nothing waits

```buchar
var l: listener = listen(0, 8);
var c: connection = l.accept();         # answers at once, waiting for nobody

while c.status == net_would_block:      # nothing there yet - ask again later
    c = l.accept();
::

var buf: dynarray[uint8, 4096];
var n: int = c.receive(ref buf);        # how many bytes arrived, 0 for none
while c.status == net_would_block:      # still open, still nothing
    n = c.receive(ref buf);
::
print(c.status == net_closed);          # true once the peer has finished
```

- `l.accept()` answers a `connection` immediately, whether or not one arrived.
  `net_would_block` means none had, and is the ordinary answer - a program
  calls `accept` again next time round its own loop and computes in between.
- `c.receive(ref buffer)` fills a `dynarray[uint8, n]` up to its declared size
  and answers how many bytes arrived.
- Zero bytes means one of two things and `c.status` is what tells them apart:
  `net_would_block` is *nothing yet, ask again*, and `net_closed` is *the peer
  has finished, there will be no more*. Treating them alike either spins
  forever or hangs up on a live connection.

### Sending, and sending again

```buchar
var l: listener = listen(0, 8);
var c: connection = l.accept();

var reply: string = "HTTP/1.1 200 OK";
var sent: int = 0;
while sent < reply.len:                 # a transfer moves what it can
    sent += c.sendtext(reply, sent);    # so the offset is the caller's
::

let half := c.shutdown();               # says "that is all", keeps reading
let gone := c.close();                  # net_ok
```

- `c.send(buffer, offset, length)` and `c.sendtext(text, offset)` answer how
  many bytes left, which may be fewer than asked for. That is success: the
  caller adds the answer to its offset and calls again until nothing is left.
- `c.receivetext(capacity)` answers a `string` of what arrived, empty when
  nothing did.
- `c.shutdown()` says *that is the whole answer* without hanging up, so a peer
  knows the reply is complete and the program can still read what it is sent.
- `c.close()` ends it. A handle left to go out of scope closes itself.

### A listener and a connection are different types

```buchar
let n := l.receive(ref buf);            # error: 'receive' is a connection's
```
```buchar
let a := c.accept();                    # error: 'accept' is a listener's
```
```buchar
c.close();                              # error: the net_status must be used
```

- Only a `listener` accepts; only a `connection` transfers. Both carry
  `status`, `open`, `oserror`, `statustext`, `close()`, `clearstatus()` and
  `setblocking(flag)`.
- `net_ok`, `net_invalid`, `net_would_block`, `net_closed`, `net_in_use`,
  `net_refused`, `net_unavailable`, `net_platform`. `c.statustext` words the
  current one and `c.oserror` carries the operating system's own number.
- A `net_status` a statement throws away is an error, as an `io_status` is.
  The byte counts are not: `receive` and `send` answer a number, and the
  failure they might hide is on `status`, which the loop reads anyway.

## Plotting computed data

`import io.plot.listplot;` draws data a program already holds and writes it as
SVG or PDF, alone or inside an HTML page.

```buchar
import io.plot.listplot;

var t: vector[float, 100];
var u: vector[float, 100];
for i in range(100):
    t[i] = float(i) * 0.1;
    u[i] = exp(-0.3 * t[i]) * cos(2. * t[i]);
::

var p: plot = plot_new(plot_options(
    title="damped oscillator", xlabel="t", ylabel="u(t)",
    xmin=0., xmax=10., ymin=-1.1, ymax=1.1));

plot_add(ref p, t, u, curve_style(width=2.), "u(t)");
plot_epilog_line(ref p, 0., 0., 10., 0., "#999999", 1.);
plot_epilog_text(ref p, 1.4, 0.8, "u(0) = 1", "#c0392b", 12.);

let written: canvas_status = plot_write_svg(p, "damped.svg");
print(plot_ok(written));                     # true

let page: canvas_status = plot_write_html_refresh(p, "live.html", 2);
print(plot_ok(page));                        # true
```

- The caller samples and passes vectors; there is no form that takes a function.
- `plot_add(ref p, x, y, style, label)` pairs its two vectors element by
  element: point `i` is `(x[i], y[i])`. The abscissae are the caller's own and
  need not be evenly spaced, increasing, or even distinct, so a curve may
  double back or close on itself. The shorter of the two vectors decides how
  many points are drawn.
- `plot_options(...)`, `curve_style(...)` — every setting is a field with a
  default, and a caller names only what it changes. Construct these records;
  `var o: plot_options;` zeroes them instead, and a zero width draws nothing.
- A range whose bounds are equal is taken from the data, padded. An explicit
  range crops, and what falls outside it is clipped away.
- `curve_style` carries `colour`, `width`, `dash` such as `"6,3"`, and
  `marker`, a point radius that is 0 for no markers. An empty `colour` takes
  the next entry of `plot_colour`.
- `plot_epilog_line`, `plot_epilog_point`, `plot_epilog_text` and
  `plot_epilog_rect` annotate in data coordinates, so an annotation stays on
  its feature when the range changes.
- `logx` and `logy` are decade axes. A value a log axis cannot represent breaks
  the curve there rather than being drawn somewhere it is not.
- `plot_write_svg` writes a vector document, `plot_write_html` a page, and
  `plot_write_html_refresh(p, path, seconds)` a page that reloads itself — so
  a running solve that rewrites the file is watched while it proceeds.
- `plot_write_pdf` writes the same plot as a PDF.

```buchar
import io.plot.listplot;
import io.plot.canvas;

var x: vector[float, 40];
var y: vector[float, 40];
for i in range(40):
    x[i] = float(i) * 0.25;
    y[i] = x[i] * x[i];
::

var p: plot = plot_new(plot_options(title="y = x^2", xlabel="x", ylabel="y"));
plot_add(ref p, x, y, curve_style(width=2.), "quadratic");

# The same plot in either format. The geometry is computed once, so the two
# documents place everything identically.
let vector_file: canvas_status = plot_write_pdf(p, "figure.pdf");
let web_file: canvas_status = plot_write_svg(p, "figure.svg");
print(plot_ok(vector_file), plot_ok(web_file));   # true true

# The PDF embeds no font and compresses nothing, so it needs no converter and
# no external tool to exist. One pixel is one PDF point.
let status: canvas_status = plot_write_pdf(p, "/nowhere/figure.pdf");
print(plot_ok(status));                           # false
print(status == canvas_open_failed);              # true

# How wide a label is, in the font the PDF names. This is what centres a tick
# label and sizes the legend box.
print(canvas_text_width("Hello", 12.));           # 27.336
```

- Each answers a `canvas_status`; `plot_ok` says whether it arrived. Telling
  the three failures apart needs `import io.plot.canvas;` for the enumerators,
  which also exports `canvas_text_width` and the drawing primitives an epilog
  is made of.

## A run you can step through

`import io.plot.film;` keeps every frame of an evolving solve and writes them
as one page with play, pause and a slider.

```buchar
import io.plot.listplot;
import io.plot.film;

var x: vector[float, 50];
var u: vector[float, 50];
for i in range(50):
    x[i] = float(i) / 49.;
::

# The options are the WHOLE film's: the axes are drawn once, so every frame is
# mapped through them and none of them can move the axes.
var reel: film = film_new(plot_options(
    title="a travelling pulse", xlabel="x", ylabel="u",
    xmin=0., xmax=1., ymin=-0.2, ymax=1.2),
    film_options(interval_ms=60));

for k in range(40):
    let centre: float = 0.1 + 0.02 * float(k);
    for i in range(50):
        let d: float = (x[i] - centre) / 0.08;
        u[i] = exp(-d * d);
    ::
    # `film_plot` hands back a plot already carrying the film's options, so a
    # frame never restates them.
    var frame: plot = film_plot(reel);
    plot_add(ref frame, x, u, curve_style(width=2.), "u(x,t)");
    let kept: bool = film_frame(ref reel, frame);
::

print(film_count(reel));                     # 40
print(film_dropped(reel));                   # 0

let page: canvas_status = film_write(reel, "pulse.html");
print(film_ok(page));                        # true

# A budget a solve runs past keeps what it had and counts the rest, so a long
# run still produces a page that opens.
var short: film = film_new(plot_options(), film_options(max_frames=10));
for k in range(25):
    var f: plot = film_plot(short);
    plot_add(ref f, x, u, curve_style(), "u");
    let kept: bool = film_frame(ref short, f);
::
print(film_count(short));                    # 10
print(film_dropped(short));                  # 15
```

- `film_new(plot_options(...), film_options(...))` takes both records: the
  first is how every frame is drawn, the second is what the page may hold.
- `film_plot(fl)` answers a `plot` already carrying the film's options, and
  `film_frame(ref fl, p)` records one. A frame contributes its series and its
  epilog; the film's options govern everything else.
- The axes, grid, ticks and legend are drawn ONCE and every frame is mapped
  through them, so a frame costs its own data alone. The range covers every
  frame, so a curve that grows does not move the axes under itself.
- The legend names the first frame's series, because it is drawn once.
- `film_options` carries `max_frames`, `max_points`, `interval_ms` and
  `replay`. A film at either limit keeps what it has, answers `false` from
  `film_frame`, counts the refusal in `film_dropped`, and says so on the page.
- `film_count`, `film_points` and `film_dropped` report what was recorded.
- `film_write(fl, path)` answers a `canvas_status` and `film_ok` says whether
  it arrived. The page needs no server and no second file.
- The page's script sets `display` on one frame at a time and computes no
  geometry, so what it shows is what the program drew.
- A film with no frames is still a document, and carries no controls.

## A run you can watch

`import io.plot.serve;` lets a solve answer a browser on the same machine while
it runs, so an update replaces the drawing without replacing the page — and
scroll position and zoom survive it, which a reloading page cannot offer.

```buchar
import io.plot.listplot;
import io.plot.serve;

var x: vector[float, 50];
var u: vector[float, 50];
for i in range(50):
    x[i] = float(i) / 49.;
::

let style: plot_options = plot_options(
    title="a travelling pulse", xlabel="x", ylabel="u",
    xmin=0., xmax=1., ymin=-0.2, ymax=1.2);

# WHAT THE PORT IS, AND WHAT GUARDS IT. The socket is bound to 127.0.0.1 and
# nothing else can be asked for, so nothing off the machine reaches it whatever
# the firewall is set to, and a program has no way to dial out either. But
# loopback is not an authentication boundary: every process on the machine
# reaches the port, including every browser tab the user has open. So the port
# is ephemeral by default - `port` of 0 asks for a free one - and every request
# must carry the token this run minted. The server answers GET and nothing
# else, and no request changes anything, so a browser cannot stop the solve or
# alter a setting. A request whose `Host` does not name this address is
# refused, which is what stops a remote site re-pointing its own name at
# 127.0.0.1 and reading the answers; one carrying an `Origin` from anywhere
# else is refused too. A fixed `port` or a constant `token` gives the first two
# of those up, so ask for a fixed port only when a bookmark is worth it.
var watch: server = serve_start(serve_options(title="a travelling pulse"));
print(serve_ok(watch));                      # true - the port opened
print(serve_port(watch) > 0);                # true - the one it was given
print(serve_url(watch));                     # http://127.0.0.1:<port>/?t=<token>

for k in range(40):
    let centre: float = 0.1 + 0.02 * float(k);
    for i in range(50):
        let d: float = (x[i] - centre) / 0.08;
        u[i] = exp(-d * d);
    ::
    var frame: plot = plot_new(style);
    plot_add(ref frame, x, u, curve_style(width=2.), "u(x,t)");

    # One poll per step. It answers whatever a browser has asked for and
    # returns, and never waits for one: with nobody watching it costs a single
    # call and renders nothing at all.
    let answered: int = serve_poll(ref watch, frame);
::

print(serve_revision(watch));                 # 40 - one per poll
print(serve_refused(watch));                  # 0 - nothing was turned away

# The run is over. `serve_finish` tells the page, which says so and stops
# asking, and `serve_linger` keeps answering without advancing the revision -
# so a reader who opens the URL now still gets the final plot. `serve_stop`
# closes the port; a handle left to go out of scope closes itself.
serve_finish(ref watch);
var last: plot = plot_new(style);
plot_add(ref last, x, u, curve_style(width=2.), "u(x,t)");
for k in range(200):
    let extra: int = serve_linger(ref watch, last);
::
print(serve_stop(ref watch));                 # true
```

- `serve_url` is the address to open and the only spelling guaranteed to reach
  the program: `localhost` resolves to `::1` first on a normal Windows stack
  and this listener is IPv4.
- The revision advances once per `serve_poll`, and the page fetches the drawing
  only when it has moved — so the page updates no faster than the solve polls.
- `serve_port`, `serve_token`, `serve_revision`, `serve_served` and
  `serve_refused` report what happened; a `serve_refused` above zero means
  something asked and was turned away.
- The page draws nothing. It puts the SVG this library produced into an
  element, so what a reader sees is what the program drew.
- Recording and serving are two objects: `io.plot.film` writes a page that can
  be emailed, this answers one that cannot.

### When the port is refused

```buchar
import io.plot.listplot;
import io.plot.serve;

var x: vector[float, 20];
var u: vector[float, 20];
for i in range(20):
    x[i] = float(i);
    u[i] = float(i) * float(i);
::
let style: plot_options = plot_options(title="a solve", xlabel="i");

# A named port is asked for here rather than an ephemeral one, and a named port
# can already be in use. The fallback is ASKED FOR rather than silent, because
# the two regimes need different loops - one polls, one rewrites a file - so a
# substitution made behind the caller's back leaves the loop wrong in whichever
# case it did not get.
var watch: server = serve_start(serve_options(port=8422, title="a solve"));
let watching: bool = serve_ok(watch);
if not watching:
    print(serve_why(watch));                 # the platform's own words
::

for k in range(5):
    var frame: plot = plot_new(style);
    plot_add(ref frame, x, u, curve_style(), "u");
    if watching:
        let answered: int = serve_poll(ref watch, frame);
    else:
        # A page that reloads itself every two seconds. It costs scroll
        # position and zoom on every update and rewrites the whole document
        # however little changed, which is what serving exists to avoid.
        let written: canvas_status = plot_write_html_refresh(
            frame, "solve.html", 2);
        print(plot_ok(written));             # true
    ::
::

if watching:
    let closed: bool = serve_stop(ref watch);
::
```

- There is no silent fallback, because the two regimes need different loops:
  one polls and one rewrites a file.

## Finite volume elements

`import pde.fve;` solves `d/dt e = d/dx(K du/dx) + S` for `k` coupled fields
on a nonuniform 1D mesh; the caller writes `e`, `K` and `S` as listings and
fills them per element in its own loop.

```buchar
import pde.fve;
import math.sparse;
import io.text.format;

# d/dx(K dT/dx) = 0 with K = 1 + T, T(0) = 0, T(1) = 1.
expr fields(tt) = {tt};
expr conduction(tt) = {1. + tt};
expr content_density(tt) = {tt};
expr heating(tt) = {0. * tt};
expr {kk(tt), dkk(tt)} = fve_model_element(conduction(tt), fields(tt));
expr {ee(tt), dee(tt), ss(tt), dss(tt)} =
    fve_model_node(content_density(tt), heating(tt), fields(tt));

var breaks: vector[float, 2] = [0., 1.];        # segment ends: nodes
var mats: vector[int, 1] = [0];                 # one material per segment
var caps: vector[float, 1] = [0.1];             # largest cell per segment
var refine: vector[float, 1] = [0.];
var mesh: fve_mesh1d;
var ok: bool = fve_mesh_graded(breaks, mats, caps, refine, 0.1, 1., ref mesh);
var m: fve_model1d = fve_model_make(mesh, 1);   # 1 field, insulated ends
ok = ok and fve_set_value_end(ref m, 0, 0, 0.); # end 0, field 0: T = 0
ok = ok and fve_set_value_end(ref m, 1, 0, 1.); # end 1, field 0: T = 1
var w: fve_work1d = fve_work_make(mesh, 1);
var u: matrix[float];                           # one row per node
u.resize(fve_nodes(mesh), 1);
let ctl: fve_control = fve_control();
var steps: int = 0;
for it in range(20):
    fve_clear(ref m);                           # refill every iteration
    for el in range(fve_elements(mesh)):
        let um: float = fve_mean(u, el, 0);
        var cv: vector[float, 1] = kk(um);
        var cm: matrix[float, 1, 1] = dkk(um);
        ok = ok and fve_set_element(ref m, el, cv, cm);
        for side in range(2):
            let ui: float = u[el + side, 0];
            var dv: vector[float, 1] = ee(ui);
            var dm: matrix[float, 1, 1] = dee(ui);
            var sv: vector[float, 1] = ss(ui);
            var sm: matrix[float, 1, 1] = dss(ui);
            ok = ok and fve_set_node(ref m, el, side, dv, dm, sv, sm);
        ::
    ::
    let report: fve_report = fve_newton_steady(mesh, m, ref u, ref w, ctl);
    steps += 1;
    if (report.status != ns_success) or fve_newton_converged(report, ctl):
        break;
    ::
::
print(ok, steps <= 6, fmt_fixed(fve_value_at(mesh, u, 0, 0.5), 6));
# true true 0.581139    (exact: sqrt(1 + 3x) - 1 at x = 0.5)
```

- Every `breaks` entry is a node, so a material interface is a node.
- `fve_set_element` takes `K` at the element mean; `fve_set_node` takes `e`
  and `S` at each end node with that element's material.
- `fve_set_present(ref m, el, f, false)` confines field `f`; no row is needed.
- Each `fve_set_*` writer answers `false` on a shape or range mismatch.
- In time: `fve_history_start`, then per step `fve_step_for`, `fve_bdf_make`,
  `fve_predict`, the Newton loop with `fve_newton`, one more fill, and
  `fve_accept`, which answers `false` for a rejected step to retry.
- Build `fve_stepper(...)` and `fve_control(...)`; a bare `var` zeroes them.

## Complete executable program

```buchar
def sum_to(limit: int) -> int:
    var total: int = 0;
    for i in range(limit + 1):
        total += i;
    ::
    return total;
::
print(sum_to(4));
```
