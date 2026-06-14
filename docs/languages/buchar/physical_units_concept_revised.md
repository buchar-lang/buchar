# Physical Units in BUCHAR

BUCHAR provides a compile-time physical dimension system for guarded numerical
physics. The system checks dimensional correctness of assignments and arithmetic
expressions before lowering. After the guarded expression has passed validation,
its numerical part is lowered to ordinary `float` arithmetic for the normal BIR / LLVM
pipeline.

The central design rule is:

```text
Inside `using SYSTEM: ... .`, every guarded physical quantity is stored in the
base-unit normal form of `SYSTEM`.
```

This rule is the main safety guard. It prevents ambiguous numerical states such
as adding grams to kilograms or electronvolts to joules. Prefixes, numerical
unit factors, and non-base input units are accepted at program boundaries, but
they are converted immediately to the active system's base-unit normal form.

---

## 1. Core distinction: dimension vs unit

BUCHAR deliberately separates two concepts that are often mixed in casual
scientific notation:

| Concept | Meaning | Example |
|---|---|---|
| **Dimension** | The physical kind of a quantity, represented by a vector of rational exponents over the base dimensions of a system. | `kilogram * meter^2 / second^2` as the dimension of energy in SI. |
| **Unit** | A concrete scale and spelling used to express a magnitude of a compatible dimension. | `joule`, `electronvolt`, `erg`, `kilowatt_hour`. |

A physical quantity is guarded by its **dimension**, not by the spelling of the
unit used when the quantity was entered.

Example:

```buchar
using SI:
    var energy: joule = 1.0 in electronvolt;
.
```

The source unit is `electronvolt`, but the guarded quantity has the SI energy
dimension and is stored internally in SI base-unit normal form:

```text
energy.value_base = 1.602176634e-19    // kg*m^2/s^2
energy.dimension  = kilogram * meter^2 / second^2
```

The input unit does not survive as the computational storage unit. It is only a
compile-time conversion instruction.

---

## 2. Baseline declaration model

The current flat declaration model is retained, but the semantics of `dim` are
made stricter and a new `unit` declaration is introduced.

```buchar
basedim SI = meter kilogram second ampere kelvin mole candela;

// Dimension declarations: no prefixes, no numeric scale factors.
dim newton = kilogram * meter / second^2;
dim joule  = newton * meter;

// Unit declarations: may include prefixes and numeric scale factors.
unit electronvolt = 1.602176634e-19 * joule;
unit erg          = 1e-7 * joule;
unit nanometer    = nano * meter;

using SI:
    var force:  newton = 10.;
    var energy: joule  = 1.0 in electronvolt;
.
```

The declaration keywords have the following roles:

| Feature | Keyword | Scale factors allowed? | Where |
|---|---|---:|---|
| Declare a base dimension system | `basedim` | no | Top-level or library file |
| Declare a derived dimension alias | `dim` | no | Top-level or library file |
| Declare a concrete unit alias | `unit` | yes | Top-level or library file |
| Declare a dimensionless scaling prefix | `prefix` | n/a | Top-level or library file |
| Define rules between base-unit systems | `rules SRC -> DST:` | yes, in rule factors | Top-level or library file |
| Activate a guarded dimensional context | `using SYSTEM:` | n/a | Statement |
| Set print/view system only | `show SYSTEM:` | n/a | Statement inside `using` |
| Define symbolic expressions | `let name(...) -> T = body` | n/a | Anywhere |

`basedim`, `dim`, `unit`, `prefix`, and `rules` are top-level declarations.
They are normally written in standard library files and imported with `uses`.

`using` and `show` are statements that create scoped contexts.

---

## 3. `basedim` declaration

`basedim` declares the ordered base dimensions of a physical system.

```buchar
basedim SI  = meter kilogram second ampere kelvin mole candela;
basedim CGS = centimeter gram second statampere kelvin mole candela;
```

Each name listed in `basedim` is a base dimension and also the canonical base
unit spelling of that system.

Internally, a dimension is represented by a vector of rational exponents over
the active system's base dimensions:

```text
meter                    -> {meter: 1}
second                   -> {second: 1}
meter / second           -> {meter: 1, second: -1}
kilogram*meter/second^2  -> {kilogram: 1, meter: 1, second: -2}
```

The vector components are rational numbers, not only integers. Integer
exponents cover most classical mechanics, but rational exponents are useful for
some generalized physical and numerical constructs.

---

## 4. `dim` declaration: strict dimension aliases

`dim` declares a derived **dimension alias**. It must be scale-free.

