# BUCHAR Language Situation: Python-Inspired Typed Scientific Programming with a Symbolic Semantic Layer

## 1. Motivation

BUCHAR is intended to be a Python-inspired programming language optimized for AI-assisted scientific software development. Its initial motivation is pragmatic: Python has an enormous existing codebase, a familiar syntax, and a strong scientific ecosystem. Therefore, BUCHAR should preserve enough of Python's surface style to make Python code conceptually easy to read, adapt, and translate.

At the same time, BUCHAR is not intended to be a dynamically typed Python clone. Its purpose is to improve the properties that are important for AI-vibe coding, scientific correctness, and compiler-driven verification:

* explicit and strict typing,
* immutable declarations by default,
* compact but unambiguous syntax,
* dimension-aware physical quantities,
* symbolic expressions as first-class semantic objects,
* compiler-visible symbolic operations,
* deterministic canonicalization from raw syntax to canonical AST,
* strong diagnostics suitable for automated repair loops.

The central design idea is that BUCHAR should combine Python-like readability with a stricter semantic contract.

## 2. Core Declaration Model

BUCHAR distinguishes three major declaration forms:

```buchar
def name(...) -> type:
    statement;
    statement;
    ...
    lastStatement
.
```

declares an executable runtime function or procedure. The key difference from Python is removing the lexing/parsing fragility caused by the fragile combination of indentation and the use of NEWLINE, which has a direct semantic impact. It is replaced by more robust and AI-friendly and lexer/parser-simpler combination of the use of semicolons `;` as statement separators and dot `.` as closures of the combound statement, corresponding to "de-indentation" in Python. 

```buchar
let name: type = expr;
```

declares an immutable value.

```buchar
let name(...) -> type = expr;
```

declares an immutable symbolic expression.

```buchar
var name: type = expr;
```

declares a mutable value.

```buchar
var name(...) -> type = expr;
```

declares a mutable or rebindable symbolic expression. This form is allowed, but immutable symbolic expressions declared with `let` are preferred.

The intended semantic distinction is:

```text
def  = executable algorithm
let  = immutable value or immutable symbolic expression
var  = mutable value or rebindable symbolic expression
```

## 3. Variable Declarations

Variables are immutable by default:

```buchar
id: int = 0;
```

Mutable variables must be explicitly marked with `var`:

```buchar
var index: int = 6;
```

BUCHAR supports inferred declarations:

```buchar
id := 0;
var index := 6;
```

The operator `:=` declares a new symbol and infers its type from the initializer.

Grouped declarations are allowed:

```buchar
i, j, k: int = 1, 2, 3;
var a, b, d: float = 2., 3., 4.;
```

The number of declared names must match the number of initializer expressions. Therefore, the following form is invalid:

```buchar
i, j, k: int = 0;
```

because it is ambiguous whether all variables should be initialized to zero or only the first one.

Assignment to an existing mutable variable uses `=`:

```buchar
index = index + 1;
```

A compiler error must be issued if `=` is used with an undeclared name. This protects against accidental typo variables.

## 4. Physical Dimensions

BUCHAR introduces the keyword `dim` for defining physical dimensions and unit-derived quantity types.

Example:

```buchar
dim Length = meter;
dim Time = second;
dim Mass = kilogram;
dim Velocity = meter / second;
dim Density = kilogram / meter^3;
dim Energy = joule;
```

A dimension definition creates a special type-like symbolic dimension known to the semantic analyzer. Dimensions can be used as physical quantity types:

```buchar
let mass: kilogram = 5.;
let density: kilogram / meter^3 = 1546.;
```

The compiler may internally canonicalize these forms into a quantity type representation, for example:

```text
quantity[kilogram]
quantity[kilogram / meter^3]
```

The surface syntax is intentionally compact, because in scientific code the physical dimension should be visible without excessive boilerplate.

The compiler must perform dimension checking for physical quantities. For example:

```buchar
let work(f: newton, s: meter) -> joule = f * s;
```

is valid because:

```text
newton * meter = joule
```

