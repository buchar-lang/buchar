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
- Declaration initialization and assignment use `=`; tuple inference uses `:=`.
- Function return types use `->`; integer division is `//`.
- Collection indices are zero-based. Multidimensional indices are comma-separated.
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

### For over a collection

```buchar
for x in values:
    print(x);
::
```

There is no `..<` range operator: numeric loops are written `range(...)`. The
`..` token is a *closed* bound and appears only in view slice specifiers and in
symbolic bounds such as `@int[x = a .. b]`.

### Nested loops and multidimensional index

```buchar
for i in range(3):
    for j in range(2):
        table[i, j] = i * 2 + j;
    ::
::
```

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

There are no closures, but a `let`/`var` at the top level of the file has
*program* lifetime, so a `def` may read and write it. This holds in a program and
in a `module` file alike:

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

The initializer still runs where it is written, in declaration order, so a
top-level value may depend on a statement above it. The same applies through
`expr`: a symbolic expression is expanded into the calling frame, and a leaf it
captures resolves to that top-level storage wherever it is expanded.

A **`view`** (or `ref`) is the exception — it borrows into the frame that declares
it, so it stays a frame local and a `def` cannot read it. Pass it as a parameter.

### Void function and empty return

```buchar
def show(value: int) -> void:
    print(value);
    return;
::
```

### Inferred symbolic-style function

```buchar
expr product(x, y) = x * y;
let result: float = product(3.0, 4.0);
```

A symbolic declaration takes no annotation on either side — the dimension comes
from the body under the actual arguments, and is checked at the slot being
initialised. See *Symbolic expressions are untyped* below.

### Tuple return and unpacking

```buchar
def divmod(a: int, b: int) -> tuple[int, int]:
    return a // b, a % b;
::
var q: int = 0;
var r: int = 0;
q, r = divmod(17, 5);
```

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
let inferred = 7;
```

Integer type names are `int`, `int8`, `int16`, `int32`, `int64`, `uint8`,
`uint16`, `uint32`, and `uint64`. Other primitive types are `float`, `bool`,
`string`, and `void`.

### Mutable and immutable declarations

```buchar
let answer: int = 42;
var counter: int = 0;
counter = counter + 1;
```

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

### Fixed-capacity string

```buchar
type Name = string[32];
var name: Name = "alpha";
var short: string[3];
```

Capacity expressions accept constant integer arithmetic, for example
`string[256 * 2]`. Overflowing writes are rejected or leave the destination
unchanged according to the tested operation.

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
```

### Generic array constructor — syntax/AST only

```buchar
let values = array[int](1, 2, 3);
```

The constructor parses and has an AST/lowering placeholder; use declared
`array[T, extents]` or `dynarray[T, extents]` literals for executable code.

### Dynamic array

```buchar
var matrix: dynarray[int, 2, 3];
matrix[1, 2] = 12;
print(matrix.rank);
print(matrix.dimensions(1));
```

### Runtime-sized dynamic array and resize

```buchar
var n: int = 3;
var data: dynarray[int, n];
data.resize(5);
var grid: dynarray[int, 2, 4];
grid.resize(3, 2);
```

Ranks must match across assignment/resize. Dimensions must be integers.

### Array literal value copy

```buchar
var data: dynarray[int, 3] = [1, 2, 3];
data = [4, 5, 6];
```

### View — non-owning strided slice

`view[T, n1, …, nN]` is a rank-N *borrowed* window onto an `array` or a
`dynarray`. It copies nothing and owns nothing.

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

Bounds are closed, matching `@int[x = a .. b]`. `.rank` and `.dimensions(i)`
read the view's own shape; subscripting and `for … in` work as on any
collection, and writes go through to the source:

```buchar
col[0] = 77;        # t[0, 2] is now 77
for x in col:
    print(x);
::
```

Sources are `array` and `dynarray` only. A `list` or `set` has no dense strided
layout and is not sliceable.

**Lifetime is not checked.** A view borrows its source's buffer, so a later
`.resize(…)` on that `dynarray`, or the source going out of scope, leaves the
view dangling — the same exposure `ref[T]` already has. Keep a view no longer
than the collection it came from.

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
```

Sets accept scalar, string, tuple, list, and record keys where hash/equality are
implemented. A set cannot currently be a set key.

### Quantity, quantity array, and expression type

```buchar
let force: quantity[newton] = 5.0;
var forces: quantity[newton, 3];
expr product(x, y) = x * y;
```

A symbolic declaration is never annotated, and there is no type that names one:
`expr` is a declaration keyword, not a type, and `expression[D]` no longer
exists. Ordinary numeric execution uses `float` or a concrete
dimension/`quantity[D]` type.

### View type — type/semantic surface

```buchar
var window: view[int];
```

General slicing/view construction is not currently executable.

## Operators

### Arithmetic and power

```buchar
let sum = a + b;
let difference = a - b;
let product = a * b;
let quotient = a / b;
let integer_quotient = a // b;
let remainder = a % b;
let power = a ^ 2;
```

### Unary and boolean

```buchar
let positive = +x;
let negative = -x;
let inverse = not flag;
let both = left and right;
let either = left or right;
```

### Comparison

```buchar
let eq = a == b; let ne = a != b;
let lt = a < b;  let le = a <= b;
let gt = a > b;  let ge = a >= b;
```

### Assignment and augmented assignment

```buchar
x = value;
x += 5; x -= 3; x *= 2; x /= 4; x %= 3;
```

### Calls, members, and subscripts

```buchar
let value = function_name(arg1, arg2);
record_value.field = value;
array_value[i] = value;
matrix[i, j] = value;
```

### Range

```buchar
for index in 1 ..< 6:
    print(index);