```buchar
dim hertz   = 1 / second;
dim newton  = kilogram * meter / second^2;
dim pascal  = newton / meter^2;
dim joule   = newton * meter;
dim watt    = joule / second;
dim coulomb = ampere * second;
dim volt    = watt / ampere;
```

A `dim` declaration may use:

- base dimensions from `basedim`,
- other `dim` declarations already in scope,
- multiplication,
- division,
- exponentiation by rational or integer exponents,
- parentheses.

A `dim` declaration must not use:

- `prefix` names,
- numeric scale literals,
- arbitrary dimensionless numeric factors,
- non-coherent unit aliases such as `electronvolt`, `angstrom`, `minute`, or
  `atmosphere`.

Therefore the following are invalid as `dim` declarations:

```buchar
// Invalid: `kilo` is a prefix.
dim kilometer = kilo * meter;

// Invalid: numeric scale factor.
dim hour = 3600 * second;

// Invalid: non-coherent scaled unit.
dim electronvolt = 1.602176634e-19 * joule;
```

They must be written as `unit` declarations instead.

---

## 5. `prefix` declaration

`prefix` declares a dimensionless scale factor that can be used inside `unit`
declarations.

```buchar
prefix kilo  = 1e3;
prefix centi = 1e-2;
prefix milli = 1e-3;
prefix micro = 1e-6;
prefix nano  = 1e-9;
```

Prefixes are not dimensions. They are scale factors. Therefore they are banned
from `dim` declarations and allowed in `unit` declarations.

---

## 6. `unit` declaration: concrete input/output units

`unit` declares a concrete unit spelling and its scale relative to a dimension
of the current library system.

It is intentionally similar to `rule` syntax. A `rule` relates the base units of
two systems. A `unit` relates a concrete unit spelling to the base dimensions of
one system.

```buchar
// BaseSI.bu
uses SIPrefixes;

basedim SI = meter kilogram second ampere kelvin mole candela;

dim newton = kilogram * meter / second^2;
dim joule  = newton * meter;
dim pascal = newton / meter^2;

unit kilometer = kilo * meter;
unit centimeter = centi * meter;
unit millimeter = milli * meter;
unit nanometer = nano * meter;

unit gram = milli * kilogram;
unit milligram = milli * gram;
unit tonne = kilo * kilogram;

unit minute = 60 * second;
unit hour   = 3600 * second;
unit day    = 24 * hour;

unit electronvolt = 1.602176634e-19 * joule;
unit erg = 1e-7 * joule;
unit atmosphere = 101325 * pascal;
```

A `unit` declaration may use:

- numeric scale literals,
- `prefix` names,
- base dimensions,
- `dim` declarations,
- other `unit` declarations already in scope,
- multiplication,
- division,
- exponentiation,
- parentheses.

The semantic result of a `unit` declaration is:

```text
UnitInfo {
    dimVec:      DimVector      // compatible physical dimension
    scale:       rational/float // multiplier to active system base-normal form
    name:        string         // source/display spelling
    system:      SystemName     // system in whose library it was declared
}
```

Example:

```buchar
unit electronvolt = 1.602176634e-19 * joule;
```

means:

```text
1 electronvolt = 1.602176634e-19 kg*m^2/s^2 in SI base-normal form
```

---

## 7. Guarded physical quantity declaration

A physical quantity is declared with a dimension specifier and an optional
source unit specifier.

```buchar
var identifier: dimension_specifier = numeric_expression optional_source_unit_specifier;
```

where:

```ebnf
optional_source_unit_specifier ::= "in" unit_specifier | empty
```

Examples:

```buchar
using SI:
    var mass:   kilogram = 5.;
    var length: meter    = 25.0 in nanometer;
    var energy: joule    = 1.0 in electronvolt;
    var force:  newton   = 10.;
.
```

The left-hand side after `:` is a **dimension specifier**. It must resolve to a
base dimension or to a `dim` declaration. It is not a storage unit selection.
It specifies the guarded dimension of the variable.

The optional `in unit_specifier` on the right-hand side specifies the unit in
which the input magnitude is written.

If `in unit_specifier` is absent, the numeric expression is interpreted in the
base-unit normal form corresponding to the declared dimension in the active
system.

Example:

```buchar
using SI:
    var energy: joule = 1.0;
.
```

means:

```text
energy.value_base = 1.0 kg*m^2/s^2
```

whereas:

```buchar
using SI:
    var energy: joule = 1.0 in electronvolt;
.
```

means:

```text
energy.value_base = 1.602176634e-19 kg*m^2/s^2
```

The compiler checks that the source unit is dimension-compatible with the
declared dimension.

---

## 8. Strict storage invariant inside `using SYSTEM:`

