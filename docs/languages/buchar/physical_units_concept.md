## Physical Units in BUCHAR

BUCHAR provides a compile-time physical dimension system that checks dimensional
correctness of arithmetic expressions and variable assignments, scopes quantity
variables to explicit dimensional contexts, and applies runtime unit conversion
between compatible unit systems.

---

### 1. BUCHAR-2 baseline (current implementation)

The current model is four flat file-scoped declarations:

```buchar
basedim SI = meter kilogram second;
dim newton = kilogram * meter / second^2;
using SI:
    let force: newton = 10.;
.
```

`using` activates one dimensional system for a lexical scope. BUCHAR no longer
uses a `setbase` grammar form.

---

### 2. BUCHAR-2a design overview

#### 2.1 Two-tier design: concrete quantities vs abstract expressions

BUCHAR-2a draws a deliberate line between two kinds of typed values:

| Tier | Type | Scope restriction | Purpose |
| --- | --- | --- | --- |
| Concrete | `quantity[D]` | **Must be inside `using NAME:`** | Real-world measurements: particle momentum, gas pressure, field strength, â€¦ |
| Abstract | `expression` | **Unrestricted â€” anywhere** | Algorithm templates: FEM shape functions, ODE operators, symbolic kernels, â€¦ |

This separation reflects a key workflow pattern in scientific computing:

- A **numerical method** (FEM, FDM, spectral solver, â€¦) is developed once as an
  abstract symbolic computation over generic `float` variables. It carries no
  specific unit annotations â€” it is a reusable mathematical template.
- A **physical simulation** instantiates that method with concrete `quantity`
  variables inside a `using` scope. Unit consistency is enforced at that
  instantiation point via `@eval[bindings]`.

The `@eval[...]` Symbolic VM operator (BUCHAR-3) is the **bridge** between the
two tiers: it binds concrete quantities to expression formals and triggers
dimension checking at the call site rather than at the expression definition.

#### 2.2 Declaration keywords at a glance

| Feature | Keyword | Where |
|---|---|---|
| Declare a base dimension space | `basedim` | Top-level or library file |
| Declare a derived unit alias | `dim` | Top-level or library file |
| Declare a SI-style scaling prefix | `prefix` | Top-level or library file |
| Define conversion rules between two systems | `rules SRC -> DST:` | Top-level or library file |
| Activate a dimensional context | `using NAME:` | Statement |
| Convert quantities to another system inside a `using` block | `rebase DST:` | Statement inside `using` |
| Define an abstract symbolic expression | `let name(...) -> T = body` | **Anywhere** |

`basedim`, `dim`, `prefix`, and `rules` are **top-level declarations**. They
do not require a `using` block. They are written in unit library files
(`BaseSI.bu`, `BaseCGS.bu`, `RulesSI2CGS.bu`, â€¦) and imported with `uses`.

`using` and `rebase` are **statements** that create scoped contexts.

`expression` declarations (symbolic functions) are **unrestricted** and do not
require a `using` scope.

---

### 3. Unit library files

#### 3.1 Base unit definition file

```buchar
// BaseSI.bu
basedim SI = meter kilogram second ampere kelvin mole candela;

// SI prefixes (subset shown)
prefix yotta = 1e24;   prefix yocto = 1e-24;
prefix zetta = 1e21;   prefix zepto = 1e-21;
prefix exa   = 1e18;   prefix atto  = 1e-18;
prefix peta  = 1e15;   prefix femto = 1e-15;
prefix tera  = 1e12;   prefix pico  = 1e-12;
prefix giga  = 1e9;    prefix nano  = 1e-9;
prefix mega  = 1e6;    prefix micro = 1e-6;
prefix kilo  = 1e3;    prefix milli = 1e-3;
prefix hecto = 1e2;    prefix centi = 1e-2;
prefix deka  = 1e1;    prefix deci  = 1e-1;

// Derived SI units â€” no `using` required
dim hertz   = 1 / second;
dim newton  = kilogram * meter / second^2;
dim pascal  = newton / meter^2;
dim joule   = newton * meter;
dim watt    = joule / second;
dim coulomb = ampere * second;
dim volt    = watt / ampere;

// Prefixed length units
dim km      = kilo * meter;
dim cm      = centi * meter;
dim mm      = milli * meter;
dim nm      = nano * meter;

// Prefixed mass units
dim gram    = milli * kilogram;
dim mg      = milli * gram;
dim tonne   = kilo * kilogram;

// Compound units
dim km_per_h = km / hour;      // requires dim hour = 3600 * second
dim hour    = 3600 * second;   // numeric scale literal
dim minute  = 60 * second;
dim day     = 24 * hour;
```