::
```

## Keywords

Declarations/modules: `let`, `var`, `def`, `type`, `record`, `module`, `import`,
`initialization`, `finalization`.

Control: `if`, `else`, `while`, `for`, `in`, `match`, `case`, `return`,
`break`, `continue`.

Types/literals: `int`, `int8`, `int16`, `int32`, `int64`, `uint8`, `uint16`,
`uint32`, `uint64`, `float`, `bool`, `str`, `string`, `void`, `tuple`, `array`,
`dynarray`, `view`, `list`, `set`, `quantity`, `expression`, `expr`, `true`,
`false`.

Dimensions/rules: `basedim`, `dim`, `unit`, `prefix`, `using`, `rules`, `rule`,
`rebase`, `show`.

Operators/reserved words: `and`, `or`, `not`, `order`.

## Built-ins

### Output and input

```buchar
print(42);
print("value", 42, true);
let line: string = input();
let named: string = input("name: ");
```

### Conversions

```buchar
let i: int = int(3.7);
let f: float = float(3);
let s: string = str(42);
let b: bool = bool(1);
```

### Numeric and mathematical

```buchar
let a = abs(-5);
let lo = min(2, 3);
let hi = max(2, 3);
let rounded = round(3.7);
let down = floor(3.7);
let up = ceil(3.2);
let root = sqrt(9.0);
let trig = sin(pi) + cos(0.0) + tan(0.0);
let inverse: float = asin(0.5) + acos(0.5) + atan(1.0);
let logs = exp(1.0) + ln(e) + log10(100.0);
let safe = expm1(1.e-13) + log1p(1.e-13);
```

`pi` and `e` are values, not callable functions. The inverse circular functions
were added by BUCHAR-3-2X, because `@solve` needs a callee to invert *to* when
it isolates an unknown out of `sin(x) == c`. `expm1(x)` is `exp(x) - 1` and
`log1p(x)` is `ln(1 + x)`, computed without forming the difference or sum that
would cost the answer its digits near zero; `@simplify` rewrites into them.

### String operations

```buchar
let n = len(text);
let joined: string = concat(text, "-x");
let part: string = copy(text, 2, 3);
let at = pos("ph", text);
insert("!", mutable_text, 3);
delete(mutable_text, 2, 2);
```

String/numeric concatenation is accepted with dynamic and fixed strings.

### Dynamic-array members

```buchar
print(data.rank);
print(data.dimensions(0));
data.resize(new_size);
```

### List members

```buchar
items.append(value);
items.insert(index, value);
items.remove(value);
let last = items.pop();
let picked = items.pop(index);
items.extend(other);
items.reverse();
items.clear();
print(items.len);
print(items.capacity);
```

### Set members

```buchar
values.add(item);
values.remove(item);
print(values.contains(item));
print(values.len);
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
import mathutil;
print(scale(4));
```

### Module and exported declaration

```buchar
module mathutil;
def scale(x: int) -> int:
    return x * 4;
::
def _private_helper(x: int) -> int:
    return x + 1;
::
```

Module filename and module name must match. Leading-underscore declarations
are private. Composite globals, parameters, and return values are supported for
implemented arrays, tuples, records, strings, lists, sets, and dynamic arrays.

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

All forms parse and are shape-checked against the operator signature table.
Most operators are **evaluated** by the Symbolic VM and compile to real code;
four rows are not yet — `@latex`, `@eval`, `@units` and `@dimension` — and they
report *"recognised but not implemented yet"* rather than failing as unknown
spellings.

One constraint governs every working example:

- Differentiating `b^e` needs a **numeric constant** `e`.

### Symbolic expressions are untyped

A symbolic declaration is an AST tree of symbols, not a typed value, so it takes
**no annotation on either side** — no result type, no formal types. Both are
refused by the grammar:

```buchar
expr dl(l) = l - L0;             # correct
expr dl(l): meter = l - L0;      # error: refused at the ':'
expr dl(l: meter) = l - L0;      # error: refused at the ':'
```

A formal is dimensionally polymorphic by construction — `expr sq(x) = x*x;` is
`meter^2` for a `meter` and `second^2` for a `second` — so an annotation could
only ever name one instantiation. The dimension is instead **inferred from the
body under the actual arguments** and checked where the result is used:

```buchar
let L0: meter  = 5.;
let L: meter   = 5.2;
expr dl(l)      = l - L0;
var dln: meter = dl(L);         # 0.2 [meter] — the one place a dimension is checked
var bad: second = dl(L);        # error: declared as second, evaluates to meter
```

Because the type is settled at the call, a symbolic call is usable **anywhere an
expression is** — bound to a slot, printed, compared, returned, or passed as an
argument. Plain `float` expressions work too; dimensions are not required:

```buchar
expr f(x) = x + 1.;
print(f(0.5));                  # 1.5
```

A body built from an operator that carries no dimension — a comparison, say — has
no inferable type and is a positioned error at the call site.

### The one symbolic form

```text
@<name> [ '[' <params> ']' ] '(' <operands> ')'

<param> = <name> [ ('=' | ':') <expr> [ '..' <expr> ] ]
```

There is no per-operator grammar. The operand parentheses are **mandatory**, so
the construct is self-delimiting — `@d[x](a) + b` differs visibly from
`@d[x](a + b)`. Binders read uniformly: bare name = positional, `=` binds a
value, `:` binds a count, `..` makes the value a closed range.

The Symbolic VM signature table owns the operator set. Adding an operator does
not add a grammar, lexer, or AST form. Operator names must not be BUCHAR
keywords, which is why integration is `@integrate` (`int` is a keyword).

### `@d` and `@simplify` — evaluated, compile and run

A complete working program. Copy this shape rather than inventing one:

```buchar
basedim SI = meter kilogram second;
dim newton = kilogram * meter / second^2;
dim joule  = newton * meter;

using SI:
    let k: newton / meter = 10.;
    let x: meter = 4.;

    expr energy(xx) = k * xx * xx;                # 10*4*4 = 160
    expr force(xx)  = @simplify(@d[xx](energy)); # 2*k*xx =  80

    let e1: joule  = energy(x);
    let f1: newton = force(x);
    print(e1);
    print(f1);
