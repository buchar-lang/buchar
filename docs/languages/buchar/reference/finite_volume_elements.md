<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Finite-Volume-Element Reference

This page is the reader's guide to `pde/fve.bu`, the standard-library module for
one-dimensional diffusion problems in conservative form: heat in layered
materials, coupled heat equations, and any other `d/dt e = d/dx(K du/dx) + S`.
Examples 12 and 13 under `examples/buchar/pde/` demonstrate it; this page covers
the whole surface and states where the module stops.

Import it with `import pde.fve;`. It needs `import math.sparse;` beside it,
because its Newton step reports a `numerical_status`.

## When to use it rather than `pde.fdm`

| | `pde.fdm` | `pde.fve` |
| --- | --- | --- |
| Equation | any residual in `u`, `u'`, `u''` | conservative diffusion, `d/dt e = d/dx(K du/dx) + S` |
| Grid | uniform | nonuniform, graded toward chosen points |
| Material interface | a two-sided condition at a node | a node on the interface, nothing more |
| A field on part of the domain | a trivial row per absent node | absent from chosen elements, no row |
| Time | theta and Newmark at a fixed step | BDF1 and BDF2 at a fixed or a controlled step |
| Linear solve | Krylov methods from `math.sparse` | direct block-tridiagonal |
| Conservation | not by construction | the content changes only by the ends and sources |

Reach for `pde.fve` when the problem is a diffusion in layers, when the heat
content must be conserved to rounding, or when the time scale changes by
orders of magnitude during a run. Reach for `pde.fdm` for a wave equation, a
fourth-order stencil, or an equation that is not in conservative form.

## The idea in one page

**The method is the vertex-centred finite volume element method**, also called
the box method. The trial function is piecewise linear on a mesh of elements.
Each node owns a control volume, its *dual cell*, from the midpoint of the
element on its left to the midpoint of the element on its right. The equation
is integrated over each dual cell:

- the flux through a dual face is that of the element the face lies in,
  `F = K(mean state of the element) (u[r] - u[l]) / h`;
- the density and the source are lumped onto the two half-elements of the
  cell, each with the material of its own element.

Three properties follow, and they are why the method suits layered media:

- **It is conservative.** The fluxes telescope, so the content
  `sum over elements and sides of (h/2) e` changes only by what the ends and
  the sources put in.
- **An interface is just a node.** Put a node on it. The field is continuous
  there by construction, the node's cell is half in each material, and
  continuity of the flux is the node's own equation.
- **A field can stop.** A field absent from an element has no flux in it, so a
  field confined to some elements meets a zero-flux condition at their edge
  without a row written for it.

It is second order in the mesh step on a smoothly graded mesh, and the lumped
density keeps a discrete maximum principle for a linear problem.

## The caller's side

A function cannot cross a module boundary, so, as in `pde.fdm`, the caller
writes the model once as `expr`s and two recipes differentiate it while the
program compiles. For `k` coupled fields, write three listings of `k` entries -
the densities `E`, the conductivities `K` and the sources `S` - over the listing
`U` of the field symbols:

```buchar
expr fields(te, tl)                     = {te, tl};
expr conduction(te, tl, ke0, kl)        = {ke0 * te / tl, kl};
expr content_density(te, tl, gam, rhoc) = {0.5 * gam * te * te, rhoc * tl};
expr exchange(te, tl, g, p)             = {p - g * (te - tl), g * (te - tl)};

expr {kk(te, tl, ke0, kl), dkk(te, tl, ke0, kl)} =
    fve_model_element(conduction(te, tl, ke0, kl), fields(te, tl));
expr {ee(te, tl, gam, rhoc, g, p), dee(te, tl, gam, rhoc, g, p),
      ss(te, tl, gam, rhoc, g, p), dss(te, tl, gam, rhoc, g, p)} =
    fve_model_node(content_density(te, tl, gam, rhoc), exchange(te, tl, g, p),
                   fields(te, tl));
```

`kk` evaluates to a `vector[float, k]` and `dkk` to a `matrix[float, k, k]`,
`dK_a/du_b`; the node recipe gives the densities, the sources and both
derivative blocks the same way. Anything else the model reads - a material
constant, the time, a position - is an ordinary formal the fill loop passes.

## The fill loop

The caller owns the loop over the mesh, which keeps the model's numbers in the
caller's file:

```buchar
def fill(mesh: fve_mesh1d, u: matrix[float], ref m: fve_model1d) -> bool:
    var ok: bool = true;
    fve_clear(ref m);
    for el in range(fve_elements(mesh)):
        # the element's material constants, from mesh.material[el]
        let tem: float = fve_mean(u, el, 0);
        let tlm: float = fve_mean(u, el, 1);
        var cv: vector[float, 2] = kk(tem, tlm, ke0, kl);
        var cm: matrix[float, 2, 2] = dkk(tem, tlm, ke0, kl);
        ok = ok and fve_set_element(ref m, el, cv, cm);
        for side in range(2):
            let te: float = u[el + side, 0];
            let tl: float = u[el + side, 1];
            var dv: vector[float, 2] = ee(te, tl, gam, rhoc, g, p);
            var dm: matrix[float, 2, 2] = dee(te, tl, gam, rhoc, g, p);
            var sv: vector[float, 2] = ss(te, tl, gam, rhoc, g, p);
            var sm: matrix[float, 2, 2] = dss(te, tl, gam, rhoc, g, p);
            ok = ok and fve_set_node(ref m, el, side, dv, dm, sv, sm);
        ::
    ::
    return ok;
::
```

- The conductivity is evaluated at the element's mean state, `fve_mean`.
- The density and the source are evaluated at each end node of the element,
  with **the element's** material. A node on an interface is therefore filled
  twice, once from each side, and that is what puts half of its cell in each
  material.
- `fve_clear` at the top of every fill matters: an entry left from the last
  sweep is silently believed.
- Every writer returns `false` on a shape or range mismatch and writes
  nothing, so a fill asserts once rather than per element.

The unknown is a `matrix[float, n, k]`, one row per node.

## The mesh

`fve_mesh_graded(breaks, materials, hmax, refine, hmin, growth, ref mesh)`
builds the mesh:

- `breaks` are the segment ends, increasing; every one of them is a node, so
  each material interface is a node;
- segment `s` carries `materials[s]` and cells no larger than `hmax[s]`;
- cells are `hmin` at the points `refine` and grow by about `growth` per cell
  away from them; `growth` 1 is a uniform mesh of step `hmin`, capped by
  `hmax`.

It returns `false`, and leaves the mesh untouched, on a shape mismatch, a
segment that does not increase, `hmin <= 0` or `growth < 1`.

A graded mesh puts its nodes where the profile bends. Example 12 shows the
cost of not doing so: a uniform mesh with the same 65 nodes misses the contact
temperature by 0.06 K, where the graded one misses it by 2e-4 K. It also shows the
limit of grading: as the heat spreads, the bend moves away from the
refinement point into cells that have already grown.

`fve_value_at(mesh, u, f, x)` is the trial function of field `f` at any `x`,
the linear interpolant in its element; `fve_element_at` finds that element.

## Ends

Each end of the mesh, for each field, takes one of two conditions:

| Writer | Condition |
| --- | --- |
| `fve_set_flux_end(ref m, side, f, flux, coeff, value)` | the inflow `q = flux + coeff (value - u)` |
| `fve_set_value_end(ref m, side, f, value)` | `u = value`, which replaces the node's row |

`side` 0 is `x[0]`, `side` 1 is `x[n-1]`. With `coeff = 0` the flux end is a
prescribed flux, with `flux = coeff = 0` an insulated end, and with
`coeff > 0` a Robin condition toward the outer value. A new model has
insulated ends. `fve_end` names the two kinds as `fe_flux` and `fe_value`.

## A field on part of the domain

`fve_set_present(ref m, el, f, false)` removes field `f` from element `el`. The
field then has no density, flux or source there. A node keeps an unknown for
`f` while an element next to it carries `f` (`fve_active` says so); a node
with none keeps its value, as a unit row with a zero residual. Example 13
confines the electron temperature of a metal film this way; the zero electron
flux at the film's edge is not written anywhere.

## Content

`fve_content(mesh, m, f)` is the content of field `f`,
`sum over elements and sides of (h/2) e_f`, from the densities the model
holds: the heat of a heat equation. With insulated ends and no source it is
constant to rounding, and it is the first check of a model.

## Evolution in time

BDF1 and BDF2 in conservative form, at a fixed or a variable step:

```text
D_t e = (a0 e^(n+1) + a1 e^n + a2 e^(n-1)) / h
w = h / h_prev,   a0 = (1 + 2w)/(1 + w),   a1 = -(1 + w),   a2 = w^2/(1 + w)
```

`(a0, a1, a2) = (1, -1, 0)` for BDF1. The first step is BDF1, every later one
BDF2 when the stepper allows order 2. `fve_bdf_make(hist, h, order)` gives the
weights of a step.

### The loop

