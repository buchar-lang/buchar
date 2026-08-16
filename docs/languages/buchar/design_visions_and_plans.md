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

**Superseded 2026-08-11.** The analysis above is kept because it is what led
here, but its verdict is not the design. The conclusion "a dense array and a CSR
matrix do not support the same efficient operations" is right and is the reason
sparse storage gets its own types — but it was drawn before `dynarray` existed,
and BUCHAR now *has* the dense one. The resolved model splits by role and
lifecycle instead of by a storage parameter: `sparsearray` for assembly,
`sparsematrix` for computation, and `dynarray` for dense. See
[DG-5-C](#dg-5-c-resolved-2026-08-11-superseding-the-2026-06-sketch---the-sparse-and-linear-algebra-type-model)
below, which also records why `storage=S` could not be spelled in this grammar.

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

## Resolved decision gates

Gates that are settled and whose reasoning is still load-bearing. The
outcome of each is recorded with the phase that implemented it in
`docs/done.md`; what follows is why the option was chosen. Open gates stay
with their phase in `docs/todo.md` (DT4 in
`docs/references/development/work_tracking_contract.md`).

### BUCHAR-1 - enumeration surface

BUCHAR enums deliberately reuse PASCALLI's ordinal primitive and generic
lowering rather than introducing tagged values. The surface uses
`type T = enum[A, B];` instead of Pascal parentheses: brackets are BUCHAR's
established type-parameter delimiter, and keeping the form named-only avoids an
anonymous enum/tuple ambiguity in general type expressions.

Enumerators remain unqualified because BUCHAR's existing declaration and module
scope machinery already gives them deterministic lookup. Type compatibility is
nominal so equal ordinals from unrelated domains cannot mix accidentally.
Arithmetic requires the explicit `ord` boundary; comparisons retain ordinal
ordering within one enum. `pred` and `succ` keep PASCALLI's unchecked behavior:
this phase is a compatible low-level port, while checked or wrapping steps can
be introduced later under distinct names without changing the primitive.

### DG-INIT-A … DG-INIT-F (RESOLVED 2026-08-15) - collection initialization

Settled together, because they are one question asked six ways: what does an
initializer have to look like, and who decides. Implemented by BUCHAR/1-12
(`docs/references/phases/buchar-1-12.md`), which also records the 142-case
measured baseline these were chosen against.

The finding that forced the gates: BUCHAR carried **three** unrelated answers to
"may this value fill that slot?", selected by which type name the programmer
wrote. Strict identity for scalars and `array` (no conversion at all, so
`var x: float = 5;` was an error); any-numeric-both-directions for `list`/`set`
methods and every conversion constructor (so `set[int].add(1.5)` was accepted);
and no rule whatsoever for `dynarray`/`matrix`/`vector` literals, where the
observable int-to-double conversion was an accident of the BIR-to-LLVM store
coercion and float-to-int truncated silently. Shape and count were equally
divergent: a mis-shaped or ragged literal was reshaped without comment, an
overlong one zeroed the whole array, and a runtime-extent target ignored its
initializer entirely.

| ID | Decision | Chosen |
|---|---|---|
| DG-INIT-A | Must a literal's nesting match the declared shape? | **A2 — two canonical forms.** Fully flat (`total` leaves) or fully nested matching every extent; ragged, wrong-extent and wrong-depth are positioned errors. Rejected A1 (flat truth: nesting is punctuation, document and move on) because shape is the one property a linear-algebra literal exists to express, and silently reading a 3x2 literal as a 2x3 matrix is a wrong-answer defect, not a typo. Rejected A3 (nested required above rank 1) because it invalidates the documented flat linear-algebra examples and every golden using them, for readability alone. |
| DG-INIT-B | What happens when the element count is wrong? | **B1 — exact count, `[]` as explicit zero.** A compile-time-extent target requires exactly `total` leaves; `[]` is the one shorthand and means zero-filled; a runtime-extent target checks at run time and traps, reusing the trap collection conversion already documents. Rejected B2 (short zero-fills, long errors) because a half-filled literal reads identically whether it was intended or mistyped, while `[]` cannot be a typo for six elements — B1 keeps the unambiguous case and rejects the ambiguous one. Rejected B3 (`[]` also an error) as strictness with no safety gain that removes the zero-matrix idiom. |
| DG-INIT-C | Which numeric conversions are implicit? | **C1 — widening implicit, narrowing explicit, everywhere.** One predicate for every value position: scalar init, literal leaf, element assignment, `.append`/`.add`/`.insert`, conversion constructors, arguments, returns. `int` to `float` is silent and emits the conversion; `float` to `int` requires the existing `int(...)` builtin. Rejected C2 (strict identity everywhere) as the status quo that forbids `var x: float = 5;`. Rejected C3 (widening inside collections only) because it fixes the ergonomics by adding a fourth regime — a rule that cannot be stated in one sentence is what produced this situation. **C1 is the only gate here that withdraws behaviour that compiles today** (`set[int].add(1.5)`, narrowing conversion constructors) and the only one that is not cheaply reversible once programs depend on it. |
| DG-INIT-D | Which types accept a bracket literal? | **D1 — extend to `set`, formalize the sparse refusal.** A set literal is an element sequence exactly as a list literal is; sparse types keep the builder/finalisation route and that becomes a documented rule rather than an incidental diagnostic. Rejected D3 (sparse literals) as needing coordinate syntax and re-opening DG-5-C. |
| DG-INIT-E | How far does constructor parity go? | **E1 — parity of spelling, not of style.** `matrix`, `vector` and `sparsearray` gain constructor alternatives so every collection name works in expression position; the dense fixed-shape constructor still takes a single collection or nothing, because element-by-element is what the literal is for. Rejected E2 (full parity) as two spellings for one thing, each needing gate A restated. |
| DG-INIT-F | Where is the contract enforced? | **F1 — one sem validator, every site.** `buchar_check_collection_literal` owns shape, count and element type for every collection kind, called from all initializer positions; lowering trusts it and keeps only its `total` arithmetic. Rejected F2 (fill the per-site gaps) because the next initializer position added starts uncovered again — which is precisely how the argument-position BIR-verify and return-position IR-verify failures arrived. F1 also gives parity one home: the validator runs in the shared hook body, so both modes run identical logic (P6) instead of a sem hook in one and a lowering guard in the other. |

### DG-1-13-A … DG-1-13-B (RESOLVED 2026-08-16) - narrow integer types

Split out of DG-INIT-C, which unified the numeric rule on the int/float axis and
deliberately left integer-to-integer permissive. Implemented by BUCHAR/1-13
(`docs/references/phases/buchar-1-13.md`).

The finding that forced the gates: BUCHAR carries **two** unrelated sem-to-BIR
mappings that disagree about integers. `sem_to_bir` in the language keys off the
type *name* and returns `i8` for `int8`/`uint8` and `i32` for `int32`/`uint32`;
core `bir_type` keys off `TypeKind` and returns `i64` for every integer kind.
Declaration slots, globals, record-field layout, static-array element type and
function signatures go through the first; loads, call arguments and core
`ensure_slot` go through the second. The BIR store carries the narrow type
faithfully, but the BIR-to-LLVM store coercion handles only int-to-float, so an
`i64` value is stored unconverted into a one-byte slot.

Measured, not inferred: three adjacent `int8` locals plus one write **segfault**;
a narrow global overruns its own storage and is saved only by alignment padding;
and a narrow **parameter**, **record field** or **array element** does not
compile at all, because those paths do honour the declared width and the
resulting `i8` then reaches a `print(i64)` call or an `i64` call site — five
distinct sites, three of them outright IR-verification failures rather than the
silent corruption the phase spec anticipated. The name table is also partial and
arbitrary: `int16`, `uint16` and `uint64` fall through to `i64`, so `int16` is
accidentally sound while `int8` is not. It dates to `142dd83f`, the first BUCHAR
commit, and was never reconciled with core.

The measurement that changed the cost estimate: **no test program anywhere in
`tests/buchar` declares a narrow integer type.** The only goldens naming them are
three deep `expected.sem.txt` builtin *type tables* and two parser keyword lists.
The spec's premise that fixed width carries a wide golden surface does not hold,
and there is no body of working narrow-integer code to preserve.

| ID | Decision | Chosen |
|---|---|---|
| DG-1-13-A | Does a narrow integer name promise a fixed width at all? | **(a) Fixed width, honestly.** The width is carried in the sem type, storage and access agree, narrowing is rejected per DG-INIT-C, and a literal is range-checked against its declared type — what the names advertise and what a dimension- and matrix-facing language is expected to mean by `uint8`. Rejected (b) (names as aliases of `int`/`uint64`) because it deletes the mismatch rather than honouring it, and every program written against the alias meaning would change meaning again when fixed width eventually arrived; the argument for it — smallest safe change — was real but rested on a golden surface that measurement showed to be nil. Rejected (c) (withdraw the narrow names) because the names are lexer terminals, so removing them renumbers the token table and breaks the 12 error goldens embedding literal `id=NNNN` — dearer than it looks, for a language that wants the names back. |
| DG-1-13-B | How is a deliberate narrowing spelled? | **Checked `int8(x)` … `uint64(x)`; bit extraction is a separate phase.** The cast means *assert and convert*: an out-of-range literal is a positioned compile error, an out-of-range runtime value traps, reusing the guard shape `buchar_emit_convert_length_guard` already emits for collection conversion. This is Swift's `Int8(x)` and Zig's `@intCast`, not C's silent wrap, and it is what makes the unlabelled spelling unambiguous — the objection that `int8(x)` does not say *which* narrowing it means is answered by fixing the policy as the safe one rather than by renaming the operation. Rejected a `lo8`/`hi8`/`lo16`/`hi16`/`lo32`/`hi32` family **as the narrowing mechanism**: it does not compose (`int64`→`int8` reads `lo8(lo16(lo32(x)))`), it cannot state the result's signedness, and it imposes a bit framing on what is overwhelmingly a value question. It remains a good idea in its own right — BUCHAR has no shift or mask operators at all, so byte extraction is currently inexpressible — and belongs in a bit-manipulation phase alongside them. Rejected record-overlay reinterpretation as a third, larger feature (type punning for serialisation, where endianness first becomes visible) that does not answer how a value reaches a narrow slot. Rejected silent truncation, with or without a warning, because it would leave the int/float and int/int axes governed by different rules one phase after DG-INIT-C unified them. |

The representation follows from a single invariant: **a narrow integer exists
only in storage.** Every load widens to `i64`, every store truncates from it, and
SSA values, arithmetic, call arguments and function signatures stay `i64`
throughout — which is D4=C restated, and which dissolves the three
IR-verification failures without a special case, because an `i8` never reaches a
call boundary. Signedness needs no new field: it is already carried by the kind
(`Integer`/`Shortint` signed, `Longword`/`Byte`/`Word` unsigned), so the whole
type-model change is one `intWidth` on `sem::Type`, defaulting to 64 so that
every unvisited site keeps its present meaning — which matters, because
`-Wswitch` is off and no compiler will enumerate those sites. PASCALLI's `byte`,
`shortint`, `word` and `longword` take the default and are byte-identical.

### BUCHAR-5 - advanced types and language features

| ID | Decision | Chosen |
|---|---|---|
| DG-5-A | Static array size syntax | `array[T,n]` fork |
| DG-5-B | Set runtime implementation | Open-addressing hash table + per-slot cached hash (D); per-type structural key witness (A); set-eq **is** `==`; float leaves + `set`-typed key leaves excluded (SG1). Confirmed 2026-07-11. |
| DG-5-C | Matrix type parameter model | **Resolved 2026-08-11, superseding the `storage=S` sketch: split by role and lifecycle, not by a storage parameter.** Two new `TypeKind`s — `sparsearray[T, n1…nN]` (COO, rank-N, assembly) and `sparsematrix[T, n, m, csr]` (CSR, rank-2, compute). Dense is **already** `dynarray`: `vector[T,n]` and `matrix[T,n,m]` are grammar spellings that build rank-1/rank-2 `DynArrayTypeASTNode` and add no `TypeKind`. Storage tag reserved as a 4th positional slot, `csr` the only value shipped. `storage=S` was rejected as unspellable — named type parameters exist nowhere in this grammar. Long form below. |
| DG-5-D | Keyword argument matching | Compile-time name-based reorder |
| DG-5-E | Module export model | Export all except `_`-prefixed private names |
| DG-5-F | ARC/lowering model | Opaque ARC pointer in BUCHAR-5; transparent GEP in BUCHAR-6 |
| DG-5-G | Multidimensional arrays | **Final (2026-07-08):** dynamic `dynarray[T, d1…dn]` mirrors static `array[T, n1…nn]` — sizes-in-type (rank = dim count), declaration-driven default-zero construction, `.rank`/`.dimensions(i)` inspection, per-dimension `.resize(p1…pn)` positional truncate/zero-fill. No rank-1 special case; no `.len`/`.append`/`.capacity` (those are `list[T]`). Bare `dynarray[T]`/`array[T]` are SG1 errors. (Supersedes the earlier `ndarray[T,N]` / rank-in-type / capacity+reshape sketches.) |
| DG-5-H | Non-default parameter mode keywords | Mutable reference `ref`; independent value `own` |
| DG-5-I | Record `==` lowering model | Tier C `buchar_lower_binary_op` wrapper over generic `emit_binary_op` (resolved 2026-06-24) |
| DG-5-K | Whole-dynarray assignment deep-copy: where the collection-copy branch lives | **Resolved 2026-07-09 (done): Tier B — `collectionCloneFns` param on core `impl_lower_assign`; value-semantics helpers promoted to core Tier B, shared by decl + assign.** See `done.md` (BUCHAR/DYNARRAYVALUEINIT) |
| DG-5-L | Element-ARC ownership representation for `dynarray`/`list` | Value-witness descriptors (locked); DG-5-L.1 mechanism **resolved (done)**: op-dispatch witness `void witness(i64 op, i8* slot)` (BIR globals can't hold a fn-ptr table). Element cases B1/B2/B3/A/B3b-(1) all **done** — see `done.md` |
| DG-5-M | How collection clone-fn names reach the **core** aggregate copy/scope machinery | **Resolved 2026-07-10: M-b — the per-type witness `__arc_elem_witness_<T>` is the single per-type ARC copy/destroy function; core `impl_copy_aggregate`/scope-exit call it by name convention; the language ensures its emission (Tier B clone names) at every ARC-owning aggregate declaration.** Maximises shared Tier-A/B code + ARC consistency across all aggregates |
| DG-5-N | Record field ownership model (value/clone vs. reference/share for ARC fields) | **Resolved 2026-07-10: value/clone** — records are value types; `var b = a` deep-clones collection fields, field-read clones (consistent with every other BUCHAR aggregate) |
| DG-5-O | Mixed `string + <numeric>` `+` semantics | **Resolved 2026-07-14 (5-16, done): (a) auto-stringify.** `<string-like> + <numeric>` / mirror type as `string` in `hook_buchar_string_binary_op` (via `isStringLike`, covering ARC **and** fixed `string[N]` — the operator table's `string` category can't match `FixedString` by name); core Tier-B `impl_emit_binary_op` stringifies the numeric operand (`buchar_cast_i64_to_str`/`_f64_to_str`) and concatenates through the representation-neutral view path. IR leak closed at sem. See `done.md`. |
| DG-5-P | `dynarray` type identity & runtime-extent representation | **Resolved 2026-07-14 (5-19): rank-only compatibility, no identity refactor.** `dynarray` compat compares `elemTy + dynArrayRank` only (one branch in `buchar_types_compatible`, stops before the extent-bearing `name`); extents are runtime state, never type identity. Existing interning/name kept as-is. `array` keeps full extent equality. The general N-D resize data-migration is already implemented + ARC-correct (`buchar_dynarray_resize_nd`), so data is preserved (no zero-init contract). |
| DG-5-Q | How the block-scoped ARC epilog (5-22) avoids churning PASCALLI/BUBAS, given the release logic lives in **shared** core control-flow ops | **Resolved 2026-07-25: Option 2 — empty-frame no-ops, no gating flag.** The cleanup-frame push/pop emit no BIR; the release walk emits an `arc_release`/witness-destroy only for an ARC-owning slot, so a block scope with no ARC-owning locals is byte-identical to today for every language. No `blockScopedRelease` flag is carried. **Known contingency (accepted):** if PASCALLI/BUBAS ever declare an ARC-owning local inside a block scope (e.g. a PASCALLI `String` in a `compound` block), that language would begin releasing it at block exit — golden churn and an unrequested block-scoped-release behaviour change. This is accepted as a hypothetical to be solved if/when it appears; the flag (Option 1) is the fallback if it does. |
| DG-5-R | View descriptor representation + which tier owns strided addressing (5-23) | **Resolved 2026-07-28: Option 1 — split.** — descriptor `{ T* data, [N x i64] shape, [N x i64] stride }` plus subscript/extent as **Tier A** (pure arithmetic, no runtime vocabulary); *construction* as **Tier B**, parameterized with the source's accessor names from `buchar_lower.json` exactly like the existing `dynarray_flat_addr` family, because reading a `dynarray`'s base/shape means its language-owned `BucharDynArray` layout and core must not learn it (LA1). Rank-dependence of the struct is **not** an identity hazard — see the "non-issue" note in 5-23. |
| DG-5-S | Dangling-view lifetime policy: `dynarray.resize()`/list growth realloc the backing store and BUCHAR has no borrow checker (5-23) | **Resolved 2026-07-28: Option 1 — unchecked (C++ `span` semantics), with the generation counter designed in as the upgrade path.** — `ref[T]` (BUCHAR/1-1) already ships this exact exposure, so no new hazard class is introduced, and the `BucharDynArray` layout change is far cheaper once addressing is proven. |
| DG-5-T | Is `list[T]` a legal slice source (5-23)? | **Resolved 2026-07-28: exclude.** — `list` is rank-1 so redimensioning is meaningless for it, and doubling-growth `realloc` makes it the most dangling-prone source. A list view is just the rank-1 case, so admitting it later is purely additive. |
| DG-5-U | Which collection kinds does `view` cover, and which go to `selection` (5-23 vs 5-21)? | **Resolved 2026-07-28: Option 1 — two distinct types, with the source split fixed.** `view` covers **`array` and `dynarray`** only (dense, strided, addressable by `data + Sum idx[k]*stride[k]`). **`list`, `set` and future `sparsearray` belong to `selection[...]`** (5-21) — a list has no rank to reduce and reallocates, a set has no index order, and a sparse structure has no dense stride layout, so all three are index-mapping/lazy iterables rather than strided slices. A unified abstraction was rejected: it would force dispatch onto the dense case, destroying its performance rationale and opposing BUCHAR-6 transparent-GEP. |
| DG-5-V | Are `view[T, n1…nN]` annotation extents checked (5-23)? | **Resolved 2026-07-28: Option 1 — rank-only compatibility, exactly per DG-5-P**, plus an SG1 *diagnostic* (not a trap, not a compat rule) when every annotation extent and every slice bound is compile-time constant and they disagree. Checking-when-foldable would make type identity depend on constness — the mess DG-5-P was resolved to avoid. |
| DG-5-W | Is `a..b` closed or half-open (5-23)? | **Resolved 2026-07-28: Option 1 — closed.**, matching the only `..` BUCHAR already ships (`@int[x = a .. b]`, a mathematical closed range). One token must not carry two meanings in one language. Accepts the `0..n-1` full-axis idiom; a separate `..<` remains an additive escape hatch (at the cost of renumbering token ids). |
| DG-5-X | May a collection's element type carry a physical dimension (5-8b)? | **Resolved 2026-08-11: yes — uniform element dimension per collection.** `sparsematrix[newton/meter, n, n] * vector[meter, n]` is `vector[newton, n]`, from the scalar quantity algebra the binary-op hook already computes; `dim(linsolve(A,b)) = dim b / dim A`. Near-free at the backend — a scalar `PhysicalQuantity` lowers to plain `f64` (`lower_ops.cpp` `sem_to_bir`), so a dimension-carrying collection is representationally identical to its `float` twin, and the whole cost is in sem. A dimensionally wrong linear system becomes a positioned diagnostic (SG1), which nothing else in numerical computing checks. **Accepted limitation:** a mixed formulation (Stokes velocity+pressure, coupled thermomechanics) is dimensionally heterogeneous and must nondimensionalise to `float` — a per-row/per-column dimension vector is the general answer and is not worth its cost. **Prerequisite, unpaid:** no test anywhere exercises a `PhysicalQuantity` element inside any collection, so declaration/literal/subscript/`for`/copy/cross-module must be proven first, in 5-8a. |
| DG-5-Y | Operator or function surface for matrix/vector `+ - *` (5-8b)? | **Resolved 2026-08-11: `*` is the algebraic product, and the ambiguous cases are rejected rather than resolved.** `A*v` matvec, `A*B` matmul, `s*v` scale, `v±w`/`A±B` elementwise; `v*w` and `A/B` are **compile errors** naming `dot`/`outer` and `linsolve`. Follows MATLAB/Julia, not NumPy: NumPy's elementwise `*` on matrices is a documented bug source in exactly the code this language targets, and refusing an ambiguity is the established BUCHAR move (bare `array[T]`, `@factor`, `@integrate`/DG-3-H all decline rather than guess). No new mechanism — binary operators are already type-directed in a BUCHAR-owned Tier-C hook (DG-5-O, DG-5-I). `.*` was rejected outright: `.` terminates blocks, so `A.*B` is a lexing hazard; the elementwise product is `hadamard(a, b)`. `A^n` deferred. **Amended 2026-08-13 during 5-8b: `*` is contraction, uniformly, and `v*w` is the inner product rather than an error.** One rule replaces four arms — contract the last axis of the left operand with the first axis of the right, and the result rank is what remains: `u*v`→scalar, `A*v`→vector, `v*A`→vector, `A*B`→matrix. The original NumPy rationale does not survive scrutiny: NumPy's defect is that its `*` is *elementwise* while `@` is the product, so `*` is inconsistent with itself, whereas contraction has no such inconsistency — the ambiguity was an artefact of leaving `*` underspecified rather than a property of the operation. MATLAB/Julia disambiguate with a transpose (`u'*v` versus `u*v'`), which BUCHAR structurally cannot do because a rank-1 `vector[T,n]` carries no row/column orientation; that is precisely why the outer product needs a spelling of its own. The amendment also made `v*A` legal, closing a second gap the four-arm formulation had left. The outer product was split into its own phase, because a lexer terminal renumbers the token table and breaks the 12 error goldens that embed literal `id=NNNN`, a blast radius outside 5-8b. **5-25 shipped it: `a >< b`, multiplicative precedence, left associative, `dim(a >< b) = dim(a) · dim(b)`.** `><` rather than `<>` because PASCALLI spells not-equal `<>`, and a cross-language false friend in one repository is worse than an unfamiliar token. It is sugar and nothing more — `outer(a, b)` remains valid and is the fallback if the token is ever withdrawn, which is why the operator could be introduced over a function that already had tests. |
| DG-5-Z | Which linear-algebra kernels are builtins and which are written in BUCHAR (5-8b, 7-1, 7-2)? | **Resolved 2026-08-11: representation is builtin, algorithm is BUCHAR.** `dot`, `outer`, `norm`, `transpose`, `axpy` and the operator arms are builtins — **not primarily for speed**: with no overloading (contract §13, milestone 2) a BUCHAR `def dot` is monomorphic in `T`, so one serving both `float` and `quantity` elements is *inexpressible*, whereas the builtin table already carries type-directed returns (`"Abs": "arg0"`). Speed is the second reason: `dot` is the innermost loop of every iterative solver and a BUCHAR `for` over it costs a helper call per element at BUCHAR-5's opaque-pointer lowering. CG/GMRES/BiCGSTAB/Jacobi and the `linsolve` dispatcher are written in BUCHAR over `spmv`+`dot`+`axpy`: they are algorithm, not representation; stopping criteria and preconditioners are policy that belongs in readable source; and BUCHAR-7 is titled *Numerical libraries written in BUCHAR*, so this is the phase that has to prove it. Direct/factorising methods (sparse LU/Cholesky, AMD ordering, supernodes) stay C-backed behind the same name. Method selection is **distinct names** (`linsolve_cg`, `linsolve_gmres`) until DG-5-D lands — a compiler checks a name and cannot check a string. |
| DG-5-AA | `quantity[D, n]` versus `vector[D, n]` (5-8a) | **Resolved 2026-08-11: retire `quantity[D, n]` in favour of `vector[D, n]`.** One concept must have one spelling. `quantity[newton, 3]` lowers to a bare `ptr f64` with no shape metadata and no ARC — strictly weaker than a rank-1 `dynarray`, which brings `.rank`, `.dimensions(i)`, `.resize`, literals, `for`, `view` and `ref` with it. Only `t51_quantity_array` declares the form, so the golden churn is small. The scalar `quantity[D]` is untouched — this retires only the `arraySize > 0` array case. |
| DG-5-AC | Does an uninitialised ARC `string` join the collection kinds in declaration-driven default construction (5-24)? | **Resolved 2026-08-13: yes, and at the local declaration as well as the global one.** The gate was posed as a consistency question costing golden churn, on the premise that a null `string` survives because its helpers tolerate one. Measurement refuted the premise: `print(s)`, `len(s)` and `s + "x"` on a never-assigned `string` all segfault, as a module global *and* as a plain frame local — `string` was simply the one class-1 kind with no default-construction arm anywhere, while `list`/`set`/`dynarray` locals had one all along. So the honest reading is not "should global match local" but "both are missing the same construction", and answering it at one path only would have replaced one asymmetry with another. An empty ARC string is `buchar_string_from_literal("", 0)` — one allocation per uninitialised declaration, and the 5-22 hoisted null-init stays for the untaken-branch / pre-declaration slot, which a declaration-point store cannot reach. Golden cost turned out to be nil: BUCHAR observes stdout/diagnostics, not IR, and no existing case reads an unassigned string. |
| DG-5-AB | Structural mutation of a finalised sparse matrix (5-8a) | **Resolved 2026-08-11: `A[i,j] = v` on a `sparsematrix` is an unconditional compile error.** Whether `(i,j)` is structurally present is data-dependent, so it can *never* be decided statically — the visions text above wanted a compile-time rejection it could not have. Rejecting the whole form instead delivers the intent honestly (SG1) with no data-dependent claim: the diagnostic names `sparsearray` for assembly and `.update(i,j,v)` for an existing slot. Reads stay `A[i,j]` (`O(log nnz_i)` binary search); `.update` traps at run time when the coordinate is absent. |

### DG-3-F (RESOLVED 2026-07-30 as option C) - the algebraic decision layer

**Decision.** Whether `@simplify` and its relatives are built on a canonical
form, and if so which one. This is the single choice that determines the cost
of nine of the eleven objectives below, so it is taken once, first.

- **(A) Keep extending ad-hoc rules in `simplify()`.** Cheapest per fix,
  unbounded growth, and never decides zero. Rejected by the evidence above.
- **(B) Make `simplify()` itself the normal form** — always distribute, always
  flatten, always sort, i.e. a fully expanded sorted sum of products. Small
  diff, decides zero correctly. Costs: exponential blowup on `(a+b)^20`, and it
  permanently destroys the factored structure that the *stated purpose* of this
  VM wants preserved. Rejected on the purpose criterion, not on cost.
- **(C, recommended) A separate canonical form used as a decision procedure,
  not as the output.** Add a distributed sparse multivariate polynomial —
  `map<Monomial, double>` with `Monomial = map<AtomId, exponent>` — over
  *atoms*, where an atom is a `Sym` or any subterm the polynomial view cannot
  absorb (`sin(x)`, `x^y`, `ln(k)`), each interned by `canonicalKey`. Two
  partial converters, `toPoly(term)` and `fromPoly(poly)`, both total in the
  useful direction. Zero-testing, cancellation, `@canonical`, `@expand`,
  `@collect`, `@coefficient` and cheap `@factor` all fall out of the one
  structure. `@simplify` then becomes an explicit **two-layer** operator:
  - *decide* — convert to the canonical form, cancel, fold constants;
  - *present* — run a cost-directed rewrite back toward a numerically good
    shape (3-2H), so the expanded form is an intermediate and never the answer.

Recommendation: **(C)**. It is the standard CAS answer, it is the only option
that separates "are these equal" from "which spelling should we emit", and the
separation is exactly what BUCHAR's stated purpose requires. Cost is one new
translation unit (`symbolic_poly.{hpp,cpp}`) beside `symbolic_term`; no
grammar, AST, lowering, or generation change, and no `bucle gen`/`submit`.

**Resolved as (C) and shipped** — BUCHAR/3-2F, `docs/done.md`. Two corrections
to the sketch above, both made during implementation and both worth carrying
forward: the atom is stored *in* the monomial (`Monomial = map<Atom, double>`)
rather than interned to an id with a side table, which removes a lookup that
could fail; and `@simplify` reaches the "present" layer already, in its first
form — it ranks the two available candidates by operation count rather than
always taking the expansion, which is why no existing `@simplify` golden moved.
One correction to the cost estimate: the manifest lists handwritten sources, so
a new translation unit *does* require `bucle gen` + `submit` to regenerate
`cmake/buchar_init.cmake`.

### DG-3-W (RESOLVED 2026-08-06 as option A) - symbolic expressions as call arguments

Carried in `docs/todo.md` as *the unnamed 3-2W gate* and named here on
resolution, so the record has an identifier.

**Decision.** Whether a bare, unapplied `expr` name may be passed as a call
argument, as in `grad(f, v)`. A reference is legal only as the whole operand of
a symbolic operator, because that is the one position where the operator itself
binds the formals; anywhere else, splicing the body in would let those formals
be captured by whatever carries the same names at the use site, silently. The
gate was what would *replace* that guarantee. It was held open jointly with
DG-5-J on the ground that `derive` must answer the same question.

**What measurement changed.** The phase entry described the restriction as the
one thing standing between the listing substrate and a reusable vector-calculus
module. It is not. A fully generic two-parameter gradient — generic in the
*function*, not merely in the coordinates — is writable today, because the
refusal is about the reference form and not about arguments:

```buchar
expr grad(g, v) = @d[wrt = v](g);
grad(f(p, q, s), {p, q, s})    # {2*p, 2*q, 2*s}
```

Only the unapplied spelling is blocked, and the gain from it is negative rather
than small. A bare reference leaves the formals free under *their* declared
names, so `grad(f, v)` would require the caller to know `f`'s formal
**spelling**, where the applied form requires only its **arity** — a tighter
coupling, whose failure mode is `{0, 0, 0}` with no diagnostic rather than an
error. The capability the gate would buy is the weaker of the two forms.

- **(A, chosen) Close it: the restriction stands, and the question is re-homed
  to `derive`.** No compiler change. An unapplied symbolic argument is a real
  need, but it needs a construct that knows the arity it binds — a typed `expr`
  parameter of a `derive`, whose definition-time self-check already assigns each
  such parameter a formal identity. That is a binding form, not a relaxation of
  `Position`. Cost: documentation, plus one executable case so the applied form
  stops being re-derived from the diagnostic.
- **(B) Capture check at the call site.** Admit `Position::Reference` for call
  arguments and diagnose when a formal of the referenced declaration collides
  with a name in scope at the use site. Restores the anti-capture guarantee, but
  does not touch the actual defect: for a *non-colliding* rename the silent
  `{0, 0, 0}` survives the check untouched. It buys a capability whose worst
  failure mode is the one the check does not cover.
- **(C) An explicit binding form at the call site**, naming which coordinates
  the reference's formals take. Sound by construction, and it removes the silent
  capture. But it costs grammar, AST, and regeneration to deliver exactly what
  `f(x, y, z)` already delivers — new syntax, no new capability.

Resolution: **(A)**. Three phases in a row (3-2P, 3-2V, 3-2X) scoped themselves
expecting to need this gate and each measured that they did not, which is the
strongest available evidence that the restriction is not the binding constraint
it was recorded as. DG-5-J is thereby narrowed rather than answered: `derive`
still has to define how an `expr` parameter binds, but it does so for a typed
parameter with a known arity, and it no longer inherits a question about bare
references in ordinary calls.

### DG-3-J (RESOLVED 2026-08-07, both halves) - `@compile` and where CSE belongs

**Decision.** 3-2R proposed `@compile[...]`, an operator materialising a symbolic
expression into declarations of temporaries plus a final value. Half (a) asked
whether its common-subexpression motivation is cheaper as a back-end pass
pipeline; half (b) asked what is worth extracting.

**What measurement changed.** Half (a) was decided by running it. The example
from the phase entry, `sin(x)*cos(x) + sin(x)*cos(x)*sin(x)*cos(x)`, compiled
four ways:

| Configuration | `sin`/`cos` calls |
|---|---|
| Today, `-O0` … `-O3` | 6 |
| Unannotated + `opt -passes='default<O2>'` | 6 |
| Purity-annotated + `opt -passes=early-cse` | **2** |
| Purity-annotated + `opt -passes='default<O2>'` | **2** |
| Hand-written `let _t1 := …` expansion, today | **2** |

`early-cse` alone reproduces `@compile`'s output exactly, and does it for every
BUCLE language at once. The purity attributes are the load-bearing half: without
them even a full `default<O2>` changes nothing, because a call whose side effects
are unknown may not be merged. BUCHAR runs no middle-end pipeline at all —
`OptLevel` reaches only `llvm::CodeGenOptLevel` on the TargetMachine in
`src/compiler/backend/llvm/pipeline.cpp`, so `-O0` and `-O3` produce identical
middle-end IR.

- **(A) Build `@compile` as specified**, extraction rule included. Duplicates in
  the BUCHAR frontend, on an estimated cost model, what the back end would do on
  the machine-level form with a real one — and for one language instead of three.
- **(B, chosen) Split.** The CSE motivation is re-homed to a BUCLE back-end
  phase; 3-2R keeps only the piece with a consumer that the back end cannot
  serve.
- **(C) Close 3-2R entirely**, as 3-2W was closed. Rejected because the
  statement-splicing machinery had a concrete, blocked consumer — the argument
  restriction inherited from 3-2V(c) — which no back-end pass can lift, since it
  is a semantic restriction on what the VM will materialise, not a missed
  optimisation.

**Half (b) is moot** for 3-2R: no extraction rule was built, so
`operationCount` stays where it is, owning the rewriter's cost model only.

**The remaining motivations were weighed separately.** *Readability* — the
commented expansion as an artefact a numerical programmer inspects — was
considered and **dropped**: a back-end pass that optimises silently is
acceptable, so inspectable generated code is not a deliverable. *Kahan
summation and statement-level numeric techniques* survive as motivation and are
the reason the splice machinery was built rather than skipped, but no rewriting
rule for them is specified, so they do not yet justify an operator.

Resolution: **(B)**. 3-2R shipped as statement splicing plus the inherited
deliverable, and `@compile` was not built. The follow-up back-end phase carries
its own gate: it needs a purity channel through BIR (`bir::Instr` holds `callee`
as a bare string and cannot express purity today), it moves PASCALLI's 91 `.ll`
goldens, and `memory(none)` on `sin`/`cos` is an errno claim that Clang itself
only makes under `-fno-math-errno`.

### DG-5-J (RESOLVED 2026-08-07, extended 2026-08-08) - `derive`: surface, result shape, body vocabulary

**Decision.** Four questions held jointly: where a `derive` body is *executed*,
what a multi-result `derive` *returns*, how the coupling of a multi-part symbolic
result is *restricted to its producer*, and what a compile-time body may *contain*.
Held open with DG-3-W, which was closed by re-homing the
unapplied-symbolic-argument question here. J1 was settled 2026-08-07; J2 and J3
were settled the same day and **revised 2026-08-08** before any implementation,
when the result-binding surface was reconsidered; J4 was added by that revision.

**Why the mechanism needed a decision at all.** The Symbolic VM is a re-entrant
*expression* evaluator. `derive` breaks four of its invariants at once, and each
break had its own candidate answer:

1. the unit of evaluation is a binding list, not an expression;
2. the result is several terms, where `VMResult` carries a single payload and
   `materialize` returns one replacement node;
3. the construct being replaced is an ordinary call node, where the rewrite walk
   only inspects `SymbolicASTNode` children;
4. the body must be interpreted under **two** abstract domains — value terms per
   instantiation, and formal dimension terms once for the definition-time
   self-check — where a body today has exactly one interpretation.

**(J1) Where the body executes — chosen: a re-entrant symbolic frame inside
`symbolic-eliminate`.** `runDerive` becomes a fourth vertex of the existing
`termFromAst` / `evaluateToTerm` / `inlineDeclaration` triangle: it opens a frame
(an `Env` whose `subst` starts as formal→argument term), folds the body's binding
list so each `expr n = e;` inserts `n → termFromAst(e)`, and yields the terms
named by the declaration's `->` list. Lexical scoping, the declared-later-in-file
property, and cycle detection all come from `DeclScope` and `Env::inlining`
unchanged.

The decisive property is that **repetition is re-entrancy, not iteration**. The
VM already re-enters itself for a nested `@` inside a body being inlined, so
every repetition mode `derive` introduces — many call sites, one site with
several results, `derive` calling `derive`, a `derive` under an `@` operand, a
`derive` under an `expr` body — is the mechanism the VM already has, applied to a
binding fold instead of an expression fold. It adds **no semantic pass**, so it
needs no `buchar_sem.json` / `buchar_control_panel.cpp` hand-sync and carries no
pass-wiring parity risk, and one walk keeps `tempSerial` allocation order
identical under dynamic and hardcoded lowering (P6) for free.

- **(Rejected) A separate `derive-expand` bridge pass** before
  `symbolic-eliminate`, substituting argument *subtrees* and splicing. Better
  layered, and the expander would never touch the term algebra — but it is AST
  substitution, which reopens the capture hazard the construct exists to avoid;
  it needs a second scope tree and a second temporary counter kept in parity
  step; and the self-check needs the dimension algebra regardless, so the saving
  is illusory.
- **(Rejected) A whole-program fixpoint** — re-run the rewrite walk until no
  `derive` remains. This is the literal reading of "a `derive` is expanded
  several times per compile" and it is the wrong level. The walk is deliberately
  effectful-once: `@log` would re-emit, `@save` would trip `saveTargets`, and
  `tempSerial` would renumber every synthesised temporary in the program.
- **(Rejected) Execution at `Stage::Typed`**, which is the placement the origin
  concept note sketches. Refused on measured grounds already on record in
  `symbolic_pass.hpp`: `resolve_types` is a stateful accumulator, re-running the
  resolution tail broke 19 passing cases and applied unit conversions twice. A
  `derive` must also *synthesise declarations*, which have to exist before
  `build-scopes`.

**(J2) Result shape — chosen: the outputs bind to `expr` declarations, and the
result is a listing.** A `derive` names its outputs positionally
(`-> (dual, primal, potential)`), and the binding site declares one `expr` per
output, sharing one right-hand side:

```buchar
expr {dual(U, x), primal(U, x, p), pot(U, x, p)} = Legendre(U, x, p, convention);
```

The outputs stay **dimension-free `expr` values**. The dimension binds one step
later still, where such an `expr` is called into a quantity-typed slot
(`let pm: momentum = dual(L, v);`), through the materialization path that already
exists. The revision of 2026-08-08 was to stop collapsing those two steps: the
first form of J2 bound the outputs directly into typed `let` declarations, which
worked but discarded reusability and contradicted the phase's own core insight
that a `derive` returns expressions.

Two mechanisms fall out and one disappears:

- **The multi-output result *is* a `TermKind::Listing`.** The left side is a
  listing of declaration targets, the right side evaluates to a listing of
  expressions, and binding is elementwise. `{}` therefore carries one meaning,
  not two: DG-3-P already established a listing as a *shape of `expr`* that is
  legal inside the VM and nowhere else, and DG-3-O already recorded that "`derive`
  will spell it `expr` exactly as it spells a scalar". No new `VMResult`
  alternative and no new `ResultRule` are needed — `AlgebraicResult` carrying a
  `Listing` is the whole representation.
- **Each target's formals are checked as a subset in order, with full coverage.**
  A target's formal list must be a subset of the derive's formals in the derive's
  order, *and* must cover every free symbol remaining in its output term
  (`collectSymbols` already exists). Both failure directions become positioned
  diagnostics: a declared formal the term never mentions is DG-3-W's silent-zero
  shape, and a term symbol the formals do not bind is the same bug from the other
  side. This is why the targets may legitimately differ — `dual(U, x)` needs no
  conjugate symbol while `pot(U, x, p)` does.
- **No name is synthesised, so hygiene ceases to be a question.** Every name in
  the result is one the programmer wrote, `tempSerial` is untouched, and there is
  nothing to keep in parity step.

**The producer restriction is discharged rather than enforced.** There is no
record value and no result type, so there is no field-wise constructor to
suppress, no `derive`-produced flag on a type symbol, no propagation of that flag
across module boundaries, and no new diagnostic. What the phase specification
described as a design rule to implement is a consequence of not introducing the
type at all.

- **(Rejected) A producer-restricted `record` with `expr`-typed fields**, the
  specification's literal wording. It buys a first-class compile-time value and
  costs a new **storage class**: the bound name would have no runtime
  representation, every use would have to be a field access the VM can see,
  `print` of it would need a diagnostic, and the restriction flag would have to
  cross module boundaries.
- **(Rejected) A comma group with no brackets**, `expr a(U,x), b(U,x) = …`,
  matching `var a, b: int = 1, 2;`. Cheaper grammar and it avoids amending the
  "`{`/`}` occur nowhere else" note in `buchar_expressions.bgsyn` — but it loses
  the listing-binds-listing reading, which is precisely what makes the mechanism
  collapse to an existing `TermKind`.

**(J3) The conjugate variable — chosen: it is an ordinary formal of the
`derive`.** A `derive` that introduces a symbol has it appear in later outputs,
and a materialized expression naming a symbol nothing declares is an
unknown-identifier error. Under J2 the answer is trivial: the symbol is a
parameter, the caller passes the symbol it wants positionally, and each target
binds it as a formal. No introduced-symbol concept, no rename map, no declaration
of escaping symbols, and no reintroduction of the DG-3-W coupling — the caller
supplies an *argument at a position*, not a spelling that must match an internal
name. Inside the body such a parameter is a free symbol, which is already
`termFromAst`'s documented fallthrough for an unresolvable identifier.

- **(Rejected) An `@name[p]` operator** carrying the spelling from the call site,
  as the concept note sketches. One operator row and no grammar — but it restores
  exactly the coupling DG-3-W closed: the caller would supply a *spelling*, and a
  typo would be silent.
- **(Rejected) Requiring every introduced symbol to be eliminated** before the
  outputs materialise. It destroys the feature: back-substituting the conjugate
  variable turns the Legendre potential into `F'·x − F`, a function of the primal
  variable, when the whole purpose is to obtain it as a function of the dual.

**(J4) Body vocabulary and control flow — chosen: `expr` bindings only, with
selection as an operator.** A `derive` is a compile-time construct, so its body
cannot contain runtime declarations: `let` is `LetValueDeclASTNode`, an immutable
value *with storage*, while a body binding holds a term. The body is therefore a
list of `expr` bindings and nothing else, and the `->` list names which of them
are exported — so there is no `return`, and the three-layer naming (declared
outputs, body locals, caller targets) collapses to two.

This requires `expr`'s parenthesised formal list to become **optional**: a
body-local binding has no formals of its own, it inherits the derive's, and
`<formal_list>` demands at least one identifier so `expr f() = …` does not parse.
`FIRST = { '(' }` against `FOLLOW = { '=' }` keeps this LL(1). The accepted side
effect is that `expr k = 3.;` becomes legal at top level as a nullary symbolic
constant.

Control flow decomposes into three needs with three different answers:

- **Selection — one new operator, spelled `@select`.** N-way from the start:
  alternating condition/value operands with a final default, of which the 2-way
  case is degenerate. `@if` is **unavailable**: operator names are ordinary
  identifiers (`'@' $` matches only `TK_IDENTIFIER`) and `if`/`else`/`for`/
  `while`/`match` are all keyword terminals — the same constraint that made
  integration `@integrate`.
- **Bounded iteration — already served.** `@table[i = a..b](e)` builds a listing,
  `@sum`/`@product` fold one, `@part`/`@length` read one. Their recorded
  rationale is exactly this case: a sum accumulated by a runtime loop is *code*,
  not a term, and no later symbolic step can see inside it. A statement `for`
  would need a mutable accumulator, which a compile-time construct does not have,
  so it would be strictly weaker than the operator that already exists.
- **Unbounded iteration — permanently excluded.** A compile-time `while` makes
  compilation non-terminating in the general case, and the one real need —
  iterate until a term stops changing — is a fixpoint that belongs inside
  `@simplify`, which already owns one. This is not a staging decision.

The condition is **decided, not represented.** `TermKind` has no boolean and no
comparison kind, so `@select` reads its conditions with a dedicated reader — the
third instance of an established pattern, after `@solve`'s `equationFromAst` and
`@replace`'s `readRewriteRule` — folds both sides, and compares: numerics by
value, structures by `canonicalKey`. A consequence worth stating: at
`Stage::Untyped` there are no types, so an enum-valued condition is **symbol
identity** (`Sym("dual_minus_source")` compared by `canonicalKey`), which means a
convention selector needs no enum machinery at all. Typed enum comparison is
unavailable in this slot by construction.

- **(Rejected) Reusing BUCHAR's `if` statement** with a semantic check refusing
  everything but `expr` bindings. No grammar work and it allows per-branch
  bindings, but it makes the body **open by default**: `var`, `while`, `print`
  and assignment all parse, the restriction becomes a refusal list that
  `-Wswitch` does not enumerate, every future BUCHAR statement leaks in silently,
  and the same `if` syntax would demand a compile-time condition here and a
  runtime one everywhere else — DG-5-W's hazard applied to a whole statement form.
- **(Deferred, additive) A derive-only `if`** whose branches are themselves closed
  derive bodies. It keeps the body closed *and* gains per-branch intermediate
  bindings, at the cost of a third `if` in the language plus its own AST nodes and
  a real interpreter branch. Held for the case where per-branch bindings prove
  necessary; adding it later does not invalidate `@select`.

**What `@select` honestly cannot do.** A statement `if` can bind different
intermediate names per branch; `@select` forces a shared intermediate to be
duplicated across operands or hoisted above the selection. Both are always
possible because terms are trees, so this is a convenience loss and not a
capability loss — and the duplication is what `@simplify` and the BUCLE/OPT-1 CSE
pipeline exist to remove.

**What this narrows for later phases.** The (A) definition-time dimensional
self-check is *not* a new semantic pass either, on the strength of J1: it is the
same binding fold under a dimension-term domain, so it belongs in the VM beside
the value-term fold. Cross-module `derive` export needs one thing —
`buildScopeTree` seeded from `sem::Context::retainedModuleAsts`, filtered to
exported names — and is unproven ground for `expr` as well: no active case exports
a symbolic expression across a module boundary today.

### DG-3-Y (RESOLVED 2026-08-10 as option (b)) - making an omitted term-kind arm detectable

**Decision.** Whether BUCHAR/3-4's Stage 3 changes a warning setting, and for which
translation units. Raised with the Stage 1 audit in hand, as the phase required.

**What measurement changed.** Two numbers, both run rather than read.

Shadowing `symbolic_term.hpp` with one extra enumerator and recompiling the seven
symbolic units with `-Wswitch` flagged **17 of the 19** switches over a term kind.
The two it missed carry a `default:`, and one of them is load-bearing:
`canonicalKey`'s key builder emitted `"C" + name + "("` for anything it did not
recognise, so a new kind would have been keyed **as a `Call`** — acquiring a
stable atom identity, and being reordered and collected by `@simplify` and `Poly`
like any opaque atom. For an absorbing kind such as 3-2U's `Undefined` that is
exactly the silent wrong answer the kind exists to signal. The cheapest option
therefore failed on the case the phase was opened for.

Then the option itself was tested. `/W0` is set globally by
`BUCLE_SILENCE_WARNINGS`, and clang-cl maps it to `-w`. Appending `-Wswitch`,
`/W3`, or `-Wno-everything -Wswitch` after it produced **zero** warnings in every
case: suppression wins regardless of flag order. Option (a) was not a targeted
flag at all — it required defeating a directory-scope `add_compile_options`.

- **(a) `-Wswitch` for the symbolic units.** Blocked as above, and 17/19 even if
  unblocked. Rejected on both counts.
- **(b, chosen) A `visitTerm` dispatcher** whose signature cannot be satisfied
  without every kind. Needs no build change, and covers all 19 — including the
  two `default:` sites, because converting them removes the `default:`. The
  enumeration then exists once, in the header, and a new `TermKind` fails to
  compile there until it is handled.
- **(c) A static assertion tying a kind count to each switch.** Cheap and
  build-neutral, but it only forces a human to revisit each site; it does not
  prove the site handles the kind, and it would have left `canonicalKey`'s
  `default:` free to mis-key.

Resolution: **(b)**. The invariant it buys is stateable and checkable — *no
`switch` over `TermKind` exists outside `visitTerm`* — which is stronger than any
warning setting and does not depend on how the project is configured.

**What Stage 1 also settled, without a gate.** The `TermKind` declaration claimed
*"every arithmetic site below rejects it explicitly."* It does not: the algebra
handles `Listing` in eleven places with real arms and refuses it in four, two of
which `containsListing` already centralised. All 53 kind comparisons are
structural pattern tests encoding no rule. The central predicate was built as
specified regardless, so 3-5's `String` and 3-2U's `Undefined` have one place to
state their sort — but the exposure the phase was opened for was in the switches,
not in the guards.

### DG-3-AC (RESOLVED 2026-08-13 as every proved non-finite numeric fold) - introduction of `Undefined`

`TermKind::Undefined` is introduced whenever the Symbolic VM proves a numeric
evaluation is non-finite: a lone pole (`1/0`), a numeric real-domain failure
(`sqrt(-1)`, `ln(0)`), floating-point overflow, zero times such a value, or such
a value cancelled or divided by itself. A call with an unresolved symbolic
argument remains source-shaped because its domain has not been decided.

This intentionally makes `@simplify(1/0)` stricter than direct BUCHAR `1./0.`:
symbolic normalisation may not materialise a known non-finite result into the
numerical program. The rejected narrower option preserved more distinctions but
allowed known poles and overflow to leave the Symbolic VM as ordinary AST. The
rejected error-only option lost the inspectable `@text(undefined)` result.

After introduction the value is absorbing across term construction and every
operator. `@text` renders `undefined`, `@latex` renders
`\mathrm{undefined}`, ordinary AST materialisation reports a positioned
semantic error, and persistence refuses it because no parseable source spelling
exists. It therefore never reaches BIR or LLVM.

### DG-3-AA (RESOLVED 2026-08-10 as option A, plus a second half) - unapplied function parameters of a `derive`

**Decision.** Whether a `derive` may take a genuinely unapplied function
parameter. Re-homed here by DG-3-W(A), which closed by refusing a bare `expr`
reference in ordinary call position and reasoned that `derive` "needs a construct
that knows the arity it binds — a typed `expr` parameter". 3-3 did not deliver
that: `derive` formals are bare untyped names.

**What measurement changed.** The gate presumed the caller must choose between a
placeholder spelling that yields a silent zero and an applied spelling that
couples on the callee's formal names. Neither premise survived:

```buchar
derive D(U, x) -> (d):
    expr d = @d[wrt = x](U);
::
expr model(u, k) = 0.5 * k * u^2.;
expr slope(t, k2) = D(model(t, k2), t);       # 84 at (2., 42.)
```

Applying the model **at the call site** removes the coupling entirely: `model`'s
formal `u` is bound positionally, so `t` need not match it. Hidden parameters the
recipe never sees (`k2`) pass through untouched, and so do symbols colliding with
a body local or with the derive's own formal — an argument is already a term, and
`Env::subst` is consulted only while walking body ASTs, so nothing re-resolves it.
Re-application at a different point, the one case that seemed to require a
callable `U`, is `@replace` on the applied term: a forward-difference recipe
compiles and returns 6.001.

The two candidate mechanisms are therefore both unnecessary:

- **(A, chosen) The applied form is the calling convention.** No compiler change,
  no new `TermKind`, no dependency on 3-4. A model parameter is passed as the
  model expression; the body consumes it as a plain term. Note that `U` and `U(x)`
  in the body are mutually exclusive — a term in callee position builds an opaque
  `Call` and `@d` then reports `'U' has no symbolic derivative`.
- **(B) Bind the declaration and let the body apply it** — `D(model, t)` with
  `U(x)` in the body. Implementable and cheap (one `name → SymbolicDecl*` map on
  `Env`; `inlineDeclaration` already checks arity), but it buys ergonomics rather
  than capability once (A) is understood. Binding the *inlined term* instead
  would reintroduce DG-3-W's spelling coupling and its silent zero.
- **(C) Symbolic derivatives of unknown functions** — `d(U(x))/dx` as a term. A
  `TermKind` addition behind 3-4, touching `@solve`, `@simplify` and rendering.
  It also produces a result that **cannot be lowered**: a term containing `dU/dx`
  needs a second substitution step that does not exist and is not scoped. Left
  open as its own question, not folded in here.

**The gate was asking the wrong question.** Not *what a parameter may be* — the
applied form already carries arbitrary hidden parameters — but *what a recipe may
require of one*. That is BUCHAR/3-7, which states transparency, gives the recipe
an occurrence obligation over its variable formals, and closes the binding-site
check that reaches only group targets today.

#### DG-3-AA(b) - does a derive-bound target forbid capture?

Raised by the same analysis and resolved with it. `checkTargetFormals` rejects a
free symbol that the target's formals do not name, but it runs only for group
bindings; a single-target binding is unchecked, and the leaked symbol is a live
read of mutable state rather than a frozen constant — `slope(2.)` returns 10, then
200 after an unrelated `var` is assigned.

Extending the check is not mechanical, because the identical program with no
`derive` behaves the same way and `language_contract.md` documents that as
intended: *"free names that are not formals are captures … the documented contract
rather than a defect."*

- **(i) Capture is legal everywhere.** Then the group rule is the anomaly and
  should go. Consistent, but discards a check that catches a real mistake.
- **(ii, chosen) A derive-bound target forbids capture; ordinary `expr` keeps
  it.** The distinguishing fact is **authorship**. `expr slope(t) = k2 * t;` types
  `k2` deliberately; a term a `derive` produced can carry symbols the programmer
  never typed, from a recipe body in another module. Capture-by-accident is a
  different event from capture-by-intent, and requiring a derive-bound target to
  name every free symbol keeps its declared arity honest.
- **(iii) Warn rather than error.** Preserves both readings, but a warning is not
  a check in a `/W0` build, and this repository treats a silent wrong answer as
  the worst class.

One correction to the rule's own comment, which claims the leaked symbol "would be
resolved at the use site as whatever happens to carry that name there": a
shadowing `let` inside a `def` does **not** redirect it. The capture binds to the
definition site's storage, as the contract says; the variability comes from
mutation, not from lexical shadowing.

#### DG-3-AA(b) REVISED 2026-08-10 - the agreement rule is withdrawn entirely

Option (ii) was implemented in BUCHAR/3-7 and reversed on review, before the phase
was committed. The rule is withdrawn in **both** directions and for **every**
binding form, including the group bindings 3-3 shipped it for. What replaces it is
not a weaker check but a different mechanism: `@log`.

**Why (ii) failed.** It criminalised correct physics. `@d[wrt = q](0.5*m*v^2.)` is
`0` because that *is* the derivative, and `expr f(a) = 5.;` is a constant function;
both are what happens when a general recipe is applied to a special case that does
not depend on the variable, which is ordinary numerical modelling rather than a
mistake. The rule made a large class of such programs uncompilable.

**And it could not have been narrowed.** The placeholder trap the rule was built
for — a bare symbol passed where the model expression belonged — and the legitimate
special case are *structurally identical*: both produce a constant term with dead
formals. No predicate separates them. A language that cannot tell them apart must
reject neither.

**The rejection of (iii) rested on a category error.** "A warning is not a check in
a `/W0` build" conflates two layers: `/W0` comes from `BUCLE_SILENCE_WARNINGS` and
governs clang-cl compiling the BUCHAR compiler's own C++ (the DG-3-Y measurement),
and has nothing to do with whether the BUCHAR compiler can warn a BUCHAR
programmer. Option (iii) was discarded on a premise that does not hold.

Warnings remain the honest home for this, and are **not** available: `SemDiagnostic`
carries no severity field and every entry in `sem.errors` is fatal at four sites,
so BUCHAR has no non-fatal diagnostic channel at all. Adding one is BUCLE core work
plus a harness golden channel for a case that compiles yet emits text. Until then
the situations are observed, not diagnosed.

**What the phase delivers instead.** `@log` — designed for exactly this — makes a
derivation's course inspectable at compile time, and the harness already asserts it
through `expected.compile_log.txt`. Each situation the rule used to reject is now a
case study whose log output is a golden:

```buchar
@log("slope(t) = " + @text(slope(t)));   # slope(t) = k2 * t
```

t590, t596-t600 lock the accepted behaviour together with the log line that reveals
it. Verification moved from a rule the compiler imposes to a signal the programmer
asks for, which is what `@log` was designed for and is why the phase's purpose
survives its reversal.

### DG-3-AB (RESOLVED 2026-08-10 as option (b)) - making an imported symbolic body analysable

**Decision.** How an `expr` body reached across a module boundary is made
analysable, so that a call to an imported symbolic expression produces a type.
Raised by BUCHAR/3-6 after 3-3 measured that the substrate it assumed does not
exist.

**What measurement changed.** The gate was framed as a question about carrying a
*dimension* across a module boundary. It is not one, and the reframing removed an
option outright.

`inferSymbolicBodyType` is a four-shape recursion — formal substitution,
`BinaryOpASTNode`, `UnaryOpASTNode`, leaf — consuming exactly three `sem::Context`
maps: `resolvedSymbol` for identifiers, `resolvedType` for the leaf branch, and
`constValue` (via `tryExtractRational`) for a `^` exponent. For a retained module
AST all three are empty, and the gap is total rather than partial: a body of pure
literals with no identifiers at all (`expr k(x) = 3.14159 * 2.;`) fails
identically. What an importer must supply is therefore ordinary **leaf
resolution**, not dimensional data — dimensions fall out of it, because
`dimMul`/`dimDiv`/`ensureQuantityType` derive them from operand types.

Measurement also found the phase's inherited account of the defect incomplete.
Lowering reads the same three maps and carries three further broken links, the
first of which is the original silent-no-op class still live:
`lower_symbolic_call` locates the declaration by reverse-scanning
`resolvedSymbol` only — it never received the direct `sym->declNode` case 3-3 added
on the semantic side — and `inject_symbol` writes no `resolvedSymbol` entry, so
`declNode` stays null and the bare `if (!declNode) return;` emits no value at all.
`subtree_references_formal` then reports **false** for an entire imported body, so
the whole untyped retained AST is handed to the generic expression lowering.

- **(a) Structural inference.** Read the body structurally instead of consulting
  the three maps. Most general, and it would remove a hidden pass-order dependence
  in-module too. Rejected because it repairs the semantic site only: lowering needs
  the same leaf facts, so a second structural implementation would be required
  inside `lower_symbolic_body_with_subst`, doubling the drift hazard the option was
  meant to avoid.
- **(b, chosen) Analyse the imported body at export, once per module.** Populates
  the three maps for the retained nodes, which serves the semantic and lowering
  sites from one mechanism, and follows PASCALLI's `materialize_const_value`
  precedent for an imported unit that is not sem-analysed.
- **(c) Materialise the dimensional signature at export.** Rejected on contract
  grounds, not mechanical ones. Since BUCHAR/1-6 an `expr` states no dimension:
  `let sq(x) = x*x` is meter² for a meter and second² for a second, so the result
  is a function of the argument dimensions computed per call site. There is no
  single dimension to carry. The option was describing the pre-1-6 design.

Resolution: **(b)**, with a once-per-retained-AST guard.

**The guard is the whole cost, and it is why the option is not free.**
`resolve_types` is a stateful accumulator that mutates the AST it analyses: a
second run applies unit-conversion factors twice, turning `5000 [gram]` into
`5e+06 [gram]`. The 19-case failure recorded against re-running it does **not**
apply here — a retained module AST is a first run over a disjoint node set — but a
module imported twice within one compilation would reproduce exactly that defect
across a module boundary. The read-only discipline over retained ASTs therefore
weakens from *never mutate* to *mutate exactly once, before any importer reads*,
and the guard is the single auditable point where that invariant is enforced.

**A stale diagnostic, folded into 3-6 by the same reading.** The call-site failure
reports `cannot determine the dimension of symbolic expression '<name>' from its
arguments; its body uses an operator that carries no dimension`. The text predates
1-6's extension of inference to dimensionless arithmetic, and now fires on
programs containing no units at all while describing a cause that is not the
actual one. It conflates three distinct conditions: a genuinely uninferable body,
a dimensionless body where inference succeeds, and — the cross-module case —
leaves left unresolved because nobody analysed the body.

### DG-5-C (RESOLVED 2026-08-11, superseding the 2026-06 sketch) - the sparse and linear-algebra type model

**Decision.** What types BUCHAR gains for sparse and dense linear algebra, and
where the storage format lives. Section 3 above answered this in 2026-06 with
`Matrix[T, storage=S]`; that answer is withdrawn, for two reasons found by
reading the grammar rather than by taste.

**Why `storage=S` could not be spelled.** Every type constructor in
`buchar_types.bgsyn` is lowercase and positional — `array`, `dynarray`, `view`,
`list`, `set`, `tuple`, `ref`, `quantity`. `Matrix[T, storage=csr]` would be the
language's only capitalised type *and* its only named type parameter, and named
type parameters are a grammar concept BUCHAR does not have. Keyword arguments
are unimplemented besides (DG-5-D open, contract §10), so the concept document's
`finalize(format=csr, merge=sum)` and `solve(A, b, method="cg")` are not
writable at all today.

**Why the split is by role, not by storage.** Section 3's own argument — a dense
array and a CSR matrix "do not support the same efficient operations" — was made
before `dynarray` existed. BUCHAR now *has* the dense one: `dynarray[float, n, m]`
is heap, row-major, contiguous, ARC-managed and resizable, with `.rank`,
`.dimensions(i)`, subscripting, literals, `for`, `view` and `ref` already
working and tested. A second dense representation under `storage=dense` would
duplicate the ARC witness (DG-5-L/M), the value-copy path (DG-5-K), the
view-source rules (DG-5-U) and the resize migration (DG-5-P) for no
representational gain.

What remains genuinely new is sparse storage, and it is new *twice*, because
assembly and computation want opposite things:

```text
sparsearray[T, n1…nN]        COO,  rank-N, append-only, duplicates welcome
sparsematrix[T, n, m, csr]   CSR,  rank-2, sorted, merged, immutable structure
matrix[T, n, m]              -> rank-2 dynarray   (grammar spelling)
vector[T, n]                 -> rank-1 dynarray   (grammar spelling)
```

The lifecycle therefore becomes type-level, which is what section 3 wanted and
could not get from a storage parameter, and the finalisation step reuses the one
conversion spelling BUCHAR already has — the explicit constructor call, as in
`list[int](tab)` and `array[int,3,2](lst)`:

```buchar
using SI:
    var K: sparsearray[newton/meter, ndof, ndof];
    K.add(row, col, contribution);                 # no search, duplicates merge later

    let A: sparsematrix[newton/meter, ndof, ndof] =
        sparsematrix[newton/meter, ndof, ndof](K); # sort, merge, drop zeros, validate

    var f: vector[newton, ndof];
    let u := linsolve(A, f);                       # u : vector[meter, ndof]
::
```

Sort / merge-duplicates-by-sum / drop-explicit-zeros / reject-out-of-range are
the *defined semantics* of that conversion rather than options someone can get
wrong, which is a better outcome than the kwargs form would have given even if
kwargs existed.

**Options considered.**

- **(A) DG-5-C as written** — one `Matrix`, storage as a named type parameter,
  dense included. Rejected twice over: unspellable in this grammar, and it
  re-implements dense storage beside `dynarray`.
- **(B, chosen) Two new `TypeKind`s; dense is `dynarray`.** `vector`/`matrix`
  are grammar spellings desugaring to rank-1/rank-2 `DynArrayTypeASTNode` — a
  fork in `<type_expr>`, no sem, no lowering, no ARC work — so the physicist
  gets the notation and the compiler gets one dense representation.
- **(C) Three new `TypeKind`s** — `sparsearray` + `matrix` (compressed) +
  `vector` (dense). Rejected: `matrix` would name the sparse type while
  `dynarray` held the dense one, and a distinct `vector` needs its own ARC
  witness, value-copy, resize, view-source and literal-init rules that rank-1
  `dynarray` already has passing tests for. The arguments for it — SIMD
  alignment, and a type-level distinction between "numbers in a row" and "an
  element of a vector space" — do not survive BUCHAR-5's opaque-pointer
  lowering, and alignment is an allocator property `dynarray` can be given if it
  is ever measured to matter.

**Storage tag (sub-decision).** `sparsematrix` reserves a fourth positional slot
for the format, defaulting to `csr`; `csc`, `bsr`, `dia` parse and are declined
as unimplemented. Storage stays type identity — that is what lets the compiler
select kernels statically, and it is what makes transpose free the day `csc`
lands, since a CSR matrix read as CSC *is* its transpose, zero work and one
relabel. The monomorphism this would normally cost (no overloading, so a BUCHAR
`def` naming `csr` cannot accept `csc`) never bites, because `csr` is the only
storage that exists in this domain; CSC arrives with direct solvers, which are
C-backed anyway (DG-5-Z).

**The rest of the cluster.** DG-5-X (dimension-carrying elements), DG-5-Y
(operator surface), DG-5-Z (builtin versus BUCHAR kernels), DG-5-AA
(`quantity[D,n]` retirement) and DG-5-AB (structural mutation) were resolved in
the same sitting and are recorded in the table above.

**Deliberately out of scope**, and why:

| Deferred | Reason |
|---|---|
| CSC, BSR, LIL, DIA | CSR serves every stage-1 workload — SpMV, CG, GMRES, BiCGSTAB. CSC belongs with direct solvers, BSR with vector-valued FEM, LIL with interactive editing. All are additive against the reserved tag. |
| Index-width selection (`uint32` vs `int64`) | BUCHAR's `int` is i64, so indices are i64 uniformly at a known memory cost. Section 8 of the concept document is right that this matters; it is a representation change, not a type-model change. |
| Rank-N compressed formats | Only rank-2 finalises to `sparsematrix`. A rank > 2 `sparsearray` stays COO, which is what the concept document's §12 recommends anyway. |
| Iteration over nonzeros | Entangled with `selection[…]` (5-21) by DG-5-U, which already assigned `sparsearray` there: no dense stride layout, so it iterates rather than slices. |
| Fixed pattern with mutable values | The nonlinear-solver case needs the `values_view` surface, which needs `with`-bindings (5-7). |

**Known cost, budgeted to 5-8a.** Adding `sparsearray`, `sparsematrix`,
`matrix`, `vector` and the `csr` tag as grammar terminals renumbers the token
table, which breaks the six `expected.error.txt` goldens that hardcode
`id=NNNN` (t195, t196, t214, t219, t220, t221). Mechanical, but not free. Per
LA1 no `csr`/`coo`/sparse vocabulary may enter `include/bucle/` or
`src/compiler/`: the runtime belongs in `languages/buchar/lowering/src/` behind
`registerLanguageRuntime`, with every op classified Tier B or Tier C before any
code is written.

### DG-1-J (RESOLVED 2026-08-14 as option (a), sequenced behind the move fix) - ownership of an ARC rvalue that no symbol names

**Decision.** How an ARC-owning value that is never bound to a symbol acquires an
owner. Raised by BUCHAR/1-11 after measurement showed the phase's original
three-bullet model no longer described the compiler.

**What measurement changed.** Every row below was run with `--heaptrc` against
the build at `8a3bcc2e`, not read from the earlier record.

The phase specification's second bullet — *a `list[T]` function local leaks,
independently of nesting* — **does not reproduce**. `list[int]` is clean at top
level and inside a `def`, in both the constructor and the bracket form; 5-22's
block-granular scope release closed it. What still leaks is `list[string]`, and
only when the element source is a literal: `list[string](s)` from a variable is
clean, `list[string]("x")` leaks 4 blocks. The bullet was measuring the element
source, not the local.

The sparse leak recorded against 5-8b as *ARC temporaries* is not a temporary at
all. A `sparsematrix` bound to a `var` or a `let`, global or local, leaks its 4
blocks, because both declaration paths clone the initializer unconditionally
instead of consulting `arc_init_is_borrowed` as `string`, `list` and `set` do:

```text
%21 = call ptr @buchar_sparsematrix_finalize(...)   ; +1, owns 4 blocks
%22 = call ptr @buchar_sparsematrix_clone(ptr %21)  ; a second +1
store ptr %22, ptr @a                                ; %21 abandoned
```

`%22` is released correctly at scope exit. `%21` is the whole leak. A
`sparsearray` on its own is clean, which is what isolates the clone as the cause.

What is genuinely unowned is narrower, and sharper than the earlier record
implied: `var r: vector[float,2] = a * v;` is **clean**, while
`print(norm(a * v))` leaks 3 blocks. The linear-algebra operators are not the
defect; expression position is. The release walk is symbol-keyed —
`release_scope_slots` iterates `LoweringContext::slots`, a `Symbol* -> ValueId`
map — so a value no symbol names is not a candidate that some filter rejects. It
was never reachable.

- **(a, chosen) A statement-scoped temporary registry.** Lowering records each
  ARC rvalue it creates that no declaration consumes, and releases the survivors
  at the end of the enclosing statement. Ownership transfer is an explicit
  consume at the sites that already exist — declaration store, list append,
  return, argument copy-in, field store — so the set to audit is enumerable
  rather than open-ended. Needs no semantic pass and no new context in `sem`.
- **(b) A semantic ownership classification.** A pass marks every expression node
  owned or borrowed in `sem::Context`, and lowering releases where semantics
  says. More principled, and reusable by any language on the substrate, but it is
  a bridge pass bound by P1 and P2, and it makes a leak fix into a pipeline
  change.
- **(c) Fix only the clones and defer the rest.** Removes the entire sparse leak
  and the list-element leak with no new concept, but leaves
  `print(norm(A * v))` and `take(list[int](1, 2, 3))` leaking — the surface
  numerical code reaches first.

Resolution: **(a)**, with the move-versus-clone fix landing first. Sequencing
matters and is not merely staging: an rvalue that is moved into its binding
stops being a temporary, so fixing the clones shrinks the set the registry has
to track before the registry is written. Doing (a) first would build the
mechanism against a population the second fix then reduces.

The invariant the registry must hold is stateable: *at the end of a statement,
every ARC value produced within it is either owned by a symbol, owned by a
container, returned, or released.* An unregistered producer leaks, exactly as
today; a missing consume double-frees, which is the new failure mode the
sequencing is designed to keep small.

## Domain renumbering (2026-07-07)

Planned phases were regrouped by domain; phases already committed keep their
historical numbers. Traceability from the old planning-commit prefixes:

| Old | New | Phase |
|---|---|---|
| BUCHAR-3 follow-up | 3-1 | Symbolic VM completion |
| BUCHAR-4 | 3-2 | Full symbolic operator set + `@init` |
| 5-13 | 2-2 | Dimensional polymorphism: generic `quantity` |
| 5-14 | 3-3 | `derive`: dimension-free symbolic procedures |
| 5-9 | 7-1 | Linear algebra library |
| 5-10 | 7-2 | Sparse solver interface |
| 5-3b | 5-3 (Stage B) | Dynamic N-D arrays merged into `dynarray` |

Phases retained in BUCHAR-5: 5-3 (`dynarray`), 5-4 (lists), 5-5 (sets),
5-6 (records, done), 5-7 (`with`), 5-8 (`Vector`/`Matrix`), 5-11 (cross-module
types), 5-12 (`ref`/`own`), 5-15 (for-iterator typing, done), 5-16 (mixed
string/numeric concat, done), 5-17 (Pythonic for-each over collections/strings),
5-18 (collection retyping/conversion), 5-19 (runtime-sized `dynarray`, done),
5-20 (`dynarray` runtime-extent residuals: module globals + expression extents,
done).
