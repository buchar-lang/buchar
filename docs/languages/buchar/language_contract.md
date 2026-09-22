<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Language Contract

This document is the authoritative specification of the BUCHAR language design.
It records settled decisions only. Rationale lives in
`design_visions_and_plans.md`; implementation history lives in the phase logs
and Git. Open work is derived from this contract rather than stored here.

Source spelling and mutation-signalling conventions are governed by the
[BUCHAR Style Contract](buchar_style_contract.md).

This contract separates implemented behavior from future plans. Text marked
**Implemented now** describes current grammar and semantic behavior under
`languages/buchar/`. A future form is labelled explicitly and is not accepted
source syntax. Current support is established by canonical grammar/JSON,
handwritten language source, and active parity cases rather than by roadmap
prose.

---

## 1. Language Identity

BUCHAR is a Python-inspired, strictly typed, compiled language for scientific
computing and AI-assisted numerical modelling. It is not a dynamically typed
Python clone. Its design priorities are:

- Static type safety, including physical dimension consistency
- Symbolic expressions as compile-time objects (not a general CAS)
- Explicit mutability; immutable by default
- Compact, unambiguous syntax suited to AI code generation and review
- Direct mapping to efficient native code via LLVM

---

## 2. Syntax Rules

| Rule | Value |
|---|---|
| Simple statement terminator | `;` (optional on the last statement of a compound block) |
| Compound block opener | `:` (after implemented block forms such as `def`, `if`, `while`, `for`, `match`, `case`, `using`, `rules`, `rebase`, and `show`) |
| Compound block closer | `::` (on the same line as the last statement, or on its own line) |
| No `end` keyword | `::` is universal; `end` is not part of the language |
| Symbolic operator prefix | `@` |
| Type-inferred declaration operator | `:=` |
| Assignment to an existing mutable binding | `=` |

The lexer does not distinguish whether `::` appears on the same line as the last
statement or on the following line.

---

## 3. Declaration Model

```
def    = executable algorithm (statement body)
let    = immutable value
var    = mutable value
expr   = symbolic expression (an AST tree of symbols)
derive = compile-time recipe producing symbolic expressions
```

Each declaration keyword names exactly one kind of thing, and the first token of
a declaration says which. `let` used to cover both an immutable value and a
symbolic expression, leaving the reader to tell them apart by a `(` several
tokens later; `expr` (BUCHAR/1-8) ended that.

### Runtime functions

```buchar
def name(param: type, ...) -> returnType:
    statement;
    statement;
    lastStatement
::
```

#### Frames and top-level storage

BUCHAR has no closures. A `def` body is a call frame of its own, so it can read
and write only:

- its **parameters** and its own locals, including those of any block nested
  inside it;
- **top-level values** — a `let`/`var` at the top level of the file. These have
  program lifetime, not frame lifetime.

A program's top level and a `module` file's top level mean the same thing
(BUCHAR/1-7): both give their `let`/`var` declarations program-lifetime storage,
so a `def` may read and write them. A module additionally *exports* its
top-level values to importers; a program's stay private to the file.

```buchar
let factor: int = 3;
var calls: int = 0;

def scale(n: int) -> int:
    calls = calls + 1;     # a write is visible to the program afterwards
    return n * factor;     # and a read sees the top-level value
::
```

Only the *storage class* is program-wide — the initializer still runs where it is
written, in declaration order, so a top-level value may depend on a statement
above it. This also reaches through a symbolic expansion: an `expr` body is
substituted and lowered into the *calling* frame, and a leaf it captures resolves
to the same top-level storage wherever the expansion stands.

**The one exception is a borrowed descriptor.** A `view` (and a `ref`) refers into
storage owned by the frame it borrows into, so it cannot be given program-lifetime
storage and stays a frame local. Reading one from inside a `def` is rejected with
a source-positioned diagnostic; pass it as a parameter instead. A module declines
the same types, so moving it there does not help.

### Immutable value

```buchar
let name: type = expr;
```

### Immutable symbolic expression

```buchar
expr name(formal, ...) = expr;
expr name              = expr;   # nullary: a symbolic constant
```

The `expr` keyword is the discriminator: a declaration's kind is settled by its
first token, not by a `(` further along the line.

The formal list is **optional**. It was mandatory until BUCHAR/3-3, on the
reasoning that an expression with no formals is a value and `let` declares those.
A `derive` body binds locals that have no formals of their own — they inherit the
recipe's — and `<formal_list>` requires at least one name, so the bracket had to
become optional for the body form to be expressible at all. The accepted
consequence is that `expr k = 3.;` is legal at top level too: a nullary symbolic
constant, which differs from `let k = 3.;` in being a compile-time symbol rather
than a runtime value.

A symbolic expression is an **AST tree of symbols, not a typed value**. It
therefore carries no annotation on either side: neither a result type nor a
formal type, and both spellings are refused by the grammar. A formal is
dimensionally polymorphic by construction — `expr sq(x) = x*x;` is `meter^2` for
a `meter` and `second^2` for a `second` — so a result annotation could only ever
name the dimension of one instantiation, written at the site of a definition
that has many.

The dimension of a symbolic call is **inferred from the body under the actual
argument dimensions**, and it is checked in exactly one place: the `var`/`let`
slot it initialises.

```buchar
let L0: meter  = 5.;
expr dl(l)     = l - L0;     # an expression: no ': meter', no 'l: meter'
var dln: meter = dl(L);      # the one place a dimension is checked
```

A body whose dimension cannot be determined — one built from an operator that
carries no dimension, such as a comparison — is a positioned error at the call
site, not a value that reaches lowering untyped.

A formal is **visible only in its own declaration** (DG-3-14-A). A name in the
body is either one of that declaration's formals or a declared value; a formal of
another `expr` is not a name here, and a formal is not a name outside its body.
A value may therefore share a formal's spelling:

```buchar
expr f(zz) = zz + 1.;   # `zz` here is the formal
var zz: int = 5;        # an ordinary variable, unrelated to it
bump(ref zz);
```

### Mutable value

```buchar
var name: type = expr;
```

### Rebindable symbolic expression (milestone 2)

```buchar
var expr name(formal, ...) = expr;
```

The grammar has no rebindable symbolic form. The spelling above is provisional:
`expr` is the declaration keyword, so a mutable one has to say both that it is
an expression and that it is rebindable. Use an immutable `expr` declaration
and `@init[...]` when every free symbol can be bound at compile time.

### Type-inferred declarations

```buchar
var name := expr;      # mutable, type inferred
let name := expr;      # immutable, type inferred
```

BUCHAR does not support keyword-free declarations. A statement beginning with
`name = expr;` is always assignment to an existing mutable binding, never an
implicit declaration.

### Grouped declarations

```buchar
let i, j, k: int = 1, 2, 3;
var a, b, d: float = 2., 3., 4.;
```

The number of declared names must equal the number of initialiser expressions.
Initialising multiple names from a single expression is not allowed.

### Assignment to existing mutable variable

```buchar
name = expr;
```

Using `=` with an undeclared name is a compile error.

---

## 4. Primitive Types

| BUCHAR name | BIR type | Default width | Notes |
|---|---|---|---|
| `bool` | `i1` | 1 bit | Distinct from `int`; `true`/`false` literals |
| `int` | `i64` | 64-bit signed | Default integer |
| `int8` | unresolved | intended 8-bit signed | Accepted spelling; storage/access contract is open in BUCHAR/1-13 |
| `int16` | unresolved | intended 16-bit signed | Accepted spelling; storage/access contract is open in BUCHAR/1-13 |
| `int32` | unresolved | intended 32-bit signed | Accepted spelling; storage/access contract is open in BUCHAR/1-13 |
| `int64` | `i64` | 64-bit signed | Alias of `int` |
| `uint8` | unresolved | intended 8-bit unsigned | Accepted spelling; storage/access contract is open in BUCHAR/1-13 |
| `uint16` | unresolved | intended 16-bit unsigned | Accepted spelling; storage/access contract is open in BUCHAR/1-13 |
| `uint32` | unresolved | intended 32-bit unsigned | Accepted spelling; storage/access contract is open in BUCHAR/1-13 |
| `uint64` | `i64` | 64-bit unsigned | |
| `float` | `f64` | 64-bit IEEE 754 | Default floating point |
| `char` | `i8` stored, `i64` in flight | 8-bit | One byte of a byte string; an ordinal, not an arithmetic type (BUCHAR/1-38) |
| `string` | `i8*` (ARC) | — | First-class, ARC-managed (same model as PASCALLI) |
| `string[N]` | inline aggregate | `N` payload bytes | Implemented fixed-capacity value string |
| physical quantity | `f64` | — | Dimension-checked scalar; see Section 6 |

**Coercion rules:**
- `bool` is implicitly promotable to any integer type (value 0 or 1).
- The reverse (`int → bool`) requires an explicit comparison: `x != 0`.
- `float` and physical quantity types are distinct in the semantic layer; both
  are `f64` in BIR.

### Enumeration types

A named enumeration is an ordinal primitive:

```buchar
type Direction = enum[North, East, South, West];
```

`enum[...]` is legal only as the body of a type declaration. Its enumerators
enter the declaration's value scope as unqualified immutable constants with
zero-based ordinals in declaration order. The runtime representation is the
existing scalar `i64`; an enum is not a tagged union, object, or record.

Enum identity is nominal. A type alias preserves the original enum identity,
while two independent declarations are incompatible even if their names or
enumerator lists match. Assignment, argument passing, return values, and the
comparison operators `==`, `!=`, `<`, `<=`, `>`, and `>=` require that identity
to match.

Direct arithmetic on enums is invalid. `ord(value)` returns the `int` ordinal;
`pred(value)` and `succ(value)` preserve the enum type and subtract or add one.
The stepping operations are deliberately unchecked at the first and last value,
matching the low-level PASCALLI primitive. Enums otherwise participate as POD
scalars in storage, records, collections, `match`, and module interfaces.

### Characters

`char` is one byte of a byte string. It is the element type of string
iteration and of the byte read `s[i]`, on the ARC and the fixed-capacity
representation alike:

```buchar
var s: string = "AZ";
for c at i in s:
    print(i, c);                        # 0 A then 1 Z
::
print(s[0]);                            # A
```

A character literal is written with single quotes and holds exactly one
character; a longer or empty payload is a compile error. A backslash protects
the next character, exactly as it does inside a string literal - BUCHAR decodes
no escapes anywhere, so `'\n'` is the letter `n` and `chr(10)` is how a newline
is named. A one-character string literal is accepted wherever a `char` is
expected, so `let c: char = "a";` is legal beside `let c: char = 'a';`.

`char` is an **ordinal, not an arithmetic type**, exactly as an enumeration is.
Arithmetic on it is invalid, and the only conversions are by name:

| Call | Result |
|---|---|
| `ord(c)` | the `int` code point, 0 to 255 |
| `chr(n)` | the `char` for a code point in `0..255`; outside that it traps, and a constant outside it is a compile error |
| `str(c)` | the one-character `string` |
| `pred(c)`, `succ(c)` | the adjacent `char`, unchecked at 0 and 255 |

The operators a `char` admits are equality, the four orderings by byte value,
and concatenation with a string:

```buchar
print('a' < 'z', 'a' == 'a');           # true true
print("x" + 'A', 'A' + "y");            # xA Ay
```

`char + char` is refused, because it is ambiguous between concatenation and
arithmetic; write `str(a) + str(b)`. `string == char` is refused, because a
length-1 string and a character are different types; write `s[0] == c`.

A `char` is an ordinary scalar leaf: it goes in a record field, an `array`,
`dynarray` or `list` element, a `tuple` element, a `set` element or `assoc`
key, a parameter, a return value, a module-level global, a `match` selector,
and a `.bud` container, occupying one byte of storage in each.

A string is **not writable through a byte**: `s[i]` is an rvalue on both string
kinds, `s[i] = c` is refused, and `for ref c in s` is refused. Build a new
string from slices instead.

`char` does not travel through `textwriter` or `textreader`; that is
BUCHAR/1-18G's quoting rule, not this contract's.

### Fixed-capacity strings

`string[N]` is a distinct, statically sized string type. `N` is a positive
compile-time integer capacity measured in bytes. The maximum payload capacity is
`2^32 - 2`; one additional byte is reserved for the terminating zero. The
canonical inline representation is:

```text
{ uint32 length; byte data[N + 1]; }
```

The payload, length, and terminator are stored directly in the containing
object. A local `string[N]` therefore uses stack storage, a record field is
embedded in the record, and an array element is embedded in the array element
layout. Module-level fixed strings use inline static storage. The compiler must
diagnose a local stack frame that exceeds the target's supported implementation
limit even when every individual fixed-string capacity is type-valid.

Fixed strings are mutable values, subject to the mutability of their binding.
An uninitialised mutable declaration starts as the empty string:

```buchar
type IDName = string[512];
var name: IDName;
```

ARC `string` and `string[N]` are assignment-compatible. Assignment between any
two string representations copies `length + payload + terminator` and never
copies unused fixed capacity. Assignment to ARC `string` allocates an ARC string
when required. Assignment to `string[N]` checks the destination capacity.
Different fixed capacities are assignment-compatible under the same checked-copy
rule.

Overflow policy is strict:

- an overflow provable at compile time is a compile error;
- an overflow dependent on runtime data reports a fixed-string capacity error
  and terminates execution;
- fixed-string operations never truncate silently.

Existing string operations apply to both ARC and fixed strings. `Length`,
comparison, `Pos`, `Insert`, and `Delete` operate on the existing representation
without conversion. Unconstrained `Concat` and `Copy` expressions return ARC
`string`; assignment or initialisation then performs the checked conversion to
`string[N]`. A compiler optimisation may write such a result directly into a
fixed destination, but it must preserve the same observable overflow behavior.

Both representations expose the read-only `.len` property, which returns the
current payload length as `int`. The free-function spelling `len(s)` remains
equivalent.

The default fixed-string parameter is an immutable borrow:

```buchar
def inspect(name: string[512])      # immutable borrow (default)
def modify(ref name: string[512])   # mutable reference (via ref[T]; BUCHAR/1-1)
def consume(own name: string[512])  # independent local copy (5-12)
```