If the declared result dimension is inconsistent with the inferred dimension, compilation must fail.

## 5. Symbolic Expression Declarations

Symbolic expressions are declared by placing parentheses after the expression name on the left side of `let` or `var`.

Example:

```buchar
let c() = sqrt(1/(eps0 * mu0));
```

This defines `c` as a zero-argument symbolic expression, not as an ordinary runtime function.

A symbolic expression with one argument:

```buchar
let distance(t: second) = c() * t;
```

A symbolic expression with explicit expected result dimension:

```buchar
let distance(t: second) -> meter = c() * t;
```

The compiler infers the resulting dimension of the expression. If an explicit result dimension is given after `->`, the compiler must check that the inferred result dimension is compatible with the declared one.

The syntax:

```buchar
let name(...) = expr;
```

therefore means:

```text
define an immutable symbolic expression named name
with the formal symbolic variables listed in (...)
```

The syntax:

```buchar
let name: type = expr;
```

means:

```text
define an immutable value named name
```

The parentheses are the syntactic discriminator between value binding and symbolic expression binding.

## 6. Left-Side and Right-Side Meaning of `name(...)`

BUCHAR assigns different meanings to `name(...)` depending on its syntactic position.

On the left side of `let` or `var`, `name(...)` defines a symbolic expression:

```buchar
let energy(x: meter, v: meter/second) -> joule =
    1/2 * k * x^2 + 1/2 * m * v^2;
```

On the right side of an expression, `name(...)` evaluates or substitutes into an already defined symbolic expression:

```buchar
let shiftedEnergy(t: second) =
    energy(v*t + x0, a*t + v0);
```

This is not merely a runtime function call. If `energy` is a symbolic expression, then `energy(v*t + x0, a*t + v0)` is interpreted by the semantic analyzer as symbolic substitution:

```text
x -> v*t + x0
v -> a*t + v0
```

The result is a new symbolic expression.

## 7. Symbolic Operators

BUCHAR introduces symbolic semantic operators prefixed by `@`.

These operators are not ordinary runtime functions and they are not textual macros. They are semantic operators applied to raw AST nodes. During semantic analysis, they are converted into canonical symbolic AST nodes.

The canonical symbolic operators are:

```buchar
@d[x] expr                         # derivative
@d[x:2] expr                       # second derivative
@d[x, v] expr                      # mixed derivative
@d[x:2, v] expr                    # higher-order mixed derivative

@int[x] expr                       # indefinite integral
@int[x = a..b] expr                # definite integral

@simplify expr                     # algebraic simplification
@expand expr                       # algebraic expansion
@factor expr                       # factorization
@canonical expr                    # canonical symbolic normalization

@substitute[x = a, y = b] expr     # explicit substitution
@series[x = 0, order = 5] expr     # Taylor expansion

@units expr                        # infer or check units
@dimension expr                    # infer or check physical dimension
```

The derivative operator is written explicitly as `@d[...]`, not as an ordinary call such as `diff(...)`.

Example:

```buchar
let force(x, v) -> newton =
    @simplify (-@d[x] energy);
```

This means:

```text
1. Take the symbolic derivative of energy with respect to x.
2. Negate the result.
3. Simplify the symbolic result.
4. Check that the result dimension is newton.
```

The expression:

```buchar
@d[t] energy(v*t + x0, a*t + v0)
```

must be interpreted as differentiation after substitution. The compiler first interprets:

```buchar
energy(v*t + x0, a*t + v0)
```

as symbolic substitution into the expression `energy`, and then applies the derivative with respect to `t`.

This gives the expected chain-rule behavior.

## 8. Nesting of Symbolic Operators

Symbolic operators are prefix operators with high precedence. Parentheses are recommended when symbolic operators are nested or when their operand is a compound expression.

Preferred style:

```buchar
let force(x, v) =
    @simplify (-@d[x] energy);
```

For more complex expressions:

```buchar
let stateEquation(x, v) =
    @simplify (@d[x] (energy(x, v) + lambda * boundaryConstraint(x)));
```