`using SYSTEM:` activates a guarded dimensional region.

```buchar
using SI:
    var x: meter = 10.0 in centimeter;
    var m: kilogram = 500.0 in gram;
    var E: joule = 2.5 in electronvolt;
.
```

Internally, the quantities are stored as:

```text
x = 0.10                       // meter
m = 0.50                       // kilogram
E = 4.005441585e-19            // kilogram*meter^2/second^2
```

The stored value is never `10 centimeter`, `500 gram`, or `2.5 electronvolt`.
The source units are compile-time conversion instructions only.

This invariant allows early dimensional validation. Once an expression has
passed the dimension checker, it is lowered to ordinary `float` arithmetic.

Example:

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    var q: coulomb = 1.0 in elementary_charge;
    var V: volt = E / q;
.
```

After dimension validation and unit normalization, the backend receives the
ordinary floating-point computation:

```text
E_base = 1.602176634e-19
q_base = 1.602176634e-19
V_base = E_base / q_base
```

No runtime unit object is needed in optimized numerical code.

---

## 9. The guarded semantic type model

Before lowering, a guarded quantity is represented semantically as:

```text
GuardedQuantity {
    system:          SystemName      // e.g. SI
    dimVec:          DimVector       // rational exponent vector
    declaredDimName: string          // e.g. joule, newton, meter
    valueBaseExpr:   AST             // numeric expression in base-normal form
}
```

After validation, this becomes:

```text
float
```

The dimension data are compile-time metadata. They do not have to survive as a
runtime object unless debugging, reflection, or formatted output requires it.

This replaces the older model in which a quantity could store a runtime value in
its declared unit with a scale attached. BUCHAR now stores only base-normal
numeric values inside a guarded system.

---

## 10. Assignment and arithmetic rules

### 10.1 Assignment

An assignment to a guarded quantity is valid if the right-hand side has the same
dimension as the target.

```buchar
using SI:
    var E: joule = 1.0;
    var W: joule = 2.0 in electronvolt;

    E = W;                         // valid
    E = 3.0 in electronvolt;        // valid
    E = 4.0;                        // valid, interpreted in SI base joule form
.
```

Invalid examples:

```buchar
using SI:
    var E: joule = 1.0;
    var m: kilogram = 1.0;

    E = m;                          // invalid: energy vs mass
    E = 5.0 in meter;               // invalid: length unit assigned to energy
.
```

### 10.2 Addition and subtraction

Addition and subtraction require identical dimensions.

```buchar
using SI:
    var a: meter = 1.0;
    var b: meter = 10.0 in centimeter;
    var c: meter = a + b;            // valid, both are stored as meters
.
```

### 10.3 Multiplication and division

Multiplication and division combine dimension vectors.

```buchar
using SI:
    var m: kilogram = 2.0;
    var v: meter / second = 3.0;
    var E: joule = 0.5 * m * v^2;
.
```

The expression `m * v^2` has dimension:

```text
kilogram * meter^2 / second^2
```

which is compatible with `joule`.

---

## 11. Compiler responsibility split: Symbolic VM vs Dimension/Unit semantic layer

BUCHAR deliberately separates two kinds of compile-time operations:

| Layer | Responsibility | Typical syntax |
|---|---|---|
| **Symbolic VM** | Rewrite mathematical AST structure. | `@simplify`, `@expand`, `@factor`, `@d[x]`, `@int[x]`, `@eval[...]` |
| **Dimension/Unit semantic layer** | Resolve dimensions, units, active systems, normalization, display views, and declassification. | `.unit`, `.dim`, `.baseunit`, `.view[...]`, `.basemag`, `.mag[...]` |

The `@` prefix is reserved for operators that act on the parsed AST before the
ordinary semantic validation pipeline. The Symbolic VM consumes these AST-level
instructions and produces a canonical AST.

Unit and dimension operations require semantic information that is not available
from raw AST shape alone:

```text
active using SYSTEM
resolved basedim/dim/unit/rule declarations
resolved unit tables
resolved dimension vectors
conversion factors to base-unit normal form
preferred display aliases
```

Therefore unit and dimension queries are postfix dot-specifiers resolved during
semantic analysis, not Symbolic VM operators.

The resulting pipeline is:

```text
Parser
  -> Raw AST
  -> Symbolic VM
       @simplify, @expand, @factor, @d[x], @int[x], @eval[...] expansion
  -> Canonical AST
  -> Semantic passes
       name resolution
       basedim/dim/unit/rule resolution
       using SYSTEM scope resolution
       dimension propagation
       unit compatibility checks
       base-unit normalization
       postfix dot-specifier resolution
  -> Guarded quantities lowered to base-normal float expressions
  -> BIR / LLVM lowering
