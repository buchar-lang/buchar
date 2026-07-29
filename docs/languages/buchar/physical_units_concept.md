# BUCHAR Physical Units Concept

This page is the current concept reference for BUCHAR physical dimensions,
units, unit-system scopes, and conversion display. It consolidates the older
physical-units concept notes and reflects the implementation in
`languages/buchar/stdlib/`, BUCHAR semantic hooks, lowering, and the
`tests/buchar/sem/` parity cases.

## Source Files

| Area | Source |
| --- | --- |
| grammar | `languages/buchar/grammar/modules/buchar_declarations.bgsyn`, `languages/buchar/grammar/modules/buchar_dimensions.bgsyn`, `languages/buchar/grammar/modules/buchar_statements.bgsyn` |
| AST | `languages/buchar/ast/buchar_ast.json` |
| semantic contract | `languages/buchar/sem/buchar_sem.json` |
| semantic hooks | `languages/buchar/sem/src/json_hooks.cpp` |
| lowering contract | `languages/buchar/lowering/buchar_lower.json` |
| lowering ops | `languages/buchar/lowering/src/lower_ops.cpp` |
| runtime formatting | `languages/buchar/lowering/src/buchar_runtime.cpp` |
| stdlib modules | `languages/buchar/stdlib/*.bu` |
| tests | locate by source spelling/case name with [Live Repository Inventory](../../references/development/live_repository_inventory.md) |

Generated semantic and lowering outputs are not source files to maintain by
hand. If a rule or lowering mapping changes, update the JSON/source hook or
lowering op, regenerate, submit, and validate dynamic == hardcoded parity.

## Current Model

BUCHAR separates physical concepts into three layers:

| Layer | Keyword | Purpose |
| --- | --- | --- |
| system bases | `basedim` | Declares the ordered base unit names of a physical system |
| abstract dimensions | `dim` | Declares a scale-free quantity type alias for annotations |
| concrete units | `unit` | Declares an input/output unit spelling and scale |

The important current rule is:

```text
Use `dim` names in type annotations.
Use `unit` names in `in`, `.mag[...]`, `.view[...]`, output labels, and
conversion rules.
```

For example, the SI stdlib declares coherent and scaled concrete units:

```buchar
unit newton = kilogram * meter / second^2;
unit kilometer = kilo * meter;
unit electronvolt = 1.602176634e-19 * joule;
```

It then declares abstract dimension names for type annotations:

```buchar
dim length = meter;
dim mass = kilogram;
dim force = newton;
dim energy = joule;
```

So user code should write:

```buchar
import si_units;

using SI:
    var d: length = 3. in kilometer;
    var e: energy = 1. in electronvolt;
    print(d);
    print(e);
.
```

It should not use a concrete `unit` name or raw `basedim` name as the declared
type:

```buchar
basedim SI = meter kilogram second;
unit newton = kilogram * meter / second^2;

using SI:
    var f: newton = 5.;  # error: `newton` is a unit, not a dim annotation
    var m: meter = 5.;   # error: raw basedim names are not annotations
.
```

The tests `t171_unit_name_annotation_error` and
`t172_basedim_name_annotation_error` cover these diagnostics.

## Declarations

### `basedim`

`basedim` names a physical unit system and its ordered base unit names:

```buchar
basedim SI = meter kilogram second ampere kelvin mole candela;
basedim CGS = centimeter gram second;
basedim GaussCGS = centimeter gram second;
basedim AbsFPS = foot pound second;
basedim GravFPS = foot slug second;
```

The listed names are base unit spellings for that system. They are used inside
unit expressions and conversion rules, but current BUCHAR policy does not treat
them as public type-annotation names. Standard-library modules provide
scale-free `dim` aliases such as `length`, `mass`, and `time`.

### `prefix`

`prefix` declares a dimensionless scale factor used by `unit` declarations:

```buchar
prefix kilo = 1e3;
prefix milli = 1e-3;
prefix micro = 1e-6;
```

The `si_prefixes.bu` module declares the supported BIPM SI prefixes. Enumerate
them from that canonical module when exact membership matters.

### `unit`

`unit` declares a concrete unit spelling and its scale relative to the current
system's base units or already-declared units:

```buchar
unit newton = kilogram * meter / second^2;
unit joule = newton * meter;
unit kilometer = kilo * meter;
unit minute = 60 * second;
```

`unit` declarations may use numeric factors and prefixes. They may also use
rational exponents; Gaussian CGS uses this for electromagnetic units:

```buchar
unit statcoulomb = gram^(1/2) * centimeter^(3/2) / second;
```

Concrete unit names are valid in:

* source-unit initializers: `var d: length = 3. in kilometer;`
* dot specifiers: `d.mag[meter]`, `d.view[kilometer]`
* display labels and conversion rules

### `dim`

`dim` declares a scale-free abstract quantity name:

```buchar
dim length = meter;
dim mass = kilogram;
dim energy = joule;
```

Current BUCHAR intentionally uses abstract names for type annotations. This
keeps declaration sites stable across concrete systems:

```buchar
using SI:
    var d: length = 3. in kilometer;
.

using CGS:
    var d: length = 300. in centimeter;
.
```

A `dim` declaration must denote the dimension vector only. If a name introduces
a concrete scale or display spelling, it belongs in a `unit` declaration.

## Quantities and Storage

Within a `using SYSTEM:` block, declarations with physical dimension types are
stored as `f64` magnitudes in that system's base-unit form. The semantic layer
tracks the dimension vector and unit scales; lowering emits ordinary numeric
operations plus the necessary source-unit or display conversion factors.

```buchar
import si_units;

using SI:
    var d: length = 3. in kilometer;  # stored as 3000 base meters
    var m: mass = 500. in gram;       # stored as 0.5 base kilograms
    var t: time = 2. in hour;         # stored as 7200 base seconds
    print(d);
    print(m);
    print(t);
.
```

Dimension checking is semantic. Invalid arithmetic is rejected before BIR or
LLVM emission:

* `length + length` is valid and has type `length`.
* `length + time` is invalid.
* `length * length` has a derived dimension vector.
* Transcendental math builtins such as `sin` require dimensionless arguments.
* `sqrt(quantity)` can produce rational exponents in the result dimension.

## Source Unit Initializers

`in UNIT` is available on current `let` and `var` declarations. It converts the
source literal/expression from the named concrete unit to the declared abstract
dimension's base-unit storage.

```buchar
import si_units;

using SI:
    var dist: length = 5. in kilometer;
    var mass: mass = 250. in gram;
    print(dist);
    print(mass);
.
```

The `UNIT` dimension must be compatible with the declared `dim` type. The
factor recorded in `sem::Context::sourceUnitScales` is consumed during lowering
for both local and global value initializers.

## Dot Specifiers

BUCHAR exposes compile-time dot specifiers for physical quantities:

| Specifier | Result | Meaning |
| --- | --- | --- |
| `.dim` | `string` | Display the quantity dimension vector |
| `.unit` | `string` | Display the current default unit label |
| `.baseunit` | `string` | Display the current base-unit label |
| `.basemag` | `float` | Magnitude in base units |
| `.mag[UNIT]` | `float` | Magnitude converted to a compatible concrete unit |
| `.view[UNIT]` | `string` | Formatted string such as `3 [kilometer]` |

Square brackets are used for unit-bearing specifier arguments:

```buchar
import si_units;

using SI:
    var d: length = 3. in kilometer;
    print(d.basemag);
    print(d.mag[meter]);
    print(d.mag[kilometer]);
    print(d.view[kilometer]);
.
```

The semantic hook validates bracket arguments, unit existence, and dimension
compatibility. Lowering uses precomputed semantic facts and calls BUCHAR string
or quantity-formatting runtime helpers where needed.

## Unit Systems and Conversion Rules

`rules SRC -> DST:` declares how to express each destination base unit in terms
of source base units:

```buchar
rules SI -> CGS:
    rule centimeter = 0.01 * SI.meter;
    rule gram = 0.001 * SI.kilogram;
    rule second = SI.second;
.

rules CGS -> SI:
    rule meter = 100. * CGS.centimeter;
    rule kilogram = 1000. * CGS.gram;
    rule second = CGS.second;
.
```

Read the arrow as: the current source system is known, and the destination
system's base units are being defined in terms of it. Each bridge module in the
stdlib declares both directions where supported.