Key design point: **`dim` declarations are fully top-level**. They evaluate their
right-hand side using any base or derived dimensions that are already in scope.
A `prefix` name may appear in a `dim` expression as a pure scale multiplier.

#### 3.2 Conversion rules file

```buchar
// RulesSI2CGS.bu
uses BaseSI;
uses BaseCGS;

rules SI -> CGS:
    rule centimeter  = 1/100  * SI.meter;       // 1 CGS.cm   = 0.01 SI.m
    rule gram        = 1/1000 * SI.kilogram;     // 1 CGS.g    = 0.001 SI.kg
    rule second      = SI.second;
    rule statampere  = 1/3e9  * SI.ampere;       // Gaussian CGS
    rule kelvin      = SI.kelvin;
    rule mole        = SI.mole;
    rule candela     = SI.candela;
.
```

Semantics of `rules SRC -> DST:`: **SRC is what you know** (the right-hand
side); **DST is where you are going** (the left-hand side). Each rule defines
one DST base dimension in terms of SRC base dimensions:

```text
rule DST.dim = factor * SRC.dim
```

"1 unit of DST.dim equals `factor` units of SRC.dim."

Only the DST system's base dimensions need rules â€” derived units (`newton`,
`joule`, â€¦) are automatically handled by composing the base-dimension rules.

#### 3.3 Import in user code

```buchar
uses BaseSI;
uses BaseCGS;
uses RulesSI2CGS;

using SI:
    var mass:  kilogram = 5.;
    var force: newton   = 10.;   // newton defined in BaseSI.bu
    var dist:  km       = 3.;    // km = kilo * meter, defined in BaseSI.bu
.
```

---

### 4. `prefix` declaration

```buchar
prefix kilo  = 1e3;
prefix milli = 1e-3;
```

`prefix` declares a dimensionless scaling constant. It can appear as a
multiplier in `dim` expressions:

```buchar
dim km  = kilo * meter;    // 1 km = 1000 m (scale = 1000)
dim mm  = milli * meter;   // 1 mm = 0.001 m (scale = 0.001)
```

Numeric literals may also appear directly in `dim` expressions:

```buchar
dim hour   = 3600 * second;   // 1 hour = 3600 s
dim minute = 60 * second;
```

Both `prefix` names and literal numbers are treated as scale factors: they
modify the magnitude of the unit without affecting the dimension vector.
`km` and `meter` have the same dimension vector (`{meter:1}`) but different
scale factors (1000 vs 1).

---

### 5. The `PhysicalQuantity` type model

A quantity's type carries three pieces of information:

```text
PhysicalQuantity {
    dimVec:        map<string, int>   // base dimension exponents
    scale:         double              // scale relative to base units (default 1.0)
    canonicalName: string             // display name, e.g. "km", "newton"
}
```

`var dist: km = 3.` creates a variable with type `{dimVec:{meter:1}, scale:1000,
name:"km"}`. The runtime value stored is `3.0` â€” in km. The scale is a
compile-time constant used by `rebase` and `print`.

Examples:

| Declaration | dimVec | scale | name |
| --- | --- | --- | --- |
| `var m: meter = 1.` | `{meter:1}` | `1.0` | `"meter"` |
| `var d: km = 3.` | `{meter:1}` | `1000.0` | `"km"` |
| `var t: hour = 2.` | `{second:1}` | `3600.0` | `"hour"` |
| `var f: newton = 10.` | `{kilogram:1, meter:1, second:-2}` | `1.0` | `"newton"` |
| `var v: km_per_h = 60.` | `{meter:1, second:-1}` | `0.2778` | `"km_per_h"` |

Dimension checking uses only `dimVec`. Printing and conversion use `scale` and
`name`.

---

### 6. `using NAME:` â€” activated dimensional scope

`using` is a **true lexical scope** (Decision DG-1). Variables declared inside
are not accessible outside.

```buchar
using SI:
    var mass:  kilogram = 5.;
    var force: newton   = 10.;
    var dist:  km       = 3.;

    print(mass);    // 5. [kilogram]
    print(force);   // 10. [newton]
    print(dist);    // 3. [km]
.
// mass, force, dist are out of scope here
```

`using NAME:` does:

1. Pushes `NAME` onto the active dimension system stack (enabling quantity-typed variable declarations).
2. Defines the *quantity inventory* â€” the set of `quantity`-typed symbols declared in the block, used by `rebase`.
3. Enables dimension-mismatch checking for all arithmetic within the block.
4. Pops the system stack and closes the scope at `.`.

---

### 7. `print(quantity)` with unit display

Inside a `using` block, `print(x)` where `x` has a `PhysicalQuantity` type
automatically shows the canonical unit name:

```buchar
using SI:
    var mass: kilogram = 5.;
    var dist: km       = 3.;
    var vel:  km_per_h = 100.;

    print(mass);         // 5. [kilogram]
    print(dist);         // 3. [km]
    print(vel);          // 100. [km_per_h]
    print(mass * 2.0);   // 10. [kilogram]
    print(dist / vel);   // result dim: hour; prints e.g. 0.03 [hour]
.
```

The unit name is embedded as a compile-time string constant in the BIR call â€”
no runtime unit lookup needed. The lowering of `print(quantity_expr)` emits
`buchar_print_quantity(value, "unit_name_string")` where the name is resolved
at compile time from the expression's `canonicalName`.

For compound expressions whose result dimension matches a known alias (e.g.
`dist / vel` â†’ `hour`), the most specific known alias is used. If no alias
matches, the dimension vector is formatted: e.g. `[meter^1 * second^-1]`.

---

### 8. `rebase DST:` â€” scoped unit conversion

`rebase DST:` converts all quantities tracked by the enclosing `using` block
into the `DST` system for the duration of the block. On exit, all quantities
are back-converted to the source system â€” any modifications made inside the
block persist as converted values (Decision DG-2: bidirectional). Conversion
rules are loaded implicitly from imported `rules` declarations.

```buchar
uses BaseSI;
uses BaseCGS;
uses RulesSI2CGS;

using SI:
    var mass:  kilogram = 5.;   // 5 kg
    var dist:  meter    = 3.;   // 3 m

    print(mass);   // 5. [kilogram]
    print(dist);   // 3. [meter]

    rebase CGS:
        print(mass);   // 5000. [gram]
        print(dist);   // 300. [centimeter]
        mass = 1.5 * mass;   // 7500. [gram]
        dist = 1.5 * dist;   // 450. [centimeter]
    .

    // On exit: shadow values are back-converted to SI.
    print(mass);   // 7.5 [kilogram]   â† 7500 * 0.001
    print(dist);   // 4.5 [meter]      â† 450 * 0.01
.
```

**How the conversion is computed:**

Each rule says: `1 DST.dim = rule_factor Ă— SRC.dim`. To convert a SRC value
to DST, multiply by `1/rule_factor` for each base dimension.

For each quantity in the inventory:

1. Read the quantity's scale (from its declared unit, e.g. km â†’ scale = 1000)
   and its DimVector (e.g. `{meter:1}`).
2. For each base dim in DimVector, look up its rule in the loaded rule set.
   `meter`: `rule centimeter = 1/100 * SI.meter` â†’ `rule_factor = 0.01`.
   The target display unit name = the LHS of that rule = `"centimeter"`.
3. Compute the base-conversion factor per dim: `(1 / rule_factor)^exponent`.
   For `{meter:1}`: `(1 / 0.01)^1 = 100`.
4. Total factor = `quantity_scale Ă— product_over_dims((1/rule_factor_i)^exponent_i)`.
5. Converted value = `stored_value Ă— total_factor`.

**Example â€” `mass: kilogram = 5.`** (scale = 1.0, DimVector = `{kilogram:1}`):

- Rule: `gram = 1/1000 * SI.kilogram` â†’ `rule_factor = 0.001`.
- Base-conversion factor: `(1 / 0.001)^1 = 1000`.
- Total factor: `1.0 Ă— 1000 = 1000`.
- Converted: `5. Ă— 1000 = 5000. [gram]`. âś“

**Example â€” `dist: km = 3.`** (km scale = 1000, DimVector = `{meter:1}`):

- Rule: `centimeter = 1/100 * SI.meter` â†’ `rule_factor = 0.01`.
- Base-conversion factor: `(1 / 0.01)^1 = 100`.
- Total factor: `1000 Ă— 100 = 100000`.
- Converted: `3. Ă— 100000 = 300000. [centimeter]`. âś“

**Strict completeness (Decision DG-5):** If any base dimension of the `using`
system lacks a conversion rule to the `rebase` target, the compiler fires a
compile-time error.

#### 8.1 Inline rule override

For one-off conversions not covered by an imported rules file, `rebase` accepts
optional inline `rule` overrides (Decision DG-3: implicit source, right-hand
side uses qualified form):

