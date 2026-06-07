# BUCHAR Language Contract

This document is the authoritative specification of the BUCHAR language design.
It records settled decisions only. Rationale and design history live in
`design_visions_and_plans.md`. The BUCLE implementation roadmap is derived
directly from this contract.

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
| Compound block opener | `:` (after `def`, `if`, `while`, `for`, `using`, `rules`, `rebase`) |
| Compound block closer | `.` (on the same line as the last statement, or on its own line) |
| No `end` keyword | `.` is universal; `end` is not part of the language |
| Symbolic operator prefix | `@` |
| Pipeline operator | `\|>` |
| Type-inferred declaration operator | `:=` |
| Assignment to an existing mutable binding | `=` |

The lexer does not distinguish whether `.` appears on the same line as the last
statement or on the following line.

---

## 3. Declaration Model

```
def   = executable algorithm (statement body)
let   = immutable value or immutable symbolic expression
var   = mutable value or rebindable symbolic expression
```

### Runtime functions

```buchar
def name(param: type, ...) -> returnType:
    statement;
    statement;
    lastStatement
.
```

### Immutable value

```buchar
let name: type = expr;
```

### Immutable symbolic expression

```buchar
let name(formal: dimType, ...) -> resultDimType = expr;
```

The parentheses after `name` are the syntactic discriminator: presence of `(...)`
means symbolic expression binding; absence means value binding.

The `-> resultDimType` is optional; when present, the compiler checks that the
inferred dimension matches.

### Mutable value

```buchar
var name: type = expr;
```

### Rebindable symbolic expression (milestone 2)

```buchar
var name(formal: dimType, ...) -> resultDimType = expr;
```

Partial application via `@eval` can rebind a subset of free variables, producing
a new symbolic expression. Full semantics defined in Section 8.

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
| `int8` | `i8` | 8-bit signed | |
| `int16` | `i16` | 16-bit signed | |
| `int32` | `i32` | 32-bit signed | |
| `int64` | `i64` | 64-bit signed | Alias of `int` |
| `uint8` | `i8` | 8-bit unsigned | |
| `uint16` | `i16` | 16-bit unsigned | |
| `uint32` | `i32` | 32-bit unsigned | |
| `uint64` | `i64` | 64-bit unsigned | |
| `float` | `f64` | 64-bit IEEE 754 | Default floating point |
| `string` | `i8*` (ARC) | — | First-class, ARC-managed (same model as PASCALLI) |
| `quantity[D]` | `f64` | — | Dimension-annotated scalar; see Section 6 |

**Coercion rules:**
- `bool` is implicitly promotable to any integer type (value 0 or 1).
- The reverse (`int → bool`) requires an explicit comparison: `x != 0`.
- `float` and `quantity[D]` are distinct in the semantic layer; both are `f64`
  in BIR.

---

## 5. Control Flow

```buchar
if cond:
    body
.

if cond:
    body
. else:
    body
.

while cond:
    body
.

for var in range:
    body
.

with binding := expr:
    body
.
```

`with name := expr:` introduces a scoped binding, similar to Python's `with` but
without a protocol requirement in the initial implementation.

---

## 6. Physical Dimension System

### Base and derived dimension declarations

```buchar
basedim name;
```

Declares a primitive base dimension — a compiler-known atom with no further
decomposition. Example: `basedim kilogram;`

```buchar
dim name = dim_expr;
```

Declares a compound dimension alias. Example: `dim newton = kilogram * meter / second^2;`

### Dimension expressions

A dimension expression is an algebraic expression over dimension names and
integer/rational exponents:

```
meter
meter / second
kilogram * meter^2 / second^2
meter^3
```

Both named aliases (`newton`) and inline expressions (`kilogram * meter / second^2`)
are valid in type annotations.

### The `quantity` type

```buchar
quantity[dim_expr]
```

A dimension-annotated scalar. It is `f64` in BIR. The dimension annotation is
entirely a compile-time semantic concern. The compiler maintains dimensions as
rational exponent vectors over base dimensions and checks consistency at every
arithmetic operation.

Example:

```buchar
var mass:     quantity[kilogram]              = 5.;
var velocity: quantity[meter / second]        = 12.5;
var force:    quantity[kilogram*meter/second^2] = mass * 9.81;
```

### Dimension checking rules