::
```

Also evaluated: `@d[x:2]` (n-th order), `@d[x, y]` and `@d[x:2, y:3]` (mixed
partials), nesting, unary minus (`@simplify(-@d[x](energy))`), the chain rule
through `sin`/`cos`/`tan`/`exp`/`ln`/`sqrt`, and inlining a symbolic expression
by name or by call. Declaration order does not matter — a symbolic expression
may differentiate one declared later in the same scope.

**Two use forms, and where each is legal.** `energy(x, v)` is an *application*
and is arity-checked against the formals. A bare `energy` is a *reference* to
the whole expression with its formals left free, and it is legal **only as the
entire operand of a symbolic operator** — `@d[xx](energy)` above. Written
anywhere else it would splice the body into the surrounding expression and let
its formals be captured by whatever carries those names there, so it is an
error:

```buchar
expr a(x, y) = x + y;
print(@text(@d[x](a)));   # reference   - ok
print(@text(a(p, q)));    # application - ok
print(@text(a * 3.));     # error: 'a' cannot stand here as a plain symbol
```

Names resolve lexically. Two sibling blocks may each declare `expr h(t) = ...`,
and an ordinary `let`/`var`/parameter of the same name hides an outer symbolic
declaration, making the name an ordinary captured symbol again.

`@simplify` collects like terms (`xx + xx` → `2*xx`), cancels (`xx + xx - xx` →
`xx`), folds constants, and combines like bases (`xx * xx` → `xx^2`). It does
not expand sums — that is `@expand`'s job, and `@expand` is not implemented yet.

It **never folds to a value that is not a number** (BUCHAR/3-2T). `1./0.` stays
`1 / 0` rather than becoming `inf`, `1.0e308 * 1.0e308` stays a product rather
than overflowing to one, and a zero coefficient annihilates a product of numbers
but not an infinity — so `0. * (1./0.)` is `0 / 0`, not `0`. This is the rule
that already kept `sqrt(-1.)` and `ln(0.)` standing, applied everywhere: a
mistake stays visible in the output instead of being baked into a numerical
model as a plausible-looking constant.

### `@text` — evaluated, compiles to a string literal

`@text` renders a symbolic expression at compile time. It is the one operator
that works without dimensions, because it consumes the symbolic call before name
and type resolution:

```buchar
expr energy(k, x) = (1/2)*k*x^2;
expr force(k, x) = -@d[x](energy(k,x));
let force_text: string = @text[mode=plain](force(k, x));
print(force_text);                      # -k * x
```

`mode` is a compile-time enum. `plain` is the default, so bare `@text(e)` means
`@text[mode=plain](e)`. `units` appends one result-unit suffix and needs a
**concrete physical quantity**, so it only works inside `using`:

```buchar
using SI:
    expr force(xx) = @simplify(@d[xx](energy));
    print(@text[mode=plain](force(x)));   # 2 * k * x
    print(@text[mode=units](force(x)));   # 2 * k * x [newton]
::
```

Two behaviours to rely on. `@text` performs **no implicit simplification** —
`@text(x + x)` is `x + x`, `@text(@simplify(x + x))` is `2 * x` — which is how
you inspect what an operator actually produced. And rendering follows the
deterministic term order, not your source spelling, so expect
`sin(x) + cos(x) * 2` rather than the order you wrote.

Unit labels use the same policy as `print(quantity)`: a named dim (`[newton]`),
else the coherent base formula (`[kilogram meter second^-1]`), else
`[dimensionless]`.

### `@log` — evaluated, prints while compiling, then disappears

`@log` is the only operator with **no result**. It prints during compilation and
is then erased — no value, no AST node, no BIR — so it is legal *only* as a
statement of its own, at top level or inside any body:

```buchar
@log("starting");
@log[tag="phase", elapsed]("after the derivative");
@log[file="local/tmp/build.log", rewrite]("--- build start ---");
@log(@text(@simplify(force(k, x))));      # the point of the operator
```

Its purpose is watching a slow symbolic compile make progress, so the message is
usually a rendered expression. `@log(@text(@simplify(e)))` needs nothing special:
the VM rewrites a node's children before the node itself, so `@text` has already
become an ordinary string literal by the time `@log` reads it.

Switches, all optional and all rendered in this fixed order — a bare
`@log("m")` prints exactly `m`:

| Spec | Effect |
| --- | --- |
| `date` | `[2026-07-29]` prefix |
| `time` | `[14:03:21]` prefix (wall clock) |
| `elapsed` | `[+12.345s]` prefix, measured from the start of the Symbolic VM stage |
| `tag="..."` | `[trace]` classification prefix |
| `file="..."` | write to this file instead of the console; path relative to the compiler's working directory |
| `rewrite` | create/truncate the file; without it the file is appended to, and created if missing |

Four rules worth knowing before you use it:

- It fires **once, while compiling, when the VM reaches it**. A `@log` inside a
  `def` body fires once no matter how often that function is called, and prints
  nothing at run time. That is its nature, not a limitation.
- The message must be readable at compile time: a string, a number, `true`/`false`,
  or those joined with `+`. A run-time variable is an error — there is no run
  time yet.
- `rewrite` describes how a log *starts*, so put it on the first `@log` writing
  to a file and let the rest append. Asking to `rewrite` a file another `@log`
  has already opened is an error, because it would discard those lines.
- `@log[type=...]` does not exist — `type` is a BUCHAR keyword and cannot be a
  parameter key. The classification switch is `tag`.

### `@snapshot` / `@save` / `@load` — persisting an expression to a file

One capability, three operators. `@snapshot` and `@save` do the same work and
differ only in **position**: `@snapshot` keeps the expression it saves, so it
belongs in a value slot; `@save` discards it, so it belongs in a statement slot.
Each diagnoses the other's position and names it as the repair, so you cannot get
this wrong quietly.

```buchar
expr energy(k, x) = (1/2)*k*x^2;

# value position: saves and keeps, so the declaration is unaffected
expr force(k, x) = @snapshot[file="local/tmp/force.buex"](-@d[x](energy(k, x)));

# statement position: saves and produces nothing
@save[file="local/tmp/energy.buex"](energy);

# read it back; the operands bind the saved formals
expr again(k, x)  = @load[file="local/tmp/force.buex"](k, x);
expr renamed(a, b) = @load[file="local/tmp/force.buex"](a, b);      # renames
expr applied(t)    = @load[file="local/tmp/force.buex"](2, t + 1);  # substitutes
```

**A `.buex` file is ordinary BUCHAR source** — a module holding the expression as
a symbolic declaration, with its metadata as value declarations:

```buchar
module force;

let _buex_version: int = 1;
let _buex_key: string = "M(N-1,Sk,Sx)";