The parentheses make the symbolic operand unambiguous.

## 9. Raw AST, Semantic Symbolic Pass, and Canonical AST

The symbolic layer is implemented as a semantic transformation pass between parsing and ordinary lowering.

The pipeline is:

```text
Source code
    -> Raw AST
    -> semantic resolution
    -> symbolic transformation and dimension checking
    -> Canonical AST
    -> typed intermediate representation
    -> lowering pipeline
```

The raw AST preserves the surface syntax:

```buchar
@simplify (-@d[x] energy)
```

The semantic pass resolves:

* whether `energy` is a symbolic expression,
* which formal variables it has,
* which symbols are expression variables and which are captured constants,
* the physical dimensions of all terms,
* whether the derivative is dimensionally valid,
* whether simplification or canonicalization is requested.

The canonical AST replaces surface symbolic operators with explicit semantic nodes, for example:

```text
Simplify(
    Negate(
        Derivative(
            expr = SymbolicExpressionRef("energy"),
            variable = "x",
            order = 1
        )
    )
)
```

The canonical AST is the input to the normal typed lowering pipeline.

## 10. Expressions, Constants, and Captured Symbols

In a symbolic expression declaration:

```buchar
let energy(x: meter, v: meter/second) -> joule =
    1/2 * k * x^2 + 1/2 * m * v^2;
```

the symbols `x` and `v` are formal symbolic variables.

The symbols `k` and `m` are not formal variables of `energy`. They are captured constants, parameters, or externally resolved symbols.

Therefore:

```buchar
@d[x] energy
```

treats `v`, `k`, and `m` as constants with respect to `x`.

Similarly:

```buchar
@d[v] energy
```

treats `x`, `k`, and `m` as constants with respect to `v`.

## 11. Runtime Functions Versus Symbolic Expressions

Runtime functions are declared with `def` and contain executable statement blocks:

```buchar
def clamp(x: float, lo: float, hi: float) -> float:
    if x < lo:
        return lo.
    if x > hi:
        return hi.
    return x.
```

Symbolic expressions are declared with `let name(...) = expr;`:

```buchar
let kinetic(v: meter/second) -> joule =
    1/2 * m * v^2;
```

The two forms are intentionally distinct.

A runtime function is an executable algorithm.

A symbolic expression is a semantic object that can be differentiated, integrated, simplified, substituted, converted to text, converted to LaTeX, dimension-checked, and canonicalized.

## 12. Conversion of Symbolic Expressions to Text and LaTeX

BUCHAR should support conversion of symbolic expressions into human-readable text and LaTeX.

This is important for scientific workflows, documentation generation, debugging, notebooks, reports, and AI-assisted code review.

The recommended surface operations are symbolic formatting operators:

```buchar
@text expr
@latex expr
```

Examples:

```buchar
let force(x, v) -> newton =
    @simplify (-@d[x] energy);

let forceText: string =
    @text force;

let forceLatex: string =
    @latex force;
```

The operator `@text` produces a canonical plain-text representation of the expression.

The operator `@latex` produces a LaTeX representation.

The conversion should operate on the canonical symbolic AST, not directly on the raw source text. Therefore, formatting should reflect the compiler's semantic interpretation of the expression.

Example:

```buchar
let f(x) = @expand (x + 1)^2;
let fLatex: string = @latex f;
```

The output should correspond to the canonical expanded form, not necessarily to the original source spelling.

## 13. Example: Electromagnetic Wave Speed

```buchar
dim ElectricPermittivity = farad / meter;
dim MagneticPermeability = newton / ampere^2;
dim Speed = meter / second;

let eps0: ElectricPermittivity = 8.8541878128e-12;
let mu0: MagneticPermeability = 1.25663706212e-6;

let c() -> Speed =
    sqrt(1/(eps0 * mu0));

let distance(t: second) -> meter =
    c() * t;
```

The compiler must infer:

```text
c() : meter / second
distance(t) : meter
```

