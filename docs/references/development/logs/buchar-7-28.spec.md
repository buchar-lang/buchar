<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-28 - `pde.fve`: a one-dimensional finite-volume-element solver in the standard library

Specification for one open phase. Queue entry: `docs/todo.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

Recorded 2026-11-26. Unscheduled, requested by the maintainer.

## Origin

The module was written and verified in the downstream project pump-probe
(phase ACOUSTICS/DAW-1, where it carries the heat equations of a
two-temperature model on a graded mesh). That project's maintainer, the
maintainer of this repository, decided its method, scope and placement in the
project's gates DG-DAW-1-C and DG-DAW-1-E (2026-11-25), and asked for it to move
here. The request is the feedback report
`2026-11-26-pump-probe-stdlib-pde-fve-transfer`. Its `repro/` holds the module
as transferred, 841 lines, SHA-256
`374f5ee54416123485c8c2a499eea6c16d906b77dba76c22d04005b7391c1c5b`, and three
verification programs. Two of them reproduce their `expected.txt` byte for byte
on 0.1.202 (`ce9f53780b`) with the module copied to
`languages/buchar/stdlib/pde/fve.bu` unchanged. The third needs the project's
own material module.

## Scope, as decided downstream (not reopened)

- **Method.** The vertex-centred finite volume element method, also called the
  box method, in one dimension:
  - piecewise-linear trial functions on a nonuniform mesh;
  - one dual control volume per node, from element midpoint to element
    midpoint;
  - nodes on material interfaces;
  - a field may be absent from chosen elements, which is a zero-flux edge that
    needs no row of its own.
- **Problems.** `k` coupled fields in conservative form,
  `d/dt e_a(u, x) = d/dx(K_a(u, x) du_a/dx) + S_a(u, x, t)`. Each end takes a
  prescribed flux, a Robin condition or a Dirichlet value. The steady state is
  also solved.
- **Time.** BDF1 and BDF2 at a fixed or a variable step. The local error is
  estimated from divided differences. The step ratio is capped at 2, inside
  the zero-stability limit of variable-step BDF2.
- **Solve.** Newton's method with a direct block-tridiagonal (block Thomas)
  solve: `k` by `k` blocks, partial pivoting inside a block.
- **Caller's model.** As in `pde.fdm`, because no function value crosses a
  module boundary, the caller writes `expr`s. The recipes `fve_model_element`
  and `fve_model_node` give their partial derivatives; the caller fills
  per-element and per-node tables.
- **Helpers.** A mesh graded toward chosen points, the trial function at a
  point, and the content (heat) of a field.
- **Names.** The `fve_` prefix, with `1d` in the names of the types that carry
  a mesh's shape, so that a 2D surface can sit beside them later.

Out of scope: 2D, a Krylov solve, and a function-valued model.

## Revisions owed to this repository's rules

These follow from the *Style Contract* and the precedent of `pde.fdm`. None
needs a gate.

1. **Provenance.** The header replaces the downstream project's history with
   the `# Derivation:` record that `check_stdlib_provenance.py` requires.
2. **Layout.** Lines are at most 80 columns. Compound conditions are
   parenthesised and a report is named `report`, as in `pde.fdm`.
3. **Enumerations.** The two end kinds become an enum with a type-derived
   value prefix. They are currently two `int` module constants.
4. **Writers.** Every `fve_set_*` writer returns `false` on a shape or range
   mismatch and writes nothing, as `pde.fdm`'s five writers do. Today two of
   them check shapes only and three return nothing.
5. **Checked entry points.** `fve_newton` refuses input whose shapes disagree
   with the mesh, answering `ns_invalid_input` instead of indexing out of
   range. `fve_accept` is not checked: its `false` already means "rejected,
   retry", so a refusal there would loop a caller. `fve_history_start` and
   `fve_accept` lose the `mesh` parameter they never read.
6. **The accept protocol stays.** `fve_accept` takes the densities of the
   accepted state from the caller's model, so the caller refills the model at
   the final Newton iterate before accepting. This is the contract of
   `fdm_advance(ref h, u, snew)`, which takes the space side evaluated at the
   accepted `u` from the caller for the same reason. The module cannot
   evaluate the caller's `expr`s, so no design removes the refill. It is
   documented where the loop is shown.

## Decision gates

Route of A to C: `docs/languages/buchar/decisions.md`. All four were resolved
with the maintainer on 2026-11-26, each as recommended.

### DG-7-28-A - the Newton step's report and its convergence test (resolved: A)

As transferred, `fve_report` carries `converged`, `singular`, `update` and
`residual` (both maximum norms). `fve_newton` decides `converged` from the
update alone, against `fve_control`'s `atol + rtol |u|`.

- **(A) The `pde.fdm` shape.**
  - `fve_report` carries `status: numerical_status`, `step_max` and
    `residual_max`: `ns_success`, `ns_breakdown` for a block that cannot be
    factored, and `ns_invalid_input` for a shape mismatch.
  - `fve_control` gains `max_residual`, which is off at 0.
  - `fve_newton_converged(report, ctl)` asks the step test and, when
    `max_residual` is armed, the residual test as well, as
    `fdm_step_converged` does.
  - The module imports `math.sparse` for the enum, as `pde.fdm` does.

  Trade-off: one convention across both `pde` modules, and the style
  contract's rule that a status, not a flag, says how a solver ended. It costs
  a caller one more call per iteration and an import.