```

This preserves a clean conceptual boundary:

```text
@operator = symbolic AST transformation
.dot      = typed semantic query, formatted view, or explicit declassification
```

---

## 12. Postfix dot-specifiers for dimensions and units

Dot-specifiers are parsed as postfix expression nodes and resolved later by the
Dimension/Unit semantic layer.

General forms:

```buchar
expr.specifier
expr.specifier[arguments]
```

Examples:

```buchar
E.unit
E.dim
E.baseunit
E.view[electronvolt]
E.basemag
E.mag[electronvolt]
(F * x).dim
(F * x).baseunit
```

The parser does not need to know whether `unit`, `dim`, `mag`, or `view` are
valid for the left expression. It only parses postfix syntax. The semantic pass
then checks that the left expression is a guarded physical quantity or a
dimensioned expression.

Dot-specifiers are compile-time semantic operators. They are not mutable runtime
object fields. This must be rejected:

```buchar
E.unit = electronvolt;       // invalid
E.dim = joule;               // invalid
```

---

## 13. String-output and view dot-specifiers

String-output specifiers extract metadata or create printable views. They do not
produce guarded quantities.

### 13.1 `.unit`

Returns the declared dimension alias or preferred coherent unit alias of a
guarded expression.

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    print(E.unit);                 // "joule"
.
```

For a compound expression, `.unit` returns the preferred known coherent alias if
one is registered. If no unique preferred alias exists, the compiler may either
return the base-unit expression or issue a diagnostic depending on the selected
strictness mode.

```buchar
using SI:
    var F: newton = 10.0;
    var x: meter = 2.0;

    print((F * x).unit);            // "joule", if joule is the preferred alias
.
```

`.unit` should not be interpreted as the physical dimension itself. It is a
name/display alias.

### 13.2 `.baseunit`

Returns the base-unit expression of the quantity in the active system.

```buchar
using SI:
    var F: newton = 10.0;
    print(F.baseunit);              // "kilogram*meter/second^2"
.
```

For compound expressions this should always be valid when the expression has a
well-defined dimension:

```buchar
using SI:
    var F: newton = 10.0;
    var x: meter = 2.0;
    print((F * x).baseunit);        // "kilogram*meter^2/second^2"
.
```

### 13.3 `.dim`

Returns a dimension descriptor. This is system-independent in meaning, although
its printed spelling may use the active system's base dimension names or an
abstract display vocabulary such as `Mass`, `Length`, and `Time`.

```buchar
using SI:
    var E: joule = 1.0;
    print(E.dim);                   // "Mass*Length^2/Time^2" or equivalent
.
```

The semantic result is the same dimension vector used by the compiler. The
exact printed spelling is a library/display decision.

Important example:

```buchar
using SI:
    var F: newton = 10.0;
    var x: meter = 2.0;
    print((F * x).dim);             // valid: energy dimension
.
```

This must not fail. The compiler can infer the dimension of `F * x`. What may
fail is `.unit` if no preferred alias is available.

### 13.4 `.view[unit]`

Returns a formatted string representation of the magnitude expressed in the
specified unit.

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    print(E.view[electronvolt]);     // "1.0 [electronvolt]"
    print(E.view[joule]);            // "1.602176634e-19 [joule]"
.
```

`.view[unit]` is intended for safe output. It does not expose the magnitude as a
float and therefore does not silently remove dimensional protection.

`.view[SYSTEM]` may also be allowed for system-level display using the preferred
unit of that system:

```buchar
using SI:
    var mass: kilogram = 5.0;
    print(mass.view[CGS]);           // "5000 [gram]", if SI -> CGS rules exist
.
```

The argument is resolved semantically. If it names a unit, unit-specific display
is used. If it names a system, system-preferred display is used.

---

## 14. Float-output dot-specifiers: controlled declassification

Float-output specifiers intentionally leave the guarded physical-quantity
system. They return plain `float` values.

### 14.1 `.basemag`

Returns the stored base-normal magnitude of a guarded physical expression.

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    let x: float = E.basemag;        // 1.602176634e-19
.
```

The result is an ordinary `float`. It is no longer dimension-checked.

### 14.2 `.mag[unit]`

Returns the magnitude of a guarded physical expression expressed in the
specified unit.

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    let e: float = E.mag[electronvolt];   // 1.0
    let j: float = E.mag[joule];          // 1.602176634e-19
.
```

The result is an ordinary `float`. Therefore this is a controlled
declassification operation:

```text
guarded quantity -> unguarded float
```

The compiler should reject accidental re-entry into guarded arithmetic:

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    var W: joule = E.mag[electronvolt];   // invalid: float is not a quantity
.
```