If the declared result type of `c()` is incompatible with the inferred dimension, the compiler must reject the program.

## 14. Example: Mechanical Energy and Derived Quantities

```buchar
dim Length = meter;
dim Time = second;
dim Mass = kilogram;
dim Velocity = meter / second;
dim Energy = joule;
dim Force = newton;
dim Momentum = kilogram * meter / second;
dim Stiffness = newton / meter;

let k: newton / meter = 10.;
let m: kilogram = 2.;

let energy(x: meter, v: meter/second) -> joule =
    1/2 * k * x^2 + 1/2 * m * v^2;

let force(x, v) -> newton =
    @simplify (-@d[x] energy);

let momentum(x, v) -> Momentum =
    @simplify (@d[v] energy);

let stiffness(x, v) -> Stiffness =
    @simplify (@d[x:2] energy);
```

The compiler performs symbolic differentiation, simplification, and dimensional checking during semantic analysis.

## 15. Example: Differentiation After Substitution

```buchar
let energy(x: meter, v: meter/second) -> joule =
    1/2 * k * x^2 + 1/2 * m * v^2;

let power(t: second) -> watt =
    @simplify (@d[t] energy(v*t + x0, a*t + v0));
```

The call:

```buchar
energy(v*t + x0, a*t + v0)
```

is interpreted as symbolic substitution into `energy`.

Then:

```buchar
@d[t]
```

differentiates the substituted expression with respect to `t`.

The semantic pass must apply the chain rule.

## 16. Design Contract

The following points define the current BUCHAR language contract:

1. BUCHAR is Python-inspired but strictly typed.

2. `let` declares immutable values or immutable symbolic expressions.

3. `var` declares mutable values or rebindable symbolic expressions.

4. `def` declares executable runtime functions or procedures.

5. `name(...)` on the left side of `let` or `var` defines a symbolic expression.

6. `name(...)` on the right side evaluates or symbolically substitutes into an expression.

7. `dim` defines a physical dimension usable as a type-like quantity.

8. Physical dimensions are checked by the compiler.

9. Explicit result types after `->` force strict dimension/type checking.

10. Symbolic operators are introduced by `@`.

11. Symbolic operators are not runtime functions and not preprocessor macros.

12. Symbolic operators are resolved during the semantic transformation from Raw AST to Canonical AST.

13. The canonical derivative operator is `@d[...]`.

14. The canonical integral operator is `@int[...]`.

15. Symbolic simplification, expansion, factorization, substitution, series expansion, unit inference, dimension inference, and LaTeX/text conversion are semantic operations over symbolic expressions.

16. The lowering pipeline operates on the Canonical AST, not on the raw symbolic surface syntax.

## 17. Open Design Choices

The following points remain implementation choices:

1. Whether bare `@[x] expr` should be accepted as an alias for `@d[x] expr`, or rejected in favor of explicit `@d[x] expr`.

2. Whether `var name(...) = expr;` should be allowed in compiled modules or only in scripts/notebooks.

3. Whether dimensions such as `meter / second` should always be allowed directly as types, or whether the internal `quantity[...]` representation should also be exposed.

4. Whether `@latex expr` and `@text expr` should be symbolic operators, built-in functions, or compiler intrinsics. The current recommendation is to treat them as symbolic formatting operators.

5. How much symbolic simplification should be automatic and how much should require explicit `@simplify` or `@canonical`.

The current preferred design is conservative: symbolic transformations should be explicit unless they are required for canonical AST formation and type/dimension checking.


Yes. These three issues are central for BUCHAR’s scientific identity. My recommendation is:

```text
Adopt Python-style keyword arguments and dictionaries,
avoid Wolfram-style `Rule` syntax as surface syntax,
allow a restricted pipeline operator only if it canonicalizes cleanly,
make SparseArray a distinct typed scientific object with explicit storage format.
```

---

# 1. Wolfram `Rule`, `Association`, `Sequence` → Pythonized BUCHAR options

Wolfram style:

