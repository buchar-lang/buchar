# Generic `quantity` and Symbolic Manipulation Export from a BUCHAR Module

## Purpose

This note evaluates a missing mechanism in the current BUCHAR language design: how a module can export reusable symbolic manipulations without introducing a separate macro language.

The motivating example is the Legendre transform. The same transformation should be usable in classical mechanics, thermodynamics, continuum mechanics, and other physical theories. Therefore, the transformation module itself must not know about `meter`, `kilogram`, `joule`, `kelvin`, entropy, velocity, pressure, or any other concrete unit. Nevertheless, when the transformation is applied to a concrete physical problem, the compiler should still verify dimensions at compile time.

The conclusion is that BUCHAR needs two related features:

1. A generic `quantity` type whose dimension is inferred at the call site.
2. An exportable compile-time symbolic block, tentatively written as `export block name(...): ... ::`.

The `block` construct should not be a textual macro system. It should be a normal BUCHAR module member whose body is parsed, type-checked, and executed by the Symbolic VM on typed AST objects before lowering.

---

## Current Design Situation

The current design already has a useful separation between several kinds of language constructs:

```buchar
var x: T = value;        // mutable runtime variable
let x: T = value;        // immutable runtime or compile-time-bound value
def f(...): ...          // runtime code
let q(...): expr = ... // symbolic expression reduced before lowering
```

This works well for named algebraic expressions. However, it is not sufficient for symbolic procedures such as:

- differentiate with respect to a chosen variable,
- introduce the conjugate variable,
- solve the constitutive relation,
- substitute the solution back into the expression,
- simplify the resulting potential,
- return several symbolic results.

The Legendre transform is not merely one expression. It is a symbolic algorithm. It needs local symbolic steps and several intermediate AST objects. Encoding it as a plain `let expression(...): expression = ...` is too weak.

---

## Design Requirement

The required mechanism should satisfy the following constraints:

1. It must be exportable from a module.
2. It must manipulate expressions and quantities at compile time.
3. It must use ordinary BUCHAR syntax as much as possible.
4. It must not become a token-level macro language.
5. It must preserve hygiene: generated symbols must not accidentally collide with caller symbols.
6. It must preserve dimension checking.
7. It must lower to ordinary BUCHAR AST/BIR after symbolic execution.

Therefore, the mechanism should be closer to a **typed symbolic function** than to a C preprocessor macro.

---

## Options for Exporting Symbolic Manipulations

### Option A — Extend `let expression(...)`

One possible solution is to extend the current `let expression(...)` construct so that it can contain a block body:

```buchar
let legendre(F: quantity, x: quantity, y: symbol) -> quantity:
    let p = @symbol[y, @dim(F) / @dim(x)];
    let x_of_p = @solve[p == @d[x] F, x];
    return @simplify[p * x_of_p - @sub[x = x_of_p] F];
.
```

Advantages:

- Minimal new syntax.
- Keeps symbolic code under the existing `let expression` concept.
- Easy to explain as “multi-statement expression definition”.

Disadvantages:

- Overloads the meaning of `let` too much.
- Does not clearly distinguish an expression value from a symbolic procedure.
- Becomes awkward when returning multiple results.
- Makes phase semantics less explicit.

This option is acceptable for small symbolic helpers, but it is not ideal for exported symbolic algorithms.

### Option B — `def comptime`

Another possibility is to reuse `def` with a compile-time qualifier:

```buchar
def comptime legendre(F: quantity, x: quantity, y: symbol) -> quantity:
    let p = @symbol[y, @dim(F) / @dim(x)];
    let x_of_p = @solve[p == @d[x] F, x];
    return @simplify[p * x_of_p - @sub[x = x_of_p] F];
.
```

Advantages:

- Keeps the familiar function-body structure.
- Makes it clear that this is executable code.
- Good if BUCHAR later introduces more compile-time evaluation features.

Disadvantages:

- Blurs runtime and compile-time execution.
- Requires special restrictions on what `def comptime` may do.
- Risks becoming a general-purpose compile-time language.

This option is powerful, but it may be too broad for the specific symbolic export problem.

### Option C — Exported Symbolic `block` — Recommended

The recommended solution is a new construct:

```buchar
export block name(args...) -> ResultType:
    symbolic statements
::
```

A `block` is a typed symbolic transformation. It is parsed as ordinary BUCHAR, but its input and output values are AST-backed symbolic objects. It executes in the Symbolic VM before lowering. Its result is not runtime code; its result is a regular typed AST fragment that then continues through the normal compiler pipeline.

This is the key conceptual distinction:

```text
macro  = token/text rewriting
block  = typed AST transformation
```

