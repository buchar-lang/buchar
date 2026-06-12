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
    var W: energy = 1.0 in electronvolt;
.
```

The source unit is `electronvolt`, but the guarded quantity has the SI energy
dimension and is stored internally in SI base-unit normal form:

```text
W.value_base = 1.602176634e-19    // kg*m^2/s^2
W.dimension  = energy
W.base_unit  = kilogram * meter^2 / second^2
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
dim force = kilogram * meter / second^2;
dim energy  = newton * meter;

// Unit declarations: may include prefixes and numeric scale factors.
unit newton = kilogram * meter / second^2;
unit joule  = newton * meter;
unit electronvolt = 1.602176634e-19 * joule;
unit erg          = 1e-7 * joule;
unit nanometer    = nano * meter;

using SI:
    var F: force = 10.;
    var E: energy  = 1.0 in electronvolt;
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
dim frequency = 1 / second;
dim force     = kilogram * meter / second^2;
dim pressure  = force / meter^2;
dim energy    = force * meter;
dim power     = energy / second;
dim charge    = ampere * second;
dim voltage   = power / ampere;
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

dim force    = kilogram * meter / second^2;
dim energy   = force * meter;
dim pressure = force / meter^2;

unit newton  = kilogram * meter / second^2;
unit joule   = newton * meter;
unit pascal  = newton / meter^2;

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
    var m: kilogram = 5.;
    var l: meter    = 25.0 in nanometer;
    var E: energy   = 1.0 in electronvolt;
    var F: force    = 10.;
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
    var W: energy = 1.0;
.
```

means:

```text
W.value_base = 1.0 kg*m^2/s^2
```

whereas:

```buchar
using SI:
    var W: energy = 1.0 in electronvolt;
.
```

means:

```text
W.value_base = 1.602176634e-19 kg*m^2/s^2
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
    var E: energy = 2.5 in electronvolt;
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
    var E: energy = 1.0 in electronvolt;
    var q: charge = 1.0 in elementary_charge;
    var V: voltage = E / q;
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
    var E: energy = 1.0;
    var W: energy = 2.0 in electronvolt;

    E = W;                         // valid
    E = 3.0 in electronvolt;        // valid
    E = 4.0;                        // valid, interpreted in SI base joule form
.
```

Invalid examples:

```buchar
using SI:
    var E: energy = 1.0;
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

Multiplication and division combine base-dimension vectors.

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

## 11. `@`-operators for unit and dimension operations

The `@` character identifies operators that operate on the parsed AST. These
operators are parsed as ordinary AST nodes and are processed by the Symbolic VM
between the front-end parser and the semantic validation/lowering stages.

General form:

```buchar
@operator
@operator expression
@operator[arguments] expression
```

The grammar-level form is:

```ebnf
AtOperator ::= "@" Identifier AtArgs? Expr?
AtArgs     ::= "[" AtArgList "]"
```

The Symbolic VM consumes or rewrites the `@`-operator nodes. The output of the
Symbolic VM is a canonical AST that no longer contains symbolic manipulation
operators that must be resolved before ordinary semantic validation.

Dimension/unit `@`-operators are divided into two classes:

1. string-output operators,
2. float-output operators.

---

## 12. String-output `@`-operators

String-output operators extract compile-time metadata or printable views. They
return plain string-like values and do not produce guarded physical quantities.

### 12.1 `@dim <expr>`

It applies only to sole physical quantities and returns a dimension descriptor, which was set during declaration using `let` or `var`.

```buchar
basedim SI = meter kilogram second ampere kelvin mole candela;

dim newton    = kilogram * meter / second^2;
dim joule     = force * meter;
dim pascal    = force / meter^2;

unit newton    = kilogram * meter / second^2;
unit joule     = force * meter;
unit pascal    = force / meter^2;

using SI:
    var F: newton = 10.0;
    var x: meter = 2.0;
    var E: joule = 1.0;
    print(@dim F);                  // Returns "newton"
    print(@dim x);                  // Returns "meter"
    print(@dim E);                  // Returns "joule"

    print(@dim (F * x));            // Fails and fire an error 
.
```

### 12.2 `@baseunit <expr>`

Returns the base-unit expression of the quantity in the active system.

```buchar
basedim SI = meter kilogram second ampere kelvin mole candela;

dim newton    = kilogram * meter / second^2;
dim joule     = force * meter;
dim pascal    = force / meter^2;

unit newton    = kilogram * meter / second^2;
unit joule     = force * meter;
unit pascal    = force / meter^2;

using SI:
    var F: newton = 10.0;
    var x: meter = 2.0;
    var E: joule = 1.0;
    print(@baseunit F);                  // Returns "kilogram*meter/second^2"
    print(@baseunit x);                  // Returns "meter"
    print(@baseunit E);                  // Returns "kilogram*meter^2/second^2"

    print(@baseunit (F * x));            // Returns "kilogram*meter^2/second^2"
.
```

The exact spelling is a library/display decision. The semantic result is the
same dimension vector used by the compiler.

### 12.3 `@view[unit] <expr>`

Returns a formatted string representation of the magnitude expressed in the
specified unit.

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    print(@view[electronvolt] E);     // "1.0 [electronvolt]"
    print(@view[joule] E);            // "1.602176634e-19 [joule]"

    print(@view[newton] E);           // Fails due to inconsistent dimensions. 
.
```

`@view[unit]` is intended for safe string output. It does not expose the magnitude as a
float and therefore does not silently remove dimensional protection.


---

## 13. Float-output `@`-operators

Float-output operators intentionally leave the guarded physical-quantity system.
They return plain `float` values.

### 13.1 `@basemag <expr>`

Returns the stored base-normal magnitude of a guarded physical expression.

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    let x: float = @basemag E;        // 1.602176634e-19
.
```