The user must explicitly attach a unit again:

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    let e: float = E.mag[electronvolt];
    var W: joule = e in electronvolt;      // valid
.
```

The dot form makes the source of declassification visually explicit: the guarded
quantity `E` is queried for an unguarded magnitude.

---

## 15. `show SYSTEM:` display scope

`show SYSTEM:` is a display-only scope. It affects printing and default view
selection, but it does not change stored values and does not create writable
converted shadows.

```buchar
uses BaseSI;
uses BaseCGS;
uses RulesSI2CGS;

using SI:
    var mass: kilogram = 5.0;
    var force: newton = 10.0;

    print(mass);                 // 5.0 [kilogram]
    print(force);                // 10.0 [newton]

    show CGS:
        print(mass);             // 5000.0 [gram]
        print(force);            // 1000000.0 [dyne], if dyne is known
    .

    print(mass);                 // 5.0 [kilogram]
.
```

`show` accepts a system only, not a single unit. This avoids ambiguity.

For a single-unit view, use `.view[unit]`:

```buchar
print(E.view[electronvolt]);
```

Recommended distinction:

| Construct | Effect |
|---|---|
| `show SYSTEM:` | Formatting/output system only. No arithmetic effect. |
| `expr.view[unit]` | Explicit formatted string for one unit. |
| `expr.mag[unit]` | Extract unguarded float magnitude. |
| `using SYSTEM:` | Guarded computational system. |

---

## 16. `rules SRC -> DST:` declaration

`rules` defines transformations between two base-unit systems.

```buchar
rules SI -> CGS:
    rule centimeter = 1/100  * SI.meter;
    rule gram       = 1/1000 * SI.kilogram;
    rule second     = SI.second;
    rule statampere = 1/3e9  * SI.ampere;
    rule kelvin     = SI.kelvin;
    rule mole       = SI.mole;
    rule candela    = SI.candela;
.
```

Semantics:

```text
rule DST.base_unit = factor * SRC.base_unit
```

For example:

```buchar
rule gram = 1/1000 * SI.kilogram;
```

means:

```text
1 CGS gram = 0.001 SI kilogram
```

`rules` are used by `show SYSTEM:`, `.view[SYSTEM]`, explicit conversions, and
future rebasing features. They are not needed for ordinary arithmetic inside one
`using` block, because all guarded values are already stored in that block's
base-unit normal form.

---

## 17. `unit` vs `rule`

`unit` and `rule` are intentionally similar but not identical.

| Construct | Meaning | Scope |
|---|---|---|
| `unit electronvolt = 1.602176634e-19 * joule;` | Defines one concrete unit inside a system/library. | Single system. |
| `rule gram = 1/1000 * SI.kilogram;` | Defines how one destination base unit relates to a source base unit. | Between two systems. |

Informally:

```text
unit = local named magnitude scale
rule = inter-system base-unit bridge
```

Both are compile-time conversion declarations.

---

## 18. Unit library example

```buchar
// BaseSI.bu
uses SIPrefixes;

basedim SI = meter kilogram second ampere kelvin mole candela;

// Strict dimension aliases.
dim hertz   = 1 / second;
dim newton  = kilogram * meter / second^2;
dim pascal  = newton / meter^2;
dim joule   = newton * meter;
dim watt    = joule / second;
dim coulomb = ampere * second;
dim volt    = watt / ampere;
dim ohm     = volt / ampere;
dim farad   = coulomb / volt;

// Concrete units and scales.
unit kilometer  = kilo * meter;
unit centimeter = centi * meter;
unit millimeter = milli * meter;
unit micrometer = micro * meter;
unit nanometer  = nano * meter;

unit gram       = milli * kilogram;
unit milligram  = milli * gram;
unit tonne      = kilo * kilogram;

unit minute = 60 * second;
unit hour   = 3600 * second;
unit day    = 24 * hour;

unit electronvolt = 1.602176634e-19 * joule;
unit kiloelectronvolt = kilo * electronvolt;
unit megaelectronvolt = mega * electronvolt;
unit erg = 1e-7 * joule;
unit atmosphere = 101325 * pascal;
```

A coherent `dim` declaration may optionally auto-register a same-name coherent
`unit` for input/output purposes. This avoids repeating declarations such as:

```buchar
dim joule = newton * meter;
unit joule = newton * meter;
```

The stricter interpretation remains:

```text
`dim joule` is the dimension alias used in guarded declarations.
`unit joule` is the concrete unit spelling used in `in`, `.view[...]`, and `.mag[...]`.
```

---

## 19. User-code example

```buchar
uses BaseSI;
uses BaseCGS;
uses RulesSI2CGS;

