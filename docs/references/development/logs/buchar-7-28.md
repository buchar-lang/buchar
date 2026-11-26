<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/7-28 - `pde.fve`: a one-dimensional finite-volume-element solver in the standard library

**Commit:** `da85e38c` (2026-11-26)

**Kind:** feature-implementation

**Features:** buchar:finite-volume-elements

The standard library gains `pde.fve`. It is a vertex-centred finite volume
element (box) solver for `k` coupled diffusion fields in conservative form, on
a nonuniform 1D mesh, with:
- fields confined to chosen elements;
- prescribed-flux, Robin or Dirichlet ends;
- BDF1/BDF2 at a fixed or a controlled step;
- Newton with a direct block-tridiagonal solve.

It was written and verified in the downstream project pump-probe
(ACOUSTICS/DAW-1, that project's gates DG-DAW-1-C and DG-DAW-1-E). It came here
through the report `2026-11-26-pump-probe-stdlib-pde-fve-transfer`, whose
`repro/` holds the module as transferred: 841 lines, SHA-256 `374f5ee5...`. The
specification is `buchar-7-28.spec.md` beside this log.

## Gates

All four were resolved with the maintainer on 2026-11-26, each as recommended.

- DG-7-28-A, (A): the report carries a `numerical_status`, and
  `fve_newton_converged(report, ctl)` is a separate predicate with an optional
  residual test, as in `pde.fdm`.
- DG-7-28-B, (B): a steady solve calls `fve_newton_steady`.
- DG-7-28-C, (A): `fve_accept` reads the caller's refilled model, unguarded,
  as `fdm_advance` reads the caller's space side.
- DG-7-28-D, (A): the reference page joins the AI anthology, not the language
  file.

A to C are recorded in `docs/languages/buchar/decisions.md`, D in
`docs/decisions/documentation.md`.

## Change

- `languages/buchar/stdlib/pde/fve.bu` (new; 1,080 lines). Taken from the
  report, then revised:
  - The header carries the `# Derivation: original.` record. The downstream
    project's history is gone from it.
  - Lines are at most 80 columns, compound conditions are parenthesised, and
    a report is named `report`.
  - The two `int` end-kind constants became the enum
    `fve_end = enum[fe_flux, fe_value]`.
  - The five `fve_set_*` writers return `false` on a shape or range mismatch
    and write nothing. Before, two checked shapes only and three returned
    nothing.
  - `fve_newton` checks every shape against the mesh, and the weights against
    the history, and answers `ns_invalid_input` with `u` untouched.
  - A non-finite update is `ns_breakdown`, as in `pde.fdm`.
  - The mesh's material table is `vector[int]`, not `dynarray[int, ..]`.
  - `fve_history_start` and `fve_accept` lost the `mesh` parameter they never
    read.
  - The gate surface: `fve_report`'s `status`, `step_max`, `step_test` and
    `residual_max`; `fve_control.max_residual`; `fve_newton_converged`; and
    `fve_newton_steady`, with the steady weights private.
- Two defects of the transferred step controller are fixed in `fve_step_for`.
  Its stretch of up to a quarter, to land on a stop time:
  - could make a step 2.5 times the last, past the module's stated cap of 2
    and the zero-stability limit `1 + sqrt(2)` of variable-step BDF2;
  - right after a rejection, stretched the shortened retry back to the
    rejected step, so the step was rejected for ever. Example 12's fine
    config met it at an output time: 2,962 identical rejections, and the run
    never ended.

  The stretch is now refused past `grow` times the last step and when
  `s.last_error` is above 1.
- Documentation:
  - the reference page `reference/finite_volume_elements.md`;
  - a pointer to it from `finite_differences.md`'s *Limits*;
  - `stdlib_module_tree.md` and the language readme;
  - an AI-guide section, *Finite volume elements*, with its catalogue entry
    `finite-volume-elements`;
  - the two example pages;
  - both examples READMEs.
- Shipping: the reference page and the two example pages joined
  `shipped_docs.py`, the *Use* sidebar group, `install_set.py`'s stdlib members
  and the image baseline (71 paths). `render_html_docs.py` routes the
  reference page to the anthology (DG-7-28-D).

## Tests

The transferred programs became `t1491`, `t1492` and `t1493` with their
numbers unchanged: on 0.1.202, `fve_steady` and `fve_contact` reproduced their
`expected.txt` byte for byte, before and after the revision. Values at
rounding level are printed as comparisons.

- `t1490_fve_graded_mesh`:
  - breaks become nodes, one material per segment, the caps and `hmin`, and
    neighbouring cells within `growth`;
  - `growth` 1 gives a uniform mesh, and the refusals leave the mesh
    untouched;
  - the element lookup, the trial function, the mean, the confined unknowns
    and the content.
- `t1491_fve_steady_conduction`: `K = k0 u` with a flux end and with a Robin
  end, exact at the nodes; `K = k0 u^2` at orders 1.98 and 1.99; Newton
  quadratic; arming the residual test costs at most one step.
- `t1492_fve_contact_orders`: two half-spaces against the erf closed form.
  Space orders 1.93 and 1.99, time order 2.03, and the controller's error
  scaling as `atol^0.63` (theory 2/3).
- `t1493_fve_two_temperature`: the two-temperature model on SiN/Ti/SiN, with
  the e01 constants written in place. Energy is conserved below 1e-12 at every
  step, the equilibrium is reached to 1e-6 K at T_eq = 329.9307 K, and the
  confined electron unknowns keep their value.
- `t1494_fve_input_refusals`: every writer's refusal and what it leaves, each
  `ns_invalid_input` path, `ns_breakdown` for an empty row and for an infinite
  source, and `fve_newton_converged` false on a failed step.
- `t1495_fve_step_controller`: the BDF weights at equal and doubled steps,
  the landing, the ratio cap on the stretch, no stretch after a rejection, the
  predictor, step doubling on an exact problem, a rejection, a stall at
  `h_min`, and a fixed step.
- `ai288_finite_volume_elements`: the guide's program, `K = 1 + T`, whose
  value at `x = 0.5` matches `sqrt(1 + 3x) - 1` to six places.

## Examples

- `examples/buchar/pde/12_fve_layered_contact`: two solids in contact on a
  graded mesh, against the closed form, with five configs.
  - Quartering every cell divides the error by 15.
  - A uniform mesh with the same 65 nodes misses the contact temperature by
    0.06 K, where the graded one misses it by 2e-4 K.
  - A fixed step needs 91 steps for the controller's 51.
  - A tolerance 100 times tighter buys nothing on a mesh-limited run.
- `examples/buchar/pde/13_fve_two_temperature`: a 100 fs pulse in a buried Ti
  film, from 10 fs to 30 ns, with five configs.
  - The step ranges from 1e-5 ps to 1.3e4 ps.
  - The stack gains the fluence to 9e-4, the time quadrature of the pulse,
    and to 1.4e-4 at a 100 times tighter tolerance.
  - It ends at the equilibrium its energy implies.

Both results trees reproduce byte for byte on a second run.

## Defect found

`render_html_docs.py`'s `fill()` searches the filled page, not the template,
for unfilled `{{NAME}}` placeholders. A page whose content shows such a token
is refused. Example 12's `@text` of a 1 x 1 Jacobian, `{{C}}`, stopped the
render; the example prints `{{rhoc}}` instead. It is recorded in
`docs/todo.md` as OTHER/HARN-16.

## Validation

- The Dev tree was regenerated for all three languages and rebuilt, and both
  presets were reconfigured: Dev and Stable report 0.1.202 at `43fd3f9c6f`.
- `--filter fve`, parity with `--deep`: 6 passed on Dev and 6 on Stable.
  `ai288`: 1 passed on each.
- `--filter fdm` and `--filter rbe_14`, parity: 27 and 4 passed on Dev and on
  Stable.
- `check_examples.py --filter pde` on Dev: all 13 passed, and no tracked
  result of examples 01-11 changed.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`,
  `decision_routes.py --check`, `check_doc_closure.py`,
  `check_shipped_commands.py` and `check_stdlib_provenance.py` pass.
- `render_html_docs.py --self-test` passes, and `check_rendered_image.py
  --preview --product buchar` passes over 253 pages.
- `check_license_headers.py` reports only the pre-existing `run_serial` marker
  of `OTHER/HARN-15`.
- The complete three-language suite was not run: the change is one new
  standard-library module, its cases, examples, documentation and the docs
  tooling, and no compiler source. No install image was built, so the 71
  baseline paths are checked against the shipping rules, not against an
  image.

## Remaining risk

- **The AI language file has 385 bytes of headroom** (499,615 of 500,000).
  The next phase that adds to the guide, a shipped reference or the limits
  will fail `check_rendered_image.py` and meet DG-7-28-D's question again.
- **An agent with only the required AI files lacks the reference**, which is
  DG-7-28-D's accepted cost; it has the guide section.
- **The refill before `fve_accept` is a convention** (DG-7-28-C). A caller
  that skips it drifts the content by the last Newton update, silently.
- **Integer step counts are pinned** in `t1492` (50 and 177 steps) and printed
  by both examples. They are deterministic on both trees, but a change of
  rounding at an acceptance boundary would move them by one.
- **The image baseline was not checked against a built image.**
- **The pump-probe project still carries its own copy** at
  `buchar/modules/pde/fve.bu`, with the old API: `converged` and `singular`,
  `mesh` passed to `fve_history_start` and `fve_accept`, int end kinds,
  `dynarray[int, ..]` materials. Moving it to this module is that project's
  change, and its triage belongs in the report's `triage.md`.