- Multiplication of `quantity[A]` and `quantity[B]` yields `quantity[A*B]`.
- Addition of `quantity[A]` and `quantity[B]` is only legal when `A == B`.
- `float` used where `quantity[D]` is expected is a compile error.
- A declared `-> resultDimType` that does not match the inferred dimension is a
  compile error.

### SI standard library

SI base dimensions and derived units are declared in `SIUnits.bu` and imported
with `import SIUnits;`. They are not language keywords. Other dimension systems
(CGS, imperial, domain-specific) can be provided as separate library modules.

---

## 7. Symbolic Expressions

### Nature

Symbolic expressions are **compile-time-only objects**. They are fully resolved
before code generation. BUCHAR does not implement a general-purpose CAS; symbolic
operations serve as a tool for deriving numerical kernels from mathematical
definitions.

### Declaration

```buchar
let energy(x: quantity[meter], v: quantity[meter/second]): quantity[joule] =
    (1/2) * k * x^2 + (1/2) * m * v^2;
```

The symbols listed in `(...)` are the **formal symbolic variables** of the
expression. All other symbols that appear in the expression body are **captured
constants** — they are treated as constants with respect to differentiation and
substitution.

A zero-argument symbolic expression is a compile-time constant:

```buchar
let c(): quantity[meter/second] = sqrt(1 / (eps0 * mu0));
```

### Symbolic operator table

| Operator | Meaning |
|---|---|
| `@d[x] expr` | Partial derivative of `expr` w.r.t. `x` |
| `@d[x:n] expr` | `n`-th partial derivative w.r.t. `x` |
| `@d[x, y] expr` | Mixed partial derivative w.r.t. `x` and `y` |
| `@int[x] expr` | Indefinite integral w.r.t. `x` |
| `@int[x = a..b] expr` | Definite integral from `a` to `b` |
| `@simplify expr` | Algebraic simplification |
| `@expand expr` | Algebraic expansion |
| `@factor expr` | Factorisation |
| `@canonical expr` | Canonical normal form |
| `@substitute[x=a, y=b] expr` | Explicit symbolic substitution |
| `@series[x=0, order=n] expr` | Taylor expansion |
| `@text expr` | Symbolic expression → plain-text string |
| `@latex expr` | Symbolic expression → LaTeX string |
| `@units expr` | Infer or check units |
| `@dimension expr` | Infer or check physical dimension |

Symbolic operators are not runtime functions. They are not preprocessor macros.
They are semantic operators applied to AST nodes and eliminated by the Symbolic
VM before BIR lowering. No `@...` node survives to BIR.

### Symbolic evaluation and partial application: the `@eval` rule

**Form A — positional numeric evaluation:**
```buchar
var res: float = f(2., -5.);
```
All free variables are provided positionally. Result is a `float` (or `quantity`).
Standard and always available.

**Form B — named numeric evaluation:**
```buchar
var res: float = @eval[a=2., b=-5.] f;
```
All free variables are provided by name. Result is a `float` (or `quantity`).
Names make complex substitutions self-documenting.

**Form C — partial application:**
```buchar
var constraint(a) = @eval[b=-5.] f;
```
A proper subset of free variables is provided. Result is a **new symbolic
expression** with the named variables substituted and the remaining variables
still free. This is partial application; it cannot be expressed by Form A.

The rule: if `@eval[...]` supplies all free variables → result is numeric.
If `@eval[...]` supplies a strict subset → result is a new symbolic expression.

### Pipeline operator

`|>` may be used to chain symbolic operators left-to-right:

```buchar
let forceLatex: string =
    energy
    |> @d[x]
    |> @simplify
    |> @latex;
```

The canonical form is nested prefix application; the pipeline is sugar. The
canonical AST is identical for both forms. `//` is not a pipeline operator in
BUCHAR (it means floor division, consistent with Python).

---

## 8. Symbolic VM Pipeline (Option S2)

The Symbolic VM is a dedicated pipeline stage that runs between semantic analysis
and BIR lowering:

```
Source code
    → lexing / parsing
    → Raw AST
    → semantic passes (name resolution, type inference, dimension checking)
    → Symbolic VM stage
        [eliminates all @... nodes by computing their symbolic results]
    → Clean AST (no @... nodes)
    → BIR lowering
    → LLVM IR / native executable
```

