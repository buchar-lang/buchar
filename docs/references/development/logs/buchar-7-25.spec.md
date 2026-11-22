<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-25 - derived dimensions, everyday units, and the units of ferroics

Specification of the phase, kept beside its log `buchar-7-25.md`.

**Kind:** feature-implementation

**Status: closed, both gates resolved** (`DG-7-25-A`, `DG-7-25-B`, recorded in
`docs/languages/buchar/decisions.md`).

The five unit-system modules named the base dimensions and a few derived ones.
A program that wanted a velocity, a density, a permittivity or a piezoelectric
coefficient had to declare the dimension and its unit itself. The phase names
the general derived dimensions, everyday units, and the dimensions and units
of ferroic materials science, in every system that can express them. Every SI
vector was computed by script, and every scale factor was computed as a
double, before it was written.

## Rules (approved by the maintainer, 2026-11-22)

1. Every `dim` names a coherent unit, never an expression, so it displays as
   that unit (DG-7-24-A).
2. Where several dimensions share one vector, the general one is declared
   first and the others follow as aliases. A computed quantity reports the
   first; a declared one keeps its own name.
3. No dimensionless `dim`: one takes over `.dim` and `.unit` of every
   dimensionless quantity in the program (probed on Dev).
4. A dimension goes into every system that has its base dimensions.

The maintainer also chose CODATA 2018 for `bohr_magneton`, to match
`atomic_mass_unit`; the anisotropy constant, exchange stiffness and energy
product in SI and Gaussian CGS only; and the Gaussian collisions kept and
documented.

## Gates

- `DG-7-25-A`: the ferroic block lives in the five system modules. An opt-in
  module cannot spell `coulomb / meter^2` once a program also imports Gaussian
  CGS (B0028), and the grammar admits no `unit` inside a `using` block.
- `DG-7-25-B`: a unit expression such as `quantity[newton / meter^2]` is named
  by the unit of the first-declared dimension of its vector, not by the
  alphabetically first name, so an alias never renames its general dimension
  and two systems' momenta stay apart in a diagnostic; a `dim` whose
  right-hand side names a dimension displays as that dimension's unit. Change in
  `languages/buchar/sem/src/json_hooks.cpp` (`dimAliasFor`,
  `hook_buchar_declare_dim`).

## General dimensions

| Group | Dimensions | Systems |
| --- | --- | --- |
| Kinematics, mechanics | `velocity`, `acceleration`, `momentum`, `angular_momentum`, `mass_density`, `specific_volume`, `stiffness`, `dynamic_viscosity`, `kinematic_viscosity`, `volumetric_flow_rate`, `mass_flow_rate`, `irradiance`, `elastic_compliance`; aliases `torque`, `energy_density`, `elastic_stiffness`, `surface_tension` | all five; CGS, Gaussian, AbsFPS and GravFPS also gain the missing `power` and `frequency`, and AbsFPS `pressure` |
| Heat, chemistry | `heat_capacity`, `specific_heat_capacity`, `thermal_conductivity`, `molar_mass`, `concentration`, `molar_energy`; aliases `entropy`, `curie_constant` | SI |
| Electromagnetism | `conductance`, `charge_density`, `surface_charge_density`, `linear_charge_density`, `current_density`, `electric_field`, `permittivity`, `permeability`, `magnetic_field_strength`, `conductivity`, `resistivity`, `electric_dipole_moment`, `magnetic_moment`; alias `electric_displacement` | SI; Gaussian CGS without the two dimensionless ones |
| Photometry | alias `luminance` | SI |

## Ferroics

Primary ferroics: ferroelectric (`polarization`), ferromagnetic
(`magnetization`, `magnetic_moment`, `specific_magnetization`), ferroelastic
(`elastic_stiffness`, `elastic_compliance`; strain is dimensionless) and
ferrotoroidic (`toroidal_moment`). Secondary ferroics and couplings:
piezoelectric `d`, `e`, `g`, `h`; electrostrictive `M` and `Q`; piezomagnetic;
magnetostrictive (quadratic field coefficient); magnetoelectric `alpha` and
`alpha_E`; flexoelectric and flexocoupling; pyroelectric; electrocaloric and
magnetocaloric; the electro-optic coefficients; the second-, fourth- and
sixth-order Landau coefficients; the anisotropy constant, exchange stiffness
and energy product.

Shared SI vectors, each declared after its general dimension:

| Alias | General dimension |
| --- | --- |
| `polarization`, `electric_displacement`, `piezoelectric_stress_coefficient` | `surface_charge_density` |
| `magnetization` | `magnetic_field_strength` |
| `flexoelectric_coefficient` | `linear_charge_density` |
| `flexocoupling_coefficient` | `voltage` |
| `piezoelectric_stiffness_coefficient` | `electric_field` |
| `magnetoelectric_voltage_coefficient` | `resistance` |
| `electro_optic_coefficient` | `piezoelectric_charge_coefficient` |
| `quadratic_electro_optic_coefficient` | `electrostrictive_field_coefficient` |
| `elastic_stiffness`, `energy_density`, `anisotropy_constant`, `energy_product` | `pressure` |
| `exchange_stiffness` | `force` |

Plain numbers (rule 3): strain, saturation magnetostriction, coupling factors,
susceptibilities, relative permittivity and permeability, the mechanical
quality factor, tunability. In Gaussian CGS also permittivity, permeability,
both magnetoelectric coefficients and the second-order Landau coefficient.

Gaussian CGS has the vector of `magnetic_flux_density` for every field, for
the displacement, the polarization, the magnetization and a surface charge
density. It has the vector of `elastic_compliance` for the electrostrictive,
magnetostrictive and fourth-order Landau coefficients, and the vector of
`piezoelectric_charge_coefficient` for `g`, the piezomagnetic coefficient and
the electro-optic coefficient. Its conductance, conductivity and resistivity
have the vectors of velocity, frequency and time. Each is an alias there.

## Everyday units

- Speed and acceleration: `kilometer_per_hour`, `knot`, `mile_per_hour`,
  `foot_per_second`, `standard_gravity`, `gal`; density, flow and viscosity:
  `gram_per_cubic_centimeter`, `pound_per_cubic_foot`, `liter_per_minute`,
  `us_gallon_per_minute`, `centipoise`, `centistokes`; heat and chemistry;
  `horsepower` in both FPS systems.
- Materials literature: `picocoulomb_per_newton`, `picometer_per_volt`,
  `microcoulomb_per_square_centimeter`, `kilovolt_per_centimeter`,
  `per_terapascal`, `oersted` (1000/(4 pi) A/m), `kilooersted`, `emu`,
  `emu_per_gram`, `emu_per_cubic_centimeter`, `mega_gauss_oersted`,
  `millivolt_per_centimeter_oersted`, `debye`, `bohr_magneton` (CODATA 2018).

## Validation

New compile cases `t1471` to `t1476`, every value checked by hand. Complete
BUCHAR compile and frontend parity on Dev, because a semantic hook changed. Every
golden the phase moves is audited before it is accepted.