Current stdlib unit-system modules:

| Module | System | Notes |
| --- | --- | --- |
| `si_prefixes` | n/a | SI prefix declarations |
| `si_units` | `SI` | SI bases, coherent/scaled units, abstract dimension names |
| `cgs_units` | `CGS` | Mechanical centimeter-gram-second system |
| `gaussian_cgs_units` | `GaussCGS` | Gaussian electromagnetic CGS using three mechanical bases |
| `abs_fps_units` | `AbsFPS` | Absolute foot-pound-second system; coherent force is poundal |
| `grav_fps_units` | `GravFPS` | Gravitational FPS; coherent force is pound-force |

Current stdlib bridge modules:

| Module | Direction |
| --- | --- |
| `cgs_si_conv` | `SI <-> CGS` |
| `gaussian_cgs_si_conv` | `SI <-> GaussCGS` |
| `abs_fps_si_conv` | `SI <-> AbsFPS` |
| `grav_fps_si_conv` | `SI <-> GravFPS` |
| `cgs_abs_fps_conv` | `CGS <-> AbsFPS` |
| `cgs_grav_fps_conv` | `CGS <-> GravFPS` |
| `abs_fps_grav_fps_conv` | `AbsFPS <-> GravFPS` |

## `using`, `rebase`, and `show`

`using SYSTEM:` creates the active physical system scope. Physical-quantity
declarations require an active `using` scope.

```buchar
import si_units;

using SI:
    var d: length = 3. in kilometer;
    print(d);
.
```

`rebase DST:` creates a mutable converted-shadow scope. On entry, tracked
quantities are converted from the active source system to the destination
system. Code inside the block sees and may assign the rebased values. On exit,
the updated values are converted back to the outer system.

```buchar
import cgs_si_conv;

using CGS:
    var m: mass = 500.;
    var d: length = 200.;

    rebase SI:
        print(m);
        print(d);
    .

    print(m);
    print(d);
.
```

`show DST:` is display-only. It creates converted shadows for reads and output
formatting, but assignments to physical quantities inside `show` are rejected.
Stored values outside the block are unchanged.

```buchar
import cgs_si_conv;

using CGS:
    var m: mass = 500.;
    var d: length = 200.;

    show SI:
        print(m);
        print(d);
    .

    print(m);
    print(d);
.
```

The semantic layer requires matching conversion rules for `rebase` and `show`.
The lowering layer implements both through BUCHAR Tier C ops; `show` omits the
exit back-conversion and blocks physical-quantity assignment semantically.

## Imports and Module Names

BUCHAR source imports use snake_case module names:

```buchar
import si_units;
import cgs_si_conv;
```

The module declaration inside a stdlib file matches the filename stem:

```buchar
module si_units;
```

Import order can matter when multiple modules declare the same abstract `dim`
names such as `length`, `mass`, and `time`. Bridge modules import their
participating unit-system modules and therefore make both systems' declarations
available. The current tests intentionally rely on the active declarations after
bridge import, for example `cgs_si_conv` followed by `using CGS:`.

## Implemented Validation Surface

Current regression coverage includes:

* custom prefix, unit, and dimension declarations;
* stdlib imports for SI, CGS, Gaussian CGS, AbsFPS, and GravFPS;
* `in` source-unit conversion;
* unit-name and raw-basedim annotation errors;
* missing conversion-rule diagnostics for `rebase` and `show`;
* display-only assignment rejection inside `show`;
* `.dim`, `.unit`, `.baseunit`, `.basemag`, `.mag[...]`, and `.view[...]`;
* direct stdlib bridge conversions among the supported systems;
* dynamic == hardcoded parity through `tests/buchar/harness/run_compile.py`.

## Current Boundaries

The implemented model is intentionally narrower than the long-term language
vision:

* `dim` names are the annotation surface; `unit` names and raw base names are
  deliberately rejected as type annotations.
* Unit-system display and conversion are implemented for the current stdlib
  systems and tested bridge modules, not for arbitrary automatic dimensional
  discovery.
* Symbolic-expression integration with units remains incomplete until the
  Symbolic VM is finished.
* Runtime representation remains `f64` for quantities; dimensional meaning is
  enforced before lowering.