expr force(k, x) = -k * x;
```

That is the whole format. It is written by the same renderer `@text` uses and read
by the real parser, so a loaded expression is checked exactly as if you had typed
it. The metadata is declarations rather than a comment header because comments do
not survive lexing — they never reach the AST — so a comment header could only be
read by hand-scanning the file. The `_` prefix makes the metadata private under
the module export rule, so this file renamed to `.bu` and imported gives you
`force` alone.

Rules worth knowing:

- **`@load`'s operands are arguments, not the file.** They bind the saved
  formals positionally: a bare name renames, an expression substitutes. Operand
  count must match the saved formal count, and that is checked against the file.
- **The extension must be `.buex`.** A save truncates, so this is what keeps a
  mistyped `file =` from destroying source. `file="x.bu"` is an error.
- **One save per path per compile.** A saved file holds exactly one expression,
  so a second save to the same path is an error rather than an append — the
  opposite of `@log`.
- **`_buex_key` is checked on load**, over the *normal form*. It catches a hand
  edit that changes the expression, or a renderer that emits something the parser
  reads back differently; it ignores mere re-association, which changes nothing.
- Save-then-load in one compile works — the walk is depth-first in source order —
  but a `.buex` from a previous build will satisfy a `@load` whose `@save` you
  deleted. Prefer a checked-in fixture when you mean to cross a real boundary.
- Free names that are **not** formals are captures: they re-bind lexically
  wherever the expression is loaded. `-k * x` saved with formals `(x)` needs a `k`
  in scope at the load site.
- `name="..."` overrides the saved declaration's name; `provenance` adds a
  timestamp declaration, which makes the file non-reproducible — keep it out of
  anything a test compares.

### Substituting symbols — `@substitute`

```buchar
expr energy(k, x)            = 1/2*k*x^2;
expr energy_polar(k, R, phi) = @substitute[x = R*phi](energy);
expr torque(k, R, phi)       = -@d[phi](energy_polar);
```

`@substitute[a = <expression>, ...]` replaces named symbols. The operand is a
bare declaration reference — the same position `@d` uses — and the result is an
ordinary symbolic declaration body, so it composes under further operators and is
dimension-checked where it materialises.

Rules worth knowing:

- **Symbols, not calls.** `[sin = ...]` does not rewrite `sin(x)`; a callee is a
  name, not a symbol.
- **Simultaneous, single-pass.** `[a = b, b = a]` swaps, key order never matters,
  and `[x = x + 1]` applied to `x^2` gives `(x + 1)^2` — replacements are never
  re-substituted.
- **No implicit simplify.** Compose it: `@simplify(@substitute[...](e))`.
- **A key that binds nothing is accepted and does nothing.** Which symbols an
  operand has is computed, not known at the site — the chain rule applies one
  uniform map to every partial derivative, and differentiation erases variables
  (`@d[A](A + B^2)` is `1`, so both keys of `[A = …, B = …]` bind nothing there).
  A misspelled key is therefore a silent no-op; use `@text` to inspect.
- **A replacement is read in value position**, so a bare symbolic-declaration
  name is refused there: write `other(t)`, not `other`.
- Substitution may introduce free symbols the operand never had — above, `x`
  leaves and `R` and `phi` arrive as the new declaration's formals. That is the
  point of it.

### Rewriting by shape — `@replace`

`@substitute` generalised from a symbol to a shape. The bracketed names are the
**pattern variables**; the operands after the first are `pattern == replacement`
**rules**, tried in written order with the first match winning.

```buchar
expr pair(x, y) = sin(x) + cos(y);

@text(@replace[A](pair(x, y), sin(A) == A))        # x + cos(y)
@text(@replace(pair(x, y), sin(x) == 0.))          # 0 + cos(y)  — no implicit simplify
@text(@replace[A](pair(x, y), sin(A) == 1., sin(A) == 2.))   # 1 + cos(y)
```

The surface follows `@solve`'s rather than `@substitute`'s because a parameter
key is a single identifier, so a pattern cannot be one — `@replace[sin(A) = A]`
does not parse. The `==` is punctuation that already exists, not a comparison,
and is never evaluated as one.

Rules worth knowing:

- **Syntactic, over the term as written.** No implicit simplify on either side,
  so it composes over `@simplify`: `@simplify(@replace[...](e, r))`. Note that
  `x + y + z` is `(x + y) + z`, so `A + B` binds `A` to the nested sum.
- **Single-pass and non-repeating** — `ReplaceAll`, not `ReplaceRepeated`. A
  replacement is never descended into, so `sin(A) == sin(sin(A))` terminates and
  no two rules can oscillate.
- **A repeat variable must agree with itself**, by canonical key: `A + A`
  matches `sin(x) + sin(x)` and refuses `sin(x) + cos(y)`.
- **Sums and products match by first fit, no backtracking, exact arity.** This
  is the AC-matching refusal: in `x + sin(y) + z`, the rule `sin(A) + z == A`
  does *not* fire, because as written the term is `(x + sin(y)) + z` and the two
  summands are not siblings. Reach for `@simplify` when the question is
  algebraic.
- **Five errors, none of them satisfiable by any operand**: an operand that is
  not a `pattern == replacement` rule, no rule at all, a bare pattern variable as
  a pattern (use `@substitute`), a replacement variable the pattern never binds,
  and a variable named twice. A rule that merely *matches nothing* is accepted.

### `@simplify` and `@canonical` — evaluated

Both run on one engine and differ in whether the answer is chosen or fixed.

```buchar
# @canonical always returns the expanded normal form. Equal expressions render
# alike, so it is the equivalence test.
@text(@canonical((x + y)^2))              # 2 * x * y + x^2 + y^2
@text(@canonical(x^2 + 2.*x*y + y^2))     # 2 * x * y + x^2 + y^2