```wolfram
{a -> 1., b -> 2, "Method" -> "GaussElimination"}

<|
  "Option1" -> "Yes",
  "Option2" -> "No",
  "OnTermination" -> "DoSave"
|>
```

Python already has the closest equivalent in two forms:

```python
solve(A, b, method="gauss_elimination", tolerance=1e-10)
```

and:

```python
options = {
    "method": "gauss_elimination",
    "tolerance": 1e-10,
    "on_termination": "save"
}

solve(A, b, **options)
```

Python’s official terminology distinguishes positional arguments from keyword arguments, and also supports passing a dictionary into a call using `**`. ([Python documentation][1])

## BUCHAR recommendation

Do **not** adopt Wolfram’s `->` rule syntax as the main option syntax, because in BUCHAR you already want `->` for return types:

```buchar
let work(f: newton, s: meter) -> joule = f * s;
```

Instead, use Python-like keyword options:

```buchar
solve(A, b, method="gauss_elimination", tolerance=1e-10);
```

For reusable option sets:

```buchar
let opts := {
    method: "gauss_elimination",
    tolerance: 1e-10,
    on_termination: "save"
};

solve(A, b, **opts);
```

For strongly typed scientific APIs, go one step beyond Python:

```buchar
type SolveOptions:
    method: enum["gauss_elimination", "cg", "gmres", "newton_krylov"];
    tolerance: float = 1e-10;
    max_iterations: int = 1000;
    on_termination: enum["save", "discard", "raise"] = "save";
end

let opts: SolveOptions = {
    method: "gmres",
    tolerance: 1e-12,
    on_termination: "save"
};

solve(A, b, **opts);
```

This is the Python idea, but made statically checkable.

Python’s `dataclasses` already have a related idea: fields can be marked keyword-only, and dataclass fields can carry metadata as an extension mechanism. ([Python documentation][2]) BUCHAR can adopt the spirit but make it more compiler-native.

## Proposed BUCHAR contract

```buchar
f(x, y, option=value)        # keyword option
f(x, y, **options)           # unpack option record/dictionary
{key: value, key2: value2}   # dictionary or record literal
```

For AI-friendliness, I would distinguish two cases:

```buchar
let opts := {method: "gmres", tolerance: 1e-10};        # dynamic dict-like
let opts: SolveOptions = {method: "gmres", tolerance: 1e-10};  # typed options
```

The second form is much better for scientific software.

## Pros

Very close to Python.
Easy to translate from Python code.
No conflict with `->`.
Good for solver options, plotting options, export options, symbolic transformation settings.
Can be statically checked if options have declared schemas.
AI agents understand keyword arguments very well.

## Cons

Less mathematically elegant than Wolfram `Rule`.
Untyped dictionaries can become sloppy.
String-valued options can silently contain mistakes unless checked.

For example, this should be rejected if `method` is typed:

```buchar
solve(A, b, method="GuassEllimination");
```

with a diagnostic such as:

```text
Unknown method "GuassEllimination".
Did you mean "gauss_elimination"?
```

## Verdict

Adopt Python-style keyword arguments and dictionary unpacking. Add BUCHAR-specific typed option records for safety.

---

# 2. Postfix / pipeline operator: Wolfram `//` versus `|>`

Wolfram has:

```wolfram
expr // Simplify
```

meaning roughly:

```wolfram
Simplify[expr]
```

You liked the similar pipeline form:

```buchar
expr |> @expand |> @simplify |> @latex
```

I like it too, but only under restrictions.

## Important Python issue

Do **not** use `//` in BUCHAR for postfix function application. In Python, `//` means floor division:

```python
7 // 2   # 3
```

Because BUCHAR is Python-inspired, reusing `//` for something completely different would damage Python transferability.

If BUCHAR has a pipeline operator, use `|>`.

## Possible BUCHAR form

```buchar
let result =
    energy
    |> @d[x]
    |> @simplify
    |> @latex;
```

Canonical meaning:

```buchar
let result =
    @latex (@simplify (@d[x] energy));
```

This is nice for symbolic workflows.

