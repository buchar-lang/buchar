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
`3. in liter`. A `dim` declared by an expression whose vector a system already
names displays as that dimension's unit: under `si_units`,
`dim work = newton * meter;` prints `[joule]`. One whose vector nothing names
is its own display unit: in a program with its own `basedim`,
`dim velocity = meter / second;` prints `[velocity]`. A type written as a unit
expression, such as `quantity[newton / meter^2]`, is named by the unit of the
dimension declared first for its vector: it prints `[pascal]` and its `.dim`
is `pressure`, never a later alias such as `anisotropy_constant`. A
quantity with no dimension name prints its base-unit formula, such as
`[meter^3]`, and so does every quantity printed inside `show` or `rebase`.
The formula joins its factors with `*`, as in `[meter*second^-1]`, and
`.unit`, `.baseunit`, `@text[mode=units]` and, when no dimension names the
vector, `.dim` spell it the same way.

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
`force` and `energy`, and the derived dimensions below that its base
dimensions can express.

### Derived dimensions

Each dimension names a coherent unit of its system, and prints in it. The
table gives the SI unit.

| Dimensions | SI unit | Systems |
| --- | --- | --- |
| `velocity`, `acceleration` | `meter_per_second`, `meter_per_second_squared` | all five |
| `momentum`, `angular_momentum`, `torque` | `newton_second`, `joule_second`, `newton_meter` | all five |
| `power`, `frequency`, `pressure` | `watt`, `hertz`, `pascal` | all five |
| `mass_density`, `specific_volume` | `kilogram_per_cubic_meter`, `cubic_meter_per_kilogram` | all five |
| `stiffness`, `surface_tension` | `newton_per_meter` | all five |
| `dynamic_viscosity`, `kinematic_viscosity` | `pascal_second`, `square_meter_per_second` | all five |
| `volumetric_flow_rate`, `mass_flow_rate` | `cubic_meter_per_second`, `kilogram_per_second` | all five |
| `irradiance`, `energy_density` | `watt_per_square_meter`, `joule_per_cubic_meter` | all five |
| `elastic_stiffness`, `elastic_compliance` | `pascal`, `square_meter_per_newton` | all five |
| `heat_capacity`, `entropy`, `specific_heat_capacity`, `thermal_conductivity` | `joule_per_kelvin`, `joule_per_kilogram_kelvin`, `watt_per_meter_kelvin` | SI |
| `molar_mass`, `concentration`, `molar_energy` | `kilogram_per_mole`, `mole_per_cubic_meter`, `joule_per_mole` | SI |
| `luminance`, `curie_constant` | `candela_per_square_meter`, `kelvin` | SI |
| `conductance`, `conductivity`, `resistivity` | `siemens`, `siemens_per_meter`, `ohm_meter` | SI, GaussCGS |
| `charge_density`, `surface_charge_density`, `linear_charge_density`, `current_density` | `coulomb_per_cubic_meter`, `coulomb_per_square_meter`, `coulomb_per_meter`, `ampere_per_square_meter` | SI, GaussCGS |
| `electric_field`, `electric_displacement`, `magnetic_field_strength` | `volt_per_meter`, `coulomb_per_square_meter`, `ampere_per_meter` | SI, GaussCGS |
| `permittivity`, `permeability` | `farad_per_meter`, `henry_per_meter` | SI |
| `electric_dipole_moment`, `magnetic_moment` | `coulomb_meter`, `ampere_square_meter` | SI, GaussCGS |

The dimensions of ferroic materials: order parameters, and the coefficients
of the couplings between strain, stress, electric and magnetic fields,
polarization, magnetization and temperature.