# @simplify generates candidate spellings — structural, expanded, and Horner —
# and returns the one its goal ranks first: expansion that cancels wins,
# expansion that merely redistributes loses.
@simplify((x + y) - (x + y))     # 0
@simplify(x * (y + 1.) - x * y)  # x
@simplify((x + y)^2)             # (x + y) * (x + y)  — expanding costs more
@simplify(3. * (x + y))          # 3 * (x + y)        — unchanged
```

The Symbolic VM prepares expressions for **numerical evaluation**, so speed and
accuracy rank above readability — expanding `(x + y)^2` would add operations and
a cancellation hazard at `x ≈ -y`. Atoms are canonicalised inside, so
`sin(x + x)` and `sin(2*x)` are the same atom and cancel.

The Pythagorean identity is applied by the same layer, so all three of
`@simplify`, `@canonical` and `@expand` see it:

```buchar
@simplify(sin(x)^2. + cos(x)^2.)            # 1
@simplify(a*sin(x)^2. + a*cos(x)^2. + b)    # a + b
@simplify(sin(2.*x)^2. + cos(x + x)^2.)     # 1  — same atom
@simplify(sin(x)^2. + 2.*cos(x)^2.)         # unchanged — not the identity
```

It is a monomial-map lookup, not a `@replace` rule: the second line has three
summands, which is the AC-matching the matcher refuses. Only an exponent of
exactly `2` participates.

### `@simplify[goal = ...]` — which criterion ranks the candidates

Two correct spellings can disagree about which is better and only the call site
knows which it wants, so the criterion is a parameter (BUCHAR-3-2H).

```buchar
@simplify[goal = speed]((x + 1.) * (x - 1.))      # x * x - 1
@simplify[goal = accuracy]((x + 1.) * (x - 1.))   # (x - 1) * (x + 1)
@simplify[goal = structure]((x + 1.) * (x - 1.))  # x^2 - 1

# Both numeric goals nest and strength-reduce; neither is a trade-off.
@simplify(a*x^3. + b*x^2. + c*x + d)   # ((a * x + b) * x + c) * x + d
@simplify(1. / x^3.)                   # 1 / (x * x * x)
@simplify(x^0.5)                       # sqrt(x)

# Only `accuracy` pays an operation to keep the digits.
@simplify[goal = accuracy](1. - cos(x))               # 2 * sin(0.5*x) * sin(0.5*x)
@simplify[goal = accuracy](sqrt(x + 1.) - sqrt(x))    # 1 / (sqrt(x + 1) + sqrt(x))
@simplify(exp(x) - 1.)                                # expm1(x)  — cheaper AND safer
@simplify(ln(1. + x))                                 # log1p(x)  — likewise
```

`accuracy` is the default: at `x = 1e-13`, `1 - cos(x)` evaluates to exactly `0`
and the half-angle form to the correct `5e-27`. `goal` names a **criterion, not
a rewrite set** — every candidate is generated whatever the goal says, so a
rewrite that does not pay at a site is simply not chosen. `structure` is the
only spelling that returns an `^`-bearing form (`@canonical`/`@expand` expand,
`@text` renders the *un*simplified input) and reproduces pre-3-2H output.

### `@expand`, `@collect`, `@coefficient` — evaluated

Three readings of the same canonical form; none carries algebra of its own.

```buchar
@expand((x + y) * (a + b))        # a * x + a * y + b * x + b * y
@expand((2. * x)^0.5)             # (2 * x)^0.5  — unlicensed power untouched

@collect[x](a*x + b*x + c)        # (a + b) * x + c   — coefficient stays a sum
@collect[x](a*x^2. + b*x + c)     # b * x + a * x^2 + c
@collect[x, y](a*x*y + b*x*y + a*x + c)   # a * x + (a + b) * x * y + c

@coefficient[x:2](a*x^2. + b*x + c)   # a
@coefficient[x](a*x^2. + b*x + c)     # b
@coefficient[x:0](a*x^2. + b*x + c)   # c   — the terms free of x
@coefficient[x:3](a*x^2. + b*x + c)   # 0   — absent, not an error
```

`@expand` and `@canonical` return the same term: in this engine the expanded
form *is* the canonical form. They stay separate operators because `@canonical`
is the equality test and `@expand` is the named inverse of `@factor`.

`@collect`'s output shape is fixed — `(coefficient) * x^n`, powers ascending,
constant group last — and the coefficient is never redistributed. Both
name-taking operators reject a duplicate name and a name that occurs only as a
callee (`@collect[sin](sin(x) + 1)`); a name occurring nowhere is accepted and
matches nothing.

### `@limit` and `@series` — evaluated

```buchar
expr sinc(x) = sin(x)/x;

print(@text(@limit[x = 0.](sinc)));                    # 1
print(@text(@series[x = 0., order = 5](sin(x))));      # x - x^3 / 6 + x^5 / 120
print(@text(@series[x = p, order = 2](sin(x))));
# sin(p) + cos(p) * (x - p) - sin(p) * (x - p)^2 / 2
```

`@limit[x = a](expr)` evaluates at a point. It is not substitution: it detects
`0/0` and `infinity/infinity` and resolves them by L'Hôpital's rule, so a
removable singularity gets its true value. Substituting instead reports the
*form* — `@simplify(@substitute[x = 0.](sin(x)/x))` is `0 / 0` — because a form
is not a value, and turning one into the other is what needs a limit. Before
BUCHAR/3-2T that same route returned `0` **silently**, which is the sharper
reason this is an operator.

It **declines rather than guessing**, and the diagnostic says which case it hit:
a pole (`1/x` at `0`), a domain error (`ln(x)` at `0`, naming the call), a call
whose argument diverges (`sin(1/x)` at `0`), a `0 * infinity` product that is not
written as a quotient, or a point that mentions the limit variable. A guessed
limit compiles into a numerical model and is never seen again.

`@series[x = p, order = n](expr)` is the truncated Taylor expansion, and each
coefficient is the **limit** of the corresponding derivative at `p` — the
definition taken literally, which is what lets it expand `sin(x)/x` about `0`
at all. Terms ascend in degree, `k!` stays an explicit divisor, and zero
coefficients are dropped. There is no implicit simplify: `@series` produces the
expansion and `@simplify` chooses the numerical shape for it, with a goal.

```buchar
print(@text(@simplify[goal = speed](@series[x = 0., order = 4](sinc))));
# (0.008333333333333333 * x * x - 0.16666666666666666) * x * x + 1
```

That pair is the intended workflow: an expression that cannot be evaluated at
the point it matters, replaced by one that is accurate *and* cheaper.

Out of scope in this cut, each with a diagnostic rather than a wrong answer:
one-sided limits (`from = above|below` is where the surface will go), limits at
infinity, and rewriting a `0 * infinity` product into a quotient.

There is no `method = numeric|symbolic` switch, deliberately. A symbolic point
already folds nothing — `@series[x = p, ...]` above is proof — so the switch
could only change the answer where the point is numeric, and there the unfolded
form is the pessimised one: BUCHAR runs no middle-end optimiser, so a `cos(0.)`
left in a materialised expression is a real libm call on every evaluation. When
you want to *see* the unevaluated shape, that is what `@substitute` and `@text`
are for — and being a string, the result cannot reach the back end at all.

### `@numerator`, `@denominator`, `@together` — evaluated

```buchar
expr rate(x, y) = 1./x + 1./y;