```buchar
rebase CGS:
    rule centimeter = 1/100  * SI.meter;     // override or supplement
    rule gram       = 1/1000 * SI.kilogram;
    rule second     = SI.second;
.
```

Inline rules take precedence over imported rules for the duration of the block.

---

### 9. `expression` â€” abstract symbolic type

#### 9.1 Design decision: expressions are unrestricted

**`expression` does not require a `using` scope.**

This is a deliberate design decision (revision of the earlier DG-4 draft).
Expressions are abstract mathematical objects â€” they operate on generic `float`
variables and carry no mandatory physical dimension annotation. Unit correctness
is enforced later, at instantiation time via `@eval[bindings]`, not at
declaration time.

Rationale: a finite element stiffness matrix, an ODE right-hand side, or a
spectral differentiation operator can be written once as a pure symbolic
expression and reused across many physical problems. Tying the expression
definition to a specific unit system would break this reusability.

#### 9.2 Abstract expression â€” unit-free form

```buchar
// No `using` scope required â€” works with generic floats.

let laplacian(u: float, h: float) -> float =
    (u[i+1] - 2.*u[i] + u[i-1]) / (h * h);

let weak_residual(u: float, v: float, h: float) -> float =
    laplacian(u, h) * v;

let fem_stiffness(N: expression, B: expression, E: float) -> expression =
    @simplify[ B * E * B ];
```

These declarations compile and are fully usable without any `using SI:` context.
The formal parameters are plain `float` â€” the expression is polymorphic over
whatever physical units the caller eventually provides.

#### 9.3 Dimension-annotated expression (optional)

When a developer knows the intended dimension of an expression result, they can
optionally annotate it with `expression[D]`. The annotation is documentary
metadata â€” it does not enforce a `using` scope, but it participates in
dimension checking when `@eval` is called with dimensioned quantities:

```buchar
// Optional dimension annotation â€” still no `using` required.
let kinetic_energy(m: float, v: float) -> expression[joule] =
    0.5 * m * v * v;
```

The `[joule]` annotation records the intended result dimension so that
`@eval` can verify consistency when the expression is bound to concrete SI
quantities.

#### 9.4 Instantiation with `@eval` inside a `using` scope

When a numerical method is applied to a specific physical problem, it is
instantiated inside a `using` scope via `@eval[bindings]`. This is where
physical dimension checking occurs:

```buchar
uses BaseSI;

// Abstract method defined outside any using scope:
let elastic_strain_energy(B: float, E: float, vol: float) -> float =
    B * E * B * vol;

// Concrete physical application:
using SI:
    dim pascal = newton / meter^2;

    var E_steel: pascal = 210e9;      // Young's modulus
    var B_val:   float  = 0.05;       // shape function derivative (dimensionless)
    var vol:     meter^3 = 1e-6;      // element volume

    // @eval binds float formals to SI quantities and checks dimensions.
    let strain_energy := @eval[B=B_val, E=E_steel, vol=vol] elastic_strain_energy;
    print(strain_energy);   // result has dimension [joule]
.
```

The `@eval` operator (BUCHAR-3) resolves the binding, propagates dimension
vectors through the expression AST, and verifies that the result dimension
matches any declared annotation.

#### 9.5 Summary: the two-tier workflow

```text
ABSTRACT LAYER (anywhere, no using scope):
   let method(params: float) -> expression = symbolic_body;
   @d[x], @simplify, @integrate operate on the AST.

                       â†•  @eval[concrete_bindings]

CONCRETE LAYER (inside using scope):
   using SI:
       var p: newton = ...; var x: meter = ...;
       let result := @eval[p=p, x=x] method;
       // Dimension checking at this call site.
.
```

In BUCHAR-2a the `expression` type is introduced and its AST nodes exist;
full Symbolic VM operators (`@d`, `@simplify`, `@integrate`, `@eval`) are
implemented in BUCHAR-3.

---

### 10. `rules SRC -> DST:` declaration

Top-level. Defines how each base dimension of the **destination** system (DST)
is expressed in terms of the **source** system (SRC).

`SRC` = what you know, what is on the **right-hand side**.
`DST` = where you are going, what is on the **left-hand side**.

```text
rule DST.base_dim = factor * SRC.base_dim
```

Both `SRC` and `DST` must be declared `basedim` systems. Every base dimension
of DST must have exactly one rule (DG-5: strict completeness).

