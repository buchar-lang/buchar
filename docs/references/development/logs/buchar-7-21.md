<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-21 - the physics examples declare their quantities inside `using`

**Commit:** `22ff728a` (2026-10-08)

First of the three phases under DG-1-50-A, which settled that a quantity
variable or constant is declared only inside a `using <system>:` block. This
phase brought the physics examples to that rule while it is still optional, so
`BUCHAR/1-50` can enforce it without breaking the corpus. No compiler change;
every example prints exactly what it printed before.

## What changed

Every quantity binding an example declared outside a `using` block - a
program-level constant, a `def`-body local, annotated or inferred - is now
inside one, or no longer a binding. `def` signatures are unchanged: a `def`
cannot be declared inside `using`, so a dimension-checked signature stays at the
top level.

- **`04_projectile`** - `standard_gravity` moved into the `using SI:` block, the
  only place it is read.
- **`05_orbital_period`** - `gm_sun` moved into `using SI:`, which now opens
  before the "The law" lines that print it; the three `float` result vectors
  are declared above it, so the console order is unchanged.
- **`07_blackbody`** - `sigma`, `h`, `c`, `k_b` and `wien_b` moved into
  `using SI:`. The Stefan-Boltzmann figure, drawn after the block, reads a new
  `float` `sigma_basemag` set inside it. `exitance` no longer binds its
  exponent with `let x :=`; the expression is written in place, the same
  operations in the same order. The header's "A DIMENSIONED CONSTANT IS PASSED
  IN" paragraph no longer quotes the *program-lifetime storage* refusal as a
  limitation: a constant is passed in because it lives in the `using` block,
  where no `def` can be declared.
- **`09_mars_climate_orbiter`** - `navigation.bu`'s four constant functions
  return their literal directly (`return 638.;`); the declared return type gives
  the number its unit. `_periapsis_radius` and `_aim_for` call a new
  `_hyperbola_scale()` (`gm / v_inf^2`) instead of binding `v_inf` and `l`.
  `sm_forces.bu`'s `_desaturation_impulse` returns `_net_thrust() * _on_time()`,
  two new constant functions, instead of binding them. The header illustration
  of the cross-system refusal now declares `from_ground` inside
  `using GravFPS:`; the quoted diagnostic is unchanged, verified on Dev.
- **`01_units_tour`** - the header and its master said a constant annotated
  `quantity[meter/second]` needs no `using` block, "which is how the later
  examples declare their physical constants at the top level". Both now say
  that every quantity, a constant included, is declared inside one.

The masters of `01`, `07` and `09` changed with their sources, and the five
affected pages under `docs/languages/buchar/examples/physics/` were regenerated.

## Findings

- **A `return` inside a body-level `using` block is not seen by the all-paths
  return check**, so `09`'s constant functions could not open `using` and
  return from inside it; they return a bare literal instead. `BUCHAR/1-50` owns
  the fix.
- **`in <unit>` cannot follow `return` outside `using`** (`return 3389.5 in
  kilometer;` is a parse error), so a constant function states its value in the
  base unit of its return type.
- A fresh worktree's first `bucle gen` failed with *unhandled lowering opcode
  'buchar_lower_while'*: the binary predated `BUCHAR/6-3`. Regenerating with the
  newly built Dev `bucle.exe` and rebuilding fixed it, as the policy predicts.

## Validation

- `cmake --build --preset build-llvm-mingw-release-dev` after regenerating all
  three languages: clean.
- `python tests/examples/check_examples.py --build dev --filter physics`: all 9
  passed before the change and after it.
- All 53 tracked files under `examples/buchar/physics/*/results/` - every
  console transcript, solution file and figure - are byte-identical to `HEAD`
  after the run.
- `python tests/docs/render_snippet_docs.py --check` and
  `python tests/docs/validate_agent_docs.py`: OK.
- A scan of the physics sources finds no quantity binding outside `using`; the
  five bindings left at top level hold an `io_status`. The scan is textual, so
  `BUCHAR/1-50`'s enforcement is the final check.