The default form passes an address without copying and forbids mutation and
escape beyond the call. `ref` binds a mutable reference to caller storage (its
type is `ref[T]`). `own` creates independent local storage and copies
`length + payload + terminator` through the checked-copy helper — spelled `own`
(not `copy`) because `copy` is the Pascal substring builtin. Fixed-string return
types have value semantics and use a hidden
destination (`sret`-style) ABI rather than returning the inline aggregate in
registers.

---

## 5. Control Flow

```buchar
if cond:
    body
::

if cond:
    body
else:
    body
::

while cond:
    body
::

for var in range:
    body
::

with binding := expr:
    body
::
```

`if`, `while`, `for`, `break`, `continue`, and `match` are part of the current
implemented control-flow surface. `with name := expr:` is a future scoped
binding plan; it is intentionally not part of the current accepted syntax.

---

## 6. Physical Dimension System

**Implemented now.**

### Declarations

```buchar
basedim SYSTEM = base_unit_1 base_unit_2 ...;
```

Declares a physical unit system and its ordered base unit names. Examples from
the current standard library include:

```buchar
basedim SI = meter kilogram second ampere kelvin mole candela;
basedim CGS = centimeter gram second;
basedim GaussCGS = centimeter gram second;
basedim AbsFPS = foot pound second;
basedim GravFPS = foot slug second;
```

```buchar
dim name = dim_expr;
```

Declares a scale-free abstract dimension name. These names are the preferred
type-annotation surface:

```buchar
dim length = meter;
dim mass = kilogram;
dim force = newton;
dim energy = joule;
```

```buchar
unit name = dim_expr;
```

Declares a concrete unit spelling and scale for input, output, dot specifiers,
and conversion rules:

```buchar
unit newton = kilogram * meter / second^2;
unit kilometer = kilo * meter;
unit electronvolt = 1.602176634e-19 * joule;
```

`dim` declarations must be scale-free. Use `unit` for scaled aliases, prefixes,
and numeric factors.

```buchar
prefix kilo = 1e3;
prefix milli = 1e-3;
```

`prefix` declares a dimensionless scale factor for use in `unit` declarations.
The canonical list of SI prefixes is maintained in `si_prefixes.bu`.

### Dimension expressions

A dimension expression is an algebraic expression over known dimension or unit
names and integer/rational exponents:

```text
meter
meter / second
kilogram * meter^2 / second^2
meter^3
gram^(1/2) * centimeter^(3/2) / second
```

The grammar uses `dim_expr` in `dim`, `unit`, `rules`, source-unit specifiers,
dot specifiers, and physical quantity type annotations.

### Acceptable physical quantity annotations

Current `type_expr` accepts these physical quantity spellings:

| Form | Status | Example |
| --- | --- | --- |
| bare dimension expression | preferred current form | `length`, `mass`, `newton / meter` |
| explicit quantity wrapper | accepted compatibility form | `quantity[newton / meter]` |
| fixed quantity array wrapper | retired | use `vector[newton, 3]` |

The current standard-library style is the bare dimension-expression form. For a
single-name annotation in `var`, `let`, or grouped declarations, the name must
be declared with `dim`. A standalone concrete `unit` name or raw `basedim` name
is a semantic error:

```buchar
import physics.units.si_units;

using SI:
    var d: length = 3. in kilometer;    # accepted: length is a dim
    var e: energy = 1. in electronvolt; # accepted: energy is a dim
    var f: newton = 5.;                 # error in current stdlib: newton is a unit
    var m: meter = 5.;                  # error: meter is a raw base unit name
::
```

Inline compound expressions remain accepted by the current grammar and
semantics, including the explicit wrapper:

```buchar
basedim SI = meter kilogram second;
dim newton = kilogram * meter / second^2;

using SI:
    let k1: newton / meter = 10.;
    let k2: quantity[newton / meter] = 10.;
::
```

`quantity[dim_expr, n]` is retained only to issue a targeted retirement
diagnostic. Write `vector[dim_expr, n]`, which has the same uniform element
dimension and the ordinary dynamic-array contract.

### Acceptable declaration forms

The current grammar accepts physical quantity annotations wherever `type_expr`
is accepted. The fully supported declaration forms are:

```buchar
var name: DIM = expr;
let name: DIM = expr;

var name: DIM = expr in UNIT;
let name: DIM = expr in UNIT;

var name: DIM;

var a, b: DIM = expr_a, expr_b;
let a, b: DIM = expr_a, expr_b;
```

`DIM` is a physical quantity type expression: normally a `dim`-declared name
such as `length`, `mass`, `time`, `force`, or `energy`, or an inline compound
dimension expression. `UNIT` is a concrete unit expression compatible with
`DIM`, such as `kilometer`, `gram`, `electronvolt`, or `meter / second`.

`in UNIT` is currently available only on typed single-name `let`/`var`
initializers. It is not part of grouped declarations, tuple-unpack
declarations, or type-inferred declarations.

Function signatures use `type_expr`, so physical quantity types are accepted
there:

```buchar
def speed(d: length, t: time) -> length / time:
    return d / t;
::
```

A symbolic `expr` does not. Its formals are bare untyped names and it carries no
result annotation; each formal takes the dimension of the argument supplied at
the call site, and the dimension of the result follows from the body and is
checked where the result is used:

```buchar
expr kinetic_energy(m, v) = 0.5 * m * v * v;

using SI:
    let m: mass = 2.;
    let v: length / time = 3.;
    let ke: energy = kinetic_energy(m, v);   # 9 [joule]
::

expr bad(m: mass) = 0.5 * m;    # error: no formal annotation
expr bad(m): energy = 0.5 * m;  # error: no result annotation
```

Type inference can infer a physical quantity from a physical expression:

```buchar
using SI:
    let d: length = 3.;
    let t: time = 2.;
    let v := d / t;  # inferred physical quantity
::
```

However, type-inferred declarations cannot use `in UNIT`; the source-unit
specifier requires an explicit declared physical quantity type.

### Dimension checking rules

- Multiplication of physical quantities yields the product dimension.
- Addition/subtraction is legal only for identical dimensions.
- A plain numeric literal can initialize a physical quantity declaration and is
  interpreted as a magnitude in the declared active-system base unit unless
  `in UNIT` supplies a source unit.
- A physical quantity used where a primitive `int`, `float`, `bool`, or `string`
  is expected is a type error.
- A declared `-> resultDimType` that does not match the inferred dimension is a
  compile error.
- Transcendental math builtins such as `sin`, `cos`, `tan`, `asin`, `acos`,
  `atan`, `exp`, `ln`, `log10`, `expm1`, and `log1p` require dimensionless
  arguments. `expm1` and
  `log1p` add a bare 1 to their argument, so they are no more admissible on a
  dimensioned value than the functions they abbreviate. `sqrt` supports physical
  quantities by producing rational exponents.

### SI standard library

SI base units, concrete SI units, and abstract `dim` aliases are declared in
`physics/units/si_units.bu` and imported with `import physics.units.si_units;`. They are not language
keywords. Other implemented systems include CGS, Gaussian CGS, AbsFPS, and
GravFPS modules plus explicit bridge modules for tested conversions.

### Unit systems, conversion, and display

`using SYSTEM:` selects the active physical system. Quantity magnitudes are
stored as `f64` values in that system's base-unit form; dimensions and scale
factors exist only in semantics.

`rules SRC -> DST:` defines destination base units in terms of source base
units. Standard-library bridge modules provide both directions for supported
pairs. `rebase DST:` creates mutable converted shadows and converts changes back
on exit. `show DST:` creates display-only shadows; assignment to a physical
quantity in the block is rejected.

```buchar
import physics.units.conv.cgs_si_conv;

using CGS:
    var d: length = 200.;
    rebase SI:
        d = 3.;
    ::
    show SI:
        print(d);
    ::
::
```

Physical quantities expose compile-time-validated dot specifiers:

| Specifier | Result | Meaning |
| --- | --- | --- |
| `.dim` | `string` | dimension-vector label |
| `.unit` | `string` | current default unit label |
| `.baseunit` | `string` | coherent base-unit label |
| `.basemag` | `float` | magnitude in base units |
| `.mag[UNIT]` | `float` | magnitude converted to a compatible unit |
| `.view[UNIT]` | `string` | magnitude formatted with that unit |

Current standard-library systems are SI, mechanical CGS, Gaussian CGS,
absolute FPS, and gravitational FPS. Their modules are `si_units`, `cgs_units`,
`gaussian_cgs_units`, `abs_fps_units`, and `grav_fps_units`; bridge modules use
the `_conv` suffix. Module declarations and imports use these snake_case file
stems. The stdlib is the canonical authority for exact declarations and bridge
membership.

---

## 7. Symbolic Expressions

**Implemented now.** Symbolic declarations and operators are compile-time-only;
the open work is limited to explicitly tracked operator extensions and coverage
gaps.

### Compile-time recipes (`derive`)

```buchar
derive Name(formal, ...) -> (out1, out2, ...):
    expr local = <symbolic expression>;
    ...
::

expr {t1(a, b), t2(a, b, c)} = Name(<model expression>, ...);
```

`derive` is to `def` what compile time is to run time: `def` declares code that
runs, a `derive` declares steps the Symbolic VM replays. It contributes no runtime
code, and its declaration does not survive semantic analysis.

The body binds only `expr`; it also admits a standalone symbolic operator whose
signature is both `Effect`-domain and `StatementOnly`, such as `@log` or
`@dimcheck`. This is a closed grammar, not a semantic refusal list: ordinary
statements such as `let`, `var`, `return` and `while` never become body items.
Selection is an operator (`@select`) and iteration is one too
(`@table`/`@sum`/`@product`); unbounded iteration is permanently excluded,
because a compile-time `while` makes compilation non-terminating and the one real
need — iterate until a term stops changing — belongs inside `@simplify`.

The `->` list names which body bindings are exported, so there is no `return` and
the naming layers stay at two rather than three.

**Results are expressions, not values.** A `derive` produces dimension-free `expr`
declarations, which the program then calls into typed slots. The dimension is
therefore checked one step further out than for any other construct — at the call
of an output, not where the outputs bind. Several outputs bind an `expr` group
whose brace carries its established meaning: a listing of declaration targets bound
elementwise to a listing of expressions.

**A `derive` is transparent to symbols it does not name.** Every free symbol of an
argument term that no formal binds passes through the recipe unchanged and arrives
in the outputs, where it becomes one of the target's formals and the caller
supplies it. A hidden model parameter therefore needs no mention in the recipe:
`expr slope(t, k2) = D(model(t, k2), t);` receives `k2` although `D(U, x)` never
names it. Transparency is exact and survives a collision: an argument is a term
that is already built and is never re-resolved, so neither a body local of the
recipe nor the recipe's own formal can capture a symbol of the same spelling.

**A model parameter is normally passed as the model expression rather than as a
placeholder symbol.** A bare symbol is an opaque atom with no dependence on
anything, so differentiating one yields zero. This is guidance, not a rule: the
language does **not** require a target's formals and its derived expression to
agree in either direction. A derived expression may omit a formal, and it may
carry a symbol no formal binds.

Neither is made an error, and that is deliberate. Applying a general recipe to a
special case
legitimately produces an expression that does not mention a formal — a model that
turns out not to depend on the variable differentiated by gives zero because that
*is* the derivative — and the placeholder mistake has exactly the same shape as
that legitimate case. Since no predicate separates them, rejecting either would
make a large class of correct numerical modelling uncompilable.

**Verification is the programmer's, through `@log`.** A log inside a recipe
defaults to replay time, so it sees substituted formals and every intermediate
bound above it. A vanished term, an ignored formal, or a captured symbol is
visible at the moment it is produced instead of surfacing as a puzzling run-time
number.

```buchar
derive Grad(U, x) -> (slope):
    expr slope = @d[wrt = x](U);
    @log("slope = " + @text(slope));
::

expr dEdt(t, k2) = Grad(k2 * t^2., t);   # log: slope = 2 * k2 * t
```

A capture is worth watching for one specific reason: if the captured name is a
`var`, the dependency is a **live read** of mutable state, so the same call can
return one value and then another with no formal changing.

A recipe takes its variables through the computed operator form (`@d[wrt = x]`,
`@solve[wrt = x]`). The bare form names a literal symbol, which inside a recipe is
not the variable the caller supplied.

An imported module may export both `expr` and `derive` declarations. Imported
symbolic bodies are analysed in their defining module, retained with honest file
identity for diagnostics, and replayed from the importing program or another
module. Ordinary lexical shadowing applies: a local declaration hides an
imported declaration of the same name.

#### Definition-time dimension checking

`@dimcheck` checks a recipe where it is written, before concrete unit-system
types exist. Relations in the bracket establish a formal dimension basis; the
operand names the `derive` declaration:

```buchar
derive Legendre(F, x) -> (dual, potential):
    expr dual = @d[wrt = x](F);
    expr potential = dual * x - F;
    @dimcheck[dual = F / x, potential = F](Legendre);
::
```

The check is an abstract interpretation over the recipe AST. Products divide
or multiply dimensions, powers scale them, and additive/equality positions
require matching dimensions. Calls to another `expr` or `derive` are checked
under the caller's formal dimensions. The operator is statement-only and is
erased before ordinary semantics.

This is relative checking, not generic quantity inference: the concrete result
dimension is still checked when an output expression is materialised into a
typed declaration. An operator for which `@dimcheck` has no sound abstract rule
is rejected rather than silently accepted.

The abstract domain covers the complete current operator set as follows:

| Operator or construct | Definition-time dimension outcome |
| --- | --- |
| `@simplify`, `@expand`, `@factor`, `@canonical`, `@together`, `@collect`, `@snapshot` | Preserve the operand dimension and listing shape. |
| `@substitute`, `@init` | Preserve the operand dimension after proving every replacement has the dimension of the symbol it replaces. |
| `@d` | Transform every operand leaf; a listing `wrt` adds the gradient dimension shape, producing the Jacobian when both sides are listings. |
| `@integrate` | Add each integration-variable dimension and require bounds to match it. A listing operand is rejected because integration has no elementwise listing law. |
| `@limit`, `@series` | Preserve a scalar operand dimension and require the expansion point to match its variable. Listing operands are rejected. |
| `@solve` | Return the selected unknown dimension or ordered listing of unknown dimensions; equation sides must agree. |
| `@select` | Require every possible branch to have the same recursive dimension shape and leaf dimensions. |
| `@table` | Produce the exact recursive listing shape when every range is known at definition time; a replay-time range is rejected. Indices are dimensionless. |
| `@sum` | Require equal scalar element dimensions and return that scalar dimension. |
| `@product` | Multiply all scalar element dimensions; a range form uses its exact definition-time cardinality. |
| `@part`, symbolic subscripting | Select an exact compile-time component. A replay-time index is accepted only when every possible component agrees. |
| `@coefficient` | Divide out the requested symbol powers from a scalar operand. A listing operand is rejected. |
| `@replace` | Preserve the first operand dimension and require both sides of each rewrite rule to agree. |
| `@length`, `@text`, `@latex`, `@slice` | Produce a dimensionless result. |
| `@numerator`, `@denominator` | Permanently rejected: the dimension domain retains the combined dimension, not the exact simplified quotient partition. |
| `@load` | Permanently rejected: a saved `.buex` expression carries no dimension contract. |

Statement-only effects do not produce dimensions. `@dimension` and `@units`
are withdrawn operators and are not part of this domain.

### Nature

Symbolic expressions are compile-time-only objects, resolved before code
generation, and not a general-purpose CAS. Their product is an analytical
expression prepared for numerical evaluation; simplification ranks equivalent
forms primarily by floating-point accuracy and operation cost, not prettiness.

### Declaration

```buchar
expr energy(x, v) -> expr =
    (1/2) * k * x^2 + (1/2) * m * v^2;
```

The symbols listed in `(...)` are the **formal symbolic variables** of the
expression, treated as symbilc expressions, too. All other symbols that appear in the expression body are **captured constants** — they are treated as constants with respect to differentiation and
substitution.

### Using a declared symbolic expression

A symbolic expression has exactly two use forms, and which one applies is
decided by **where the name stands**:

| Form | Written | Means |
|---|---|---|
| application | `energy(x, v)` | substitute the arguments for the formals |
| reference | `@d[x](energy)` | the expression itself, formals left free |

An application is arity-checked: the argument count must equal the formal count.
A **reference is legal only as the whole operand of a symbolic operator**, which
is the position where the operator itself binds the formals. Written anywhere
else, a bare name would splice the declaration's body into the surrounding
expression and let its formals be captured by whatever carries those names at
the use site — silently, with no diagnostic — so it is a source-located error
naming both repairs:

```buchar
expr a(x, y) = x + y;

print(@text(@d[x](a)));     # reference: legal, differentiates a's body
print(@text(a(p, q)));      # application: legal
print(@text(a * 3.));       # error: 'a' cannot stand here as a plain symbol
```

Names are resolved **lexically**, in the scope where they stand. Two sibling
blocks may each declare `expr h(t) = ...`; an ordinary value, parameter or
function declaration hides an outer symbolic declaration of the same name, in
which case the name is an ordinary captured symbol again; and a declaration's
body is read in the scope it was written in, not the scope that references it.
Only two symbolic declarations of the same name **in one scope** are ambiguous,
and that is reported where the name is used.

### Symbolic operator form

The grammar knows exactly **one** symbolic form and nothing about any individual
operator:

```text
@<name> [ '[' <params> ']' ] '(' <operands> ')'

<param> = <name> [ ('=' | ':') <expr> [ '..' <expr> ] ]
```

Binder meaning is uniform across every operator:

| Binder | Written | Means |
|---|---|---|
| none | `@d[x]` | bare name — a positional slot |
| `=` | `@substitute[x = a]` | name bound to a **value** |
| `:` | `@d[x:2]` | name bound to a **count / modifier** |
| `..` | `@integrate[x = a..b]` | the bound value is a **closed range** |

Parameters are order-preserving and a slot may be **repeatable**, which is what
makes mixed partials expressible with no operator-specific grammar.

The operand list is **mandatory and parenthesised**. This makes the construct
self-delimiting: it is a closed primary with no precedence interaction with the
surrounding expression, so `@d[x](a) + b` and `@d[x](a + b)` are visibly
different and a reader never needs to know how tightly a symbolic operator
binds.

Operator identity is a plain string; what each operator *means* — its parameter
slots, accepted binders, and operand arity — is declared in the **signature
table** at `languages/buchar/sem/src/symbolic_ops.cpp`. Adding an operator is a
row in that table plus its Symbolic VM evaluation; it requires no lexer
terminal, no grammar rule, no AST node, and no regeneration.

Operator names are BUCHAR identifiers and therefore may not collide with a
keyword. `int`, `unit` and `dim` are keywords, which is why integration is
spelled `@integrate`.

### Symbolic operator table