| Dimensions | SI unit | Systems |
| --- | --- | --- |
| `polarization`, `magnetization`, `specific_magnetization`, `toroidal_moment` | `coulomb_per_square_meter`, `ampere_per_meter`, `ampere_square_meter_per_kilogram`, `ampere_cubic_meter` | SI, GaussCGS |
| `piezoelectric_charge_coefficient` (d), `piezoelectric_stress_coefficient` (e) | `coulomb_per_newton`, `coulomb_per_square_meter` | SI, GaussCGS |
| `piezoelectric_voltage_coefficient` (g), `piezoelectric_stiffness_coefficient` (h) | `volt_meter_per_newton`, `volt_per_meter` | SI, GaussCGS |
| `electrostrictive_field_coefficient` (M), `electrostrictive_polarization_coefficient` (Q) | `square_meter_per_square_volt`, `meter4_per_coulomb2` | SI, GaussCGS |
| `piezomagnetic_coefficient`, `magnetostrictive_field_coefficient` | `meter_per_ampere`, `square_meter_per_square_ampere` | SI, GaussCGS |
| `flexoelectric_coefficient`, `flexocoupling_coefficient` | `coulomb_per_meter`, `volt` | SI, GaussCGS |
| `electro_optic_coefficient`, `quadratic_electro_optic_coefficient` | `meter_per_volt`, `square_meter_per_square_volt` | SI, GaussCGS |
| `anisotropy_constant`, `energy_product`, `exchange_stiffness` | `joule_per_cubic_meter`, `joule_per_meter` | SI, GaussCGS |
| `landau_fourth_order_coefficient`, `landau_sixth_order_coefficient` | `joule_meter5_per_coulomb4`, `joule_meter9_per_coulomb6` | SI, GaussCGS |
| `landau_second_order_coefficient` | `joule_meter_per_coulomb2` | SI |
| `magnetoelectric_coefficient` (alpha), `magnetoelectric_voltage_coefficient` (alpha_E) | `second_per_meter`, `volt_per_ampere` | SI |
| `pyroelectric_coefficient`, `electrocaloric_coefficient`, `magnetocaloric_coefficient` | `coulomb_per_square_meter_kelvin`, `kelvin_meter_per_volt`, `kelvin_per_tesla` | SI |

A unit name writes a power above three as a digit: `meter4_per_coulomb2` is
m^4/C^2. A dimensionless quantity has no dimension name: strain, the
saturation magnetostriction, a coupling factor, a susceptibility, a relative
permittivity and the mechanical quality factor are plain numbers. Gaussian
CGS has no name for permittivity, permeability, the magnetoelectric
coefficients or the second-order Landau coefficient, which are dimensionless
there, nor for any dimension that needs a kelvin.

Several dimensions share one vector: `polarization`, `electric_displacement`
and `surface_charge_density` all have SI's C/m^2. A quantity declared with
one of them keeps its name in `.dim` and prints in its unit. A quantity
computed from others reports the dimension declared first for its vector, the
general one: a polarization computed as `d33 * stress` reports
`surface_charge_density`. A base vector follows the same rule: under SI a
sum of two lengths, and a quantity declared as `meter`, report `length`, and
a base unit names its own vector only in a program that declares no
dimension over it. In Gaussian CGS every field, the displacement, the
polarization and the magnetization share one vector, so a computed one
reports `magnetic_flux_density`. There the electric dipole and magnetic
moments share another, so a computed moment reports
`electric_dipole_moment`. The electrostrictive, magnetostrictive and
fourth-order Landau coefficients report `elastic_compliance`.

### `physics.units.si_units`

Derived and named units:

`square_meter`, `cubic_meter`, `newton`, `pascal`, `joule`, `watt`, `coulomb`,
`volt`, `farad`, `ohm`, `henry`, `tesla`, `weber`, `hertz`, `lumen`, `lux`,
`becquerel`, `gray`, `sievert`, `katal`, `meter_per_second`,
`meter_per_second_squared`, `newton_second`, `joule_second`, `newton_meter`,
`kilogram_per_cubic_meter`, `cubic_meter_per_kilogram`, `newton_per_meter`,
`pascal_second`, `square_meter_per_second`, `cubic_meter_per_second`,
`kilogram_per_second`, `joule_per_cubic_meter`, `watt_per_square_meter`,
`square_meter_per_newton`, `joule_per_kelvin`, `joule_per_kilogram_kelvin`,
`watt_per_meter_kelvin`, `kilogram_per_mole`, `mole_per_cubic_meter`,
`joule_per_mole`, `siemens`, `coulomb_per_cubic_meter`,
`coulomb_per_square_meter`, `coulomb_per_meter`, `ampere_per_square_meter`,
`volt_per_meter`, `farad_per_meter`, `henry_per_meter`, `ampere_per_meter`,
`siemens_per_meter`, `ohm_meter`, `coulomb_meter`, `ampere_square_meter`,
`candela_per_square_meter`, `ampere_cubic_meter`, `coulomb_per_newton`,
`meter_per_volt`, `volt_meter_per_newton`, `square_meter_per_square_volt`,
`meter4_per_coulomb2`, `meter_per_ampere`, `square_meter_per_square_ampere`,
`coulomb_per_square_meter_kelvin`, `second_per_meter`, `volt_per_ampere`,
`kelvin_meter_per_volt`, `kelvin_per_tesla`, `joule_per_meter`,
`ampere_square_meter_per_kilogram`, `joule_meter_per_coulomb2`,
`joule_meter5_per_coulomb4`, `joule_meter9_per_coulomb6`, `kilometer`,
`hectometer`, `decameter`, `decimeter`, `centimeter`, `millimeter`,
`micrometer`, `nanometer`, `picometer`, `femtometer`, `angstrom`,
`astronomical_unit`, `light_year`, `parsec`, `light_second`, `light_minute`,
`square_kilometer`, `hectare`, `are`, `square_decimeter`, `square_centimeter`,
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
`milliweber`, `millisievert`, `microsievert`, `milligray`, `microgray`,
`kilometer_per_hour`, `centimeter_per_second`, `millimeter_per_second`,
`mile_per_hour`, `foot_per_second`, `knot`, `standard_gravity`, `gal`,
`gram_per_cubic_centimeter`, `kilogram_per_liter`, `gram_per_liter`,
`pound_per_cubic_foot`, `liter_per_second`, `liter_per_minute`,
`cubic_meter_per_hour`, `us_gallon_per_minute`, `kilogram_per_hour`,
`millipascal_second`, `poise`, `centipoise`, `stokes`, `centistokes`,
`millinewton_per_meter`, `kilowatt_per_square_meter`,
`milliwatt_per_square_centimeter`, `kilojoule_per_kilogram_kelvin`,
`calorie_per_gram_kelvin`, `gram_per_mole`, `mole_per_liter`,
`millimole_per_liter`, `kilojoule_per_mole`, `kilocalorie_per_mole`,
`microsiemens`, `millisiemens`, `volt_per_centimeter`,
`kilovolt_per_centimeter`, `kilovolt_per_millimeter`, `megavolt_per_meter`,
`megavolt_per_centimeter`, `microcoulomb_per_square_centimeter`,
`ampere_per_square_centimeter`, `ampere_per_square_millimeter`,
`siemens_per_centimeter`, `ohm_centimeter`, `kiloampere_per_meter`, `oersted`,
`kilooersted`, `emu_per_cubic_centimeter`, `emu`, `emu_per_gram`,
`bohr_magneton`, `debye`, `picocoulomb_per_newton`, `picometer_per_volt`,
`millivolt_meter_per_newton`, `per_gigapascal`, `per_terapascal`,
`microcoulomb_per_meter`, `nanocoulomb_per_meter`,
`microcoulomb_per_square_meter_kelvin`,
`nanocoulomb_per_square_centimeter_kelvin`, `nanometer_per_ampere`,
`picosecond_per_meter`, `millivolt_per_centimeter_oersted`,
`kelvin_centimeter_per_kilovolt`, `kilojoule_per_cubic_meter`,
`megajoule_per_cubic_meter`, `mega_gauss_oersted`, `picojoule_per_meter`.