```buchar
var hist: fve_history1d = fve_history_start(m, u, t0);  # m filled at u
var stepper: fve_stepper = fve_stepper(h = 1.e-15, h_min = 1.e-18,
                                       atol = 1.e-3, rtol = 0.);
let ctl: fve_control = fve_control(atol = 1.e-9, rtol = 1.e-13);
while hist.t < t_end * (1. - 1.e-12):
    let h: float = fve_step_for(stepper, hist, t_end);
    let bdf: fve_bdf = fve_bdf_make(hist, h, stepper.order);
    u = fve_predict(hist, h);
    for it in range(20):
        ok = ok and fill(mesh, u, ref m);
        let report: fve_report = fve_newton(mesh, m, hist, bdf, ref u,
                                            ref work, ctl);
        if (report.status != ns_success) or fve_newton_converged(report, ctl):
            break;
        ::
    ::
    ok = ok and fill(mesh, u, ref m);
    let accepted: bool = fve_accept(ref hist, ref stepper, m, u, h);
::
```

**Refill after the last Newton step.** `fve_accept` keeps the densities the
model holds as those of the accepted level. They must be the densities of the
accepted `u`, or the content drifts by the last update. The module cannot
evaluate the caller's `expr`s, so the caller refills; `fdm_advance` takes the
space side evaluated at the accepted `u` from the caller for the same reason.

When `fve_accept` returns `false` the step was rejected: the history is
unchanged and `stepper.h` is the step to retry, so the loop above simply goes
round again.

### The step controller

The local error of an accepted step is estimated from the divided differences
of the node values:

```text
BDF2:  le = [u^(n+1), u^n, u^(n-1), u^(n-2)] h^2 (h + h_prev) / a0
BDF1:  le = [u^(n+1), u^n, u^(n-1)] h^2
```

At a fixed step these are the textbook constants, `-(2/9) h^3 u'''` and
`h^2 u''/2`. The weighted root-mean-square norm over the active unknowns, with
weights `atol + rtol |u|`, accepts the step at 1 or less, and the next step is
`h min(grow, max(shrink, safety err^(-1/(p+1))))`. A rejected step is retried
at most 0.9 times as long.

- **The step ratio is capped at `grow`, 2 by default**, inside the
  zero-stability limit `1 + sqrt(2)` of variable-step BDF2. Raising `grow`
  above it is not refused, and it is not stable.
- **The first two steps carry no estimate**, because too few levels exist.
  Start small: the controller grows the step by `grow` per step once it has
  an estimate, so a start a thousand times too small costs ten steps.
- **`fve_step_for` lands on a stop time.** It stretches the step by up to a
  quarter rather than leave a sliver, never past the ratio cap and never right
  after a rejection.
- **At `h_min` a rejected step is taken anyway**, and `stepper.stalled` says
  so.
- **The global error falls as `atol^(2/3)`** for BDF2, as a local-error
  controller of order 2 makes it; measured 0.63 on the contact problem.

`adaptive = false` accepts every step at `stepper.h`, which is the fixed-step
BDF2 the controller is checked against.

Build a stepper and a control with their constructors. A bare
`var s: fve_stepper;` zeroes the storage instead of applying the defaults, and
a zeroed `grow` and `safety` set every next step to `h_min`, which is 0.

## The Newton step and its report

`fve_newton` assembles the residual and the Jacobian at `u`, solves the
block-tridiagonal system directly - `k` by `k` blocks by the block Thomas
algorithm, with partial pivoting inside each block - and adds the update to
`u`. The cost is linear in the number of nodes, and there is no tolerance for
the linear solve. A steady problem calls `fve_newton_steady(mesh, m, ref u,
ref w, ctl)`, which is the same assembly without the time derivative and
without a history.

`fve_report` carries:

| Field | Meaning |
| --- | --- |
| `status` | `ns_success`; `ns_breakdown` when a diagonal block cannot be factored, `u` untouched, or when the update is not finite; `ns_invalid_input` when a shape disagrees with the mesh, a timed step is not positive, or the weights ask for more levels than the history holds |
| `step_max` | the largest `|du|` |
| `step_test` | the largest `|du| / (atol + rtol |u|)` |
| `residual_max` | the largest `|R|` at the iterate the step started from |

`fve_newton_converged(report, ctl)` asks `step_test <= 1` and, when
`ctl.max_residual` is above zero, `residual_max <= max_residual` as well, as
`fdm_step_converged` does. A step whose status is not `ns_success` is never
converged, so the loop stops on either answer. The residual is that of the
iterate the step started from, so arming the residual test costs at most one
Newton step more.

The Jacobian is exact - the conductivity's derivative and a Robin coefficient
included - so Newton converges quadratically; a problem linear in `u`
converges at the second step.

## Function reference

### Compile-time recipes

| Recipe | Result |
| --- | --- |
| `fve_model_element(K, U)` | two results: the `k` conductivities and `dK_a/du_b`, for an element's mean state |
| `fve_model_node(E, S, U)` | four results: the densities, `dE_a/du_b`, the sources and `dS_a/du_b`, for an element's end node |

