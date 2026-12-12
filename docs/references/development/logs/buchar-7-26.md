<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-26 - a stable order-4 window beside an internal interface

**Commit:** `5a9c7e56` (2026-11-22)

**Kind:** fix

**Features:** none

`pde.fdm`'s reference advised that at order 4, the bulk node beside an
interface node should read the fully one-sided window on its own side
(`fs_minus` / `fs_plus`). That window leaves the interface node out. A
downstream project (pump-probe, report
`2026-11-22-pump-probe-fdm-interface-window-unstable` in `buchar-feedback/`)
assembled a Newmark wave equation that way, and a pulse crossing an interface
between identical media went from an energy of 12.4 to 5.8e11 by t = 0.4. The
phase gives that node a window that ends on, or starts at, the interface node.

## Cause, measured

With the interface row eliminated, the semi-discrete problem is `u_tt = A u`.
Newmark with beta = 1/4 conserves energy only while `A`'s spectrum is real and
non-positive. A NumPy sweep of `A` built from the module's own weights gave:

- **The far window** (`[m-5 .. m-1]` for node `m-1`): complex eigenvalues in
  every configuration, with |Im| up to about 1500.
- **The near window** (`[m-4 .. m]`): real and non-positive in every case:
  - equal media on 21 to 201 points, with the interface anywhere;
  - 300 random interfaces with 15 to 159 points and stiffness and density
    ratios up to 400.
- **Order 2**: no bulk window crosses the join, so it is not affected.

This is evidence, not a proof. The provable closure is BUCHAR/7-27.

## Gate

DG-7-26-A, resolved (A), recorded in `docs/languages/buchar/decisions.md`.

## Change

- `languages/buchar/stdlib/pde/fdm.bu`:
  - `fs_minus_near` and `fs_plus_near` are appended to `fdm_side`, after
    `fs_plus`, so existing ordinals stay.
  - `fdm_window_start_sided` places them at offsets `-(width - 2)` and `-1`,
    which are rows W-2 and 1 of the existing weight tables. Like every other
    window, they slide inside the grid at the ends.
  - `fdm_sided_fits` reports where they fit without sliding.
  - The assembler and `fdm_derivatives_system` were already side-generic and
    are unchanged.
- `examples/buchar/pde/04_fdm_internal_interface`:
  - The bulk nodes beside the join now read the near windows, with two more
    derivative passes.
  - Its error stays at the linear solve's level. The baseline's largest `u`
    error moved from 1.473e-13 to 1.114e-13, and the refined run's from
    5.039e-13 to 8.308e-13.
  - All five configs' results were re-recorded by the example checker. HEAD's
    example on the same machine reproduces the old results, so the change
    comes from the window, not the machine.
  - The quoted figures in the trailing comment, `config_005_refined.txt` and
    the page master follow.
- The reference `finite_differences.md`:
  - The *Subdomains* advice names the near windows and explains why the fully
    one-sided window fails there.
  - The side table, the derivative-pass paragraph, the function reference and
    the enum list name the new sides.
  - *Limits* states that the stability is measured, not proven.
  - The stale `1.4e-12` figure became the example's current `1.1e-13`.

## Tests

`t1477_fdm_near_windows` checks:

- where the two near windows sit and fit;
- that each one is exact for a cubic;
- that each reads the interface node and nothing past it;
- a 41-point Newmark wave run across an interface node, which solves every
  step and keeps its energy within 5 %.

The energy's gradient is taken at the mean of two levels. Its drift is 1.8 %
on this grid, and the old windows grow it about sixtyfold by t = 0.25 and fail
a linear solve before the run ends.

## Validation

- `buchar compile`, `--filter fdm`, parity with `--deep` on Dev: 24 passed.
  Parity on Stable: 24 passed. `--filter rbe_14` parity on Dev: 4 passed.
- `check_examples.py --filter pde` on Dev: all 11 passed. Only example 04's
  tracked results changed.
- The reporter's `main.bu` was rebuilt on Dev and reproduces the blow-up.
  Their `main_near.bu`, built against the fixed stdlib with no patched module
  path, matches the energies in their report digit for digit.
- `render_snippet_docs.py --check`, `validate_agent_docs.py` and
  `decision_routes.py --check` pass.
- The Dev tree was regenerated for all three languages and rebuilt. It was
  already current: ninja had nothing to compile.
- The complete three-language suite was not run. The change is a stdlib
  module plus documentation, with no compiler source.

## Remaining risk

- The near window's stability is measured, not proven. A problem outside the
  sweep (a variable coefficient beside the join, a first-order term, a
  nonlinear flux) has no guarantee. BUCHAR/7-27 holds the summation-by-parts
  closure.
- `fs_minus` / `fs_plus` at the bulk node beside the join are not refused.
  A caller following the old advice still assembles the unstable operator, and
  only the documentation says otherwise.