Another example:

```buchar
let polynomial(x) =
    (x + 1)^3
    |> @expand
    |> @canonical;
```

Equivalent canonical form:

```buchar
let polynomial(x) =
    @canonical (@expand ((x + 1)^3));
```

## Why this is useful in physics code

Symbolic and numerical workflows are often staged:

```text
define expression
differentiate
substitute
simplify
canonicalize
export to LaTeX
compile to numerical kernel
```

A pipeline expresses this naturally:

```buchar
let forceLatex =
    energy
    |> @d[x]
    |> @simplify
    |> @latex;
```

This is readable from left to right.

## Why this is risky for AI-optimized code

The same expression can be written in multiple equivalent ways:

```buchar
@simplify (-@d[x] energy)
```

or:

```buchar
(-@d[x] energy) |> @simplify
```

or:

```buchar
energy |> @d[x] |> negate |> @simplify
```

This increases syntactic flexibility. Too much flexibility is bad for AI code generation and code review because the same AST may have many surface forms.

## Recommended compromise

Allow `|>` only as **pipeline sugar**, and require the formatter or canonicalizer to normalize it.

Surface syntax:

```buchar
let force(x, v) =
    (-@d[x] energy) |> @simplify;
```

Canonical AST:

```text
Simplify(
    Negate(
        Derivative(energy, x)
    )
)
```

For source formatting, choose one preferred style. I would recommend:

```buchar
let force(x, v) =
    @simplify (-@d[x] energy);
```

and allow pipeline mainly for longer transformation chains:

```buchar
let reportFormula =
    energy
    |> @substitute[x = x0]
    |> @d[t]
    |> @simplify
    |> @latex;
```

## Pros

Very readable for transformation chains.
Excellent for symbolic workflows.
Good for notebooks, exploration, and AI-generated stepwise transformations.
Easy to lower into nested symbolic operators.

## Cons

Adds another way to write the same thing.
Can obscure precedence.
Could encourage style fragmentation.
Not native Python syntax.

## Verdict

Adopt `|>` cautiously. Do not adopt `//`. Make `|>` a formatter-normalized convenience for symbolic/numerical pipelines, not the dominant programming style.

---

# 3. SparseArray: distinct type or normal Array with storage option?

This is a major design question.

SciPy treats sparse arrays as distinct sparse array classes and provides several formats, including CSR, CSC, BSR, COO, DIA, DOK, and LIL. ([docs.scipy.org][3]) Its documentation also emphasizes that sparse arrays save memory and can speed up linear algebra, but are generally less flexible for slicing, reshaping, and assignment. ([docs.scipy.org][4])

That is exactly the point: sparse arrays are not merely dense arrays with a hidden option. They have different computational behavior.

## Recommendation

Make sparse arrays a **distinct semantic type**, but allow storage format as a type parameter or construction option.

For example:

```buchar
var K: SparseMatrix[float, csr] = sparse_matrix(shape=(n, n), nnz=estimate);
```

or more general:

```buchar
var K: Matrix[float, storage=csr] = zeros_sparse(n, n);
```

I slightly prefer the second form long-term:

```buchar
Matrix[float, storage=csr]
Matrix[float, storage=dense]
Matrix[float, storage=coo]
Matrix[float, storage=lil]
```

because it gives you one mathematical abstraction, `Matrix`, with explicit storage.

But internally, `storage=csr` and `storage=dense` must be different lowered representations.

## Construction versus computation formats

For nonlinear FEM-like problems, PDE solvers, and iterative assembly, you usually need two phases:

```text
construction / assembly phase
computation / solve phase
```

So BUCHAR should expose this distinction.

Example:

```buchar
var K: Matrix[float, storage=lil] = sparse_matrix(shape=(n, n));
assemble(K, mesh, material);
var Kcsr: Matrix[float, storage=csr] = @canonical_storage[csr] K;
u := solve(Kcsr, rhs, method="cg");
```

Or:

```buchar
var K_pattern: SparsePattern[csr] = build_pattern(mesh);

var K: Matrix[float, storage=csr, pattern=K_pattern] =
    sparse_values(K_pattern);

update_values(K, state);
u := solve(K, rhs, method="newton_krylov");
```

This is better for nonlinear problems because the sparsity pattern often remains fixed while numerical values change repeatedly.

## Fast modification of numerical values

For nonlinear problems, the most important case is not arbitrary sparse insertion. It is:

```text
fixed sparsity pattern
mutable numerical values
fast update of values
```

So support a safe direct-value view:

```buchar
var K: Matrix[float, storage=csr, mutable_values] =
    allocate_sparse(pattern);

with values := K.values_view(mut=True):
    for q in quadrature_points:
        values[q.slot] = compute_local_value(q).
```

or:

```buchar
var values: Span[float] = K.values_view(mut=True);
values[i] = new_value;
```

This is Python-like in spirit: views, indexing, and context-managed access. But it is statically typed and can lower to direct memory access.

For truly low-level code, BUCHAR could allow explicit unsafe blocks:

```buchar
unsafe:
    var ptr := K.values_ptr();
    ptr[i] = new_value.
```

But the preferred scientific syntax should be safe views:

```buchar
with values := K.values_view(mut=True):
    values[i] = new_value.
```

## Why not represent SparseArray as normal Array with option?

Example of the option-only approach:

```buchar
var K: Array[float, 2] = array(shape=(n, n), storage="csr");
```

This looks simple, but it hides a major semantic fact. A dense array and a CSR sparse matrix do not support the same efficient operations. Some assignments are cheap in one representation and expensive in another. Some algorithms require CSR, CSC, block sparse, or diagonal format.

If storage is only a runtime option, the compiler cannot reliably optimize or reject inefficient operations.

## Better type-level approach

```buchar
var A: Matrix[float, storage=dense];
var K: Matrix[float, storage=csr];
var M: Matrix[float, storage=coo];
```

Then the compiler can enforce rules:

```buchar
K[i, j] = value;
```

For CSR this may be illegal or warned unless the position already exists in the pattern:

```text
Cannot insert a new structural nonzero into Matrix[float, storage=csr].
Use storage=lil or storage=coo for assembly, or mutate an existing value slot.
```

This is very useful for AI-generated scientific code, because the compiler can prevent inefficient or invalid sparse operations.

## Pros of distinct sparse type / storage-typed matrix

Clear performance semantics.
Compiler can choose correct kernels.
Better diagnostics.
Better memory layout control.
Good fit for FEM, PDE, sparse linear algebra, nonlinear solvers.
Allows direct mutable value buffers.
Prevents AI from accidentally writing dense-style updates to sparse objects.

## Cons

More complex type system.
More complex standard library.
Requires conversion rules between formats.
Users must understand storage formats.

## Verdict

Use a mathematical abstraction plus explicit storage typing:

```buchar
Matrix[T, storage=dense]
Matrix[T, storage=csr]
Matrix[T, storage=csc]
Matrix[T, storage=coo]
Matrix[T, storage=lil]
Matrix[T, storage=bsr]
```

Then expose aliases:

```buchar
SparseMatrix[T, csr] = Matrix[T, storage=csr]
DenseMatrix[T] = Matrix[T, storage=dense]
```

This gives you both clarity and convenience.

---

# 4. Suggested BUCHAR syntax for options, pipelines, and sparse arrays

## Options

```buchar
type SolverOptions:
    method: enum["cg", "gmres", "newton_krylov"];
    tolerance: float = 1e-10;
    max_iterations: int = 1000;
    on_termination: enum["save", "discard", "raise"] = "save";
end

let opts: SolverOptions = {
    method: "gmres",
    tolerance: 1e-12,
    on_termination: "save"
};

let u := solve(K, rhs, **opts);
```

Or directly:

```buchar
let u := solve(
    K,
    rhs,
    method="gmres",
    tolerance=1e-12,
    on_termination="save"
);
```

## Pipeline