using SI:
    var body_mass: kilogram = 70.0;
    var sprint_dist: meter = 100.0;
    var sprint_time: second = 9.58;

    var speed: meter / second = sprint_dist / sprint_time;
    var kinetic_energy: joule = 0.5 * body_mass * speed^2;

    print(speed);                             // base/default SI view
    print(speed.view[kilometer/hour]);        // formatted view
    print(kinetic_energy.view[electronvolt]);

    let speed_raw: float = speed.basemag;
    let energy_eV: float = kinetic_energy.mag[electronvolt];

    print(speed.dim);                         // dimension descriptor
    print(speed.baseunit);                    // "meter/second"
    print(kinetic_energy.unit);               // "joule"

    show CGS:
        print(body_mass);
        print(speed);
        print(kinetic_energy);
    .
.
```

The guarded quantities are always stored internally in SI base-unit normal form.
The display and extraction operations do not change that invariant.

---

## 20. Abstract expressions and the Symbolic VM

The two-tier design is retained.

| Tier | Type | Scope restriction | Purpose |
|---|---|---|---|
| Concrete guarded quantities | dimension-typed values | Must be inside `using SYSTEM:` | Physical simulations and measured quantities. |
| Abstract expressions | `expression` | Unrestricted | Reusable symbolic/numerical methods. |

Abstract expressions are unit-free unless explicitly annotated. They are
instantiated inside a guarded scope using `@eval`.

```buchar
let kinetic_energy(m: float, v: float) -> expression =
    0.5 * m * v^2;

using SI:
    var m: kilogram = 1.0;
    var v: meter / second = 2.0;

    var E: joule = @eval[m=m, v=v] kinetic_energy;
.
```

`@eval` is the borderline operator. It has a symbolic component and a semantic
component:

```text
Symbolic component:
    bind/substitute expression formals and produce a concrete expression AST.

Semantic component:
    check dimensions of bound quantities, validate the result dimension, and
    normalize guarded values to the active base-unit system.
```

Therefore `@eval` may be implemented as cooperation between the Symbolic VM and
the Dimension/Unit semantic layer. The important design rule is that
`.unit`, `.dim`, `.baseunit`, `.view[...]`, `.basemag`, and `.mag[...]` are not
Symbolic VM operators. They are semantic postfix specifiers.

---

## 21. Grammar sketch

The grammar is intentionally context-free. The parser recognizes the syntactic
shape. Name resolution and dimensional validation are semantic passes.

```ebnf
BasedimDecl
    ::= "basedim" Identifier "=" IdentifierList ";"

DimDecl
    ::= "dim" Identifier "=" DimensionExpr ";"

UnitDecl
    ::= "unit" Identifier "=" UnitExpr ";"

PrefixDecl
    ::= "prefix" Identifier "=" NumericLiteral ";"

RulesDecl
    ::= "rules" Identifier "->" Identifier ":" RuleDecl* "."

RuleDecl
    ::= "rule" Identifier "=" RuleExpr ";"

UsingStmt
    ::= "using" Identifier ":" Statement* "."

ShowStmt
    ::= "show" Identifier ":" Statement* "."

QuantityDecl
    ::= "var" Identifier ":" DimensionExpr "=" NumericExpr SourceUnitOpt ";"

SourceUnitOpt
    ::= "in" UnitExpr
     |  empty

AtOperator
    ::= "@" Identifier AtArgs? Expr?

AtArgs
    ::= "[" AtArgList "]"

AtArgList
    ::= AtArg
     |  AtArgList "," AtArg

AtArg
    ::= Identifier
     |  QualifiedIdentifier
     |  Identifier "=" Expr
     |  Expr

PostfixExpr
    ::= PrimaryExpr PostfixSuffix*

PostfixSuffix
    ::= "." Identifier
     |  "." Identifier "[" PostfixArgList? "]"
     |  "." Identifier "(" ExprList? ")"

PostfixArgList
    ::= PostfixArg
     |  PostfixArgList "," PostfixArg

PostfixArg
    ::= Identifier
     |  QualifiedIdentifier
     |  UnitExpr
     |  Expr

DimensionExpr
    ::= DimensionProduct

DimensionProduct
    ::= DimensionPower
     |  DimensionProduct "*" DimensionPower
     |  DimensionProduct "/" DimensionPower

DimensionPower
    ::= DimensionAtom
     |  DimensionAtom "^" RationalOrInteger