| Operator | Meaning |
|---|---|
| `@d[x](expr)` | Partial derivative of `expr` w.r.t. `x` |
| `@d[x:n](expr)` | `n`-th partial derivative w.r.t. `x` |
| `@d[x:2, y:3](expr)` | Mixed partial derivative |
| `@d[wrt = e](expr)` | Differentiation variable taken from an expression |
| `@d[wrt = v](expr)` | `v` a listing of variables: the **gradient**, as a listing |
| `@d[wrt = V](F)` | `F` a listing too: the **Jacobian**, `J[i][j] = ∂F_i/∂V_j` |
| `@d[x](L)` | A listing operand differentiates elementwise: the tangent vector |
| `@integrate[x](expr)` | Indefinite integral w.r.t. `x`; no constant of integration |
| `@integrate[x = a..b](expr)` | Definite integral from `a` to `b` |
| `@integrate[y = 0..x, x = 0..1](expr)` | Iterated integral; left to right is innermost first |
| `@solve[x](e)` | Solve for one unknown; `e` is a residual (`= 0` is implied) |
| `@solve[x](a == b)` | The same equation written with `==`; dissolved to `a - b` |
| `@solve[x, y](e1, e2)` | A system: the unknowns are a **set**, one equation per unknown |
| `@solve[wrt = V](E)` | Unknowns and equations as **listings**; neither states a count |
| `@simplify(expr)` | Simplify for numerical evaluation; `goal = accuracy` |
| `@simplify[goal=speed](expr)` | Same, ranked by operation count instead |
| `@simplify[goal=structure](expr)` | Same algebra, written shape preserved (`^` kept) |
| `@expand(expr)` | Expand products and powers over sums |
| `@factor(expr)` | Factor into a product; reports when it found no factorisation |
| `@canonical(expr)` | Expanded canonical normal form; equal expressions render alike |
| `@collect[x, y](expr)` | Group by the powers of the named symbols |
| `@coefficient[x:2, y](expr)` | The coefficient of one power product |
| `@numerator(expr)` | The numerator of the simplified product form |
| `@denominator(expr)` | The denominator of the simplified product form; `1` when there is none |
| `@together(expr)` | Put every sum over a common denominator (the LCM of the summands') |
| `{a, b, c}` | A **listing**: a compile-time sequence of expressions (not the runtime `list[T]`) |
| `@table[i = a..b](expr)` | Build a listing by evaluating `expr` at each index in the closed range |
| `@table[i = a..b, step = d](expr)` | Same, with a stride; `d` may be any compile-time constant |
| `@table[i = a..b, j = c..d](expr)` | Several indices build a **nested** listing (a Jacobian's shape) |
| `@sum[i = a..b](expr)` | Sum `expr` over the range, at compile time |
| `@product[i = a..b](expr)` | Multiply `expr` over the range, at compile time |
| `@sum(L)` / `@product(L)` | Fold an existing listing; empty folds give `0` and `1` |
| `@part(L, i)` | One element of a listing; `@part(L, i, j)` descends into a nested one |
| `r[i]`, `r[i, j]` | Select from a listing inside a symbolic expression; resolves when `r` is bound |
| `@length(L)` | The element count, as a compile-time integer (usable as an array extent) |
| `"a" + "b"` | A **compile-time string**: `+` beside a string joins text and folds where it is written |
| `"n = " + 3` | A numeric operand is auto-stringified; it may be any expression already known while compiling |
| `@length(s)` | The character count of a compile-time string, as a compile-time integer |
| `@part(s, i)` | One character, as a string of length one; counting from `0` |
| `@slice[chars = a..b](s)` | A **closed** range of characters: `0..2` is three of them |
| `@substitute[x=a, y=b](expr)` | Explicit symbolic substitution |
| `@replace[A](expr, sin(A) == A)` | Rewrite by pattern; bracketed names are the pattern variables |
| `@replace[A, B](expr, r1, r2)` | Same, with several rules tried in written order |
| `@limit[x=p](expr)` | Limit at a point; resolves `0/0` and `inf/inf` by L'Hôpital, reports a pole |
| `@series[x=p, order=n](expr)` | Truncated Taylor expansion; coefficients are limits, `k!` explicit, ascending degree |
| `@init[a=2., b=-5.](expr)` | Named compile-time initialization; every free symbol must fold away |
| `@text(expr)` | Symbolic expression → plain-text string |
| `@text[mode=plain](expr)` | Same; `@text(expr)` is the shorthand |
| `@text[mode=units](expr)` | Same, plus one result-unit suffix: `-k * x [newton]` |
| `@latex(expr)` | Symbolic expression → LaTeX string |
| `@dimcheck[relation, ...](DeriveName)` | Check a `derive` recipe in a formal dimension basis; produces no value |
| `@log(msg)` | Print `msg` while compiling; produces no value |
| `@log[date, time, elapsed](msg)` | Same, with clock prefixes |
| `@log[tag="trace"](msg)` | Same, with a classification prefix |
| `@log[file="build.log", rewrite](msg)` | Same, written to a file rather than the console |
| `@log[when=declaration](msg)` | In a `derive`, print once when its declaration is processed |
| `@log[when=replay](msg)` | In a `derive`, print once per recipe expansion; this is the in-body default |
| `@log[when=both](msg)` | In a `derive`, print at both moments |
| `@snapshot[file="e.buex"](expr)` | Save `expr` to a `.buex` file and **keep** it (value position) |
| `@save[file="e.buex"](expr)` | Save `expr` and produce nothing (statement position) |
| `@load[file="e.buex"](a, b)` | Load a saved expression, binding its formals to `a`, `b` |

Symbolic operators are not runtime functions. They are not preprocessor macros.
They are semantic operators applied to AST nodes and eliminated by the Symbolic
VM before BIR lowering. No `@...` node survives to BIR.

**Current state.** The generic form, the signature table, and shape validation
are implemented: an unknown operator, an unaccepted parameter key, a wrong
binder, a forbidden range, a missing required slot, and a bad operand count are
all source-located semantic errors.

Since BUCHAR-3-1 the Symbolic VM **evaluates `@d` and `@simplify`** — including
`@d[x:n]`, mixed partials `@d[x, y]` and `@d[x:2, y:3]`, nesting such as
`@simplify(@d[x](energy))`, the chain rule through `sin`/`cos`/`tan`/`exp`/`ln`/
`sqrt`, and inlining of a symbolic expression referenced by name or called with
arguments (in the two use forms above). Declaration order does not matter: a
symbolic expression may differentiate one declared later in the same scope.
(`@simplify` was rebuilt on a canonical form by BUCHAR-3-2F; see the rule below.)

Since BUCHAR-3-2A the VM also **evaluates `@text`**, replacing it with an
ordinary string literal at compile time. `mode` is a compile-time enum: `plain`
(the default, and what bare `@text(expr)` means) renders the expression alone,
`units` appends one result-unit suffix. Any other spelling, or a non-identifier
value, is a source-located error listing the accepted values.

`plain` renders the term **exactly as `@text` observes it** — no implicit
`@simplify`, `@expand` or numeric evaluation — which is what makes it usable to
inspect what an operator actually produced: `@text(x + x)` is `x + x`, while
`@text(@simplify(x + x))` is `2 * x`. Rendering is precedence-aware and follows
the deterministic term order rather than the original source spelling: it
recovers subtraction, division and unary minus from the normalised algebra and
emits only the parentheses needed to preserve meaning (`a / (b * c)`,
`(a + b)^2`, `(x^2)^3`, `-2 * k * x`).

Since BUCHAR-3-2N the VM also **evaluates `@latex`**, replacing it with an
ordinary string literal containing a LaTeX math fragment. The fragment carries
no `$` delimiters, so a document, notebook or UI can choose its own inline or
display context. Like `@text`, it observes the term exactly as written and
performs no implicit simplification.

The renderer writes products with `\cdot`, quotients with `\frac`, powers with
braced exponents and scientific notation as `m \times 10^{e}`. Standard unary
functions use their mathematical forms (`\sin`, `\sqrt`, `\left|x\right|`,
`\lfloor x\rfloor`); every other call has the deterministic fallback
`\operatorname{name}\left(args\right)`. One-letter identifiers retain ordinary
math italic spelling. Longer identifiers use `\mathit{...}`, with underscores
escaped so `long_name` remains one literal identifier rather than becoming a
subscript. Listings render between `\left\{` and `\right\}`.

`units` requires the operand to resolve to a **concrete physical quantity**; the
label follows the same policy as `print(quantity)` and `.unit` — a named dim
first, then the first dim declared for the same dimension vector, then the
coherent base-unit formula, with `[dimensionless]` for an empty vector. The
result type is inferred from the declaration body under the actual argument
dimensions; there is no result annotation to read, and since BUCHAR/1-6 there is
no way to write one. An operand that is still symbolic, or that is an ordinary
`int`/`float`, is a positioned error rather than a guess: promoting a number to a
dimensionless quantity would invent a dimension the program never declared.

Since BUCHAR-3-2C the VM also **evaluates `@log`**, the first operator with no
result at all. It prints its message during compilation and the node is then
erased — no value, no AST node, no BIR — which makes it legal *only* as a
statement of its own, at program top level or inside any body. Every other
position needs a value that will never exist and is refused with the repair
named, before the operator runs: an effect operator in the wrong place must not
be evaluated, because evaluating it is the thing that would be observed.

`@log` exists to make a slow compile watchable. As the Symbolic VM's operator set
grows, compile-time symbolic manipulation is expected to dominate compile time,
and this is how a programmer sees it make progress — and inspects what an
operator actually produced on the way. The intended shape is therefore
`@log(@text(@simplify(e)))`, which needs no special support: the VM rewrites a
node's children before the node itself, so `@text` has already become an ordinary
string literal by the time `@log` reads it.

The message must be readable at compile time — a string, a number, a boolean, or
those joined with `+`. A run-time variable is an error, because there is no run
time yet. Switches are all optional and render in a fixed order, so a bare
`@log("m")` prints exactly `m`: `date` and `time` prefix the wall clock,
`elapsed` prefixes a duration measured on a steady clock from the start of the
Symbolic VM stage, and `tag = "..."` prefixes free classification text.
`file = "..."` writes to a file instead of the console, resolved against the
compiler's working directory, with one open handle per path per compile.
`rewrite` describes how a log *starts* — it truncates at the open, so it belongs
on the first `@log` writing to a file and every later site appends. For a replayed
site it applies to that site's first emission to each resolved path; later
emissions append. Asking to `rewrite` a file another log site has already opened
is an error, because it would discard what that one wrote.

Outside a `derive`, `@log` fires once when the VM reaches it; one inside a `def`
body therefore fires once regardless of whether that function is called. Inside
a `derive`, the default is `when=replay`: it fires in body order once per recipe
expansion and can read the formals and preceding intermediates. Explicit
`when=declaration` fires once even if the recipe is unused, and `when=both` does
both. A forward call may replay before the source walk reaches the declaration,
so `both` follows chronological VM order. `when=replay` and `when=both` are errors
outside a `derive`, where no replay event exists. No form prints at run time.

There is no `type` parameter — `type` is a BUCHAR keyword and so cannot be a
parameter key at all; the classification switch is spelled `tag`.

Since BUCHAR-3-2D the VM also **evaluates `@snapshot`, `@save` and `@load`**,
which carry a symbolic expression across a compile boundary.

`@snapshot` and `@save` are one capability split by **position**, not by what they
do: both write the expression to a file, and they differ only in whether they keep
it. `@snapshot` keeps it and is therefore legal in value position — inside a
declaration, inside an operand, anywhere a value belongs. `@save` discards it and
is therefore legal only as a statement of its own, exactly like `@log`. Each
refuses the other's position and names its sibling as the repair, before it runs.
That split is deliberate: giving one operator a position-dependent result contract
was the alternative, and it would have meant a new result domain for a
distinction the existing two contracts already express exactly. The two share one
implementation, so their surface cannot drift apart.

**A saved file is ordinary BUCHAR source** — a module whose payload is the
expression as a symbolic declaration, and whose metadata is value declarations:

```buchar
module force;

let _buex_version: int = 1;
let _buex_key: string = "M(N-1,Sk,Sx)";

expr force(k, x) = -k * x;
```

That is the entire format, and it is a format only in the sense that a
declaration is one. It is written by the same renderer `@text` uses and read by
the real parser, so a loaded expression is resolved, typed and dimension-checked
as though it had been written by hand — the same principle that puts the whole
stage before semantics. The metadata is carried as declarations rather than as a
comment header because comments do not survive lexing and never reach the AST, so
a comment header could only be read by hand-scanning the raw file: a second,
ad-hoc parser beside the real one. As declarations, header and payload are
validated by one parse, and *"is this a saved expression?"* becomes a question
about the AST. The `_` prefix is load-bearing rather than cosmetic — a module
exports every name except the `_`-prefixed ones — so a saved file renamed to `.bu`
and imported yields the expression alone.

`@load`'s operands are **arguments, not the file**: they bind the saved
declaration's formals positionally, so a bare name renames and an expression
substitutes. This is deliberately the reading an ordinary symbolic call already
has — `@load[file=...](a, b)` is the call you would have written had the
declaration been in this file — and it is why the operator takes operands at all
rather than none. Operand count is checked against the file, not assumed.

Four rules complete the contract. The file must end in **`.buex`**: a save
truncates, and the extension is what stands between a mistyped `file = "..."` and
destroyed source. **One save per path per compile**, because a saved file holds
exactly one expression — the opposite of `@log`, where appending is the point.
**`_buex_key` is verified on load**, over the normal form rather than the term as
written, so it catches a hand edit that changes the expression or a renderer that
emits something the parser reads back differently, while ignoring re-association,
which changes nothing. And free names that are not formals are **captures**: they
re-bind lexically wherever the expression is loaded, which is inherent to saving
an open term and is the documented contract rather than a defect.

### Explicit substitution: the `@substitute` rule

`@substitute[a = x + 1, b = y](expr)` replaces named symbols by expressions:

```buchar
expr energy(k, x)            = 1/2*k*x^2;
expr energy_polar(k, R, phi) = @substitute[x = R*phi](energy);   # 1/2*k*(R*phi)^2
```

The operand is a **bare declaration reference**, the same position `@d` uses, so
the operator binds `energy`'s formal rather than splicing its body. The result is
an ordinary symbolic declaration body — `energy_polar` is thereafter exactly what
a hand-written declaration would have been, composes under further operators
(`-@d[phi](energy_polar)` is `-k*R^2*phi`), and is dimension-checked where it
materialises.

Four rules define it:

- **Symbols, not calls.** A key replaces a free symbol wherever it occurs. A
  call's callee is a name rather than a symbol, so `[sin = ...]` does not rewrite
  `sin(x)`, and says so. Pattern rewriting is a different feature.
- **Simultaneous and single-pass.** The bindings are read from the original
  expression and never from each other, so `[a = b, b = a]` is a swap, the order
  keys are written in cannot matter, and `[x = x + 1]` applied to `x^2` is
  `(x + 1)^2` rather than a non-terminating rewrite.
- **No implicit simplification.** The substituted expression keeps the shape it
  was written in with subtrees swapped in; `@simplify` composes over it. This is
  the division of labour `@text` already observes.
- **A replacement is read in value position.** A bare symbolic-declaration name
  as a replacement is refused: write `other(t)`, not `other`. Splicing an
  unapplied body would let its formals be captured by whatever carries those
  names at the substitution site.

Substitution may **introduce free symbols the operand never had** — in the
example `x` leaves and `R` and `phi` arrive, and they are `energy_polar`'s own
formals. That is what reparameterisation means, and it is safe precisely because
the last rule forbids the one way names could arrive unintentionally.

A key that **binds nothing is accepted and does nothing.** Whether a key binds is
a computed property of the operand rather than a statement of intent, and the
multivariate chain rule is why: one uniform map is applied to every partial
derivative of a family, and differentiation erases variables. With
`u(A, B) = A + B^2` and `[A = a(x,y), B = b(x,y)]`, the operand of `@d[A](u)` is
`1` — no free symbols at all — and the operand of `@d[B](u)` is `2*B`. The map has
to stay uniform, because varying it per term is the error the technique exists to
prevent. The cost is that a misspelled key is a silent no-op, which is what every
CAS does; `@text` makes the result inspectable.

### Rewriting by shape: the `@replace` rule

Since BUCHAR-3-2I the VM also **evaluates `@replace`**, which is `@substitute`
generalised from a symbol to a shape.

```buchar
expr pair(x, y) = sin(x) + cos(y);

@replace[A](pair(x, y), sin(A) == A)          # x + cos(y)
@replace(pair(x, y), sin(x) == 0.)            # 0 + cos(y)   — no implicit simplify
@replace[A](pair(x, y), sin(A) == 1., sin(A) == 2.)   # 1 + cos(y)   — first rule wins
```

**The surface follows `@solve`'s, and the reason is grammatical.** A symbolic
parameter key is a single identifier terminal, so a pattern cannot be written as
a key — `@replace[sin(A) = A]` has no production. What *can* hold a pattern is an
operand, and `==` is the lowest-precedence expression operator, so a whole rule
is one ordinary expression needing no grammar of its own. The brackets therefore
carry the **pattern variables** and the operands after the first carry the
**rules**. This is the one operator whose operand list is not uniform: operand 1
is the expression being rewritten, operands 2..n are the rules.

The `==` is not a comparison and is never evaluated as one. It is punctuation
that already parses.

**Matching is syntactic, over the term as written.** `@replace` neither
simplifies its subject nor its result, which is what makes it compose *over*
`@simplify` rather than inside it: a pattern written against the shape the
programmer can see must not be tried against a canonicalised one. A consequence
worth internalising is that `x + y + z` is `(x + y) + z`, so `A + B` binds `A` to
the whole nested sum.

**Matching is simultaneous, single-pass and non-repeating** — Wolfram's
`ReplaceAll`, not `ReplaceRepeated`, and the discipline `@substitute` settled on.
At each node the rules are tried in written order, the first match wins, and the
instantiated replacement is **not** descended into. No rule ever sees its own
output or another rule's, so termination is structural rather than a step limit
and no pair of rules can oscillate however they are written.

A pattern variable matches any subterm the first time and must agree with itself
thereafter, compared by canonical key: `A + A` matches `sin(x) + sin(x)` and
refuses `sin(x) + cos(y)`.

**Sums and products are matched by first fit, without backtracking, and that is
a permanent limit.** `Add` and `Mul` are n-ary and unordered, so matching them in
full generality is associative-commutative matching — exponential in the worst
case, with a compile that does not finish as its failure mode. Instead the
pattern's arguments are tried most-constrained-first (those containing no pattern
variable first, each group in canonical-key order) and each claims the first
still-unclaimed subject argument it matches. Arity must agree exactly. So:

```buchar
expr sum3(x, y, z) = x + sin(y) + z;

@replace[A](sum3(x, y, z), sin(A) + z == A)   # unchanged — see below
@replace[A](sum3(x, y, z), x + sin(A) == A)   # y + z
```

Both `sin(y)` and `z` are summands of the first expression and the rule still
does not fire, because as written the term is `(x + sin(y)) + z` and the two are
not siblings. Reassociating to bring them together is the search this matcher
does not do. Use `@simplify` when an algebraic answer is wanted; `@replace`
answers a syntactic question.

Five things are errors rather than silent no-ops, because none of them can be
satisfied by any operand whatsoever: an operand after the first that is not a
`pattern == replacement` rule; no rule at all; a **bare pattern variable** as a
pattern (it matches everything, and `@substitute` is the operator for binding a
symbol); a pattern variable occurring in a replacement but in no pattern (nothing
would bind it); and a pattern variable named twice. A rule that simply **matches
nothing** is accepted and does nothing, for the reason a vacuous `@substitute`
key is: whether a shape occurs is a computed property of the operand.

### Simplification and canonical form: the `@simplify` / `@canonical` rule

Since BUCHAR-3-2F the VM also **evaluates `@canonical`**, and `@simplify` is
built on the same engine. The two operators exist because they answer different
questions, and the distinction is the design of the whole algebraic layer.

**What the Symbolic VM is for.** It prepares analytical expressions for
**numerical evaluation**. The ranking criteria are evaluation speed and
floating-point accuracy; human readability is a distant third. This matters
because the prettiest form and the best-computing form routinely disagree:
`(x + y)^2` is one add and one multiply and is cancellation-safe, while its
expanded form `x^2 + 2*x*y + y^2` is two adds, three multiplies, and a
catastrophic cancellation when `x ≈ -y`. A `@simplify` that expanded would
therefore be *worse* at its job, not better.

**`@canonical` is the decision procedure.** It converts the expression to a
fully expanded, canonically ordered sum of monomials over *atoms* — a free
symbol, a call, or a power the domain assumptions do not license — and renders
that. Two expressions are algebraically equal iff their canonical renderings are
the same string, which is the external use: an equivalence test the language can
state.

```buchar
@text(@canonical((x + y)^2))              # 2 * x * y + x^2 + y^2
@text(@canonical(x^2 + 2.*x*y + y^2))     # 2 * x * y + x^2 + y^2  — equal
```

**`@simplify` consults it and then chooses.** It generates candidate spellings —
the structural form, the expanded form, and the expanded form re-nested as a
Horner polynomial — and returns the one its goal ranks first. An expansion that
*cancels* always wins; an expansion that merely redistributes always loses:

```buchar
@simplify((x + y) - (x + y))     # 0                  — expansion cancels, so it wins
@simplify(x * (y + 1.) - x * y)  # x                  — likewise
@simplify((x + y)^2)             # (x + y) * (x + y)  — expansion costs more; unchanged
@simplify(3. * (x + y))          # 3 * (x + y)        — likewise
```

A tie keeps the structural form, so whatever factoring the programmer wrote
survives unless expanding actually pays. Both operators are idempotent.

#### Neither may produce a value that is not a number (BUCHAR-3-2T)

An arithmetic fold whose result leaves the reals **declines**, and the
expression stands:

```buchar
@text(@simplify(1./0.))               # 1 / 0            — not `inf`
@text(@simplify(0. * (1./0.)))        # 0 / 0            — not `0`
@text(@simplify((1./0.)/(1./0.)))     # 0 / 0            — not `1`, not `nan`
@text(@simplify(1.0e308 * 1.0e308))   # 1e+308 * 1e+308  — not `inf`
@text(@simplify(sqrt(-1.)))           # sqrt(-1)         — the original precedent
```

This is one rule with three enforcement points, because three layers can each
draw a conclusion that is only valid for finite values:

1. a numeric fold that overflows or divides by zero declines and leaves the
   node standing;
2. a zero coefficient annihilates a product of **numbers**, never an infinity —
   so `0 * (1/0)` is a form, not a zero;
3. the polynomial view refuses a term containing an infinity altogether, since
   an empty term set cannot represent one — otherwise zero absorbs it and an
   identical one cancels against it.

The consequence to design around: **an indeterminate form is reported as a
form.** `@simplify(@substitute[x = 0.](sin(x)/x))` is `0 / 0`, and turning that
into `1` is `@limit`'s job, not `@simplify`'s. A form is not a value.

Materialising may not change the value it materialises, so a declined division
emits real literals: `let z := 1./0.` and `let z := @simplify(1./0.)` produce
the same `inf` at runtime rather than integer division by zero. What may *not*
reach ordinary AST is a non-finite number the VM itself invented; that is a
positioned error, because it is a value the programmer cannot see in their own
source.

#### A quotient of integers is exact (BUCHAR-3-15)

The Symbolic VM keeps a quotient of integers as an exact rational, so an
answer built from `1/3` carries no rounding:

```buchar
@text(@simplify(x/3. + x/6.))           # x / 2
@text(@simplify(1./3. + 1./6. + 1./2.)) # 1
@text(@integrate[x](x^2.))              # x^3 / 3
@text(@solve[x, y](x + y - 1., x - 2.*y))   # {2 / 3, 1 / 3}
@latex(@simplify(-x/3.))                # -\frac{x}{3}
```

Which numbers are exact (DG-3-15-B):

- an integer whose magnitude is at most 2^53 is exact, whatever produced it;
- a fraction is exact when exact arithmetic produced it: a sum, a product, an
  integer power of exact numbers, or a quotient of two integers;
- a non-integral literal (`0.1`), a builtin fold (`sqrt(2.)`), and a
  non-integer power are doubles, and anything computed from a double is a
  double: `@simplify(0.1 + 1./3.)` is `0.43333333333333335`;
- an exponent is always a double: `x^(1./3.)` is `x^0.3333333333333333`;
- a numerator or denominator beyond 2^53 falls back to the double.

A fraction materialises as the quotient of two real literals, `p. / q.`. The
compiler folds that division to its correctly rounded constant, so `let t :=
@simplify(1./3.)` holds exactly the value of `1./3.`. A nested operator, an
`expr` body and a `let` read the quotient back as the same fraction. A quotient
of two integer literals is therefore read as its value wherever the VM reads
it, so `@text(2./4.)` is `1 / 2`. A zero divisor is not folded, and `1./0.`
keeps the rule above.

A `.buex` key records a fraction exactly (`N0.5!1/2`). A snapshot that was saved
before exact rationals and contains a fraction reports drift on `@load`. Saving
it again repairs it.

#### `goal`: which criterion ranks the candidates (BUCHAR-3-2H)

Two correct spellings of one expression can disagree about which is better, and
the compiler cannot settle it because the answer depends on what the caller is
optimising for. `(x + 1) * (x - 1)` is one operation dearer than `x^2 - 1` and
keeps every significant digit at `x ≈ ±1`. Neither is wrong.

| `goal` | Ranks by | Use |
|---|---|---|
| `accuracy` *(default)* | least cancellation risk, then fewest operations | numerical code |
| `speed` | fewest operations, then least risk | when the domain is known safe |
| `structure` | operation count only, no presentation rewrites | reading, and pre-3-2H output |

```buchar
@simplify[goal = speed]((x + 1.) * (x - 1.))      # x * x - 1
@simplify[goal = accuracy]((x + 1.) * (x - 1.))   # (x - 1) * (x + 1)
@simplify[goal = structure]((x + 1.) * (x - 1.))  # x^2 - 1
```

**`goal` names a criterion, not a rewrite set.** Every candidate and every
identity is generated whatever the goal says; the goal supplies only the order
that picks a winner. So a rewrite that does not pay at a given site is not
applied, with no rule anywhere saying so — `sqrt(u) - sqrt(v)` rationalises when
its numerator folds to a constant and is left alone when it does not.

**What both numeric goals do.** Horner re-nesting (`a*x^3 + b*x^2 + c*x + d`
becomes `((a*x + b)*x + c)*x + d`) and strength reduction (`x^2` becomes `x*x`,
`x^0.5` becomes `sqrt(x)`, `1/x^3` becomes `1/(x*x*x)`). Neither is a trade:
nesting is fewer operations *and* backward stable, and multiplication is fewer
operations at identical accuracy. `^` is not free — a constant integer exponent
lowers to a `pow()` libm call on the ordinary expression path, and only a
`derive` body strength-reduces during lowering.

**What only `accuracy` takes**, because each costs an operation:

```buchar
1. - cos(x)                # → 2 * sin(0.5*x) * sin(0.5*x)
sqrt(x + 1.) - sqrt(x)     # → 1 / (sqrt(x + 1) + sqrt(x))
```

At `x = 1e-13`, `1 - cos(x)` evaluates to exactly `0` and the half-angle form to
the correct `5e-27`. `exp(x) - 1 → expm1(x)` and `ln(1. + x) → log1p(x)` are
cheaper *and* safer, so every goal takes them; BUCHAR-3-2H added `expm1` and
`log1p` to the builtins for exactly this reason.

**`structure` is the only spelling that returns an `^`-bearing form.**
`@canonical` and `@expand` both expand and `@text` renders the *un*simplified
input, so without it the pre-3-2H output would be unreachable. It is not named
`readability`: readability is a distant third criterion, and what the value
states is a fact about shape.

**Atoms are canonicalised inside.** A call's arguments and a power's base and
exponent are canonicalised before the call or power becomes an opaque factor, so
`sin(x + x)` and `sin(2*x)` are the *same* atom and can cancel. Without that they
would be two unrelated factors and the difference would not vanish.

**Domain assumptions are exactly those the term algebra already made**, and
deliberately not one more: exponents of a common base add, and `(b^p)^q` is
`b^(p*q)`. A power the structural simplifier would not have distributed — such as
`(2*x)^0.5` — becomes an atom rather than being distributed under a weaker
precondition. Division is inside the polynomial view (`x / y` is `x * y^-1`), so
`x / y - x / y` is `0` and `x * y / y` is `x`.

**Functional identities.** Since BUCHAR-3-2I the decision layer also applies the
Pythagorean identity, so `sin(u)^2 + cos(u)^2` is `1` to `@simplify`,
`@canonical` and `@expand` alike:

```buchar
@simplify(sin(x)^2. + cos(x)^2.)                  # 1
@simplify(a*sin(x)^2. + a*cos(x)^2. + b)          # a + b
@simplify(sin(2.*x)^2. + cos(x + x)^2.)           # 1   — same atom
@simplify(sin(x)^2. + 2.*cos(x)^2.)               # unchanged — not the identity
```

It is **not** implemented with the `@replace` matcher, and the reason is the
limit that section describes: finding those two summands among the summands of a
larger sum is associative-commutative matching. Over the monomial map it is a
lookup — erase `R*sin(u)^2` and `R*cos(u)^2` when they share a remainder *and* a
coefficient, add `R` — which is exactly why the second line above reduces and a
matcher could not have reduced it. It lives in the decision layer rather than in
`@simplify` alone because `@canonical` is the equality test, and an equality test
that cannot decide this identity is wrong about a class of expressions rather
than merely conservative about them. Only an exponent of exactly `2`
participates: `sin(u)^4 + cos(u)^4` is a different identity and would have to
earn its own rule.

One limit remains deliberate: a subexpression that would expand past an internal
budget is taken as an atom instead, which leaves the result *equal* to the input
and merely less normalised — the failure mode degrades the normalisation, never
the meaning.

### Reading the expansion: `@expand`, `@collect`, `@coefficient`

Since BUCHAR-3-2G the VM also **evaluates `@expand`, `@collect` and
`@coefficient`**. All three read the same canonical form and carry no algebra of
their own.

**`@expand(expr)`** distributes products and powers over sums. In this engine
the expanded form *is* the canonical form, so `@expand` and `@canonical` return
the same term — that is stated rather than hidden. They stay separate operators
because they answer different questions and will diverge in their neighbours:
`@canonical` is the equality test, `@expand` is the named inverse of `@factor`.
A power the domain assumptions do not license is untouched: `@expand((2*x)^0.5)`
is `(2 * x)^0.5`, not `sqrt(2) * sqrt(x)`.

**`@collect[x, y](expr)`** gathers every monomial carrying the same `x^n * y^m`
under one coefficient:

```buchar
@collect[x](a*x + b*x + c)        # (a + b) * x + c
@collect[x](a*x^2. + b*x + c)     # b * x + a * x^2 + c
@collect[x, y](a*x*y + b*x*y + a*x + c)   # a * x + (a + b) * x * y + c
```

The grouped coefficient **stays a sum** — it is not redistributed, which is the
whole product of the operator and the precursor of Horner form. The output shape
is fixed rather than left to the ordering rule: every group reads
`(coefficient) * x^n`, powers ascend, and the constant group reads last.

**`@coefficient[x:2, y](expr)`** keeps one power product and discards the rest,
using the same `x:n` surface `@d` already has — `[x]` is the first power,
`[x:n]` the n-th:

```buchar
@coefficient[x:2](a*x^2. + b*x + c)   # a
@coefficient[x](a*x^2. + b*x + c)     # b
@coefficient[x:0](a*x^2. + b*x + c)   # c   — the terms free of x
@coefficient[x:3](a*x^2. + b*x + c)   # 0   — absent, not an error
@coefficient[x]((x + y)^2.)           # 2 * y  — the operand is expanded first
```

A symbol absent from a monomial counts as exponent zero, which is what makes
`[x:0]` *select* the x-free terms rather than reject everything.

Both name-taking operators enforce the two rules a `repeatable` slot leaves to
them. **A name may appear once** — a duplicate is an error, because the slot
accepts it by construction. And **a name occurring only as a callee is refused**:
`@collect[sin](sin(x) + 1)` is an error, since a call's callee is never a symbol
leaf. This is the surviving half of `@substitute`'s rule — it asks about the
name's *kind*, not its presence. A name that occurs **nowhere** is accepted and
matches nothing, for the reason `@substitute` settled on: whether a name occurs
is a computed property of the operand, not a statement of intent.

### The quotient structure: `@numerator`, `@denominator`, `@together`

Since BUCHAR-3-2S the VM also **evaluates `@numerator`, `@denominator` and
`@together`**. The first two read the quotient structure of an expression; the
third creates one where a sum has none.

`@numerator` and `@denominator` **partition, they never rewrite**. One law fixes
their whole behaviour:

```text
@numerator(e) / @denominator(e)  ==  e        for every e
```

Everything that looks like a special case below is a consequence of it.

```buchar
@numerator((a/b) * (c/d))     # a * c
@denominator((a/b) * (c/d))   # b * d
@denominator((a/b)^2.)        # b^2
@denominator(sin(x))          # 1     — a non-quotient is its own numerator
@denominator(x^-2.)           # x^2   — a negative exponent is a denominator
```

They are defined over the **simplified** form, which is the one place they
depart from `@substitute` and `@text`. The term algebra builds `a / b` as
`a * b^-1` and its product nodes are not flattened on construction, so on the
expression *as written* `(a/b) * (c/d)` is a product of two products and neither
carries a negative exponent — reading the written shape would answer
"denominator 1" for the first two lines above. That is a wrong answer, not a
limitation, and avoiding it is worth the price stated below.

**Three limitations, stated rather than discovered.**

First, **a sum has no common denominator** until someone computes one, so the
whole sum is its own numerator:

```buchar
@numerator(1./x + 1./y)       # 1 / x + 1 / y
@denominator(1./x + 1./y)     # 1
```

That satisfies the law and tells the reader nothing, which is exactly why
`@together` exists:

```buchar
@together(1./x + 1./y)                  # (x + y) / (x * y)
@denominator(@together(1./x + 1./y))    # x * y
```

The second line is the useful composition: **the roots of the denominator are
the singularities**, so this is how "where does my model blow up" is asked.

Second, **a numeric divisor is a coefficient**. `simplify` folds `2.^-1` into
the coefficient before either operator sees the term. Since that coefficient is
the exact fraction `1/2` (BUCHAR-3-15), the two operators partition it too:
`@numerator(x / 2.)` is `x` and `@denominator(x / 2.)` is `2`. `@together` does
not: it combines symbolic denominators, so `x/2. + y/3.` stays `y / 3 + x / 2`.
A divisor that was a double, such as `x / 0.3`, has no fraction to partition and
remains a coefficient.

Third, `@together` produces a **common** denominator, not a **reduced** rational
form. Cancelling a factor shared by the numerator sum and the denominator needs
polynomial GCD, which `@factor` (BUCHAR-3-2K) does **not** do either — it
factors the numerator and leaves the quotient standing:

```buchar
@together(x/y + x^2./y)             # (x^2 + x) / y  — the common x is not cancelled
@factor(@together(x/y + x^2./y))    # x * (x + 1) / y — factored, still not reduced
```

The common denominator is the **LCM** of the summands' denominators, not their
product, which costs one `max()` over a decomposition `@simplify` already
performs:

```buchar
@together(1./(x*y) + 1./(y*z))   # (x + z) / (x * y * z)
                                 # not (y*z + x*y) / (x*y^2*z)
```

`@together` is bottom-up, so a sum is combined wherever it stands — under a
reciprocal, inside a call argument, or beside a factor — and a sum with nothing
under a bar is returned unchanged rather than wrapped as `(x + y) / 1`.
`@expand` is its named inverse and undoes it.

### Listings: `{...}`, `@table`, `@sum`, `@product`, `@part`, `@length`

Since BUCHAR-3-2P the VM has a second kind of value beside the expression: a
**listing**, a compile-time sequence of expressions written `{a, b, c}`.

It exists so a symbolic procedure can be written once for a system whose **size**
is not known when the procedure is written — a parametric curve or surface, the
Jacobian of a general nonlinear system, a Wronskian, the assembled weak form of
a functional. That is the same late-binding move `expr` already makes for
dimensions, applied to *count* instead: no arity-polymorphic type is needed,
because the count binds when the listing arrives.

**A listing is not a type, and specifically not the runtime `list[T]`.** It is a
shape of `expr`. That makes non-interchangeability structural rather than a
naming convention: a listing never enters the runtime type grammar, so there is
nothing to confuse. The braces are part of the same guarantee — `[a, b]` was
available and rejected, because it is already the runtime array literal.

```buchar
expr F(x) = {x^2., sin(x), 13.};

@length(F)                      # 3     — a compile-time integer
@part(F, 1)                     # sin(x)
@sum(F)                         # sin(x) + x^2 + 13
@table[i = 0..2](i * i)         # {0, 1, 4}
@table[i = 0..1, j = 0..1](i)   # {{0, 0}, {1, 1}}   — nested
```

Ranges are **closed at both ends**, exactly as `@integrate[x = a..b]` is, so
`0..2` is three elements. Several indices build a nested listing rather than a
flat one, and that is why the index slot is repeatable: nesting `@table` inside
`@table` *cannot* work, because the rewrite walk reaches the inner operator while
the outer index is still unbound.

**Every bound is a compile-time constant.** It may be a literal, a `let`
constant, or arithmetic over them — never a `var`, whose value does not exist
when the VM runs. This is the rule that makes "the size of the model is fixed at
compile time" enforceable rather than assumed, and it is what lets `@length`
size real storage:

```buchar
var jac: array[float, @length(F), @length(V)];
```

That works with no grammar change: `<sym_op>` is already a `<primary_expr>`
alternative, extents are read with `<primary_expr>`, `symbolic-eliminate` runs
before `build-scopes`, and an integral value materialises as `3` rather than
`3.`. `@length` is unrelated to the runtime `len` builtin, which asks a runtime
question about a runtime value.

### Compile-time strings: `+`, `@length`, `@part`, `@slice`

The VM's third sort of value, beside the expression and the listing. A string
literal is a **term**, so it can be bound to a name, be an `expr` body, be a
listing element, and be materialised into a runtime `string`.

`+` beside a string joins text rather than summing, and it folds **where it is
written**. A numeric operand is auto-stringified — the same rule the runtime `+`
follows — and it may be any expression already known while compiling, not only a
literal.

```buchar
expr banner = "model_" + 3 + ".buex";
let b: string = banner;         # a single literal in the compiled program

expr labelled(n) = "case_" + n;
let first: string = labelled(2 + 5);    # "case_7"

@length("model_017.buex")               # 14    — a compile-time integer
@part("abc", 1)                         # "b"   — a string of length one
@slice[chars = 0..2]("model_017.buex")  # "mod" — THREE characters
```

The join is a **fold, not a deferred node**. There is no concatenation term, so
`"Hello, " + name` is either joined on the spot or is a positioned diagnostic
naming the repair; it is never carried as a value for `@simplify` to reorder.
That is deliberate: `Add` is n-ary and unordered, and concatenation is not
commutative, so a deferred concatenation riding on `Add` could canonicalise to
`name + "Hello, "` — a silent wrong answer. The consequence is stated rather
than hidden: a string expression over a formal that is still **free** cannot be
built, only evaluated once the formal is bound.

`@slice`'s range is **closed**, like every other `..` in BUCHAR, so `0..2` is
three characters and `@length(s) - 1` is the last index. It is written as a
named parameter because a parameter key is a single identifier terminal and a
bare `@slice[0..2]` does not parse; the `..` is kept in the surface because it
is what carries the closed reading at the call site.

A string is **not an algebraic operand**. `s * 2`, `s - "a"` and `-s` are
positioned errors, and `@d` and `@integrate` decline text with a message naming
a string rather than a listing.

**A compile-time string may never become an identifier.** The boundary is
one-way — term to string always, string to symbol never. There is no `@symbol`,
no `@name`, no `@eval`, and no operator whose result is spliced back in as
source. A binding key names a symbol and never reaches inside text that spells
the same thing:

```buchar
@substitute[x = 5](x + 1)       # 5 + 1
@substitute[x = 5]("x" + 1)     # "x1"   — the string is untouched
```

This is what keeps the compile-time evaluator from becoming a token-level macro
language, and it is what leaves the unknown-identifier check able to reason over
the name set the program declares before the VM runs.

#### `@d[wrt = ...]` — a computed variable, the gradient, and the Jacobian

`@d[x]` takes a **name**, which is what makes the notation read like the
mathematics — and what makes the variable impossible to compute, since a
parameter key is a single identifier terminal. `wrt` is the computed form, and a
listing value makes it the gradient:

```buchar
expr r(x, y, z) = {x, y, z};
expr f(x, y, z) = x^2. + y^2. + z^2.;

@d[wrt = r(x, y, z)[1]](f)     # 2 * y            — computed scalar variable
@d[wrt = r(x, y, z)](f)        # {2*x, 2*y, 2*z}  — the gradient
```

It is a separate **named** slot rather than a relaxation of the positional one,
for two reasons that both matter: the two want *opposite* evaluation times inside
an `expr` body (below), and `@d[x = a]` on the positional slot is deliberately
rejected and stays rejected.

**A listing OPERAND is the other half, and one law joins the two**
(BUCHAR-3-2V(a)):

> `shape(result) = shape(operand) ⊗ shape(wrt)` — the result mirrors the
> operand's structure, with every scalar leaf replaced by the wrt-shaped
> derivative.

So `J[i][j]` is `∂F_i/∂V_j`: **rows are functions, columns are variables**.

```buchar
expr F(x, y) = {x^2., x*y};
expr V(x, y) = {x, y};

@d[wrt = V(x, y)](F(x, y))     # {{2*x, 0}, {y, x}}   — the Jacobian
@part(..., 0, 1)               # 0     — d(x^2)/dy, not d(x*y)/dx
@length(...)                   # 2     — the number of FUNCTIONS
```

The law is stated rather than an ordering convention because it is **total**, so
the cases that came first fall out of it instead of being exceptions. A scalar
operand drops the operand level and leaves the gradient above; a scalar `wrt`
drops the wrt level and leaves the tangent vector, which is why both `@d`
spellings accept a listing operand:

```buchar
@d[wrt = x](F(x, y))        # {2*x, y}     — not {{2*x}, {y}}
@d[x](F(x, y))              # {2*x, y}     — the positional spelling agrees
@d[x, y]({x*y, x^2.*y})     # {1, 2*x}     — mixed partials, at each element
```

Nesting needs no second rule: the map recurses to the leaves, and a ragged
listing stays ragged rather than being rectangularised. The `wrt` listing itself
is **flat** — a listing of variables — and a nested one is refused by the same
diagnostic that refuses any non-variable there.

The alternative reading — *the leftmost slot is the outermost level*, which the
parameter being written left of the operand suggests — gives the **transpose**.
It was rejected because that convention governs *repeated slots* (`@d[x, y]`,
`@table[i, j]`), not the rank of a parameter against an operand, and because a
Jacobian's storage was already spelled `array[float, @length(F), @length(V)]`.

`@d` is also the first operator that **multiplies** two already-legal listings,
so it carries its own bound: a result of more than 4096 entries is a positioned
error naming *both* factors, on the principle that a compile which looks like a
hang is worse than a refusal.

**A gradient declaration can therefore be dimension-free** — the same late
binding `expr` already performs for physical dimensions, applied to *count*:

```buchar
expr grad2(v) = @d[wrt = v](f2);      # nothing here names a dimension
expr grad3(v) = @d[wrt = v](f3);

grad2({x, y})        # {2*x, 2*y}
grad3({x, y, z})     # {2*x, 2*y, 2*z}
```

**How that works, and why it had to.** An `expr` body is a **template**: it is
never lowered, only instantiated at each reference. The rewrite walk normally
evaluates `@` operators where they stand, at *declaration* time — which is
correct for `expr force(xx) = @simplify(@d[xx](energy));`, because `@d[xx]`
differentiates by the *name* `xx` and must run while `xx` is still free. But
`@d[wrt = v]` needs `v`'s **value**, and at declaration time `v` is a lone free
symbol — so it would differentiate by a variable named `v` and return `0`, with
no diagnostic. The VM therefore **postpones** an operator whose `wrt` is an
unbound formal until instantiation, when the formals are bound. Such a node is
marked, so the rule that no `@` node may reach semantic analysis remains an
assertion rather than acquiring a hole.

**Renamed coordinates need the function applied first.** A bare reference leaves
a declaration's formals free under *their* declared names, so:

```buchar
@d[wrt = r(p, q, s)](f)            # {0, 0, 0} — correct: f has no p, q, s
@d[wrt = r(p, q, s)](f(p, q, s))   # {2*p, 2*q, 2*s}
```

A listing-valued operator result is also a legal `expr` body — it materialises
back into the `{...}` surface, never into a runtime aggregate, so the body stays
inspectable and the listing still cannot reach the compiled program:

```buchar
expr tab(x) = @table[i = 0..2](i * x);   # body becomes {0, x, 2 * x}
```

**A generic gradient takes its function as an argument, applied.** The rule
above is about the *reference* form and not about calls, so a symbolic
expression passed as an argument in value position is ordinary and legal:

```buchar
expr f(x, y, z) = x^2. + y^2. + z^2.;
expr grad(g, v) = @d[wrt = v](g);

grad(f(x, y, z), {x, y, z})   # {2*x, 2*y, 2*z}
grad(f(p, q, s), {p, q, s})   # {2*p, 2*q, 2*s} — coordinates are the caller's
```

**What remains out of reach** is narrower: passing the declaration name
*unapplied*, as `grad(f, v)`, so the callee rather than the caller chooses the
coordinates. That is refused for the reason the reference rule gives, and it is
also the weaker form on its own terms — a bare reference leaves the formals free
under their declared names, so the caller would have to match `f`'s formal
*spelling* rather than merely its arity, and a mismatch is a silent zero rather
than a diagnostic. Where an unapplied symbolic argument genuinely belongs is a
typed parameter of `derive` (BUCHAR-3-3), which knows the arity it is binding.

#### `r[i]` — selecting from a listing argument

A listing becomes useful as an **argument** through subscript notation, which is
what lets a symbolic procedure be written over a vector without naming an
operator at every component:

```buchar
expr rv(x, y, z) = {x, y, z};
expr pe(r)       = 10. * r[2];

pe(rv(a, b, c))                     # 10 * c
@d[c](pe(rv(a, b, c)))              # 10
```

**This is not sugar for `@part`, and the difference is a resolution time rather
than a spelling.** `@part(...)` is a `SymbolicASTNode`, so the rewrite walk
evaluates it where it stands — inside an `expr` body that is at *declaration*
time, when the formals are still free symbols. `expr pe(r) = g * @part(r, 2);`
therefore fails: `r` is not a listing there and never will be. A subscript is an
ordinary node the walk does not evaluate, so the body is left alone until a
reference inlines it, and `inlineDeclaration` binds the formals **before**
re-reading the body. By then `r` is the listing that was passed.

Indices apply left to right, so `u[1][0]` and `u[1, 0]` mean the same thing and
match `@part(u, 1, 0)`. A single index into a nested listing selects a whole row,
which is itself a listing and may be indexed again. The index must be a
compile-time constant, like every other listing index.

Indexing a symbol that is not a listing is an error. Note that a formal and a
runtime variable are deliberately indistinguishable inside a symbolic expression
— both are plain symbols — so that diagnostic names both ways a reader can reach
it rather than asserting which one applies.

**A listing leaves the VM only into a collection** (BUCHAR/3-2V(c), DG-3-R). It
has no runtime type of its own, so something must say what shape it takes. A
declaration's **TYPE syntax** does — read at `symbolic-eliminate`, before
`build-scopes` and `resolve_types`, where a declared *type* does not yet exist
and the type nodes are all there is. A scalar slot says nothing, so both escapes
below remain positioned errors, and `@part`/`@length` remain how a single value
reaches the compiled program:

```buchar
let bad: float = @table[i = 0..2](i);   # error: evaluates to a listing
let lit: float = {1., 2.};              # error: not an ordinary expression
```

Four targets, three surfaces. `list`, `array`, `dynarray` and `tuple` each
accept an operator result, a written `{...}` literal, or a call to a
listing-valued `expr`. The `expr` call is settled **in the VM**, not in
`lower_symbolic_call`: the call node is rewritten before dimension inference or
lowering sees it, which is what keeps the whole feature a semantic one.

**With no annotation the target is a nested `list`, and raggedness is why.** A
listing may have rows of different lengths — `{{a}, {a+1, a+2}}` — and no
`array[T, n, m]` holds one, so nested `list` is the only default general enough.
Re-shaping is then the programmer's explicit step through the ordinary
conversion constructors; BUCHAR has no implicit conversion between collections.

Consequent rules:

- Ragged *lengths* are legal; mixed *depth* is not. `{1, {2, 3}}` has no element
  type and is refused.
- A ragged listing into a declared `array`/`dynarray` is refused, since those are
  rectangular.
- The leaf scalar comes from the declaration when there is one; otherwise
  all-integral leaves infer `int` and anything else `float`. A declared `float`
  forces real lexemes, because an integral term renders without a `.` and would
  otherwise be typed as an integer.
- A listing-valued `expr` call takes any argument, and one that computes
  something is bound to a temporary declaration spliced in front of the
  statement. Inlining substitutes *terms*, so a formal occurring n times
  reproduces its argument n times; what the elements repeat is therefore a read
  of the temporary, and the argument is evaluated exactly once — the same
  guarantee the scalar path gives by lowering the value once. The temporaries
  are `_t1`, `_t2`, ... and a collision with a declared name is a diagnostic
  rather than a silent rename.

`@integrate` over a listing is **declined rather than distributed**, with its own
diagnostic. `@simplify`, `@substitute`, `@replace` and `@together` *do* map over
the elements, because each preserves its own law per element, and since
BUCHAR-3-2V(a) so does `@d` — under the law below, which is why it is the one
that needed a decision rather than a default.

An empty listing `{}` is a value, not an error: `@length({})` is `0`, `@sum({})`
is `0` and `@product({})` is `1`.

### Solving: the `@solve` rule (BUCHAR-3-2X)

`@solve` returns the solution of an equation or a square system, computed at
compile time. It is the operator that turns an assembled model into emitted
code: the tangent solve of a Newton step, evaluated symbolically once, is a
closed-form update with no runtime linear solver in the inner loop.

**An operand is an equation, in either of two spellings.** A bare expression is
a **residual** — `= 0` is implied, which is how a numerical model states one —
and `a == b` is dissolved into `a - b` where it is written. The `==` is not a
comparison and is never evaluated as one; it is the same punctuation `@replace`
borrows, chosen because it is the lowest-precedence expression operator.

**The `==` reaches exactly as far as the operand it stands in.** It is legal
directly as an operand and one level inside a listing *written* there
(`{a == b, c == d}`), and nowhere else. A declaration body is read as a **term**,
and no term can hold an equation, so `expr eq(x) = x == 1.;` is refused with a
diagnostic naming the repair. For the same reason a system a `@table` **built**
is necessarily in residual form: its elements are terms before `@solve` sees
them.

**Several operands are a system, and a listing operand contributes its
elements** — recursively, so a grid built by a two-index `@table` is a system of
its leaves. A solution needs exactly as many equations as unknowns; anything
else is a positioned error rather than a least-squares answer.

**The unknowns take `@d`'s two slots, for `@d`'s reason.** `@solve[x, y]` names
them directly and must run while they are free symbols; `@solve[wrt = V]` takes
them from a listing and must wait until `V` is bound, deferring inside an `expr`
body exactly as `@d[wrt = v]` does. The two spellings may not be combined. The
positional slot is a **set**, not an iteration — this is where `@solve` parts
company with `@d[x, y]` and joins `@collect[x, y]`, since solving twice has no
meaning.

**The result shape is a law, not a convention**, and it is DG-3-Q's law with the
solution branches where `@d` has its operand:

```text
shape(result) = shape(branches) (x) shape(wrt)
```

The outer level is the branch and the inner one is the unknown, and each
degeneracy drops its level. So one unknown with one solution is a scalar, a
quadratic in one unknown is a listing of two roots, a square system is a listing
of values in the order the unknowns were written, and `@solve[wrt = {x}]` asks a
listing-shaped question and gets a listing-shaped answer where `@solve[x]` does
not.

**What it solves**, and the list is chosen by what emitted code gains:

- a **linear system** of n equations in n unknowns, by Cramer's rule over
  symbolic entries, with the zero test supplied by the `@canonical` decision
  layer;
- a **univariate polynomial** of degree 1 or 2, after clearing denominators
  through `@together` / `@numerator`;
- an unknown **isolated by inverting a chain** of invertible calls and odd
  powers, which then hands what it uncovers back to the polynomial path rather
  than finishing the job itself.

Isolation requires the unknown to occur **exactly once**: peeling strips a layer
off one occurrence, so `sin(x) + x == 1.` cannot be rearranged into `x = ...` by
any amount of it. A call enters the inverse table only when its inverse is
*itself* a builtin — which is why BUCHAR-3-2X added `asin`, `acos` and `atan` to
the vocabulary — and only when it is injective: `abs`, `floor`, `ceil`, `round`
and `trunc` are permanently absent, since answering `abs(x) == 3.` with one of
its two solutions would be the invented answer this operator exists not to give.
An **odd** power inverts and an even one does not, because `x^2. == 4.` has two
roots and belongs to the polynomial path, which answers it with both.

**Principal branch only**, stated because it is a real limitation rather than a
detail: `sin(x) == c` has infinitely many solutions and `@solve` returns
`asin(c)`. A model whose parameter belongs on another branch gets a silently
wrong answer, and the reader has to know to look.

Degree 3 and 4 are declined on the purpose criterion rather than on difficulty:
Cardano's form exists and is numerically worse than the iteration it would
replace. General nonlinear systems are Groebner-basis territory and are
permanently out of scope. Numeric root-finding is never a silent fallback, for
the reason `@integrate` refuses quadrature (DG-3-H): it would change what the
operator *returns*, from a formula to an approximation with unstated error.

**Every answer is verified by substituting it back**, the discipline `@integrate`
applies by differentiating and `@factor` by re-multiplying. A rule slip becomes a
decline rather than a wrong formula compiled into a model, and it is also what
makes both clearing a denominator and inverting a chain sound without proving
anything about either: a root that would make that denominator vanish fails the
check, and so does a peeled layer that was not really invertible at this point.
A residual that reduces to a pure **number** is judged against a scaled
tolerance rather than exact zero — `@solve[x](tan(x) - 1.)` answers `atan(1.)`,
which folds to a double, and `tan(0.7853981633974483) - 1` is `-1.1e-16`; a
bit-exact round trip through libm is not a property floating point has. A
residual that is still symbolic is judged coefficient by coefficient under the
same rule (DG-3-13-A). An exact fraction left in a residual, whether it stands
alone or is a coefficient, is non-zero and refuses the solution outright, with
no tolerance (DG-3-15-B). The stated price is false **negatives** where the
decision layer cannot prove a correct solution equal to zero — the safe
direction.

**`@solve` decides; `@simplify` presents.** The results come back simplified
because elimination must simplify as it goes to bound expression swell, but the
numerically good spelling is `@simplify[goal = ...]`'s to choose, as everywhere
else in this operator set. One consequence is worth stating: the
cancellation-safe rearrangement of the quadratic formula needs the *sign* of `b`,
which is a branch and not an expression, so no expression-valued operator can
emit it. That belongs to `@compile` (BUCHAR-3-2R), which materialises statements.

### `@factor`, and the operator that is allowed to fail

Since BUCHAR-3-2K the VM also **evaluates `@factor`**, `@expand`'s named
inverse. It is the only rewriting operator that can decline, and the scope of
what it attempts is part of the contract rather than an implementation budget.

**Why the scope is stated.** Expansion is total: every expression has exactly
one expanded form and distribution computes it. Factoring inverts a map that is
neither injective nor surjective, so it is a search that can come back empty —
`x^2. + 1.` has no factorisation over the rationals, `x^2. - 2.` has one only
over the reals, and `x^4. + 1.` is irreducible over the rationals but splits
over the reals. Full multivariate factorisation is square-free decomposition
followed by Hensel lifting and a recombination that is exponential in the number
of modular factors — a computer-algebra subsystem in its own right, and
**permanently out of scope**. There is a second reason it could not be built
here in any case: the monomial map's exponents are `double`, and its
coefficients are exact only as rationals bounded by 2^53, so there is no
unbounded integer domain to lift in.

**Four rules, and they are the whole list** — precisely what survives
floating-point coefficients, each either guarded on exact integers or a pure
structural pattern:

```buchar
@factor(6.*x + 9.*y)              # 3 * (2 * x + 3 * y)   — numeric content
@factor(0.3*x + 0.6*y)            # 0.3 * x + 0.6 * y     — 0.3 is not exact: no content
@factor(x^2.*y + x*y^2.)          # x * y * (x + y)       — common monomial
@factor(a*sin(x) + b*sin(x))      # sin(x) * (a + b)      — an atom is not only a symbol
@factor(x^3. - 6.*x^2. + 11.*x - 6.)   # (x - 3) * (x - 2) * (x - 1)
@factor(x^2. + 2.*x + 1.)         # (x + 1)^2             — a repeat becomes a power
@factor(x^4. + 2.*x^2. + 1.)      # (x^2 + 1)^2           — the square-free split
@factor(x^2. - y^2.)              # (-y + x) * (x + y)    — difference of squares
@factor(x^3. + 8.)                # (x + 2) * (-2 * x + x^2 + 4)   — sum of cubes
@factor(x^4. - y^4.)              # (-y + x) * (x + y) * (x^2 + y^2)
```

The numeric content is the GCD of **integral** coefficients only; a content of
`0.3` would not multiply back, and an answer that does not re-expand to its
input is not a factorisation. The common monomial is the least exponent each
atom carries, so an atom missing from one monomial is simply not extracted — and
because an atom is whatever the polynomial view cannot look inside, the rule
pulls `sin(x)` out of a sum as readily as `x`. The univariate path runs over an
exact integer coefficient vector and verifies itself by re-multiplication. The
two-term forms are patterns rather than searches, which is why they work
multivariately where nothing else here does: recognising `E^2. - p^2.*c^2.`
reads the shape of two monomials and never factors a polynomial in two
variables.

**A decline is an error.** A declined factorisation and an already-factored
expression return the same thing — the operand — so a silent decline would leave
the reader unable to tell *this is irreducible* from *this engine does not factor
that*, which are a fact about the expression and a fact about the compiler.

```buchar
@factor(x^2. + 1.)   # error: '@factor' found no factorisation of 'x^2 + 1'
                     # within the supported scope: ...
```

**Being provably finished is not a decline.** Over any ring a polynomial of
total degree at most one has no non-trivial factorisation, and a single monomial
is already a product, so these succeed and return their operand:

```buchar
@factor(x + y)       # x + y
@factor(3.*x)        # 3 * x
```

`@factor` is also one of **`@simplify`'s ranked candidates**, not a rewrite
applied on sight — factoring is not an improvement by itself. Pulling `3` out of
`6.*x + 9.*y` costs an operation and the ranking declines it; pulling `x` out of
`a*x + b*x` saves one and it is taken; and `(x - 1) * (x + 1)` is one operation
dearer than `x^2. - 1.` while keeping every digit near `x = 1`, so which of those
two is wanted is exactly what `goal` decides:

```buchar
@simplify(6.*x + 9.*y)              # 6 * x + 9 * y     — factoring would cost an op
@simplify(a*x + b*x)                # x * (a + b)
@simplify(x^2. - 1.)                # (x - 1) * (x + 1) — accuracy
@simplify[goal = speed](x^2. - 1.)  # x * x - 1         — speed
```

Two limits are worth stating plainly. Differentiating a power needs a **numeric
constant exponent**; the general rule requires a logarithm and is deferred. And
symbolic expressions work over **physical quantities**, not plain `float` — a
symbolic call whose result is a bare `float` fails with `expr_var`. That limit
predates the Symbolic VM (it is a property of the SEX call path) and is not
changed by it.

### Compile-time symbolic initialization: the `@init` rule

**Form A — positional numeric evaluation:**
```buchar
var res: float = f(2., -5.);
```
All free variables are provided positionally. The result is a `float` or
physical quantity.

**Form B — named compile-time initialization:**
```buchar
var res: float = @init[a=2., b=-5.](f);
```
All free variables are provided by name. Bindings are simultaneous, then the
result is simplified. It must become a compile-time numeric value or a listing
whose leaves are compile-time numeric values.

An incomplete binding is rejected rather than producing another symbolic
expression:
```buchar
expr f(a, b) = a + b;
let constraint := @init[b=-5.](f);   # error: 'a - 5' still requires evaluation
```

Use `@substitute` followed by `@simplify` when a symbolic result with free
variables is wanted.

### Pipeline operator

**Planned, not implemented.** `|>` is not a BUCHAR terminal today; the form
below does not parse. It is recorded here as intended future sugar.

```buchar
let forceLatex: string =
    energy
    |> @d[x]
    |> @simplify
    |> @latex;
```

The canonical form is nested prefix application, which *is* supported and reads
acceptably because every symbolic operator is self-delimiting:

```buchar
let forceLatex: string = @latex(@simplify(@d[x](energy)));
```

The pipeline would be sugar over exactly that; the canonical AST is identical
for both forms. `//` is not a pipeline operator in BUCHAR (it means floor
division, consistent with Python).

---

## 8. Symbolic VM Pipeline

The Symbolic VM is a dedicated pipeline stage. Its main stage runs **before** the
semantic passes, not after them, and a second stage runs after them for the one
operator that cannot be answered without types:

```text
Source code
    → lexing / parsing
    → Raw AST
    → Symbolic VM stage 1 — `symbolic-eliminate` (pre-package bridge pass)
        [eliminates every @... node by computing its symbolic result, and
         performs the compile-time effects (@log, @snapshot, @save, @load)
         it encounters on the way;
         defers only @text[mode=units], and consumes its enum parameter]
    → AST with at most deferred @text[mode=units] nodes
    → semantic passes (name resolution, type inference, dimension checking)
    → Symbolic VM stage 2 — `symbolic-render` (post-package bridge pass)
        [evaluates the deferred nodes against the populated semantic context]
    → Clean AST (no @... nodes)
    → BIR lowering
    → LLVM IR / native executable
```

**Input:** the raw AST, with `@...` nodes present.
**Required context:** stage 1 needs nothing beyond the AST itself; stage 2 reads
the populated `sem::Context`.
**Output:** AST with all `@...` nodes replaced by their computed subtrees, or —
for an operator whose result contract is an *effect* — erased outright,
containing only non-symbolic AST nodes.
**Failure:** a symbolic operator that cannot be evaluated at compile time is
a compile error, positioned at the operator.

**Effects run in stage 1 only.** `@log` is observable, so where it runs is part
of its meaning: declaration and replay are two moments within stage 1, never a
split across the untyped and typed stages. The
same reasoning binds `@snapshot`, `@save` and `@load` to stage 1 — a file written
twice, or read before it is written, is a different program. An operand containing
a deferred `@text[mode=units]` is therefore a positioned error naming the repair,
not a silent deferral. Erasure needs no new machinery downstream: a statement slot
holding nothing is already what lowering expects to skip.

**A loaded file never enters the program's AST.** `@load` parses the saved file
through the same provider entry point module resolution uses, converts the payload
declaration's body into a term, and then frees that AST. This is safe by
construction rather than by care: the Symbolic VM's term algebra has no AST
dependency at all, so a term outlives the tree it was read from. It also means
none of stage 2's pointer-keyed-context hazards apply to loading, and that a
saved file is parsed by the same parser in both compilation modes — cross-mode
divergence on the load path is impossible rather than merely unlikely.

Two orderings follow from the walk being depth-first over field descriptors in
declaration order, and both are relied on. Effects fire in **source order**, and
an operator's operands are rewritten **before** the operator itself — which is
what lets `@log(@text(@simplify(e)))` work with no case for nesting anywhere in
`@log`.

**Why two stages.** `@text[mode=units]` needs the *resolved quantity type* of its
operand to choose the unit suffix. Stage 1 has no scopes, symbols or types by
construction, and inferring a unit from nearby declaration spelling would mean
reimplementing name and type resolution. So stage 1 validates such a node, leaves
it standing, and hands it to stage 2.

Two consequences follow, and both are load-bearing:

- The enum parameter is **consumed** by stage 1: `mode=units` is spelled as a
  bare identifier, so a surviving node would otherwise make name resolution
  report `unknown identifier 'units'`. Stage 1 rewrites that identifier into an
  inert string literal, turning the word back into the metadata it always was.
- Stage 2 replaces a subtree that the semantic passes have **already visited**,
  so its nodes are keys in the pointer-keyed context maps. Every such entry is
  erased before the subtree is freed, and the replacement string literal is given
  the facts (`string` type, `RValue` category) the ordinary `string_literal` rule
  would have stamped on it. A surviving stale key is a dangling pointer, not
  merely untidy.

The `no @ node reaches BIR` invariant is unchanged. The semantic backstop admits
exactly one node — a deferred `@text[mode=units]`, whose stage still lies ahead —
and the lowering hard error remains absolute.

The Raw AST and Clean AST use the same AST node type system. The Symbolic VM
produces a modified AST that re-enters the existing pipeline unchanged.

**Why before semantics, not after.** An earlier draft of this contract placed
the stage after type inference, on the reasoning that symbolic results need
dimension checking. The opposite turns out to be true: because the synthesised
subtrees are ordinary BUCHAR expressions, running first means `resolve-names`,
`resolve-builtins` and `resolve-types` check them *as though the programmer had
written them out by hand* — one pass, the real checker, no special case. A stage
placed after typing would instead have to re-establish those facts itself for
every node it creates, since `sem::Context` is keyed by node pointer and a fresh
node appears in none of its maps.

Repairing that by re-running the resolution passes is not available: they are
stateful accumulators, not idempotent map-fills. Doubling the resolution tail
breaks otherwise-passing cases: unit-conversion factors are applied twice
(`5000 [gram]` becomes `5e+06 [gram]`) and symbolic declarations are re-typed as
dimensions.

The cost of running early is that the VM cannot normally see types.
`@text[mode=units]` is the one typed rendering operation and therefore uses the
second, post-typing invocation. Everything algebraic — differentiation,
simplification, substitution, initialization, expansion — needs only
structure. What the VM needs to know about
`expr f(x, v) = ...` is which names are its formals, and that is in the
declaration node.

---

## 9. Module System

```buchar
import ModuleName;
import OtherModule as other;
```

The bare form imports all exported names from `ModuleName.bu` into an imports
scope above the file's own outer scope. It is flat-only: `ModuleName.name` is not
introduced. The aliased form is qualified-only: `other.name` selects an export
from `OtherModule`, while that module contributes no unqualified names.

Multiple imports are allowed. A module exports every name except those beginning
with `_`. A module alias cannot share a spelling with a visible value, function,
parameter, local, builtin, imported value, or another alias; the declaration is
rejected instead of receiving a shadowing precedence. Qualified module exports
retain distinct native link names even when their source names are the same.

Module file resolution: search the directory of the source file, then the
standard library directory.

Physical-unit modules and their conversion bridges are listed in §6. Numerical
libraries currently include `linalg` and `sparse`; their algorithms are BUCHAR
source layered over compiler-provided representation kernels.

Built-in intrinsics (always available, no import required): `sqrt`, `sin`, `cos`,
`tan`, `asin`, `acos`, `atan`, `exp`, `ln`, `log10`, `expm1`, `log1p`, `abs`,
`min`, `max`, `pi`, `e`.
These are materialised by the compiler in the same model as PASCALLI/BUBAS.
`expm1(x)` is `exp(x) - 1` and `log1p(x)` is `ln(1 + x)`, computed without
forming the difference or the sum that would cost the answer its digits near
zero; `@simplify` rewrites into them (BUCHAR-3-2H).

---

## 10. Options and Keyword Arguments (future milestone)

Python-style keyword arguments:

```buchar
solve(A, b, method="gmres", tolerance=1e-12);
```

Typed option records:

```buchar
type SolverOptions:
    method:    enum["cg", "gmres", "newton_krylov"];
    tolerance: float = 1e-10;
    max_iter:  int   = 1000;
::

let opts: SolverOptions = {method: "gmres", tolerance: 1e-12};
solve(A, b, **opts);
```

`{key: value, ...}` is a record/dictionary literal. Typed option records are
preferred over untyped dictionaries for scientific APIs.

---

## 11. Collection and Linear-Algebra Types

**Implemented now.** Collection rank is part of the semantic type. A static
array's extents are type identity; dynamic-array compatibility is rank-only and
its extents are runtime state.

| Type | Role |
| --- | --- |
| `array[T, n1, …, nN]` | inline, fixed-extent rank-N value |
| `dynarray[T, n1, …, nN]` | owning, heap-backed rank-N value with resizable runtime extents |
| `vector[T, n]` | rank-1 spelling of `dynarray` |
| `matrix[T, n, m]` | rank-2 spelling of `dynarray` |
| `view[T, n1, …, nN]` | borrowed strided window over an `array` or `dynarray` |
| `list[T]` | owning general-purpose sequence |
| `set[T]` | owning hash set |
| `sparsearray[T, n1, …, nN]` | COO assembly buffer, duplicates allowed |
| `sparsematrix[T, n, m]` | finalised rank-2 CSR compute matrix |

Bare `array[T]`, `dynarray[T]`, `view[T]`, and sparse types without their
required rank/extents are errors. Extents may be expressions; static-array
extents must fold at compile time, while dynamic, view, vector, matrix, and
sparse extents may be runtime integer expressions.

### Initialization and numeric conversion

One rule governs declarations, assignments, arguments, returns, collection
methods, and constructor conversions:

- Numeric widening (`int` to `float`) is implicit; narrowing is explicit with
  `int(...)`.
- A rank-N bracket literal is either fully flat with exactly one leaf per
  element, or nested one level per dimension with every extent matching.
  Ragged, wrong-depth, wrong-shape, short, and overlong forms are errors.
- `[]` is the one fixed-shape shorthand and means zero-filled.
- A runtime-extent target checks the leaf count at run time and traps on a
  mismatch.
- `list` and `set` take the supplied sequence without a shape requirement; a
  set literal deduplicates.
- Sparse values never use bracket literals: assemble with `.add(...)`, then
  finalise through a `sparsematrix` constructor.

Every collection-to-collection conversion is explicit. The source is flattened
row-major; a fixed-shape target requires the same total element count, and a set
deduplicates. Element types follow the same widening-only rule.

### Dense arrays and views

`dynarray`, `vector`, and `matrix` expose `.rank`, `.dimensions(i)`, and
per-axis `.resize(...)`. Resize preserves overlapping elements, zero-initialises
new positions, and releases removed ARC-owning elements. Assignment is by value.

A view constructor has one selector per source axis. A fixed index drops an
axis; `a..b`, `a..`, `..b`, and `..` retain it. Ranges are closed, so `a..b`
includes both endpoints. Views own no storage, writes pass through to the source,
and `.rank`/`.dimensions(i)` describe the view. Sources are dense `array` and
`dynarray` values only. Lifetime is intentionally unchecked: resizing or
destroying the source may leave a dangling view.

`list[T]` is a distinct sequence rather than a dynamic-array alias. Its current
mutation surface is `.append`, `.insert`, `.remove`, `.pop`, `.extend`,
`.reverse`, and `.clear`; `.len` and `.capacity` inspect it. List slicing is not
implemented. `set[T]` uses structural hash/equality for supported key types and
does not admit another set as a key.

### Sparse lifecycle

`sparsearray` stores coordinate/value tuples in COO form. `.add(...)` appends,
`.clear()` empties it, `.nnz` counts stored contributions, and duplicates remain
until finalisation. It has no subscript operation.

`sparsematrix[T, n, m](builder)` finalises a rank-2 sparse array: coordinates are
validated, entries sorted, duplicates summed, and explicit zeros dropped. CSR
is the only implemented storage format; `sparsematrix[T, n, m, csr]` is the
explicit spelling. CSC, BSR, LIL, index-width selection, and compressed rank-N
formats are deferred.

A finalised matrix reads an absent coordinate as zero. `.update(i, j, value)`
changes an existing stored value and traps if the coordinate is absent.
`A[i, j] = value` is always a compile error because CSR structure is immutable;
structural changes belong in a `sparsearray`.

`for value at row, col in A:` visits only stored entries, in deterministic CSR
row-major order. Both coordinate bindings are required and have type `int`.
The element is a value copy; mutable `for ref` traversal is rejected, while
`.update(row, col, value)` remains the explicit way to replace an existing
stored value. A COO `sparsearray` is not iterable because it is an unfinalised
assembly buffer whose duplicate contributions have no CSR order.

### Linear algebra

The contract below defines the core semantics. For entry-shaped signatures,
argument roles, extent and dimension rules, rejections, and executable examples,
see the [Linear Algebra Reference](reference/linear_algebra.md).

`*` contracts the last axis of the left collection with the first axis of the
right; a scalar operand scales. Thus vector-vector is an inner product,
matrix-vector and vector-matrix produce vectors, and matrix-matrix produces a
matrix. `+` and `-` are elementwise. `><` is the dense vector outer product,
with multiplicative precedence and left associativity; `outer(a, b)` is the
equivalent function. `hadamard`, `dot`, `norm`, and `transpose` provide named
value-returning kernels; `adjoint` is the conjugate transpose. Destination
operations reuse existing storage:
`scale_into(s, x, ref y)`, `hadamard_into(x, z, ref y)`,
`spmv_into(A, x, ref y)`, and `axpy(s, x, ref y)`. Their destination extent and
element dimension must match the result, and `ref` is mandatory at the call.

Collection/collection division and matrix power are not implemented. Sparse and
dense storage classes are not mixed implicitly. Sparse matrices support sparse
`+`, `-`, and `*`, sparse-matrix/dense-vector multiplication, and scalar scaling.

Integer, real, and complex linear-algebra operands join through
`Integer < Real < Complex`. A joined-domain kernel receives a domain tag with
each input and widens while loading it; it writes directly to the fixed storage
representation selected by the join. It neither converts an input collection
in place nor materialises a widened temporary collection. Complex physical
quantities are not represented and are rejected before lowering.

Complex `dot(a, b)` conjugates `a` and then contracts it with `b`. Rank-1
`a * b` is the same Hermitian inner product, so `dot(v, v)` is real and
non-negative apart from IEEE rounding and exceptional values. `norm(v)` is the
corresponding real Euclidean 2-norm. `outer(a, b)` and `a >< b` remain plain
bilinear products. `transpose(A)` is always a plain axis exchange;
`adjoint(A)` additionally conjugates complex elements and equals `transpose(A)`
for integer and real elements. Both transpose forms preserve dense or sparse
storage class.

The `linalg` standard-library module is monomorphic in `float`, because BUCHAR
does not overload functions. Its `to_dense`, `residual`, and `relresidual`
parameters therefore reject complex collections; callers use the complex
kernels directly rather than receiving a silent narrowing conversion.

An element type may carry one physical dimension uniformly across the
collection. Dimension propagation follows scalar quantity algebra, including
`dim(A * x) = dim(A) · dim(x)` and
`dim(linsolve(A, b)) = dim(b) / dim(A)`. Heterogeneous per-row or per-column
dimensions are not represented.

The sparse standard library exports `numerical_status`, `solver_options`,
`jacobi_precondition`, and the unified `linsolve_*` family. Every iterative
solver has the form
`linsolve_method(A, b, ref solution, options) -> numerical_status`, starts from
a zero solution, and leaves its best iterate in caller-owned storage. Success,
invalid input, singularity, loss of positive definiteness, recurrence breakdown,
and iteration exhaustion are enum outcomes prefixed `ns_`; no numerical value
is an error sentinel.

Persistent direct factorization uses two nominal resource types.
`direct_analysis` owns one CSR pattern together with its factor class and
64-bit index contract; `direct_factor` owns one successful numeric factor.
`direct_factor_class` has `dfc_llt`, `dfc_ldlt`, `dfc_lu`, and `dfc_qr`.
`direct_analyze_into(A, class, ref analysis)`,
`direct_factor_into(analysis, A, ref factor)`, and
`direct_solve_into(factor, B, ref X)` return the same native
`tuple[int, int]` category/position pair consumed by
`sparse_status_from_native`. Analysis requires a dimensionless-float CSR
matrix. LLT, LDLT, and LU require a square matrix; QR requires a square or tall
matrix. A right-hand side and destination may be rank-1 vectors or rank-2
matrices, with matrix columns denoting independent right-hand sides.

Analysis is tied to the exact finalised CSR pattern, so replacing values keeps
it reusable while any pattern mismatch is invalid input. Analysis and
factorization are failure-atomic with respect to their destination resource;
solve completes all scratch work before writing its destination. Resource ARC
destruction is exactly once. `direct_release(ref resource)` performs early
release and nulls the variable; scope cleanup safely handles an already-null
resource.

---

## 12. Current Physical-Quantity Reference Program

The following program reflects the current implemented physical-quantity
surface: stdlib imports, abstract `dim` type annotations, concrete `unit`
source specifiers, and arithmetic dimension checking.

```buchar
import physics.units.si_units;

using SI:
    let spring: force / length = 10.;
    let body_mass: mass = 2. in kilogram;
    let displacement: length = 3. in meter;
    let elapsed: time = 2. in second;

    let restoring_force: force = spring * displacement;
    let speed := displacement / elapsed;
    let kinetic_energy: energy = 0.5 * body_mass * speed * speed;

    print(restoring_force);
    print(kinetic_energy.view[joule]);
::
```

Features exercised:
1. `import` (module system, `si_units`)
2. `using SI:` physical system scope
3. `let` value declarations with bare dimension-expression annotations
4. `in UNIT` source-unit initialization
5. inferred physical quantity result
6. `.view[UNIT]` physical quantity formatting

---

## 13. Future Language Decisions

These are design directions, not accepted syntax:

- rebindable symbolic expressions;
- keyword arguments and typed option records (§10);
- multiple dispatch and typed overloads;
- constrained numeric types;
- complex numbers and higher-rank tensor-specific abstractions;
- I/O beyond the implemented string and console surface;
- additional sparse formats and explicit copy/view abstractions for collection
  kinds that are not dense strided storage.

Generic dimension-polymorphic `quantity`, exported symbolic `block`,
`@dimension`, and `@units` are withdrawn directions, not future milestones.
Reusable symbolic procedures are `derive` declarations, and definition-time
relative dimension proof uses `@dimcheck`.