```buchar
let formulaLatex: string =
    energy
    |> @d[x]
    |> @simplify
    |> @latex;
```

Canonical equivalent:

```buchar
let formulaLatex: string =
    @latex (@simplify (@d[x] energy));
```

## Sparse nonlinear solver skeleton

```buchar
let pattern: SparsePattern[csr] =
    build_pattern(mesh);

var K: Matrix[float, storage=csr, pattern=pattern, mutable_values] =
    allocate_sparse(pattern);

var rhs: Vector[float] =
    zeros(n);

while not converged(state):
    update_values(K, state);
    update_rhs(rhs, state);

    let delta :=
        solve(K, rhs, method="gmres", tolerance=1e-10);

    state = update_state(state, delta).
```

Fast value mutation:

```buchar
with values := K.values_view(mut=True):
    for slot in active_slots:
        values[slot] = compute_value(slot, state).
```

Unsafe lower-level access only when explicitly requested:

```buchar
unsafe:
    var ptr := K.values_ptr();
    ptr[i] = value.
```

---

# 5. Additional language features I would adopt for physics applicability

## From Python / NumPy

Adopt slicing and views, but make view/copy semantics explicit:

```buchar
let row := A[i, :];           # view or copy must be specified by language rule
let sub := A[0..n, 0..m];
```

For scientific computing, ambiguity between copy and view is dangerous. BUCHAR should either make views explicit:

```buchar
let row := view A[i, :];
let sub := copy A[0..n, 0..m];
```

or have a strict default with compiler diagnostics.

## From Julia

Adopt multiple dispatch only cautiously. It is excellent for scientific computing, but it can make resolution harder for AI. A safer compromise is typed overloads with explicit diagnostics:

```buchar
def solve(A: Matrix[float, storage=csr], b: Vector[float]) -> Vector[float]:
    ...

def solve(A: Matrix[float, storage=dense], b: Vector[float]) -> Vector[float]:
    ...
```

## From Rust

Adopt explicit mutability and controlled unsafe access:

```buchar
let x := 1;        # immutable
var y := 2;        # mutable

unsafe:
    ...
.
```

This is highly relevant for direct memory access.

## From Fortran

Adopt efficient array semantics and compiler-visible numerical loops. For physics code, BUCHAR should be able to lower array operations to efficient kernels without requiring Python-level dynamic dispatch.

## From Ada

Adopt constrained numeric types and ranges where useful:

```buchar
type PositiveInt = int where value > 0;
type Probability = float where 0.0 <= value <= 1.0;
```

This is valuable for physical parameters and solver settings.

---

# Final recommendation

For BUCHAR, I would define the contract as follows:

```text
Options:
    Python-style keyword arguments and typed option records.
    No Wolfram-style `Rule` as primary syntax.

Pipeline:
    Optional `|>` operator for symbolic/numerical transformation chains.
    No `//`, because it conflicts with Python floor division.
    Canonical AST must erase pipeline surface differences.

Sparse arrays:
    Distinct typed matrix/array objects with explicit storage formats.
    Storage format is not a mere runtime option.
    Support assembly formats and computation formats.
    Support fixed-pattern sparse matrices with mutable value buffers.
    Expose safe typed memory views first; raw pointers only inside `unsafe`.
```

This keeps BUCHAR close to Python where Python is already strong, but adds the missing pieces needed for serious AI-assisted physics programming: static typing, dimensional analysis, symbolic semantic operators, and compiler-visible storage/memory semantics.

[1]: https://docs.python.org/3/glossary.html "Glossary — Python 3.14.5 documentation"
[2]: https://docs.python.org/3/library/dataclasses.html "dataclasses — Data Classes — Python 3.14.5 documentation"
[3]: https://docs.scipy.org/doc/scipy/reference/sparse.html "Sparse arrays (scipy.sparse) — SciPy v1.17.0 Manual"
[4]: https://docs.scipy.org/doc/scipy/tutorial/sparse.html "Sparse Arrays (scipy.sparse) — SciPy v1.17.0 Manual"