- **(B)** As (A), but `converged` stays a report field, computed with the same
  tests. Fewer calls, but the report decides on the caller's behalf, where
  `pde.fdm` separates the two.
- **(C)** The transferred booleans, with a residual test added. This is the
  smallest change, but the module then departs from the style contract.

Recommendation: (A).

### DG-7-28-B - how a caller asks for the steady state (resolved: B)

As transferred, a steady solve passes `fve_bdf_steady()` to `fve_newton`
together with a history it must build but that is never read.

- **(A)** Keep that.
- **(B)** Add `fve_newton_steady(mesh, m, ref u, ref w, ctl)`. It forwards to
  the same assembler with the steady weights, as `fdm_step` forwards to
  `fdm_step_system`. The steady weights become private. One assembler is kept,
  and the steady caller drops a dummy history.

Recommendation: (B).

### DG-7-28-C - the stale-model hazard of `fve_accept` (resolved: A)

The downstream report asks whether a caller who forgets the final refill
should be protected.

- **(A)** No guard, documented. This matches `fdm_advance` (revision 6). The
  test `fve_two_temperature` shows the contract holds energy to rounding when
  it is kept.
- **(B)** A stamp. `fve_newton` takes `ref m` and marks the model stale once it
  moves `u`; `fve_clear` clears the stamp; `fve_accept` refuses a stale model.
  The mistake is then caught, but `fve_accept`'s `false` already means "step
  rejected, retry", so the refusal needs a third outcome. That is more API
  than the hazard is worth.

Recommendation: (A).

### DG-7-28-D - where the reference page goes in the AI bundles (resolved: A)

Route: `docs/decisions/documentation.md` (governing path
`tests/docs/render_html_docs.py`, whose `bundle_pages` decides the split).

Every shipped page that is neither an example nor a benchmark nor an error
page joins `for-ai/buchar_ai_reference.md`, the language file that
`check_rendered_image.py` caps at 500,000 bytes (DG-WEB-9-B as amended by
DOCS/WEB-12). The last integration render was 495,765 bytes. This phase's
reference page (18 KB) and guide section (3 KB) take it to 517,851, and the
image check fails.

- **(A) The new reference page moves to the anthology**,
  `buchar_ai_anthology.md`, after the example pages, the placement
  DG-WEB-15-B gave the error pages. The language file keeps the guide section,
  which names the module's whole loop. This is the smallest change.
- **(B) Both PDE references move to the anthology**, `finite_differences.md`
  (57 KB) and the new page, beside the PDE examples they describe. The
  language file drops to about 442 KB and regains headroom for the next
  phases. The cost: an agent that copies only the language file loses the
  `pde.fdm` reference it has today.
- **(C) The budget rises to 550 KB.** DG-WEB-15-B declined this for the error
  pages (its B2).
- **(D) The page ships to the image and the website, but to neither bundle.**
  An agent then has the guide section only.

Recommendation: (A).

## Found during the phase

Two defects of the transferred step controller, both in `fve_step_for`'s
stretch of up to a quarter to land on a stop time:

- the stretch could make a step 2.5 times the last, past the module's own cap
  of 2 and the zero-stability limit `1 + sqrt(2)` of variable-step BDF2;
- right after a rejection it stretched the shortened retry back to the
  rejected step, which was rejected again for ever. Example 12's fine config
  met it at an output time: 2,962 identical rejections.

The stretch is now refused past `grow` times the last step and when
`s.last_error` is above 1. `t1495` pins both.

## Deliverables

- `languages/buchar/stdlib/pde/fve.bu`: the module, revised.
- Compile cases (numbers assigned by the maintainer):
  - the graded mesh and the trial function;
  - steady nonlinear conduction (from `fve_steady`);
  - two materials in contact against the closed form, with space, time and
    controller orders (from `fve_contact`);
  - the two-temperature model with energy conservation and equilibrium (from
    `fve_two_temperature`, its constants written in place);
  - input refusals and the report's statuses.

  Values at rounding level are printed as comparisons, never as digits.
- Documentation:
  - a reference page `docs/languages/buchar/reference/finite_volume_elements.md`;
  - the module in `stdlib_module_tree.md`, the language readme and the install
    set;
  - a pointer from `finite_differences.md`;
  - an AI-guide section with its catalogue entry.
- Examples `examples/buchar/pde/12_*` and `13_*`, each with its config set,
  recorded results and an example page, shipped to the install image and the
  web export.

## Validation

- The new cases, and `--filter fdm` and `--filter fve`, under `parity --deep`
  on Dev and Stable.
- `check_examples.py --filter pde` on Dev.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`,
  `check_stdlib_provenance.py`, `check_license_headers.py`, and
  `decision_routes.py --check`.
- The image baseline and the shipped-docs closure, for the new pages.
