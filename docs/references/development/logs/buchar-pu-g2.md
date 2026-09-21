<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/PU-G2 — stdlib naming convention + multi-system unit library

**Commit:** (pending)

**Changes:**

- `docs/languages/buchar/overview/language_overview.md` — New "Naming Conventions" section: snake_case for all identifiers and stdlib file names; uppercase acronym exception for dim-system names (`SI`, `CGS`, `AbsFPS`, `GravFPS`); table of identifier kinds and examples; file-name pattern table for unit-system and bridge files.

- `docs/languages/buchar/physical_units_concept.md` — Physical-units concept documentation updated to reflect the actual implemented stdlib structure and naming (replaced the stale `SIPrefixes.bu`/`BaseSI.bu`/`BaseCGS.bu` plan with the real snake_case file manifest including Gaussian CGS and both FPS variants, plus bridge-file design rationale).

- `languages/buchar/stdlib/SIPrefixes.bu` → `si_prefixes.bu` — Renamed; `module` declaration updated to `si_prefixes`.

- `languages/buchar/stdlib/SIUnits.bu` → `si_units.bu` — Renamed; `module` declaration updated to `si_units`; internal `import SIPrefixes` updated to `import si_prefixes`.

- `tests/buchar/sem/t58_import_basesi/main.bu`, `t159_stdlib_prefix_import/main.bu`, `t160_stdlib_unit_import/main.bu`, `t161_stdlib_unit_chains/main.bu`, `t162_stdlib_unit_pressure/main.bu`, `t163_stdlib_unit_in_specifier/main.bu` — Import statements updated to `import si_units;` / `import si_prefixes;`.

- `languages/buchar/stdlib/cgs_units.bu` — New file. `basedim CGS = centimeter gram second;` with dyne, erg, barye, poise, stokes as coherent derived units; abstract dim names (length, mass, time, force, energy, pressure, dynamic_viscosity, kinematic_viscosity); scaled length/mass/time/force/energy aliases.

- `languages/buchar/stdlib/gaussian_cgs_units.bu` — New file. `basedim GaussCGS = centimeter gram second;` (3-base, not 4). statcoulomb declared with fractional exponents (`gram^(1/2) * centimeter^(3/2) / second`), exploiting the already-implemented `<dim_expr>` rational exponent grammar. Full Gaussian EM unit chain: statampere, statvolt, statfarad, statohm, stathenry, statsiemens, gauss, oersted, maxwell. Abstract dim names for all Gaussian quantities.

- `languages/buchar/stdlib/abs_fps_units.bu` — New file. `basedim AbsFPS = foot pound second;` (absolute FPS; pound = pound-mass, coherent force = poundal). Full length/mass/time/force/energy aliases including pound-force and BTU for cross-reference.

- `languages/buchar/stdlib/grav_fps_units.bu` — New file. `basedim GravFPS = foot slug second;` (gravitational FPS; coherent force = pound-force). Full length/mass/time/force/energy/pressure aliases; psi declared after inch to respect dependency order.

- `languages/buchar/stdlib/cgs_si_conv.bu` — New bridge file. `rules SI -> CGS` and `rules CGS -> SI`.

- `languages/buchar/stdlib/gaussian_cgs_si_conv.bu` — New bridge file. `rules SI -> GaussCGS` and `rules GaussCGS -> SI`. statcoulomb factor = 3.33564095e-10 (= 10/c in SI units). Ampere reverse factor = 2.99792458e9 (= c/10).

- `languages/buchar/stdlib/abs_fps_si_conv.bu` — New bridge file. `rules SI -> AbsFPS` and `rules AbsFPS -> SI`. Exact NIST conversion constants (1 foot = 0.3048 m, 1 pound = 0.45359237 kg).

- `languages/buchar/stdlib/grav_fps_si_conv.bu` — New bridge file. `rules SI -> GravFPS` and `rules GravFPS -> SI`. 1 slug = 14.5939029372 kg (derived from g_n = 9.80665 m/s² and the foot/pound exact values).

- `languages/buchar/stdlib/cgs_abs_fps_conv.bu` — New bridge file. Direct `rules CGS -> AbsFPS` and `rules AbsFPS -> CGS` without SI dependency. 1 foot = 30.48 cm, 1 pound = 453.59237 g (both exact).

- `languages/buchar/stdlib/cgs_grav_fps_conv.bu` — New bridge file. Direct `rules CGS -> GravFPS` and `rules GravFPS -> CGS`. 1 slug = 14593.9029372 g.

- `languages/buchar/stdlib/abs_fps_grav_fps_conv.bu` — New bridge file. Direct `rules AbsFPS -> GravFPS` and `rules GravFPS -> AbsFPS`. 1 slug = 32.17404855643 lb (= g_n in ft/s² units).

**Validated:** Dev and stable release presets built clean; `python tests/harness/python/run_sem.py` reported OK (150/150 cases, dynamic == hardcoded) after both builds.

**Remaining risk:** New stdlib files are present but no tests exercise them yet. Import resolution, fractional-exponent unit declarations, and cross-system bridge rules should be exercised by new test cases before considering these files production-validated.

---