Both take a group binding at the call site, and `U` is the listing of the `k`
field symbols.

### Run-time functions

| Function | Result |
| --- | --- |
| `fve_mesh_graded(breaks, materials, hmax, refine, hmin, growth, ref mesh)` | a mesh graded toward `refine`; `false`, the mesh untouched, when refused |
| `fve_nodes(mesh)`, `fve_elements(mesh)` | the node and element counts |
| `fve_element_at(mesh, x)` | the element holding `x`; the end element outside the mesh |
| `fve_value_at(mesh, u, f, x)` | the trial function of field `f` at `x` |
| `fve_mean(u, el, f)` | the mean of field `f` over element `el` |
| `fve_model_make(mesh, k)` | a model of `k` fields, every field present, insulated ends |
| `fve_clear(ref m)` | zero the tables a fill writes |
| `fve_set_present(ref m, el, f, on)` | whether field `f` lives in element `el` |
| `fve_set_element(ref m, el, cond, dcond)` | an element's conductivities and their derivatives |
| `fve_set_node(ref m, el, side, dens, ddens, src, dsrc)` | density and source at one end of an element |
| `fve_set_flux_end(ref m, side, f, flux, coeff, value)` | an inflow end |
| `fve_set_value_end(ref m, side, f, value)` | a prescribed-value end |
| `fve_active(m, i, f)` | whether node `i` has an unknown for field `f` |
| `fve_content(mesh, m, f)` | the content of field `f` |
| `fve_history_start(m, u, t)` | the first time level, with the model filled at `u` |
| `fve_bdf_make(hist, h, max_order)` | the BDF weights of a step `h` |
| `fve_step_for(s, hist, t_stop)` | the step to take toward `t_stop` |
| `fve_predict(hist, h)` | the Newton start: linear extrapolation of the last two levels |
| `fve_accept(ref hist, ref s, m, u, h)` | estimate, accept or reject, and set the next step; `false` on a rejection |
| `fve_work_make(mesh, k)` | the workspace of the Newton step |
| `fve_newton(mesh, m, hist, bdf, ref u, ref w, ctl)` | one Newton step of a time step |
| `fve_newton_steady(mesh, m, ref u, ref w, ctl)` | one Newton step of the steady state |
| `fve_newton_converged(report, ctl)` | whether the step met every armed test |

The five `fve_set_*` writers return `false` on a shape or range mismatch and
write nothing.

`fve_mesh1d` carries `x` and `material`. `fve_model1d` carries `k`, `present`,
`cond`, `dcond`, `dens`, `ddens`, `src`, `dsrc`, `end_kind`, `end_flux`,
`end_coeff` and `end_value`, and is built by `fve_model_make`.
`fve_history1d` carries `t`, `levels`, `h1`, `h2`, `u0`, `u1`, `u2`, `d0` and
`d1`, and is built by `fve_history_start`. `fve_stepper` carries `order`,
`adaptive`, `h`, `h_min`, `h_max`, `rtol`, `atol`, `safety`, `grow`, `shrink`,
`accepted`, `rejected`, `stalled` and `last_error`. `fve_bdf` carries `order`,
`h`, `a0`, `a1` and `a2`. `fve_control` carries `atol`, `rtol` and
`max_residual`. `fve_report` carries `status`, `step_max`, `step_test` and
`residual_max`. `fve_work1d` is built by `fve_work_make`.

## Limits, stated plainly

* One space dimension. The types that carry a mesh's shape are named `...1d`
  so that a two-dimensional surface can sit beside them.
* The equation is a diffusion in conservative form. There is no advection
  term, no second time derivative, and no flux that is not `K du/dx` with the
  field's own gradient: a cross-diffusion `K_ab du_b/dx` is not expressible,
  although `K_a` may depend on every field.
* The conductivity is evaluated at the element's mean state, which is second
  order and exact for a `K` linear in `u` (a discrete Kirchhoff transform). A
  conductivity that jumps inside an element is the element's mean, so put a
  node on every jump.
* BDF1 and BDF2 only, so the time error is second order at best. Variable-step
  BDF2 is zero-stable only while each step is below `1 + sqrt(2)` times the
  last; the ratio cap is what keeps it there.
* The step controller has one tolerance pair for every field. Fields with
  very different scales are weighted by `rtol |u|`, or rescaled by the caller.
* The model is refilled by the caller at every Newton iteration and once more
  before `fve_accept`, because a function cannot cross a module boundary.
* No Krylov solve and no preconditioner: the direct block solve is the only
  one, and it is what one dimension needs.