A `block` can be exported from a module in the same way as a runtime `def` or a symbolic `let expression` can be exported.

---

## Proposed Semantics of `block`

```text
export block B(args) -> R:
    body
::
```

means:

1. Parse `B` as a module-level exported declaration.
2. Type-check the body under symbolic-phase rules.
3. Treat parameters of type `quantity` as dimension-polymorphic quantities.
4. Execute the body in the Symbolic VM when the block is instantiated.
5. Return a typed AST value.
6. Continue normal semantic passes and lowering on the returned AST.

A `block` should not be allowed to emit arbitrary tokens. It should only create or transform typed AST nodes through normal language constructs and approved Symbolic VM operators such as:

```buchar
@d[x] expr
@simplify[expr]
@solve[equation, variable]
@sub[x = value] expr
@dim(expr)
@symbol[name, dimension]
@assert_dim[a == b]
```

This prevents `block` from becoming a second language.

---

## Generic `quantity` Type

The generic type:

```buchar
quantity
```

should mean:

```text
a quantity with a fresh compile-time dimension variable
```

It should not mean:

```text
a runtime value with unknown units
```

For example:

```buchar
block f(x: quantity) -> quantity:
    return x * x;
::
```

If the caller passes `x: meter`, then the result dimension is `meter^2`. If the caller passes `x: kelvin`, then the result dimension is `kelvin^2`. The block itself does not know either unit.

Internally the compiler may represent this as:

```text
x : quantity[D_x]
x * x : quantity[D_x^2]
```

For the Legendre transform:

```text
F : quantity[D_F]
x : quantity[D_x]
@d[x] F : quantity[D_F / D_x]
```

Then the product of the conjugate variable and the original variable has the same dimension as the original potential:

```text
(D_F / D_x) * D_x = D_F
```

This is exactly the compile-time dimensional check required for the Legendre transform.

---

## Revised `legendre_transform` Module

Below is a proposed BUCHAR-style module using the hypothetical `block` command. The syntax is intentionally close to Python-like BUCHAR, but the `block` and some Symbolic VM operators are design proposals.

```buchar
// legendre_transform.bu

module legendre_transform;

export enum LegendreConvention:
    dual_minus_source,    // G(y) = y*x - F(x), common in mechanics
    source_minus_dual     // G(y) = F(x) - y*x, common in thermodynamics
.

export record LegendreResult:
    dual: quantity,       // conjugate variable y = dF/dx
    primal: quantity,     // x expressed as x(y)
    potential: quantity   // transformed potential
.

// Generic symbolic Legendre transformation.
//
// F is any quantity-like symbolic expression with dimension D_F.
// x is the primal variable with dimension D_x.
// dual_name is a compile-time symbol handle, not a runtime string.
// The generated dual variable has dimension D_F / D_x.

export block apply(
    F: quantity,
    x: quantity,
    dual_name: symbol,
    convention: LegendreConvention = dual_minus_source
) -> LegendreResult:

    let y: quantity[@dim(F) / @dim(x)] =
        @symbol[dual_name, @dim(F) / @dim(x)];

    let equation: expression =
        y == @d[x] F;

    let x_of_y: quantity[@dim(x)] =
        @solve[equation, x];

    let F_of_y: quantity[@dim(F)] =
        @sub[x = x_of_y] F;

    let G: quantity[@dim(F)] = match convention:
        dual_minus_source -> @simplify[y * x_of_y - F_of_y];
        source_minus_dual  -> @simplify[F_of_y - y * x_of_y];
    .;

    @assert_dim[y == @d[x] F];
    @assert_dim[y * x_of_y == F_of_y];
    @assert_dim[G == F];

    return LegendreResult(
        dual = y,
        primal = x_of_y,
        potential = G
    );
::
```

---

## Why `symbol` Should Not Be a String

A previous sketch used a string such as `"p"` or `"T"` to name the conjugate variable. That is useful for a quick example, but it is not ideal as a language feature.

A better design is:

```buchar
dual_name: symbol
```

where `symbol` is a compile-time identifier handle. It is not a runtime string. It lets the parser and semantic layer preserve hygiene and avoid accidental name capture.

Possible call-site syntax:

```buchar
dual_name = @name[p]
dual_name = @name[T]
dual_name = @name[P]
```

This keeps symbolic manipulation structured and typed.

---

## Mechanics Example

This example uses the same generic Legendre transform module for classical mechanics. The module itself does not know what velocity or momentum are.

