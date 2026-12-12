<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-24 - every unit system declares `area` and `volume`

**Commit:** `20a70202` (2026-11-22)

**Kind:** fix

None of the five unit-system modules declared a dimension name for area or
volume, or any area or volume unit, so `3. in liter` could not be written
without declaring the unit first. The phase adds both dimensions and their
units to every system. The conversion bridges are unchanged: their rules name
base units only, and every new unit is derived from a base length, so it
crosses between systems through the existing rules. No compiler code changed.

## Units

- **Coherent units.** Each module declares `square_<base length>` and
  `cubic_<base length>` (`square_meter` and `cubic_meter` in SI,
  `square_centimeter` and `cubic_centimeter` in both CGS systems,
  `square_foot` and `cubic_foot` in both FPS systems), and `dim area` and
  `dim volume` name them.
- **SI.** `square_kilometer`, `hectare`, `are`, `square_decimeter`,
  `square_centimeter`, `square_millimeter`, `square_micrometer`, `barn`;
  `cubic_kilometer`, `cubic_decimeter`, `cubic_centimeter`, `cubic_millimeter`,
  and the liter family `liter`, `hectoliter`, `deciliter`, `centiliter`,
  `milliliter`, `microliter`. The scales are written as decimal literals, not
  composed from prefixes, so each is the nearest double to its exact value.
- **CGS.** The metric units, `barn`, and the squares and cubes of `inch` and
  `foot`, which the module already declares as lengths. **Gaussian CGS.** The
  metric units and `barn`.
- **AbsFPS and GravFPS.** `square_inch`, `square_yard`, `acre`, `square_mile`,
  `cubic_inch`, `cubic_yard`, the metric `square_meter`, `hectare`,
  `cubic_meter`, `liter` and `milliliter`, and the US liquid and imperial
  measures. The two gallons differ, so every liquid unit carries its system in
  its name: `us_gallon`, `us_quart`, `us_pint`, `us_fluid_ounce`,
  `imperial_gallon`, `imperial_quart`, `imperial_pint`,
  `imperial_fluid_ounce`. Customary scales are exact ratios (`231.0/1728.0` for
  the US gallon); metric scales follow from the exact 1 ft = 0.3048 m.
- The breadth (area beside volume, all five systems) and the `us_`/`imperial_`
  spelling were the maintainer's choices at the start of the phase.

## Display unit (DG-7-24-A)

A first probe declared `dim volume2 = meter^3` and printed `0.003 [volume2]`,
which looked like a defect. It is the designed rule: a `dim` declared by an
expression is its own display unit, and 51 golden lines across about 40 cases
pin it. `DG-7-24-A`, recorded in `docs/languages/buchar/decisions.md`, keeps
the rule and documents it. That is why each module names `area` and `volume`
by a coherent unit, so a `volume` prints `[cubic_meter]`.

## Documentation

`docs/languages/buchar/reference/units_and_dimensions.md` states the display
rule, names the dimensions every module declares, and lists the new units of
each module.

## Validation

- New compile cases, each passing parity: `t1466_si_area_volume_units`,
  `t1467_cgs_area_volume_units`, `t1468_fps_area_volume_units`,
  `t1469_area_volume_show_across_systems` (`show` and `rebase` through the
  `cgs_si`, `abs_fps_si`, `grav_fps_si` and `cgs_abs_fps` bridges). Every
  recorded value was checked by hand against the unit's definition before the
  golden was accepted.
- Stable built, all three languages regenerated, Dev built, both without a
  warning. On Dev, the complete BUCHAR frontend suite passed parity (210 of
  210) and the complete BUCHAR compile suite passed 1905 of 1906. The one
  failure, `t947_binstream_refuses_damaged`, timed out in one mode under the
  parallel run; run alone it passes parity, and it imports no unit module.
- No existing golden changed. New `area` and `volume` names alter `.dim`,
  `.unit` and `@text[mode=units]` only for a quantity with that vector, and no
  existing case prints one of those for an area or a volume.
