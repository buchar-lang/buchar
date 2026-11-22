<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Units and dimensions

BUCHAR checks physical dimensions while compiling. A quantity stores a numeric
magnitude and a dimension; a unit supplies a scale and a spelling for input or
display. See the [language guide](../overview/buchar_ai_guide.md#dimensions-and-units)
for the exact forms of `basedim`, `dim`, `unit`, `prefix`, `using`, `rules`,
`rebase`, and `show`.

## Working model

- `basedim` names a coherent system and its independent base units.
- `dim` names a scale-free dimension expression.
- `unit` names a scaled unit expression.
- `prefix` names a numeric unit scale.
- `using SYSTEM:` gives declarations and literals a coherent system, and its
  unit and dimension names: inside `using SI:`, `kilogram` and `mass` are SI's
  even when another imported system declares them too.
- `rules A -> B:` supplies base-unit conversion rules between systems.
- `show SYSTEM:` changes presentation inside a scope without changing stored
  values.
- `rebase SYSTEM:` converts the quantities produced inside its scope to that
  system.

A quantity literal writes `value in unit`. Addition and comparison require the
same dimension. Multiplication, division, and powers derive a new dimension.
Transcendental functions require a dimensionless argument; `sqrt` halves
dimension exponents, and `atan2(y, x)` requires matching dimensions because
their ratio must cancel.

Quantity metadata exposes `.dim`, `.unit`, `.baseunit`, `.basemag`,
`.mag[unit]`, and `.view[unit]`. The language guide demonstrates each result.

A quantity declared with a dimension name prints in that dimension's display
unit. A `dim` whose right-hand side is a single unit name displays as that
unit: SI's `dim volume = cubic_meter;` prints `0.003 [cubic_meter]` for
`3. in liter`. A `dim` declared by an expression is its own display unit:
after `dim velocity = meter / second;`, a `velocity` prints `[velocity]`. A
quantity with no dimension name prints its base-unit formula, such as
`[meter^3]`, and so does every quantity printed inside `show` or `rebase`.

## Unit-system modules

Import the module that owns the system you want to use.

| System | Import | Coherent base |
| --- | --- | --- |
| `SI` | `physics.units.si_units` | meter, kilogram, second, ampere, kelvin, mole, candela |
| `CGS` | `physics.units.cgs_units` | centimeter, gram, second |
| `GaussCGS` | `physics.units.gaussian_cgs_units` | centimeter, gram, second with Gaussian electromagnetic units |
| `AbsFPS` | `physics.units.abs_fps_units` | foot, pound, second |
| `GravFPS` | `physics.units.grav_fps_units` | foot, slug, second |

Every module names the dimensions `length`, `mass`, `time`, `area`, `volume`,
`force` and `energy`, and the derived dimensions its system defines.

### `physics.units.si_units`

Derived and named units:

`square_meter`, `cubic_meter`, `newton`, `pascal`, `joule`, `watt`, `coulomb`,
`volt`, `farad`, `ohm`, `henry`, `tesla`, `weber`, `hertz`, `lumen`, `lux`,
`becquerel`, `gray`, `sievert`, `katal`, `kilometer`, `hectometer`,
`decameter`, `decimeter`, `centimeter`, `millimeter`, `micrometer`,
`nanometer`, `picometer`, `femtometer`, `angstrom`, `astronomical_unit`,
`light_year`, `parsec`, `light_second`, `light_minute`, `square_kilometer`,
`hectare`, `are`, `square_decimeter`, `square_centimeter`,
`square_millimeter`, `square_micrometer`, `barn`, `cubic_kilometer`,
`cubic_decimeter`, `cubic_centimeter`, `cubic_millimeter`, `liter`,
`hectoliter`, `deciliter`, `centiliter`, `milliliter`, `microliter`, `gram`,
`milligram`, `microgram`, `nanogram`, `picogram`, `tonne`, `kilotonne`,
`megatonne`, `gigatonne`, `atomic_mass_unit`, `millisecond`, `microsecond`,
`nanosecond`, `picosecond`, `femtosecond`, `attosecond`, `minute`, `hour`,
`day`, `week`, `year`, `nanonewton`, `micronewton`, `millinewton`,
`kilonewton`, `meganewton`, `giganewton`, `dyne`, `millipascal`,
`hectopascal`, `kilopascal`, `megapascal`, `gigapascal`, `bar`, `millibar`,
`decibar`, `kilobar`, `atmosphere`, `torr`, `millijoule`, `kilojoule`,
`megajoule`, `gigajoule`, `terajoule`, `petajoule`, `erg`, `calorie`,
`kilocalorie`, `kilowatt_hour`, `megawatt_hour`, `gigawatt_hour`,
`electronvolt`, `kiloelectronvolt`, `megaelectronvolt`, `gigaelectronvolt`,
`teraelectronvolt`, `petaelectronvolt`, `nanowatt`, `microwatt`, `milliwatt`,
`kilowatt`, `megawatt`, `gigawatt`, `terawatt`, `petawatt`, `horsepower`,
`kilohertz`, `megahertz`, `gigahertz`, `terahertz`, `picocoulomb`,
`nanocoulomb`, `microcoulomb`, `millicoulomb`, `elementary_charge`,
`ampere_hour`, `milliampere_hour`, `microvolt`, `millivolt`, `kilovolt`,
`megavolt`, `picofarad`, `nanofarad`, `microfarad`, `millifarad`, `milliohm`,
`kilohm`, `megaohm`, `gigaohm`, `picohenry`, `nanohenry`, `microhenry`,
`millihenry`, `nanotesla`, `microtesla`, `millitesla`, `gauss`, `microweber`,
`milliweber`, `millisievert`, `microsievert`, `milligray`, `microgray`.

### `physics.units.cgs_units`

`square_centimeter`, `cubic_centimeter`, `dyne`, `erg`, `barye`, `poise`,
`stokes`, `millimeter`, `meter`, `kilometer`, `inch`, `foot`, `yard`, `mile`,
`angstrom`, `micron`, `square_millimeter`, `square_meter`, `hectare`,
`square_kilometer`, `square_inch`, `square_foot`, `barn`, `cubic_millimeter`,
`milliliter`, `liter`, `cubic_meter`, `cubic_inch`, `cubic_foot`, `milligram`,
`kilogram`, `tonne`, `ounce`, `pound`, `millisecond`, `microsecond`,
`nanosecond`, `minute`, `hour`, `day`, `kilodyne`, `newton`, `microerg`,
`millierg`, `joule`, `calorie`, `electronvolt`, `kiloelectronvolt`,
`megaelectronvolt`.

### `physics.units.gaussian_cgs_units`

`square_centimeter`, `cubic_centimeter`, `dyne`, `erg`, `barye`,
`statcoulomb`, `statampere`, `statvolt`, `statfarad`, `statohm`, `stathenry`,
`statsiemens`, `gauss`, `oersted`, `maxwell`, `millimeter`, `meter`,
`kilometer`, `angstrom`, `micron`, `milligram`, `kilogram`,
`square_millimeter`, `square_meter`, `hectare`, `square_kilometer`, `barn`,
`cubic_millimeter`, `milliliter`, `liter`, `cubic_meter`, `millisecond`,
`microsecond`, `nanosecond`, `minute`, `hour`, `joule`, `electronvolt`,
`kiloelectronvolt`, `megaelectronvolt`.

### `physics.units.abs_fps_units`

`square_foot`, `cubic_foot`, `poundal`, `foot_poundal`, `poundal_per_sq_ft`,
`inch`, `yard`, `mile`, `furlong`, `chain`, `rod`, `fathom`, `nautical_mile`,
`square_inch`, `square_yard`, `acre`, `square_mile`, `square_meter`,
`hectare`, `cubic_inch`, `cubic_yard`, `cubic_meter`, `liter`, `milliliter`,
`us_gallon`, `us_quart`, `us_pint`, `us_fluid_ounce`, `imperial_gallon`,
`imperial_quart`, `imperial_pint`, `imperial_fluid_ounce`, `ounce`, `stone`,
`short_ton`, `long_ton`, `grain`, `dram`, `gram`, `kilogram`, `millisecond`,
`microsecond`, `minute`, `hour`, `day`, `week`, `pound_force`,
`foot_pound_force`, `btu`, `therm`.

### `physics.units.grav_fps_units`

`square_foot`, `cubic_foot`, `pound_force`, `foot_pound`, `psf`, `inch`,
`yard`, `mile`, `furlong`, `chain`, `rod`, `fathom`, `nautical_mile`,
`square_inch`, `square_yard`, `acre`, `square_mile`, `square_meter`,
`hectare`, `cubic_inch`, `cubic_yard`, `cubic_meter`, `liter`, `milliliter`,
`us_gallon`, `us_quart`, `us_pint`, `us_fluid_ounce`, `imperial_gallon`,
`imperial_quart`, `imperial_pint`, `imperial_fluid_ounce`, `pound_mass`,
`ounce_mass`, `stone`, `short_ton`, `long_ton`, `grain`, `kilogram`, `gram`,
`millisecond`, `microsecond`, `minute`, `hour`, `day`, `week`,
`kilopound_force`, `ton_force`, `poundal`, `btu`, `therm`, `psi`,
`atmosphere`, `torr`, `bar`, `kilopascal`.

## SI prefixes

Import `physics.units.si_prefixes` for all 24 named SI prefixes:

| Large | Small |
| --- | --- |
| `quetta`, `ronna`, `yotta`, `zetta`, `exa`, `peta` | `deci`, `centi`, `milli`, `micro`, `nano`, `pico` |
| `tera`, `giga`, `mega`, `kilo`, `hecto`, `deca` | `femto`, `atto`, `zepto`, `yocto`, `ronto`, `quecto` |

The unit-system modules already define their commonly used prefixed units. A
prefix name is imported separately when a program needs to form another unit.

## Conversion bridges

A bridge module imports both endpoint systems and defines rules in both
directions.

| Import | Directions |
| --- | --- |
| `physics.units.conv.cgs_si_conv` | SI ↔ CGS |
| `physics.units.conv.gaussian_cgs_si_conv` | SI ↔ Gaussian CGS |
| `physics.units.conv.abs_fps_si_conv` | SI ↔ Absolute FPS |
| `physics.units.conv.grav_fps_si_conv` | SI ↔ Gravitational FPS |
| `physics.units.conv.cgs_abs_fps_conv` | CGS ↔ Absolute FPS |
| `physics.units.conv.cgs_grav_fps_conv` | CGS ↔ Gravitational FPS |
| `physics.units.conv.abs_fps_grav_fps_conv` | Absolute FPS ↔ Gravitational FPS |

Import a bridge before using `show` or `rebase` across those systems. When more
than one route could connect two systems, BUCHAR selects a directly imported
rule set; it does not silently invent a chain through unrelated systems.

## Choosing `show` or `rebase`

Use `show` when storage and arithmetic should stay in the original system and
only the displayed unit vocabulary changes. Use `rebase` when values produced
inside the scope should leave it based in the target system. A declaration's
dimension remains the same in either case; the operation changes scale and
presentation, not physical meaning.

## Common refusals

- Adding or comparing different dimensions is rejected at the operator.
- A `dim` cannot contain a numeric scale or prefix; use `unit` for a scaled
  alias.
- `in unit` requires a unit compatible with the declared dimension, simple or
  compound.
- Outside a `using` block, such as in a `def` signature, a name that two
  imported systems declare differently is refused; a name they declare alike,
  such as `minute`, is accepted.
- Transcendental functions reject dimensioned inputs except where the language
  guide names a dimension rule such as `sqrt` or `atan2`.
- Conversion between systems requires an imported bridge containing that
  direction.