### `physics.units.cgs_units`

`square_centimeter`, `cubic_centimeter`, `dyne`, `erg`, `barye`, `poise`,
`stokes`, `centimeter_per_second`, `gal`, `dyne_second`, `erg_second`,
`dyne_centimeter`, `erg_per_second`, `hertz`, `gram_per_cubic_centimeter`,
`cubic_centimeter_per_gram`, `dyne_per_centimeter`,
`cubic_centimeter_per_second`, `gram_per_second`, `erg_per_cubic_centimeter`,
`erg_per_square_centimeter_second`, `square_centimeter_per_dyne`,
`millimeter`, `meter`, `kilometer`, `inch`, `foot`, `yard`, `mile`,
`angstrom`, `micron`, `square_millimeter`, `square_meter`, `hectare`,
`square_kilometer`, `square_inch`, `square_foot`, `barn`, `cubic_millimeter`,
`milliliter`, `liter`, `cubic_meter`, `cubic_inch`, `cubic_foot`, `milligram`,
`kilogram`, `tonne`, `ounce`, `pound`, `millisecond`, `microsecond`,
`nanosecond`, `minute`, `hour`, `day`, `kilodyne`, `newton`, `microerg`,
`millierg`, `joule`, `calorie`, `electronvolt`, `kiloelectronvolt`,
`megaelectronvolt`, `watt`, `kilowatt`, `pascal`, `megapascal`, `gigapascal`,
`bar`, `atmosphere`, `meter_per_second`, `kilometer_per_hour`, `milligal`,
`kilogram_per_cubic_meter`, `liter_per_second`, `centipoise`, `centistokes`.

### `physics.units.gaussian_cgs_units`

`square_centimeter`, `cubic_centimeter`, `dyne`, `erg`, `barye`,
`statcoulomb`, `statampere`, `statvolt`, `statfarad`, `statohm`, `stathenry`,
`statsiemens`, `gauss`, `oersted`, `maxwell`, `poise`, `stokes`,
`centimeter_per_second`, `gal`, `dyne_second`, `erg_second`,
`dyne_centimeter`, `erg_per_second`, `hertz`, `gram_per_cubic_centimeter`,
`cubic_centimeter_per_gram`, `dyne_per_centimeter`,
`cubic_centimeter_per_second`, `gram_per_second`, `erg_per_cubic_centimeter`,
`erg_per_square_centimeter_second`, `square_centimeter_per_dyne`,
`statcoulomb_per_cubic_centimeter`, `statcoulomb_per_square_centimeter`,
`statcoulomb_per_centimeter`, `statampere_per_square_centimeter`,
`statvolt_per_centimeter`, `statsiemens_per_centimeter`, `statohm_centimeter`,
`statcoulomb_centimeter`, `emu`, `emu_centimeter`, `emu_per_cubic_centimeter`,
`emu_per_gram`, `statcoulomb_per_dyne`, `statvolt_centimeter_per_dyne`,
`centimeter_per_statvolt`, `square_centimeter_per_square_statvolt`,
`centimeter4_per_statcoulomb2`, `per_oersted`, `per_square_oersted`,
`erg_per_centimeter`, `gauss_oersted`, `erg_centimeter5_per_statcoulomb4`,
`erg_centimeter9_per_statcoulomb6`, `millimeter`, `meter`, `kilometer`,
`angstrom`, `micron`, `milligram`, `kilogram`, `square_millimeter`,
`square_meter`, `hectare`, `square_kilometer`, `barn`, `cubic_millimeter`,
`milliliter`, `liter`, `cubic_meter`, `millisecond`, `microsecond`,
`nanosecond`, `minute`, `hour`, `joule`, `electronvolt`, `kiloelectronvolt`,
`megaelectronvolt`, `watt`, `kilowatt`, `pascal`, `megapascal`, `gigapascal`,
`bar`, `atmosphere`, `meter_per_second`, `kilometer_per_hour`, `milligal`,
`kilogram_per_cubic_meter`, `liter_per_second`, `centipoise`, `centistokes`,
`kilogauss`, `kilooersted`, `mega_gauss_oersted`, `debye`, `bohr_magneton`.