```buchar
// mechanics_example.bu

uses BaseSI;
uses legendre_transform;

dim velocity = meter / second;
dim momentum = kilogram * meter / second;

using SI:
    var m: kilogram = 2.0;
    var v: velocity = 3.0;

    let L: quantity = 0.5 * m * v^2;

    let LT := legendre_transform.apply(
        F = L,
        x = v,
        dual_name = @name[p],
        convention = LegendreConvention.dual_minus_source
    );

    let p: momentum = LT.dual;
    let H: joule    = LT.potential;

    print(p);   // 6.0 [momentum]
    print(H);   // 9.0 [joule]
.
```

Dimension inference:

```text
dim(L) = joule
dim(v) = meter / second
dim(p) = dim(L) / dim(v)
       = joule / (meter / second)
       = kilogram * meter / second
```

The compiler can verify that `LT.dual` is assignable to `momentum` and that `LT.potential` is assignable to `joule`.

---

## Thermodynamics Example

The same transformation can be used in thermodynamics. The module still does not know about entropy, temperature, or energy.

For the Helmholtz free energy, one common convention is:

```text
F(T,V,N) = U(S,V,N) - T*S
```

This corresponds to the `source_minus_dual` convention.

```buchar
// thermodynamics_example.bu

uses BaseSI;
uses legendre_transform;

dim entropy = joule / kelvin;

using SI:
    var S: entropy = 10.0;
    var T0: kelvin = 300.0;

    // Toy internal energy expression.
    // dim(T0 * S) = kelvin * joule / kelvin = joule.
    let U: quantity = 0.5 * T0 * S;

    let LT := legendre_transform.apply(
        F = U,
        x = S,
        dual_name = @name[T],
        convention = LegendreConvention.source_minus_dual
    );

    let T: kelvin = LT.dual;
    let A: joule  = LT.potential;  // Helmholtz-like free energy

    print(T);
    print(A);
.
```

Dimension inference:

```text
dim(U) = joule
dim(S) = joule / kelvin
dim(T) = dim(U) / dim(S)
       = joule / (joule / kelvin)
       = kelvin
```

The compiler can verify that `LT.dual` is assignable to `kelvin` and that the transformed potential remains assignable to `joule`.

---

## Phase Placement in the Compiler Pipeline

The proposed `block` should execute after parsing and initial semantic binding, but before final lowering:

```text
source code
  -> parse
  -> initial symbol binding
  -> initial type/dimension inference
  -> Symbolic VM block execution
  -> AST replacement / AST expansion
  -> full semantic validation
  -> BIR
  -> LLVM IR
```

The important point is that `block` execution produces normal typed AST. After the block has been applied, the rest of the compiler does not need to know that the code originated from a symbolic transformation.

---

## Recommended Design Rule

The clean rule is:

```text
`def`   = runtime executable code
`let`   = value or single symbolic expression binding
`block` = exported compile-time symbolic AST transformation
```

This avoids overloading `def` and `let` while keeping the language small.

---

## Minimal Grammar Sketch

A minimal grammar extension could be:

```ebnf
module_decl
    ::= export_decl
     |  def_decl
     |  let_decl
     |  block_decl
     |  type_decl
     ;

block_decl
    ::= ["export"] "block" IDENT "(" param_list? ")" ["->" type_expr] ":"
        block_stmt*
        "::"
     ;

block_stmt
    ::= let_stmt
     |  if_stmt
     |  match_stmt
     |  return_stmt
     |  symbolic_assert_stmt
     |  symbolic_expr_stmt
     ;
```

The double-colon terminator `::` is useful because it visibly distinguishes symbolic compile-time blocks from ordinary runtime statement blocks. This is not essential, but it makes the phase boundary readable.

---

## Final Assessment

The generic `quantity` type is meaningful and useful if it is defined as a compile-time dimension-polymorphic type. It should not be a runtime “unknown unit” type.

The `block` construct is also justified. Without it, BUCHAR has expressions but does not have a clean way to export symbolic algorithms. With it, modules can export reusable symbolic tools such as Legendre transforms, Euler-Lagrange operators, variational derivatives, weak-form builders, nondimensionalization passes, and constitutive-model transformations.

The Legendre transform is a strong test case because it proves all key ideas at once:

```text
generic quantity input
+ symbolic differentiation
+ symbolic solve
+ substitution
+ simplification
+ dimension inference
+ compile-time validation
+ reuse in different physical domains
```

Therefore, the recommended next design step is to introduce:

```buchar
quantity        // generic dimension-polymorphic quantity
quantity[D]     // concrete or constrained quantity
export block    // typed symbolic AST transformation exported from a module
```

This would preserve BUCHAR's Python-like readability while adding a disciplined symbolic layer suitable for physics-oriented compile-time computation.