**Input:** semantically-annotated AST, with `@...` nodes present.
**Required context:** resolved symbol table; dimension of each subexpression.
**Output:** AST with all `@...` nodes replaced by their computed subtrees,
containing only non-symbolic AST nodes.
**Failure:** a symbolic operator that cannot be evaluated at compile time is
a compile error.

The Raw AST and Clean AST use the same AST node type system. The Symbolic VM
produces a modified AST that re-enters the existing lowering pipeline unchanged.

---

## 9. Module System

```buchar
import ModuleName;
```

Imports all exported names from `ModuleName.bu` into the current scope.
Multiple `import` declarations are allowed; order does not affect semantics.

Module file resolution: search the directory of the source file, then the
standard library directory.

Standard library modules (milestone 1):
- `SIUnits` — SI base dimensions (`basedim meter`, `basedim second`, etc.) and
  derived dimension aliases (`dim newton`, `dim joule`, etc.)

Built-in intrinsics (always available, no import required): `sqrt`, `sin`, `cos`,
`tan`, `exp`, `ln`, `log10`, `abs`, `min`, `max`, `pi`, `e`. These are
materialised by the compiler in the same model as PASCALLI/BUBAS.

---

## 10. Options and Keyword Arguments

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
.

let opts: SolverOptions = {method: "gmres", tolerance: 1e-12};
solve(A, b, **opts);
```

`{key: value, ...}` is a record/dictionary literal. Typed option records are
preferred over untyped dictionaries for scientific APIs.

---

## 11. Matrix and Collection Types (milestone 2)

```buchar
Matrix[T, storage=dense]
Matrix[T, storage=csr]
Matrix[T, storage=csc]
Matrix[T, storage=coo]
Matrix[T, storage=lil]
Matrix[T, storage=bsr]
Vector[T]
```

Storage format is part of the type. The compiler uses it to validate which
operations are legal and to select the correct kernels. Aliases:

```buchar
DenseMatrix[T]      = Matrix[T, storage=dense]
SparseMatrix[T, F]  = Matrix[T, storage=F]
```

Safe mutable value access:

```buchar
with values := K.values_view(mut=True):
    values[slot] = compute_value(slot, state).
```

---

## 12. Reference Program — Milestone 1

The following program is the target for milestone 1 completion. It exercises
the complete milestone 1 feature set.

```buchar
import SIUnits;

# Captured constants (compile-time numeric values with physical dimension)
let k: quantity[newton / meter] = 10.;
let m: quantity[kilogram]       = 2.;

# Symbolic expression: total mechanical energy of harmonic oscillator
let energy(x: quantity[meter], v: quantity[meter / second]): quantity[joule] =
    (1/2) * k * x^2 + (1/2) * m * v^2;

# Restoring force: negative derivative of energy w.r.t. position
let force(x: quantity[meter], v: quantity[meter / second]): quantity[newton] =
    @simplify (-@d[x] energy);

# Effective spring constant: second derivative of energy w.r.t. position
let kappa(x: quantity[meter], v: quantity[meter / second]): quantity[newton / meter] =
    @simplify (@d[x:2] energy);

# Numeric evaluation at equilibrium
var equilibriumForce:     quantity[newton]       = force(0., 0.);
var effectiveStiffness:   quantity[newton / meter] = kappa(0., 0.);
```

Features exercised:
1. `uses` (module system, `SIUnits`)
2. `let` value declarations with `quantity[...]` types
3. `let` symbolic expression declarations with formal variables
4. Captured constants vs. formal variables in a symbolic expression
5. `@d[x]` — partial derivative
6. `@d[x:2]` — second partial derivative
7. `@simplify` — algebraic simplification
8. `var` declaration with numeric evaluation of a symbolic expression

---

## 13. Open Items (outside milestone 1)

- `var name(...) = expr` rebindable symbolic expressions and `@eval` partial
  application — milestone 2.
- Matrix / Vector types and sparse linear algebra — milestone 2.
- Multiple dispatch / typed overloads — milestone 2.
- Constrained numeric types (`type PositiveInt = int where value > 0;`) — milestone 3.
- Array slicing, views, and explicit copy/view semantics — milestone 2.
- `@series`, `@int` (integration) — milestone 2.
- Complex numbers — deferred; assess need after milestone 1.
- Tensor types — deferred.
- I/O beyond string formatting — milestone 2.