The result is an ordinary `float`. It is no longer dimension-checked.

### 13.2 `@mag[unit] <expr>`

Returns the magnitude of a guarded physical expression expressed in the
specified unit.

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    let E_eV: float = @mag[electronvolt] E;   // 1.0
    let E_J: float = @mag[joule] E;          // 1.602176634e-19

    let x: float = @mag[meter] E;          // Fails due to inconsistent dimensions. 
.
```

The result is an ordinary `float`. Therefore this is a controlled declassification
operation:

```text
guarded quantity -> unguarded float
```

The compiler should reject accidental re-entry into guarded arithmetic:

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    var W: joule = @mag[electronvolt] E;   // invalid: float is not a quantity
.
```

The user must explicitly attach a unit again:

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    let E_eV: float = @mag[electronvolt] E;
    var W: joule = e in electronvolt;      // valid
.
```

---

## 14. `show SYSTEM:` display scope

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

For a single-unit view, use `@view[unit]`:

```buchar
print(@view[electronvolt] E);
```

Recommended distinction:

| Construct | Effect |
|---|---|
| `show SYSTEM:` | Formatting/output system only. No arithmetic effect. |
| `@view[unit] expr` | Explicit formatted string for one unit. |
| `@mag[unit] expr` | Extract unguarded float magnitude. |
| `using SYSTEM:` | Guarded computational system. |

---

## 15. `rules SRC -> DST:` declaration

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

`rules` are used by `show SYSTEM:`, explicit conversions, and future rebasing
features. They are not needed for ordinary arithmetic inside one `using` block,
because all guarded values are already stored in that block's base-unit normal
form.

---

## 16. `unit` vs `rule`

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

## 17. Unit library example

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

---

## 18. User-code example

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

    print(speed);                         // base/default SI view
    print(@view[kilometer/hour] speed);    // formatted view
    print(@view[electronvolt] kinetic_energy);

    let speed_raw: float = @basemag speed;
    let energy_eV: float = @mag[electronvolt] kinetic_energy;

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

## 19. Abstract expressions and the Symbolic VM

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

The `@eval` operator belongs to the same family of AST-level operators as
`@simplify`, `@expand`, `@factor`, `@mag`, `@unit`, and `@view`. It is parsed as
an AST node, processed by the Symbolic VM, and its result enters the ordinary
semantic validation pipeline.

---

## 20. Grammar sketch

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
     |  UnitExpr
     |  Identifier "=" Expr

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

---

## 21. Semantic validation passes

Recommended pass structure:

```text
1. Parse pass
   Build AST nodes for declarations, expressions, and @-operators.

2. Symbolic VM pass
   Process AST-level @-operators that rewrite expressions.
   Produce canonical AST where required.

3. Declaration resolution pass
   Resolve basedim, dim, unit, prefix, and rules declarations.

4. Dimension-expression validation pass
   Ensure `dim` and quantity LHS dimension specifiers are scale-free.

5. Unit-expression validation pass
   Resolve source units and output units.
   Compute scale to active system base-normal form.

6. Guarded quantity pass
   Convert all initialized values to base-normal form.
   Attach dimVec metadata.

7. Dimensional arithmetic pass
   Propagate dimension vectors through expressions.
   Reject incompatible addition, subtraction, assignment, and function binding.

8. Declassification pass
   Type `@basemag` and `@mag[unit]` results as plain `float`.
   Type `@unit`, `@baseunit`, `@dim`, and `@view[unit]` as string-like values.

9. Lowering pass
   Erase guarded quantity wrappers after validation.
   Emit ordinary float operations and compile-time conversion constants.
```

---

## 22. Diagnostics

The compiler should explain the safety rule directly.

### 22.1 Prefix used in a dimension declaration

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

### 22.2 Numeric scale used in a dimension declaration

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

### 22.3 Incompatible source unit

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

### 22.4 Accidental re-entry from `@mag`

```buchar
using SI:
    var E: joule = 1.0 in electronvolt;
    var W: joule = @mag[electronvolt] E;
.
```

Suggested diagnostic:

```text
`@mag[electronvolt] E` returns an unguarded float.
A guarded quantity of dimension `joule` requires an explicit source unit.
Use:
    var W: joule = @mag[electronvolt] E in electronvolt;
```

---

## 23. Standard library file structure

Planned structure:

```text
languages/buchar/stdlib/
  SIPrefixes.bu       -- SI prefix declarations
  BaseSI.bu           -- basedim SI + SI dimension aliases + SI units
  BaseCGS.bu          -- basedim CGS + CGS dimension aliases + CGS units
  BaseImperial.bu     -- Imperial base dimensions and units
  ParticleUnits.bu    -- eV, keV, MeV, GeV, elementary_charge, atomic units
  RulesSI2CGS.bu      -- SI -> CGS base-unit rules
  RulesSI2Imp.bu      -- SI -> Imperial base-unit rules
```

Users import only what they need:

```buchar
uses BaseSI;
uses ParticleUnits;
```

For mixed display systems:

```buchar
uses BaseSI;
uses BaseCGS;
uses RulesSI2CGS;
```

---

## 24. Design summary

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
9. `@unit`, `@baseunit`, `@dim`, and `@view[unit]` return string-like output.
10. `@basemag` and `@mag[unit]` return unguarded `float` values.
11. `show SYSTEM:` affects display only and accepts systems, not individual units.
12. The grammar remains context-free; name resolution and physical validation are semantic passes.
```

This gives BUCHAR a strict, physics-oriented unit safety model without turning
physical quantities into runtime unit objects. Unit safety is enforced at the
front end and middle-end boundary; optimized numerical code remains ordinary
floating-point code suitable for LLVM.