DimensionAtom
    ::= Identifier
     |  QualifiedIdentifier
     |  "(" DimensionExpr ")"

UnitExpr
    ::= UnitProduct

UnitProduct
    ::= UnitPower
     |  UnitProduct "*" UnitPower
     |  UnitProduct "/" UnitPower

UnitPower
    ::= UnitAtom
     |  UnitAtom "^" RationalOrInteger

UnitAtom
    ::= Identifier
     |  QualifiedIdentifier
     |  NumericLiteral
     |  "(" UnitExpr ")"

QualifiedIdentifier
    ::= Identifier "." Identifier
```

Important distinction:

```text
DimensionExpr is syntactically scale-free.
UnitExpr may contain numeric literals and prefixes.
```

The parser can accept both with a context-free grammar. The semantic validator
then enforces that `DimensionExpr` does not resolve through prefixes or numeric
scale factors.

Dot-specifiers such as `.unit`, `.dim`, `.baseunit`, `.view[...]`, `.basemag`,
and `.mag[...]` are parsed exactly like other postfix suffixes. Their special
meaning is assigned only during semantic resolution.

---

## 22. Semantic validation passes

Recommended pass structure:

```text
1. Parse pass
   Build AST nodes for declarations, expressions, symbolic @-operators, and
   postfix dot-specifiers.

2. Symbolic VM pass
   Process AST-level @-operators that rewrite mathematical expressions.
   Examples: @simplify, @expand, @factor, @d[x], @int[x], @eval[...] expansion.
   Produce canonical AST where required.

3. Declaration resolution pass
   Resolve basedim, dim, unit, prefix, and rules declarations.

4. Using/show scope resolution pass
   Resolve active guarded computation systems and display-only systems.

5. Dimension-expression validation pass
   Ensure `dim` and quantity LHS dimension specifiers are scale-free.

6. Unit-expression validation pass
   Resolve source units and output units.
   Compute scale to active system base-normal form.

7. Guarded quantity pass
   Convert all initialized values to base-normal form.
   Attach dimVec metadata.

8. Dimensional arithmetic pass
   Propagate dimension vectors through expressions.
   Reject incompatible addition, subtraction, assignment, and function binding.

9. Dot-specifier resolution pass
   Type `.unit`, `.baseunit`, `.dim`, and `.view[...]` as string-like or
   printable-view values.
   Type `.basemag` and `.mag[unit]` as plain `float` values.
   Reject dot-specifiers on non-quantity expressions unless explicitly allowed.

10. Lowering pass
   Erase guarded quantity wrappers after validation.
   Emit ordinary float operations and compile-time conversion constants.
```

---

## 23. Diagnostics

The compiler should explain the safety rule directly.

### 23.1 Prefix used in a dimension declaration

```buchar
dim km = kilo * meter;
```

Suggested diagnostic:

```text
Invalid dimension declaration `km`.
`dim` declarations must be scale-free and may not use prefix `kilo`.
Use a `unit` declaration instead:
    unit kilometer = kilo * meter;
```

### 23.2 Numeric scale used in a dimension declaration

```buchar
dim hour = 3600 * second;
```

Suggested diagnostic:

```text
Invalid dimension declaration `hour`.
`dim` declarations describe dimensions only and may not contain numeric scale factors.
Use:
    unit hour = 3600 * second;
```

### 23.3 Incompatible source unit

```buchar
using SI:
    var E: joule = 5.0 in meter;
.
```

Suggested diagnostic:

```text
Cannot initialize `E: joule` from source unit `meter`.
Expected dimension: kilogram*meter^2/second^2.
Found dimension: meter.
```

### 23.4 Accidental re-entry from `.mag[...]`

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    var W: joule = E.mag[electronvolt];
.
```

Suggested diagnostic:

```text
`E.mag[electronvolt]` returns an unguarded float.
A guarded quantity of dimension `joule` requires an explicit source unit.
Use:
    var W: joule = E.mag[electronvolt] in electronvolt;
```

### 23.5 Misusing `.dim` as a unit alias

If a user expects `.dim` to return `"newton"`, the compiler documentation should
explain the distinction:

```buchar
using SI:
    var F: newton = 10.0;
    print(F.dim);      // dimension descriptor, not necessarily "newton"
    print(F.unit);     // "newton"
.
```

Suggested explanation:

```text
`.dim` returns the physical dimension descriptor.
Use `.unit` for the declared or preferred unit alias.
```

## 24. Standard library file structure

All stdlib `.bu` files follow the snake_case naming convention established in
`docs/languages/buchar/overview/language_overview.md`. File names and their
`module` declarations match exactly.

### Unit system files