print(@text(@numerator((a/b) * (c/d))));      # a * c
print(@text(@denominator((a/b) * (c/d))));    # b * d
print(@text(@together(rate)));                # (x + y) / (x * y)
print(@text(@denominator(@together(rate))));  # x * y
```

`@numerator` and `@denominator` **partition** the expression; they never rewrite
it. `@numerator(e) / @denominator(e)` is `e` for every `e`, and that law is the
whole specification — it is why `@denominator(sin(x))` is `1`, and why
`@denominator(1./x + 1./y)` is **also** `1`. A sum has no common denominator
until someone computes one.

`@together` is who computes one, and the composition on the last line above is
the reason the operators earn their place: **the roots of the denominator are
the singularities**, so `@text(@denominator(@together(e)))` answers "where does
my model blow up".

Three things to know before they surprise you:

- **A numeric divisor is invisible.** `@denominator(x / 2.)` is `1` and
  `@numerator(x / 2.)` is `0.5 * x`, because `simplify` folded `2.^-1` into the
  coefficient first. Likewise `@together(x/2. + y/3.)` has nothing to combine.
- **`@together` does not reduce.** `@together(x/y + x^2./y)` is `(x^2 + x) / y`;
  cancelling a factor shared with the denominator needs polynomial GCD, which
  `@factor` does not do either — `@factor(@together(x/y + x^2./y))` is
  `x * (x + 1) / y`, factored but still not reduced.
- **They read the simplified form, not the shape you wrote.** This is the one
  place they differ from `@substitute` and `@text`, and it is not a preference:
  `a / b` is stored as `a * b^-1`, so on the written shape `(a/b) * (c/d)` has no
  top-level negative exponent at all and would report no denominator.

The common denominator is the LCM, so `@together(1./(x*y) + 1./(y*z))` is
`(x + z) / (x * y * z)` rather than `(y*z + x*y) / (x*y^2*z)`. `@together` works
bottom-up (it combines a sum under a reciprocal, inside a call, or beside a
factor), leaves a sum with no denominators alone rather than wrapping it as
`(x + y) / 1`, and is undone by `@expand`.

### `{...}` listings — `@table`, `@sum`, `@product`, `@part`, `@length`

A **listing** is a compile-time sequence of expressions. It is a second kind of
VM value, not a type — specifically **not** the runtime `list[T]`, which it can
never become. Write it with braces; `[a, b]` is the runtime array literal and
means something else.

```buchar
expr F(x) = {x^2., sin(x), 13.};

print(@text(F));                          # {x^2, sin(x), 13}
print(@text(@length(F)));                 # 3
print(@text(@part(F, 1)));                # sin(x)
print(@text(@sum(F)));                    # sin(x) + x^2 + 13
print(@text(@table[i = 0..2](i * i)));    # {0, 1, 4}
print(@text(@sum[i = 1..3](i * x)));      # 6 * x
print(@text(@product[i = 1..4](i)));      # 24
```

Ranges are closed at both ends (`0..2` is three elements), and several indices
build a nested listing — the shape a Jacobian needs:

```buchar
print(@text(@table[i = 0..1, j = 0..1](i * 10. + j)));  # {{0, 1}, {10, 11}}
print(@text(@part(@table[i = 0..1, j = 0..1](i * 10. + j), 1, 0)));  # 10
```

**`@d[wrt = e]` computes the differentiation variable; a listing makes it the
gradient.** `@d[x]` takes a *name*, so the variable cannot be computed — a
parameter key is a single identifier terminal.

```buchar
expr r(x, y, z) = {x, y, z};
expr f(x, y, z) = x^2. + y^2. + z^2.;

print(@text(@d[wrt = r(x, y, z)[1]](f)));   # 2 * y
print(@text(@d[wrt = r(x, y, z)](f)));      # {2 * x, 2 * y, 2 * z}

expr grad3(v) = @d[wrt = v](f);             # no dimension in the body
print(@text(grad3({x, y, z})));             # {2 * x, 2 * y, 2 * z}
```

**A listing OPERAND differentiates elementwise, and the two together are the
Jacobian.** One law covers every combination:
`shape(result) = shape(operand) ⊗ shape(wrt)` — so `J[i][j]` is `∂F_i/∂V_j`,
**rows are functions and columns are variables**.

```buchar
expr F(x, y) = {x^2., x*y};
expr V(x, y) = {x, y};

print(@text(@d[wrt = V(x, y)](F(x, y))));   # {{2 * x, 0}, {y, x}}
print(@text(@length(@d[wrt = V(x, y)](F(x, y)))));   # 2 — the row count
print(@text(@d[x](F(x, y))));               # {2 * x, y} — tangent vector
```

A scalar on either side simply drops that level, which is why the gradient above
and the tangent vector here are the same rule and not three. Nesting recurses to
the leaves, and the `wrt` listing stays flat — a listing of *variables*.

Three rules that will otherwise surprise you:

- **Renamed coordinates need the function applied first.** A bare reference
  leaves formals free under their *declared* names, so
  `@d[wrt = r(p,q,s)](f)` is `{0, 0, 0}` — correct, `f` has no `p`. Write
  `@d[wrt = r(p,q,s)](f(p,q,s))` to get `{2*p, 2*q, 2*s}`.
- **`@d[x, wrt = v]` is refused.** They are alternatives, not halves of a mixed
  partial.
- **You cannot pass an expression as an argument.** `expr grad(g, v) = ...;`
  cannot be called as `grad(f, ...)` — a symbolic expression may only be the
  whole *operand* of an operator, never a call argument. Fix the function in the
  body (as `grad3` does) until `derive` (3-3) lands.

**Use `r[i]`, not `@part`, to take a listing apart inside an `expr` body.** This
is the pattern for writing a symbolic procedure over a vector argument:

```buchar
expr rv(x, y, z) = {x, y, z};
expr pe(r)       = 10. * r[2];
expr norm2(r)    = r[0]*r[0] + r[1]*r[1] + r[2]*r[2];