### `physics.units.abs_fps_units`

`square_foot`, `cubic_foot`, `poundal`, `foot_poundal`, `poundal_per_sq_ft`,
`foot_per_second`, `foot_per_second_squared`, `poundal_second`,
`foot_poundal_second`, `poundal_foot`, `foot_poundal_per_second`, `hertz`,
`pound_per_cubic_foot`, `cubic_foot_per_pound`, `poundal_per_foot`,
`poundal_second_per_square_foot`, `square_foot_per_second`,
`cubic_foot_per_second`, `pound_per_second`, `foot_poundal_per_cubic_foot`,
`foot_poundal_per_square_foot_second`, `square_foot_per_poundal`, `inch`,
`yard`, `mile`, `furlong`, `chain`, `rod`, `fathom`, `nautical_mile`,
`square_inch`, `square_yard`, `acre`, `square_mile`, `square_meter`,
`hectare`, `cubic_inch`, `cubic_yard`, `cubic_meter`, `liter`, `milliliter`,
`us_gallon`, `us_quart`, `us_pint`, `us_fluid_ounce`, `imperial_gallon`,
`imperial_quart`, `imperial_pint`, `imperial_fluid_ounce`, `ounce`, `stone`,
`short_ton`, `long_ton`, `grain`, `dram`, `gram`, `kilogram`, `millisecond`,
`microsecond`, `minute`, `hour`, `day`, `week`, `pound_force`,
`foot_pound_force`, `btu`, `therm`, `horsepower`, `psi`, `mile_per_hour`,
`knot`, `kilometer_per_hour`, `meter_per_second`, `standard_gravity`,
`pound_per_cubic_inch`, `kilogram_per_cubic_meter`, `cubic_foot_per_minute`,
`us_gallon_per_minute`.

### `physics.units.grav_fps_units`

`square_foot`, `cubic_foot`, `pound_force`, `foot_pound`, `psf`,
`foot_per_second`, `foot_per_second_squared`, `pound_force_second`,
`foot_pound_second`, `pound_force_foot`, `foot_pound_per_second`, `hertz`,
`slug_per_cubic_foot`, `cubic_foot_per_slug`, `pound_force_per_foot`,
`pound_force_second_per_square_foot`, `square_foot_per_second`,
`cubic_foot_per_second`, `slug_per_second`, `foot_pound_per_cubic_foot`,
`foot_pound_per_square_foot_second`, `square_foot_per_pound_force`, `inch`,
`yard`, `mile`, `furlong`, `chain`, `rod`, `fathom`, `nautical_mile`,
`square_inch`, `square_yard`, `acre`, `square_mile`, `square_meter`,
`hectare`, `cubic_inch`, `cubic_yard`, `cubic_meter`, `liter`, `milliliter`,
`us_gallon`, `us_quart`, `us_pint`, `us_fluid_ounce`, `imperial_gallon`,
`imperial_quart`, `imperial_pint`, `imperial_fluid_ounce`, `pound_mass`,
`ounce_mass`, `stone`, `short_ton`, `long_ton`, `grain`, `kilogram`, `gram`,
`millisecond`, `microsecond`, `minute`, `hour`, `day`, `week`,
`kilopound_force`, `ton_force`, `poundal`, `btu`, `therm`, `psi`,
`atmosphere`, `torr`, `bar`, `kilopascal`, `horsepower`, `mile_per_hour`,
`knot`, `kilometer_per_hour`, `meter_per_second`, `standard_gravity`,
`pound_per_cubic_foot`, `kilogram_per_cubic_meter`, `cubic_foot_per_minute`,
`us_gallon_per_minute`.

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