Each file is self-contained. It imports at most `si_prefixes` and declares one
`basedim` system together with the units and abstract `dim` names that belong to
that system.

```text
languages/buchar/stdlib/
  si_prefixes.bu          -- SI prefix declarations (quecto … quetta, 24 prefixes)
  si_units.bu             -- basedim SI; coherent derived units; abstract dim names;
                          --   scaled length/mass/time/EM/energy/… unit aliases
  cgs_units.bu            -- basedim CGS = centimeter gram second;
                          --   dyne, erg, poise, stokes, and scaled CGS aliases
  gaussian_cgs_units.bu   -- basedim GaussCGS = centimeter gram second;
                          --   statcoulomb (fractional exponent unit),
                          --   gauss, statvolt, statfarad, oersted, maxwell, …
  abs_fps_units.bu        -- basedim AbsFPS = foot pound second;
                          --   poundal, foot-poundal, inch, yard, mile, ounce, …
  grav_fps_units.bu       -- basedim GravFPS = foot slug second;
                          --   pound-force, foot-pound, inch, yard, mile, …
```

### Conversion bridge files

Bridge files import exactly two unit system files and declare bidirectional
`rules` between the two systems. They have no other content.

```text
languages/buchar/stdlib/
  cgs_si_conv.bu              -- imports si_units + cgs_units; rules SI↔CGS
  gaussian_cgs_si_conv.bu     -- imports si_units + gaussian_cgs_units; rules SI↔GaussCGS
  abs_fps_si_conv.bu          -- imports si_units + abs_fps_units; rules SI↔AbsFPS
  grav_fps_si_conv.bu         -- imports si_units + grav_fps_units; rules SI↔GravFPS
  cgs_abs_fps_conv.bu         -- imports cgs_units + abs_fps_units; rules CGS↔AbsFPS
  cgs_grav_fps_conv.bu        -- imports cgs_units + grav_fps_units; rules CGS↔GravFPS
  abs_fps_grav_fps_conv.bu    -- imports abs_fps_units + grav_fps_units; rules AbsFPS↔GravFPS
```

Users import only what they need:

```buchar
import si_units;
import si_prefixes;   # already transitive via si_units, but explicit is fine
```

For mixed display systems:

```buchar
import cgs_si_conv;   # transitively imports both si_units and cgs_units + rules
```

For direct CGS↔FPS conversion without SI:

```buchar
import cgs_abs_fps_conv;   # imports cgs_units + abs_fps_units + rules CGS↔AbsFPS
```

### Key design properties

- Unit system files have no cross-system dependencies. They may import `si_prefixes`
  for prefix names but not each other.
- Bridge files are the only location where cross-system `rules` are declared.
  Importing a bridge file brings both systems and their rules into scope
  transitively, so the user imports exactly one file to get a working two-system
  environment.
- Gaussian CGS uses `basedim GaussCGS = centimeter gram second;` (three bases,
  identical to mechanical CGS). The statcoulomb and other Gaussian EM units are
  declared with fractional exponents (`gram^(1/2) * centimeter^(3/2) / second`),
  which the `<dim_expr>` grammar and `evalDimResult` already support fully.

---

## 25. Design summary

The revised physical-units contract is:

```text
1. `dimension` and `unit` are distinct concepts.
2. `dim` declares scale-free dimension aliases only.
3. `unit` declares concrete scaled units used for input, output, and conversion.
4. A guarded quantity is declared by a dimension specifier.
5. `in unit` specifies the source unit of the numeric initializer.
6. Inside `using SYSTEM:`, all guarded quantities are stored in SYSTEM base-unit normal form.
7. Dimensional correctness is checked before lowering.
8. Valid guarded arithmetic is lowered to ordinary `float` arithmetic.
9. `@` is reserved for Symbolic VM AST transformations.
10. Unit/dimension queries and declassification are postfix semantic dot-specifiers.
11. `.unit`, `.baseunit`, `.dim`, and `.view[...]` return string-like or printable-view output.
12. `.basemag` and `.mag[unit]` return unguarded `float` values.
13. `show SYSTEM:` affects display only and accepts systems, not individual units.
14. The grammar remains context-free; name resolution and physical validation are semantic passes.
```

This gives BUCHAR a strict, physics-oriented unit safety model without turning
physical quantities into runtime unit objects. Unit safety is enforced at the
front end and middle-end boundary; optimized numerical code remains ordinary
floating-point code suitable for LLVM.

The final architectural decision is:

```text
Symbolic VM handles symbolic AST rewriting.
Dimension/Unit semantic passes handle physical dimensions, units, normalization,
formatted views, and controlled declassification.
```