print(@text(pe(rv(a, b, c))));                    # 10 * c
print(@text(@simplify(@d[a](norm2(rv(a,b,c)))))); # 2 * a
```

`expr pe(r) = 10. * @part(r, 2);` **does not work**, and the reason is worth
knowing because it looks like it should: `@part` is a symbolic operator node, so
the rewrite walk evaluates it at *declaration* time, when `r` is still a free
symbol. A subscript is an ordinary node the walk ignores, so it resolves later —
at the call, once `inlineDeclaration` has bound the formal to a real listing.
`u[1][0]` and `u[1, 0]` both mean `@part(u, 1, 0)`.

Rules worth knowing before writing any of this:

- **Every bound is a compile-time constant** — a literal, a `let` constant, or
  arithmetic over them. A `var` is a positioned error, because a listing's size
  must be known while the program is compiled.
- **`@length` sizes real storage**, and needs no special syntax:
  `var jac: array[float, @length(F), @length(V)];` compiles. It is unrelated to
  the runtime `len` builtin.
- **A listing leaves the VM only into a collection.** A declared `list`,
  `array`, `dynarray` or `tuple` says what shape it takes; a scalar slot does
  not, so `let bad: float = @table[...](i);` and `let lit: float = {1., 2.};`
  are still errors naming the repair. Use `@part` or `@length` for one value
  out. See the next section for the shapes.
- **`@part`'s index is an operand, not a parameter** — `@part(L, 1)`, never
  `@part[1]`, because a parameter key must be an identifier.
- **`@integrate` declines a listing** rather than distributing over it; apply it
  to an element. `@d`, `@simplify`, `@substitute`, `@replace` and `@together` do
  map elementwise — `@d` under the law above, which is why it needed a decision
  rather than a default.
- **A Jacobian is bounded like any listing.** More than 4096 entries is a
  positioned error naming both factors, because 4096 rows of derivatives is a
  compile that looks like a hang.
- **Empty folds give the identity**: `@sum({})` is `0`, `@product({})` is `1`.
- **`@sum`/`@product` also take a listing with no index** — `@sum(F)` — which is
  how a `@table` result is folded without naming its index twice.

The reason these are compile-time operators rather than runtime loops: an
assembled functional has to be **differentiated** afterwards, and `@d` works on
the term algebra. A sum built by a runtime `for` is code, not a term, so no later
symbolic step could see inside it.

### Getting a whole listing out — into a `list`, `array`, `dynarray` or `tuple`

**The declared type chooses the shape.** Three surfaces all work — an operator
result, a written `{...}` literal, and a call to a listing-valued `expr`:

```buchar
expr F(x) = {x, 2 * x, 3 * x};
var n: int = 5;

