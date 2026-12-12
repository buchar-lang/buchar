<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-27 - a provably stable order-4 interface closure in `pde.fdm`

**Commit:** `6a418f70` (2026-11-23)

**Kind:** feature-implementation

**Features:** none

`pde.fdm` gains a summation-by-parts (SBP) layout. Under it, an internal
interface of a wave equation is energy-stable by proof, where the near windows
of BUCHAR/7-26 are stable by measurement. It was requested by pump-probe
(ACOUSTICS/TTM-1, gate DG-TTM-1-E, report
`2026-11-22-pump-probe-fdm-interface-window-unstable`) as its first preference.
No feature catalogue covers `pde.fdm`: the BUCHAR catalogue mirrors the
language guide, which does not teach the module.

## Gates

- DG-7-27-A, resolved (A): diagonal-norm SBP at orders 2 and 4, two regions
  sharing the join node, and the flux imposed weakly.
- DG-7-27-B, resolved (A): a layout record and parallel functions over one
  shared assembler loop.

Both are recorded in `docs/languages/buchar/decisions.md`.

## Change

- `languages/buchar/stdlib/pde/fdm.bu`:
  - The assembly and solve of `fdm_step_system` moved into the private
    `_fdm_assemble_step`. It reads each channel's window from a resolved
    table: first column, point count, and weights up to `fdm_window_span` (6)
    wide. `fdm_step_system` fills that table from its own Lagrange weights,
    copied, so its arithmetic is unchanged.
  - A new section adds the SBP surface:
    - the `fdm_sbp` record;
    - `fdm_sbp_layout`, `fdm_sbp_least` and `fdm_sbp_weight`;
    - `fdm_derivatives_sbp` and `fdm_step_sbp`;
    - the `fdm_sbp_join` recipe, `fdm_sbp_join_mass` and
      `fdm_sbp_wave_energy`.
  - The tables are Strand's D1 and Mattsson and Nordstrom's compatible D2 at
    order 4, with the norm `17/48, 59/48, 43/48, 49/48`, and the classical
    operators at order 2.
  - Under a layout, `fs_slid` is a point's row in its region and is undefined
    at a join. `fs_minus` and `fs_plus` are the one-sided derivative `S` and
    the end row of D2 at each region end.
  - The join node carries the regions' own equations, weighted by their
    norms, with the flux mismatch as a penalty.
  - A grid end is the same row with zero outer weight. An outgoing end is an
    impedance `z / w` in Newmark's damping slot.
- The reference `finite_differences.md`:
  - a new section, *A provable closure: summation by parts*;
  - the *Subdomains* near-window advice points to it;
  - the function tables, the record list and *Limits* cover the new surface.
- `stdlib_module_tree.md` names the layout.

## Measured before the gate

A NumPy check of the operator, outside the repository:

- `H D2 = -M + B S` holds with `M` symmetric positive semidefinite, to
  rounding.
- The glued join row equals a symmetric positive definite stiffness over a
  positive diagonal mass, to 1e-12.
- Across 300 random interfaces, with stiffness and density ratios up to e^6,
  no eigenvalue had an imaginary part.
- A static problem across a 4:1 jump converged at rate 4.00.

Exact fraction arithmetic confirmed `H D1 + D1' H = B`, the symmetry of `M` and
each row's degree of exactness at both orders.

## Tests

- `t1478_fdm_sbp_operator`:
  - which layouts are refused;
  - where each side exists and the weight it carries;
  - each row's exactness;
  - `H D1 + D1' H = B` and the symmetry of `M`, at both orders, through the
    public functions.

  A temporary change of one norm weight (59/48 to 59/47) turned three of the
  identity checks false.
- `t1479_fdm_sbp_static_interface`:
  - `(k u')' = f` across a join where `k` jumps from 1 to 4 converges at rate
    4 at order 4 and 2 at order 2 (3.95 and 3.98; 2.00 and 2.00);
  - the inputs `fdm_step_sbp` refuses.
- `t1480_fdm_sbp_wave_energy`:
  - a Newmark wave across a join where `c` jumps 1:4 and `m` jumps 1:2, with a
    free end and a fixed end, keeps `fdm_sbp_wave_energy` flat to 1e-10 over
    500 steps (2.6e-14 measured);
  - with an outgoing end, the energy never rises and falls below a tenth.

## Defect found

A module-level `let` read inside a loop that branches, then read after the
loop, reads garbage, and compiling it exits 0. It is recorded as BUCHAR/1-101.
The SBP functions copy `fdm_sbp_slots` and `fdm_window_span` into locals to
avoid it, and say so.

## Validation

- The Dev tree was regenerated for all three languages and rebuilt before the
  first Dev build. The Stable tree was rebuilt.
- `buchar compile --filter fdm`, parity with `--deep` on Dev: 27 passed. The
  same 24 pre-existing cases passed after the assembler extraction, before any
  SBP code existed. Parity on Stable: 27 passed.
- `--filter rbe_14`, parity on Dev and Stable: 4 passed each.
- `check_examples.py --filter pde` on Dev: all 11 passed, and no tracked
  result file changed, so the extraction reproduces every config run.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`,
  `decision_routes.py --check` and `git diff --check` pass.
- The complete three-language suite was not run. The change is one stdlib
  module plus documentation, with no compiler source.

## Remaining risk

- **The phase entry's premise was wrong.** It said the boundary weights are
  optimised. At orders 2 and 4 they are unique fractions; optimised weights
  appear at order 6 and above.
- **The proof needs a constant coefficient in each region.** A coefficient
  that varies inside a region, a nonlinear flux, or a first-order term at a
  region-end node still assembles under a layout, but is outside the proof.
  pump-probe's temperature-dependent conductivity is such a case, and so is
  its thermoelastic coupling. A variable-coefficient SBP operator was
  rejected for this phase (DG-7-27-A, option C).
- **The surface is `k`-field only.** There is no one-field `fdm_step`
  counterpart.
- **Example 04 still uses the near windows.** No example demonstrates the
  layout; the three cases are its only callers.
- **BUCHAR/1-101 is open.** Code added to `pde.fdm` that reads a module
  constant after a branching loop can hit it again.