```buchar
rules SI -> CGS:
    rule centimeter = 1/100  * SI.meter;     // 1 CGS.cm   = 0.01  SI.m
    rule gram       = 1/1000 * SI.kilogram;  // 1 CGS.g    = 0.001 SI.kg
    rule second     = SI.second;             // 1 CGS.s    = 1     SI.s
    rule statampere = 1/3e9  * SI.ampere;    // Gaussian CGS
    rule kelvin     = SI.kelvin;
    rule mole       = SI.mole;
    rule candela    = SI.candela;
.
```

The right-hand side of each `rule` is a constant-foldable expression:
numeric literals, `prefix` names, division, multiplication, and qualified
base-dimension references of the form `SYSTEM.dim_name`.

To convert a quantity from SRC to DST, multiply by `1/rule_factor` for each
base dimension (see section 8 for the full algorithm).

---

### 11. Complete worked example

```buchar
uses BaseSI;
uses BaseCGS;
uses RulesSI2CGS;

using SI:
    var body_mass:    kilogram = 70.;
    var sprint_dist:  km       = 0.1;    // 100 m sprint
    var sprint_time:  second   = 9.58;   // world record

    var speed: km_per_h = sprint_dist / sprint_time * 3600;
    // speed = 0.1 km / 9.58 s Ă— 3600 = 37.6 km/h (approx)

    print(body_mass);    // 70. [kilogram]
    print(sprint_dist);  // 0.1 [km]
    print(speed);        // 37.6 [km_per_h]  (approx)

    rebase CGS:
        print(body_mass);   // 70000. [gram]
        print(sprint_dist); // 10000. [centimeter]
    .

    // On exit: back-converted (no modification was made inside, so values are unchanged).
    print(body_mass);   // 70. [kilogram]
.
```

---

### 12. Standard library file structure (planned)

```text
languages/buchar/stdlib/
  BaseSI.bu         â€” basedim SI + full SI unit set + SI prefixes
  BaseCGS.bu        â€” basedim CGS + CGS unit set
  BaseImperial.bu   â€” basedim Imperial + common Imperial units
  RulesSI2CGS.bu    â€” SI â†’ CGS conversion rules
  RulesSI2Imp.bu    â€” SI â†’ Imperial conversion rules
  SIPrefixes.bu     â€” prefix declarations only (auto-included by BaseSI.bu)
```

Users `uses` only the files they need. `uses BaseSI;` is the most common single
import and gives access to all SI units and prefixes without any `using` block.

---

### 13. Relationship to BUCHAR-3 Symbolic VM

The `expression` type is the bridge between BUCHAR-2a and the Symbolic VM:

**BUCHAR-2a establishes:**

- `TypeKind::Expression` in the sem type system.
- `expression` and `expression[D]` declarations compile anywhere (no `using`
  required). Bodies are parsed and stored as AST; lowering is noop.
- `quantity` variables remain restricted to `using` scopes.
- The grammar and type infrastructure needed for Symbolic VM integration.

**BUCHAR-3 delivers:**

- `@d[x]`, `@simplify`, `@integrate`, `@series[...]` â€” Symbolic VM operators
  that traverse and transform the stored expression AST.
- `@eval[bindings]` â€” instantiates an abstract expression with concrete
  (optionally dimensioned) values; enforces dimension consistency at the
  call site when the bindings carry `quantity` types.
- `@text`, `@latex` â€” render expressions as strings for output.

The two-tier design means FEM, FDM, and spectral solvers can be written
entirely in the abstract layer (BUCHAR-3 operators, no `using`) and then
applied to specific physical systems in the concrete layer (`using` scope,
`@eval` for unit verification). Neither layer depends on the other until
`@eval` explicitly connects them.

---

### 14. Open items and future extensions

- **Compound prefix display:** `speed: km_per_h` â€” the unit name for printing
  is the canonical alias. Units whose canonical form is a product/quotient of
  named units (e.g. `NÂ·mÂ˛/kgÂ˛`) benefit from a notation convention. BUCHAR-3
  will introduce `@text` and `@latex` operators for symbolic output.
- **Tensor quantities:** `quantity[D, (3,3)]` multi-dimensional shape support
  is deferred to BUCHAR-5 (requires dynamic arrays).
- **Dimensional constants:** Physical constants (`c`, `h`, `G`) may be defined
  as `let` quantity values in the standard library files.
- **Automatic inverse rules:** If `rules SI -> CGS:` is declared, the compiler
  may optionally auto-generate `rules CGS -> SI:` as the inverse. This avoids
  requiring both directions to be hand-written.