var a: array[float, 3]   = @table[i = 0..2](i);   # operator result
var b: array[int, 2, 2]  = {{1, 2}, {3, 4}};      # written literal
var c: list[int]         = F(n);                  # expr reference
var d: tuple[int, int]   = {7, 8};
```

**With no annotation you get a nested `list`, and the reason is raggedness.** A
listing may have rows of different lengths, and no `array[T, n, m]` holds one:

```buchar
expr diagonal_mischmasch(a) = {{a}, {a + 1, a + 2}, {a + 3, a + 4, a + 5}};
var rag := diagonal_mischmasch(0);   # list[list[int]], lengths 1, 2, 3
```

Re-shaping afterwards is explicit, through the ordinary conversion constructors
(`array[int, 3, 2](lst)`, `list[int](tab)`) — BUCHAR has no implicit conversion
between collections.

Four rules worth knowing before you rely on this:

- **Ragged lengths are fine; mixed DEPTH is not.** `{1, {2, 3}}` has no element
  type — no `list[T]` holds both an `int` and a `list[int]` — and is a
  positioned error.
- **A ragged listing into a declared `array`/`dynarray` is refused**, because
  those have fixed extents. Declare a `list`, or convert afterwards.
- **The leaf type comes from the declaration when there is one.**
  `array[float, 3] = @table[i = 0..2](i)` gives `0. 1. 2.`, not integers. With
  no annotation, all-integral leaves infer `int` and anything else `float`.
- **A listing-valued `expr` call takes only a variable or a number as an
  argument.** Each element of the result repeats its arguments, so an effectful
  argument would run more than once — `F(bump())` is refused. Bind it to a
  variable first. (A scalar `expr` call has no such limit: it substitutes a
  value lowered exactly once.)

### `@factor` — the operator that is allowed to fail

`@expand`'s named inverse, and the only rewriting operator that can decline.
Expansion is total; factoring is a search that can come back empty. Full
multivariate factorisation (Hensel lifting) is **permanently out of scope**, and
could not be built here anyway — the monomial map's coefficients are `double`,
so there is no exact integer domain to lift in. Four rules, and they are the
whole list:

```buchar
print(@text(@factor(6.*x + 9.*y)));            # 3 * (2 * x + 3 * y)
print(@text(@factor(a*sin(x) + b*sin(x))));    # sin(x) * (a + b)
print(@text(@factor(0.5*m*v^2. + m*g*h)));     # m * (0.5 * v^2 + g * h)
print(@text(@factor(x^3. - 6.*x^2. + 11.*x - 6.)));  # (x - 3) * (x - 2) * (x - 1)
print(@text(@factor(x^4. + 2.*x^2. + 1.)));    # (x^2 + 1)^2
print(@text(@factor(x^2. - y^2.)));            # (-y + x) * (x + y)
```

Numeric content (integral coefficients only — `0.3` is not exact in binary, so
`0.3*x + 0.6*y` gets none), the common monomial (least exponent per atom, and an
*atom* is anything the polynomial view cannot look inside, which is why `sin(x)`
comes out), univariate square-free plus rational roots over an exact integer
coefficient vector, and the two-term difference of squares and sum or difference
of cubes.

Two things to know before they surprise you:

- **A decline is an error, not a quiet return.** `@factor(x^2. + 1.)` fails the
  compile. It has to: a decline and an already-factored expression both return
  the operand, so a silent decline would leave you unable to tell *this is
  irreducible* from *this engine does not factor that*. `x^2. - 2.` declines for
  the same reason it looks like it should not — its factors are irrational and
  would not re-expand to the input.
- **Being provably finished is not a decline.** `@factor(x + y)` and
  `@factor(3.*x)` succeed and return themselves: total degree one has no
  non-trivial factorisation over any ring, and a monomial is already a product.

`@factor` is also one of `@simplify`'s **ranked candidates**, so factoring
happens where it pays and nowhere else — `@simplify(a*x + b*x)` is `x * (a + b)`
(one operation saved) while `@simplify(6.*x + 9.*y)` is left alone (factoring
would cost one). `@simplify(x^2. - 1.)` is `(x - 1) * (x + 1)` under the default
`accuracy` goal and `x * x - 1` under `goal = speed`.

### `@integrate` — antidifferentiation that declines rather than approximating

```buchar
print(@text(@integrate[x](2.*x + 3.)));            # 3 * x + x^2
print(@text(@integrate[x](1./(3.*x + 1.))));       # ln(3 * x + 1) / 3
print(@text(@integrate[x](x*exp(x))));             # exp(x) * x - exp(x)
print(@text(@integrate[x = 0. .. 2.](2.*x + 3.))); # 10
```

The supported table is linearity, the power rule, `1/u`, and `exp`, `sin` and
`cos` at a **linear** argument, plus integration by parts for a polynomial times
one of those. There is **no constant of integration** — `C` could not be bound at
the call site, and materialising a symbol you never wrote would be reported as an
unknown identifier.

- **A decline is an error, not a quiet answer.** `@integrate[x](sin(x)*cos(x))`
  fails with a positioned diagnostic naming the scope, even though that integrand
  has an elementary antiderivative. Numeric quadrature is deliberately **not** a
  silent fallback (DG-3-H): it would fold to a literal at compile time and cost no
  runtime call, but it would change what the operator *returns* from a formula to
  an approximation with unstated error, invisibly.
- **Every answer is verified by differentiation** before it is returned, the way
  `@factor` verifies by re-expansion. A rule-table slip becomes a decline, never a
  wrong formula compiled into your model.
- **Iterated integrals** repeat the slot, applied left to right = innermost
  first. A bound may be a function of a variable integrated *later*, which is what
  makes a non-rectangular region expressible:
  `@integrate[y = 0. .. x, x = 0. .. 1.](x + y)` is `0.5`, the integral over the
  triangle. The reverse — a bound naming a variable already integrated out — is an
  error.

### `@solve` — equations, systems, and the tangent solve

```buchar
print(@text(@solve[x](2.*x - 6.)));                        # 3
print(@text(@solve[x](2.*x == 6.)));                       # 3 — the same equation
print(@text(@solve[x](x^2. - 4.)));                        # {-2, 2}
print(@text(@solve[x, y](x + y == 3., x - y == 1.)));      # {2, 1}
print(@text(@solve[x, y](a*x + b*y - p, c*x + d*y - q)));  # Cramer's rule
```

An operand is an **equation**: a bare expression is a residual (`= 0` implied),
and `a == b` is dissolved to `a - b` where it is written. Several operands are a
system, and a listing operand contributes its elements — so `@solve[wrt = V](E)`
takes both halves as listings and states no count anywhere:

```buchar
expr solve_for(vars, eqs) = @solve[wrt = vars](eqs);
print(@text(solve_for({x, y}, {x + y - 3., x - y - 1.})));   # {2, 1}
```

- **The result shape is a law**, the one `@d` already obeys:
  `shape(result) = shape(branches) (x) shape(wrt)`, with each degeneracy dropping
  its level. One unknown with one solution is a scalar; a quadratic is a listing
  of two roots, negative branch first; a square system is a listing in the order
  the unknowns were written.
- **Two slots, two evaluation times.** `@solve[x]` names an unknown while it is
  still free; `@solve[wrt = V]` waits until `V` is bound, so it defers inside an
  `expr` body exactly as `@d[wrt = v]` does. Not both at once. The positional
  slot is a **set** — solving twice has no meaning — unlike `@d[x, y]`.
- **`==` reaches exactly as far as the operand it stands in.** A declaration body
  is read as a term and no term holds an equation, so `expr eq(x) = x == 1.;` is
  refused; name the **residual** instead. A system a `@table` built is residual
  by construction for the same reason.
- **Scope:** linear systems (Cramer's rule, symbolic entries), univariate degree
  1 and 2 after clearing denominators, and an unknown **isolated by inverting a
  chain** of calls and odd powers:

  ```buchar
  print(@text(@solve[t](exp(-t/tau) == 0.5)));   # 0.6931471805599453 * tau
  print(@text(@solve[x](sin(2.*x + 1.) - c)));   # -0.5 * (-asin(c) + 1)
  ```

  Isolation needs the unknown to occur **exactly once**, and inverts only
  injective calls — `abs`, `floor`, `ceil`, `round` and `trunc` are permanently
  absent, and an even power belongs to the polynomial path, which answers it with
  *both* roots. **Principal branch only**: `sin(x) == c` returns `asin(c)`.
  Degree 3 is declined because Cardano's form is numerically *worse* than the
  iteration it would replace; nonlinear systems need a runtime solver; numeric
  root-finding is never a silent fallback.
- **Every answer is verified by substituting it back**, so a rule slip is a
  decline rather than a wrong formula — and a cleared denominator cannot invent a
  root.
- **`@solve` decides, `@simplify` presents.** The cancellation-safe quadratic
  formula needs the *sign* of `b`, which is a branch and not an expression, so no
  expression-valued operator can emit it.

### Not evaluated yet — parse + shape-check only

```buchar
let latex_form = @latex(expression);
let units_form = @units(expression);
let dimension_form = @dimension(expression);
let evaluated = @eval[x=2, y=3](expression);
```

`@eval` shares `@substitute`'s parameter surface and will be built on it: it adds
numeric folding, and a result that is a value when every free symbol is bound and
a new expression when only some are. Until then, use `@substitute`.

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
