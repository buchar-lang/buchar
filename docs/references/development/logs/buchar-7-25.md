<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-25 - derived dimensions, everyday units, and the units of ferroics

**Commit:** `5c39e14c` (2026-11-22)

**Kind:** feature-implementation

**Features:** buchar:dimensions-and-units.base-dimensions-and-derived-dimensions

The five unit-system modules named the base dimensions and a few derived ones.
A program had to declare its own velocity, density, permittivity or
piezoelectric coefficient. The phase names the general derived dimensions,
everyday units, and the dimensions and units of ferroic materials science in
every system that can express them. It also fixes how a type written as a unit
expression is named. Specification: `buchar-7-25.spec.md` beside this log.

## Rules

The maintainer approved four rules at the start:
1. Every `dim` names a coherent unit.
2. On a shared vector the general dimension comes first and aliases follow.
3. No dimension is dimensionless.
4. A dimension goes into every system that has its base dimensions.

They also chose CODATA 2018 for `bohr_magneton`, and put the anisotropy
constant, exchange stiffness and energy product in SI and Gaussian CGS only.
Every SI vector was computed by script and every scale factor as a double
before it was written.

## Dimensions and units

- **All five systems.**
  - Dimensions: `velocity`, `acceleration`, `momentum`, `angular_momentum`,
    `mass_density`, `specific_volume`, `stiffness`, `dynamic_viscosity`,
    `kinematic_viscosity`, `volumetric_flow_rate`, `mass_flow_rate`,
    `irradiance` and `elastic_compliance`.
  - Aliases: `torque`, `energy_density`, `elastic_stiffness` and
    `surface_tension`.
  - Gaps filled: CGS, Gaussian and both FPS systems gain `power` and
    `frequency`, and AbsFPS gains `pressure`.
- **SI.** Heat and chemistry (`heat_capacity`, `entropy`,
  `specific_heat_capacity`, `thermal_conductivity`, `molar_mass`,
  `concentration`, `molar_energy`) and photometry (`luminance`). The
  electromagnetic densities, fields and moments, with the new `siemens`. The
  ferroic order parameters and coupling coefficients: piezoelectric d, e, g
  and h; electrostrictive M and Q; piezomagnetic; magnetostrictive;
  flexoelectric and flexocoupling; pyroelectric; magnetoelectric alpha and
  alpha_E; electrocaloric and magnetocaloric; electro-optic; Landau second,
  fourth and sixth order; the anisotropy constant, exchange stiffness, energy
  product, toroidal moment and Curie constant.
- **Gaussian CGS.** The same, except for every dimension that is
  dimensionless there or needs a kelvin. Fields, displacement, polarization
  and magnetization share the vector of `magnetic_flux_density`, and each is
  declared as an alias after it.
- **Everyday units.** Speed, acceleration (`standard_gravity`, `gal`),
  density, flow, viscosity, `horsepower` in FPS, and the units of the
  materials literature: pC/N, pm/V, uC/cm^2, kV/cm, Oe and kOe, emu, emu/g,
  emu/cm^3, MGOe, mV/(cm Oe), the debye and the Bohr magneton.

## Gates

- `DG-7-25-A`: the ferroic block lives in the system modules. A separate module
  cannot write `coulomb / meter^2` once a program also imports Gaussian CGS
  (B0028), and the grammar admits no `unit` inside a `using` block.
- `DG-7-25-B`: a type written as a unit expression took the alphabetically
  first name sharing its vector, so `quantity[1 / second]` printed
  `[becquerel]` and the new aliases would have renamed `pressure`, `force` and
  `voltage`. `dimAliasFor` in `languages/buchar/sem/src/json_hooks.cpp` now
  names such a type by the unit of the dimension declared first for its vector.
  Its `.dim` is that dimension. A `dim` whose right-hand side names a dimension
  displays as that dimension's unit, so `dim work = newton * meter;` prints
  `[joule]`, no longer `[energy]`.
- **Naming by the unit came from the full suite.** It was first written to name
  the type by the dimension. The suite showed that GravFPS's
  `pound_force * second` refused against SI's `newton * second` then read
  `cannot pass 'momentum' where 'momentum' is expected`. Naming by the unit
  gives `'pound_force_second' where 'newton_second'`.

## Moved goldens and example text (audited)

| Case | Was | Now |
| --- | --- | --- |
| `err_b0025_bad` | `'quantity[meter*second^-1]'` | `'meter_per_second'` |
| `rbe_11_dimensions_activity` | `meter second^-1` | `velocity` |
| `rbe_11_quantities`, `rbe_11_quantities_activity` | `[meter*second^-1]` | `[meter_per_second]` |
| `t1161_grav_fps_impulse_for_si` | `'quantity[foot*second^-1*slug]'` and `'quantity[kilogram*meter*second^-1]'` | `'pound_force_second'` and `'newton_second'` |
| `t1162_grav_fps_si_impulse_rebase`, `t1273_compound_in_unit_converts` | the base formula | `[pound_force_second]`, `[newton_second]` |
| `t1274_compound_in_unit_dimension_mismatch` | `'energy'`, `'quantity[kilogram*meter*second^-1]'` | `'joule'`, `'newton_second'` |

No value moved.

The examples `01_units_tour`, `02_dimension_safety`, `03_si_to_cgs`,
`07_blackbody` and `09_mars_climate_orbiter` print the same names. Their
results and the output each quotes in comments were updated. The Mars Climate
Orbiter header and its documentation master quote the new diagnostic.

`07_blackbody` taught "`dim` names a dimension the library does not" by
declaring `dim irradiance = watt / meter^2;`. The library now declares
`irradiance`, so the example drops its declaration and teaches that the
library names the dimension.

## Documentation

- `docs/languages/buchar/reference/units_and_dimensions.md`:
  - the refined display rule;
  - two tables of the derived and ferroic dimensions with their SI units and
    systems;
  - the shared vectors and the Gaussian collisions;
  - each module's unit list, regenerated from the module.
- Both gate records are in `docs/languages/buchar/decisions.md`.
- The catalogue entry above gains `t1471`, `t1472` and `t1473` as evidence.

## Validation

- New compile cases, each passing parity, every value checked by hand:
  - `t1471_si_derived_dimensions`
  - `t1472_si_ferroic_units`
  - `t1473_dimension_alias_first_declared` (DG-7-25-B)
  - `t1474_gaussian_derived_and_ferroic_units`
  - `t1475_cgs_fps_derived_dimensions`
  - `t1476_derived_show_across_systems` (`show` and `rebase` through the
    existing bridges)
- **Builds.** Stable built, all three languages regenerated, and Dev built
  before the first test. Dev and Stable were rebuilt with the final
  `json_hooks.cpp`. No build gave a warning.
- **Suites on Dev.**
  - Complete BUCHAR frontend parity: 210 of 210 passed.
  - Complete BUCHAR compile parity: 1911 of 1913 passed. The two failures,
    `t937_bud_schema_mismatch` and `t938_bud_refuses_damaged`, timed out in one
    mode under the parallel run. Each passes parity when run alone, and
    neither imports a unit module.
  - All 57 examples compiled and ran.
- **Docs.** Rendered again, then checked by `render_snippet_docs.py --check`,
  `validate_agent_docs.py`, `check_license_headers.py`,
  `check_stdlib_provenance.py` and `check_doc_closure.py`.
