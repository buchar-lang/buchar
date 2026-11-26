<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Finite-Difference Reference

This page is the reader's guide to `pde/fdm.bu`, the standard-library module for
one-dimensional boundary-value problems. It expands what the examples under
`examples/buchar/pde/` demonstrate into the full surface, and says where the
module's boundaries are.

Import it with `import pde.fdm;`. It needs `import math.sparse;` beside it,
because its report carries a `numerical_status`.

## The idea in one page

A finite-difference program traditionally contains three things a physicist did
not want to write: a table of stencil weights, the matrix row that assembles
them, and a Jacobian for the Newton iteration. This module contains none of
them either. All three are *derived while the program compiles*, and the
executable holds only arithmetic.

Two mechanisms do the work.

**A stencil weight is a derivative of the Lagrange basis.** For a window of node
offsets `o`, the weight multiplying `u_j` in the k-th derivative is the k-th
derivative, at the point itself, of the j-th Lagrange basis polynomial of that
window. `@product` builds the polynomial, `@d` differentiates it, `@init`
evaluates it - all at compile time, for any window, centred or one-sided.

**A matrix row is a derivative too.** Write the equation as a residual `R` in
`u`, `u'` and `u''`. The entry coupling a point to a neighbour `j` is `dR/du_j`,
and the chain rule splits it into three window-independent partial derivatives
and the stencil weights:

    dR/du_j  =  dR/du   (when j is the point itself)
             +  dR/du'  * w1_j / h
             +  dR/du'' * w2_j / h^2

For a linear equation that expression *is* the row. For a nonlinear one it is
the Newton Jacobian. This is why one assembler serves both, and why nobody
linearises anything by hand.

**The window is a choice, not a property of the point.** Every point has a fully
backward window that ends at it and a fully forward one that starts at it, as
well as the centred window it usually reads, and the chain rule above does not
care which it was given. A row says which, one side code per derivative channel.
That is what lets one node carry a condition in `u'(x-)` and `u'(x+)` at the
same time, and it costs nothing at a point that only wants its own window.

All three generalise to `k` coupled fields at once: the unknown becomes `k`
values per node, an equation becomes a `k`-vector, and each partial derivative
becomes a `k` by `k` block. The chain rule is unchanged; only the indexing
widens.

## Two surfaces

The module has a narrow entry point and a general one, and the narrow one is the
general one with `k = 1`.

| | One field | `k` fields |
| --- | --- | --- |
| Recipe | `fdm_model` | `fdm_model_system`, `fdm_model_interface` |
| Derivatives | `fdm_derivatives` | `fdm_derivatives_system` |
| Model storage | `matrix[float, n, 4]` | five collections, below |
| Step | `fdm_step` | `fdm_step_system` |

`fdm_step` builds the `k = 1` collections and forwards, so there is one
assembler and one chain rule rather than two that could drift - and the two
paths are tested to agree bit for bit, not to a tolerance. Read the one-field sections first: everything in them is true of
the general surface with two more indices.

## The caller's side

You write the equation once, as an `expr` in three placeholder names the module
recognises - `uu` for the value, `du` for the first derivative, `d2u` for the
second - and pass it through `fdm_model`:

```buchar
expr equation(uu, du, d2u, x, a, b) = a*d2u + uu + b*uu*uu*uu - 1. + source(x);
expr terms(uu, du, d2u, x, a, b)    = fdm_model(equation(uu, du, d2u, x, a, b));
```

`terms` is now a four-element listing: the residual and its three partial
derivatives. Materialise it into a `vector[float, 4]` at a point, and that is
one row of the table the assembler wants.

`uu`, `du` and `d2u` are the module's one naming convention. They are also
**reserved for the rest of your file**: a formal of an `expr` blocks a `ref` to
a variable of the same name elsewhere in the file, which is why
the examples call their derivative vectors `slope` and `curvature`.

## The assembly loop

The caller owns the loop. The module cannot own it, because a function type
cannot cross a module boundary in BUCHAR today, so there is no way to hand the
module your equation. That turned out to be the better shape anyway: the Newton
iteration is visible in your own file, where you can change it.

```buchar
let grid: vector[float] = fdm_grid(0., 1., n);
var u: vector[float, n];
var slope: vector[float, n];
var curvature: vector[float, n];
var table: matrix[float, n, 4];

let ok: bool = fdm_derivatives(order, grid, u, ref slope, ref curvature);
for i in range(n):
    var t: vector[float, 4];
    if i == 0:
        t = fdm_dirichlet(u[i], 0.);
    else:
        if i == n - 1:
            t = fdm_neumann(slope[i], -0.5);
        else:
            t = interior(u[i], slope[i], curvature[i], grid[i], a);
        ::
    ::
    table[i, 0] = t[0]; table[i, 1] = t[1];
    table[i, 2] = t[2]; table[i, 3] = t[3];
::
let report: fdm_report = fdm_step(order, grid, table, ref u, ctl);
```

A linear problem needs exactly one `fdm_step`: its residual is affine in `u`, so
the step from any starting point lands on the solution. A nonlinear one needs
the same three statements in a loop until `fdm_step_converged` says so - see
*Two convergence tests*.

## Boundary conditions are equations, not exceptions

Every row of the table is assembled the same way, boundary rows included. A
boundary condition is not a different mechanism; it is a different equation at
one point:

| Condition | Residual | Non-zero partials | Helper |
| --- | --- | --- | --- |
| Dirichlet | `u - g` | `dR/du = 1` | `fdm_dirichlet(value, g)` |
| Neumann | `u' - g` | `dR/du' = 1` | `fdm_neumann(slope, g)` |
| Robin | `a u + b u' - g` | `dR/du = a`, `dR/du' = b` | `fdm_robin(value, slope, a, b, g)` |

Put a Dirichlet row through the chain rule and the identity row a hand-written
solver special-cases falls out. Put a Neumann row through it and you get the
one-sided derivative stencil. Neither is written anywhere in the module.

What the module does with that shape is solve it exactly. A row whose Jacobian
is its own nonzero diagonal alone - every Dirichlet row, every absent field -
has the Newton update `-R/(dR/du)`, and `fdm_step_system` takes that update
directly and eliminates the row from the linear solve, lifting it into the rows
that reach its column. An endpoint therefore lands on its value in one undamped
step and stays there, even when the initial data misses it by rounding:
`sin(pi * x)` at `x = 1` is `1.2e-16`, not `0`, and the first step makes it
exactly `0`.

This is why `fdm_derivatives` computes `u'` and `u''` at **every** point,
endpoints included: `fdm_window_start` slides the window inside the grid, so the
first point gets the fully forward window `{0, 1, 2, ...}` and the last the
fully backward one. A Neumann condition is therefore imposed to the scheme's own
order - fourth order if you asked for fourth - rather than to the first order a
naive one-sided difference would give. That accuracy is the usual defect of a
hand-written Neumann boundary, and the compiler's tests include a refinement
study that would catch it: wrong one-sided weights still converge, just at
second order, and only a refinement study reveals it.

A boundary condition the three helpers do not cover needs no new machinery.
Write it as a residual and put it through `fdm_model`, exactly like the interior
equation - including a nonlinear one, such as a radiation condition
`u' + c u^4 - g`, whose Jacobian entry `4 c u^3` the compiler will produce.

## Subdomains: different equations in different regions

The loop above already shows the mechanism, which a list of
`{predicate, equations}` rules would express as well: **each point is asked
which equation it carries.** Nothing in the module privileges the interior
equation - it is simply what the `else` branch happened to choose.

So a domain split into regions with different physics is written by switching on
position rather than on index:

```buchar
for i in range(n):
    var t: vector[float, 4];
    if i == 0:
        t = fdm_dirichlet(u[i], left_value);
    else:
        if i == n - 1:
            t = fdm_dirichlet(u[i], right_value);
        else:
            if grid[i] < interface_x:
                t = left_material(u[i], slope[i], curvature[i], grid[i]);
            else:
                t = right_material(u[i], slope[i], curvature[i], grid[i]);
            ::
        ::
    ::
    ...
::
```

`left_material` and `right_material` are two `expr` equations through
`fdm_model`, differentiated independently. Material parameters that vary
continuously need no switch at all - make them a function of `x` inside the one
equation, and the compiler differentiates through them.

Two cautions at an interface, both physics rather than language, and both
answered by the general surface:

* **Put a grid point on the interface**, and keep every bulk window off the
  join. A discontinuity inside a window is what destroys the order of accuracy,
  because the polynomial the stencil fits cannot follow a kink. A node on the
  interface is not enough on its own at order 4: the node next to it has a
  five-point centred window that reaches across. Give that node the near window
  on its own side instead - `fs_minus_near` left of the interface node,
  `fs_plus_near` right of it - which ends on, or starts at, the interface node.
  It is two lines in the fill loop, and the difference between an error of
  `1.1e-13` and one of `0.18` in `examples/buchar/pde/04_fdm_internal_interface`.
* **Not the fully one-sided window there.** `fs_minus` at that node is as
  accurate, but its window leaves the interface node out, so it extrapolates.
  In a time-dependent wave equation the operator then has complex eigenvalues,
  and an energy-conserving Newmark run grows without bound: a pulse crossing an
  interface between two identical media goes from an energy of `12.4` to
  `5.8e11` by `t = 0.4`. With the near window the same run keeps its energy, and
  the operator's spectrum, with the interface row eliminated, is real and
  non-positive in every case measured - grids of 15 to 201 points, the interface
  anywhere, stiffness and density ratios up to 400 across it. That is a
  measurement, not a proof. The operator with a proof is the
  summation-by-parts layout, in *A provable closure: summation by parts* below.
* **Give the interface its own equation**, written in both one-sided
  expansions. See *Internal interfaces and one-sided conditions* below.

## Several coupled fields

With `k` fields the unknown carries `k` values per node, stored as
`matrix[float, n, k]` and entering the linear system node-major at row
`i*k + a`, so a field's neighbours stay contiguous in a window. An equation is a
`k`-vector and each partial derivative is a `k` by `k` block, `[a][b]` being
`dR_a/du_b` - equations down the rows, fields across the columns.

You write the residuals and the slots as listings, and this surface imposes no
placeholder names at all: `@d[wrt = ...]` computes the variable rather than
naming it, so `uu`, `du` and `d2u` are yours to spend elsewhere.

```buchar
expr fields(u0, u1) = {u0, u1};
expr first(q0, q1)  = {q0, q1};
expr second(s0, s1) = {s0, s1};
expr pair(u0, u1, q0, q1, s0, s1, x, a, b) =
    {s0 + a*u0*u1 - 1. + src_u(x),
     s1 + b*(u0*u0 + u1*u1) - 1. + src_v(x)};

expr {model_res(u0, u1, q0, q1, s0, s1, x, a, b),
      model_ju(u0, u1, q0, q1, s0, s1, x, a, b),
      model_jdu(u0, u1, q0, q1, s0, s1, x, a, b),
      model_jd2u(u0, u1, q0, q1, s0, s1, x, a, b)} =
    fdm_model_system(pair(u0, u1, q0, q1, s0, s1, x, a, b),
                     fields(u0, u1), first(q0, q1), second(s0, s1));
```

`fdm_model_system` has four results, so the call site takes a **group binding**:
four names in braces, matched to the outputs in order.

The model reaches the assembler as five collections rather than one wide matrix.
For `k` fields a single table would need `k + 4k^2` columns - eighteen for two
fields - and every index would be a place to be wrong. Separate collections let
an extent catch a shape error instead of arithmetic:

| Collection | Shape | Holds |
| --- | --- | --- |
| `res` | `matrix[float, n, k]` | `R_a` at the point |
| `ju` | `dynarray[float, n, k, k]` | `dR_a/du_b` |
| `jdu` | `dynarray[float, n, 2, k, k]` | `dR_a/du'_b`, per channel |
| `jd2u` | `dynarray[float, n, 2, k, k]` | `dR_a/du''_b`, per channel |
| `sides` | `matrix[fdm_side, n, 2]` | the window each channel reads |

Five writers fill them, so the fill loop says what it means instead of copying
blocks by index: `fdm_clear_system` once per iteration, then `fdm_set_point`,
`fdm_set_channel`, `fdm_clear_channel`, `fdm_dirichlet_at` and `fdm_absent` per
point. Each returns `false` on a shape or range mismatch and writes nothing.

**Clear the model at the top of every Newton iteration.** A block left over from
the previous sweep is the one mistake this layout makes easy, because an
unwritten block is silently believed.

**The off-diagonal blocks are the whole point, and only the iteration count
reports on them.** A Jacobian carrying only `dR_u/du` and `dR_v/dv` still
converges to the same answer, linearly instead of quadratically -
`examples/buchar/pde/03_fdm_coupled_fields` takes five iterations with them and
fifteen without, and nothing else in its output differs. A test pins that
difference.

## Internal interfaces and one-sided conditions

Each point has two derivative **channels**, and each channel names the window
its sensitivities refer to:

| Side | Window | Meaning |
| --- | --- | --- |
| `fs_none` | - | the channel is unused and is skipped entirely |
| `fs_slid` | centred, slid inside the grid | the usual choice |
| `fs_minus` | fully backward, ending at the point | `u'(x-)` |
| `fs_plus` | fully forward, starting at the point | `u'(x+)` |
| `fs_minus_near` | backward, ending one point past the point | the bulk node left of an interface node |
| `fs_plus_near` | forward, starting one point before the point | the bulk node right of an interface node |

`fs_none` is the first enumerator, so a freshly declared `sides` already says
that every channel is unused.

A bulk row names one channel. A node where two regions meet names two, and its
equation may mention both one-sided expansions and the values at the node:

    F(k_left, u'(x-), k_right, u'(x+), u(x-), u(x+)) = 0

which is what a matching condition in a ferroelectric or flexoelectric model
looks like. `fdm_model_interface` differentiates such a residual against all
five listings at once and returns six results:

```buchar
expr matching(u0, m0, cm0, p0, cp0, kl, kr, c) = {kl*m0 - kr*p0 - c*u0};

expr {m_res(...), m_ju(...), m_jdm(...), m_jd2m(...), m_jdp(...), m_jd2p(...)} =
    fdm_model_interface(matching(u0, m0, cm0, p0, cp0, kl, kr, c),
                        uvec(u0), mvec1(m0), mvec2(cm0), pvec1(p0), pvec2(cp0));

let ca: bool = fdm_set_channel(i, fdm_channel_a, fs_minus, bm1, bm2,
                               ref jdu, ref jd2u, ref sides);
let cb: bool = fdm_set_channel(i, fdm_channel_b, fs_plus, bp1, bp2,
                               ref jdu, ref jd2u, ref sides);
```

The values come from extra derivative passes: call `fdm_derivatives_system` once
per side the problem uses - `fs_slid` for the bulk, `fs_minus` and `fs_plus` for
the matching node, and at order 4 `fs_minus_near` and `fs_plus_near` for the two
nodes beside it - and read each result where that side applies. At order 2 no
bulk window crosses the interface, and both near sides are the centred window.

**At an outer boundary the distinction vanishes.** The slid window at point 0
*is* the fully forward one, and at point `n-1` *is* the fully backward one, so
the general one-sided boundary forms `F(k, u'(x+), u(x+)) = 0` and
`F(k, u'(x-), u(x-)) = 0` have always been expressible there. What is new is the
same form at an **interior** node, where the point has a window on either side
and has to say which it means.

**Ask whether the window fits.** A one-sided window that would run off the grid
slides back inside, exactly as the centred one does - so a derivative is defined
everywhere, but at a node too close to an end it is no longer one-sided, and
nothing downstream would notice. `fdm_sided_fits(i, n, order, side)` reports it
before you rely on it. A node carrying a two-sided condition needs `order`
points on each side of it.

**A side is per point and per channel, not per field.** A channel's blocks are
`k` by `k`, so all `k` equations at a node share that channel's window. Two
fields at one node that need different windows use the two channels, one each -
which is the complete set in one space dimension anyway.

**Two channels are the limit, and it is not arbitrary.** A node in 1-D has two
sides. A third channel would be a third window at the same point, which no
one-dimensional condition asks for.

## A provable closure: summation by parts

The windows above are derivatives of Lagrange polynomials: accurate, and nothing
more. Whether a wave equation assembled from them keeps its energy is a separate
question, and for the near windows the answer is a measurement. A
**summation-by-parts** (SBP) operator answers it by construction. A diagonal
norm `H` - one quadrature weight per point - and difference operators `D1`, `D2`
are chosen so that integration by parts holds exactly on the grid:

    H D1 + D1' H = B                  B = diag(-1, 0, ..., 0, 1)
    H D2 = -M + B S                   M symmetric, positive semidefinite

with `S` a one-sided derivative at each end. The energy argument for the
continuous equation then goes through line for line, so the discrete energy is
conserved for every grid, every interface position and every material ratio.

The module offers the diagonal-norm operators at orders 2 and 4. At order 4 the
norm near an end is `17/48, 59/48, 43/48, 49/48`; `D2` there is exact for
cubics, `S` for cubics and `D1` for quadratics, and the solution still converges
at order 4. These weights come from the identities, not from a Lagrange basis,
so they are a written table rather than a `@d` derivation.

**A layout splits the grid into regions at its joins.** Each region carries its
own operator, and two neighbours share their join node, so `u` is continuous
there exactly:

```buchar
var joins: vector[int, 1] = [m];
var op: fdm_sbp;
let laid: bool = fdm_sbp_layout(n, 4, joins, ref op);
let wl: float = fdm_sbp_weight(op, grid, m, fs_minus);
let wr: float = fdm_sbp_weight(op, grid, m, fs_plus);
```

`fdm_sbp_layout` refuses an order other than 2 or 4 and any region shorter than
`fdm_sbp_least(order)` points, which also catches a join out of order or at an
end. A refused layout comes back with `op.order` 0, and every function taking it
refuses it in turn. Under a layout the sides mean:

| Side | Where it exists | What it reads |
| --- | --- | --- |
| `fs_slid` | every point but a join | the point's row in its region, closure rows near the region's ends |
| `fs_minus` | the right end of a region: a join, or point `n-1` | the region's one-sided derivative `S` and its end row of `D2` |
| `fs_plus` | the left end of a region: a join, or point 0 | the same, for the region starting there |

`fdm_derivatives_sbp` is called once per side, like `fdm_derivatives_system`,
and writes zero where its side is not defined. `fdm_step_sbp` takes the same
five collections as `fdm_step_system` and runs the same assembler, but refuses
a channel naming a side the layout does not define at that point - `fs_slid` at
a join, or either near side anywhere - with `ns_invalid_input`.

**The join node carries the equation, not a matching row.** With `WM`, `WP` the
two boundary weights, `DIVM`, `DIVP` the flux divergence `c u''` read through
each side's `D2`, and `FLUXM`, `FLUXP` the flux `c u'` read through each side's
`S`, `fdm_sbp_join` is the space side

    S = (WM DIVM + WP DIVP - (FLUXM - FLUXP)) / (WM + WP)

the two regions' own equations weighted by their norms, plus the flux mismatch
as a penalty. The flux therefore matches weakly, to the scheme's order, and the
penalty's coefficient is fixed by the norm, with nothing to tune. The node's
mass is the same weighted mean, `fdm_sbp_join_mass(wl, m_left, wr, m_right)`:

```buchar
expr join_space(m0, cm0, p0, cp0, wl, kl, wr, kr) =
    fdm_sbp_join(wl, kl*cm0, kl*m0, wr, kr*cp0, kr*p0);
```

The node's two channels name `fs_minus` and `fs_plus`, and its residual - a
steady one, or `fdm_newmark_residual` or `fdm_theta_residual` with this as `S`
- goes through `fdm_model_interface` as before.

**A grid end is the same row with nothing outside it.** Pass the outer weight
and divergence as zero and the outer flux as the flux prescribed there:
`fdm_sbp_join(0., 0., q, w, c*cp0, c*p0)` at point 0, with `q = 0` a free end.
A Dirichlet end keeps `fdm_dirichlet_at`. An **outgoing** end is a damping term:
with impedance `z = sqrt(m c)` and `w` the end's weight, pass `z / w` as
Newmark's `M1` and the end's `S` with zero outer flux. Centred damping only
removes energy, so the end stays inside the proof.

**What is proven, and what was measured.** For `m u_tt = (c u')'` with `m` and
`c` constant in each region, Newmark with `beta = 1/4` conserves
`fdm_sbp_wave_energy` exactly, which takes `c2` and `m2` one value per region.
`t1480_fdm_sbp_wave_energy` crosses a join where `c` jumps from 1 to 4 and `m`
from 1 to 2. Its energy stays flat to `1e-10` over 500 steps, against the run's
own solve tolerance, and with an outgoing end it never rises. In
`t1479_fdm_sbp_static_interface` a steady problem across the same jump converges
at rate 4 at order 4, and 2 at order 2. A coefficient varying inside a region, a
first-order term or a nonlinear flux still assembles and runs, without the
proof. A first-order term in a bulk row reads `D1`, which has the identity.

## A quantity that exists only on part of the domain

This is the case the `k`-field surface exists for, and it is why a wider matrix
was not the answer. The unknown is `k` values per node whether or not every
field lives at every node, so a field absent in a region still has a row there,
and something must go in it.

That something is the trivial equation `u_f = 0`:

```buchar
if i > join:
    let gone: bool = fdm_absent(i, 1, state[i,1], ref res, ref ju,
                                ref jdu, ref jd2u);
::
```

`fdm_absent` overwrites equation `f` of that point with an identity row: the
value block keeps only its diagonal 1, both channels lose their sensitivity to
`f`, and the residual is the current iterate, so it vanishes once the field has
been driven to zero. The matrix stays square, the cost is one diagonal entry per
absent field per node, and the fill loop says what it means. Read the solution
only where the field lives; where it does not it is exactly `0.`, which is
tested with `==` rather than a tolerance.

The alternative - renumbering the unknowns so absent fields take no space -
saves memory, complicates every index, and moves a mapping table into the
caller. That is not the trade this module makes first.

`fdm_dirichlet_at` is the same writer with a target, and is how a field's value
is held at a point on the `k`-field surface.

## Two convergence tests

**A small step is not a small residual.** They are two questions, and a Newton
iteration can answer the first `yes` where the second is `no`: damping shortens
every step on purpose, and a singular direction or a solve that returned early
does the same by accident. Every nonlinear demo this module is ported from asks
both, steady and evolutionary alike.

| Test | Asks |
| --- | --- |
| step: `ctl.min_step`, or `step_relative` / `step_absolute` | has the iteration stopped moving? |
| residual: `ctl.max_residual` against `report.residual_rms` | is the equation actually satisfied? |

`fdm_step_converged(report, ctl)` applies whichever are armed, and **requires
both** when `max_residual` is above zero. All three tolerances default to zero,
which leaves the plain `min_step` test an existing caller already had.

    if fdm_step_converged(report, ctl):
        converged = true;
        break;
    ::

`report.residual_rms` costs nothing: the right-hand side of the Newton system is
already `-res`, so `fdm_step_system` accumulates the norm while it fills the
vector. It is **over every field**, so a coupled problem gets the pair's answer
rather than the first field's, and it is in the units of the residual - not
squared, unlike the step tolerances below.

`fdm_residual_rms(terms)` is the same quantity for a caller holding a one-field
**terms table**, whose column 0 is the residual. It is not for a `k`-field `res`
matrix, whose columns are each a different equation: handed one it reads column
0 and answers for the first field alone. A `k`-field caller reads
`report.residual_rms` instead.

The blended step test replaces the mean-relative one when `ctl.step_relative` or
`ctl.step_absolute` is set. It is

    mean_i [ du_i^2 - (step_relative u_i^2 + step_absolute) ]  <  0

and **both tolerances are in squared units**, as in the original: ask for a step
of `1.e-6` with `step_absolute = 1.e-12`. A purely relative test divides by the
iterate and so says nothing where the solution passes through zero - which in a
wave is every point, twice a period.

**What it is worth.** `examples/buchar/pde/02_fdm_nonlinear_static_solver` ships
the pair. `config_006` and `config_007` differ in one row - the residual
tolerance - and nothing else. The step test alone reports convergence after 37
iterations with a largest error of `8.99e-3`; both tests together run to 174 and
reach `6.70e-9`.

## When the iteration will not start

The two tests above ask whether a Newton iteration has finished. This section is
about the other end of a run: a step that is the wrong *shape*, and the two
things `pde.fdm` offers for it.

### A checkerboard step, and why no norm sees it

An equation nonlinear in `u'` has a Jacobian whose first-derivative part is
antisymmetric, and an antisymmetric difference operator is nearly blind to the
grid's highest mode - the sawtooth that alternates sign from node to node. So a
Newton step can come back carrying that mode, with a perfectly ordinary norm.
Damping does not help: a shorter checkerboard is still a checkerboard.

`report.oscillation` measures the step's shape rather than its size:

    osc_a  =  | sum_i (-1)^i (du_{i+1,a} - du_{i,a}) |
              ----------------------------------------
                sum_i | du_{i+1,a} - du_{i,a} |

taken over the worst field, because a checkerboard in one field is a
checkerboard. It is **exactly 1** on a pure checkerboard and **exactly 0** on a
step with no alternation, which is tested with `==` rather than to a
tolerance.

**The normalisation is what makes a threshold possible.** The bare alternating
sum carries the units of `u` and grows with the point count, so a constant
compared against it is a per-problem, per-grid tuning number that every
refinement invalidates. Against the ratio, `0.5` means the same thing
everywhere. A step with no variation at all reports `0` rather than dividing a
zero by a zero.

It costs one subtraction per unknown, inside the pass that was already applying
the update - the same trade `residual_rms` makes.

### Strategy one: continuation

Add a stabilizing term to the residual and drive its coefficient to zero. `@d`
differentiates the extra term like any other, so **the module needs nothing for
the term itself** - the caller writes it into its own residual, where it stays
visible. What the module owns is the schedule.

**Which sign stabilizes depends on how the residual is written**, and taking the
wrong one does not fail - it weakens the matrix diagonal, the checkerboard gets
worse, and the schedule raises `mu` against itself. A stabilizing term must
*strengthen* the diagonal. Written as `a u'' + ... = 0` with `a > 0`, whose
diagonal contribution is `-2a/h^2`, the two terms are `-mu u` and `+mu u''`;
written as `-a u'' - ... = 0`, both signs flip.

`fdm_stabilizer` carries the schedule and `fdm_stabilize(ref s, report)`
advances it by one step, returning the coefficient the next residual should
carry. **The residual decides first:**

| Observation | Action |
| --- | --- |
| the residual fell | lower `mu` towards zero |
| it did not, and the step was a checkerboard | raise `mu` |
| it did not, and the step was not | leave `mu` alone |

That ordering was measured, not reasoned. `oscillation` is the shape of a step,
and a step near convergence is at rounding level where its shape is noise - a
run reports `0.92` on steps whose residual is falling by an order of magnitude
each time. A schedule raising `mu` on the detector alone would start stabilizing
a run that is landing. The third row matters too: a run that has stalled
*without* a checkerboard is not one this term can help, so the schedule declines
to touch it rather than biasing the answer for nothing.

**`mu` must reach exactly zero, and that is the trap the mechanism exists to
close.** At `mu > 0` the program has solved `R + mu u = 0`, a different equation
from the one its author wrote, and every test in `fdm_step_converged` passes on
a perfect answer to it - `residual_rms` included, because the residual being
measured is the stabilized one. So `mu` **snaps** to `0` below `mu_min` rather
than decaying towards it, and `fdm_stabilized_converged(report, ctl, s)` refuses
to call any step converged while `mu` is non-zero. **A caller holding a
stabilizer calls that instead of `fdm_step_converged`.** The two agree exactly
once `mu` is zero, which is every step of an unstabilized run.

**Build a stabilizer with `fdm_stabilizer()`, never with a bare `var`.** A
record's field defaults are applied by its constructor; a bare declaration
zeroes the storage, and here that is not a milder version of the same thing - a
zeroed `raise_factor` multiplies `mu` by nothing, a zeroed `mu_start` makes the
first raise set it to zero, and a zeroed `oscillation_limit` calls every step a
checkerboard. The schedule then runs, reports nothing wrong, and does nothing at
all. Override one knob by naming it: `fdm_stabilizer(raise_factor = 8.)`.

### Strategy two: a steepest-descent step

`fm_steepest` is a member of `fdm_method` like the Krylov names, but it is **not
a solver**. It replaces the Newton step with a single steepest-descent step on
`||A x - b||^2` taken from zero:

    av = A'f                 f = -b, the linear residual at x = 0
    bv = A av
    mu = (f.bv)/(bv.bv)      the exact minimiser along -av
    x  = -mu av

Its direction is downhill unconditionally and its length is the exact minimiser
along that direction, so it cannot overshoot and it cannot break down the way an
unpreconditioned Krylov method handed an indefinite Jacobian can. A zero
`bv.bv` is reported as `ns_breakdown` rather than divided by, unless the
right-hand side is itself zero, when the step is zero. Rows solved exactly
before the method runs are not part of the descent; they take their exact
update whichever method is named.

**It also barely moves.** One descent step on a system with the condition number
of a `1/h^2` discretisation shifts the iterate by about a part in ten thousand.
It is a safeguard, not a method: name it while the iterate is far away, and name
a real solver once it is close. Its steps are short by construction, so a step
test alone will declare convergence long before the equation is satisfied -
**arm `max_residual` whenever it is named.**

A test pins both halves: on an orthogonal system, where one descent step is the
answer, it produces the answer bit for bit - where GMRES, having done arithmetic
in its Givens rotations, is right only to rounding; and on a Laplacian it
produces something strictly shorter than the solve, whose interior is exactly
zero because `A'f` is non-zero only at the two nodes beside the eliminated
boundary rows.

### A non-finite step is not a converged one

`fdm_step_system` reports `ns_breakdown` when the step it was handed is not
finite. `step_norm` is the *mean relative*
step, so it divides by the iterate and skips a point whose magnitude is not
above zero - a guard against dividing by an exact zero, which a NaN fails too.
A wholly non-finite iterate therefore skipped every point and reported a mean
relative step of **exactly zero**, which every step test calls converged.

Measured on a model whose second Newton step overflowed: `residual_rms` came
back `inf`, `step_norm` came back `0`, and the run reported success on an answer
in which every point was NaN. The other two tests already refused it - the
blended test becomes NaN and `NaN < 0.` is false, and the residual test compares
`inf` against a tolerance - so only the **default** test was blind, which is the
worst one to be blind. The status check every caller already performs is what
catches it now, and on the one-field surface `fdm_step` leaves the caller's
vector untouched rather than poisoning it.

**This does not police the linear solvers.** A `linsolve_*` in `math.sparse` can
still report `ns_success` with a non-finite answer; what changed is that
`fdm_step_system` no longer calls such an answer converged.

### What it was worth, measured

`examples/buchar/pde/09_fdm_globalization` ships five runs of a model nonlinear
in `u'` in a convection-dominated regime, and the honest result is not the
expected one. The detector fires: started from a sawtooth, `oscillation` reaches
exactly `1`. **Newton converges through it anyway**, to `1.0e-10` in eleven
steps, from a zero start and a sawtooth start alike.

Both directions of the trade are in that corpus, because the term is not free.
Armed against a run that was already working, stabilization made it worse -
`config_004` stalls at the iteration cap three orders of magnitude off where
`config_001` lands. Armed where the steps really were checkerboards, it left a
measurably better answer - `config_005` reaches `2.0e-13` against `config_002`'s
`1.0e-10`, for two extra iterations. One settings row separates those runs. The
descent phase costs what it says it costs: `config_003` spends fifty descent
steps and leaves Newton the same ten it would have done from zero.

Where Newton did fail on that family it failed *arithmetically* - an exponential
nonlinearity overflows once a step overshoots, and the next Jacobian is not a
matrix of numbers. No strategy that still evaluates the model can rescue that;
damping is what controls it. **A problem that stalls in the way these strategies
are for is not yet in this corpus.**

## Evolution in time

A time-dependent problem is stepped by Rektorys' method of discretisation in
time - Rothe's method. Replace the time derivative by a difference quotient and
what is left at each level is an equation in `x` alone: **a boundary-value
problem, which is what everything above already solves.**

Nothing in the module changed to support this. The unknown of a step is `u` at
the new level; the levels behind it are data, as fixed within the step as `x` or
a material parameter. So the derivatives the assembler wants are still `dR/du`,
`dR/du'` and `dR/du''` at the new level, `fdm_model` still produces them, and
the same `fdm_step` solves the step. A nonlinear problem gets the same Newton
loop a steady nonlinear problem gets, run once per time level.

### The two schemes

Write the equation with its space side separated:

    parabolic    mass u_t            = S(u, u', u'')
    hyperbolic   m2 u_tt + m1 u_t    = S(u, u', u'')

`S` is what the caller writes, once. Each recipe takes it already evaluated at
the levels that scheme reads, and returns the four-column table `fdm_step`
consumes.

| Recipe | Scheme |
| --- | --- |
| `fdm_theta_terms(MASS, UU, UP, DT, SNEW, SOLD, TH)` | `mass (u^i - u^(i-1))/dt = TH S^i + (1-TH) S^(i-1)` |
| `fdm_newmark_terms(M2, M1, UU, UP, UPP, DT, SNEW, SOLD, SOLDER, BETA)` | `m2 (u^i - 2u^(i-1) + u^(i-2))/dt^2 + m1 (u^i - u^(i-2))/2dt = BETA S^i + (1-2 BETA) S^(i-1) + BETA S^(i-2)` |

`TH` is `0.5` for Crank-Nicolson, second order, and `1.` for implicit Euler,
first order and heavily damping. `BETA` is `0.25` for average acceleration -
second order, unconditionally stable - and `0.` for explicit central
differences, second order and stable only while `c dt / h <= 1`.

**`SNEW` must be passed symbolically and the stored levels as numbers.** That
asymmetry is the whole mechanism: `fdm_model` differentiates through `SNEW`, so
the Jacobian carries `dS/du''` and the step is implicit, while an old level
contributes nothing to a derivative because it is not a function of the unknown.

    expr row_terms(uu, du, d2u, uold, uolder, sold, solder, dtv, bt, c2) =
        fdm_newmark_terms(1., 0., uu, uold, uolder, dtv,
                          space(uu, du, d2u, c2), sold, solder, bt);

### The weights must be symmetric, and consistency does not give you that

Three weights summing to 1 make a hyperbolic scheme consistent, and that is the
check usually performed. It is not enough. Unless they are also symmetric about
the middle level, the amplification factor has modulus below one and every mode
decays at a rate nobody chose and nothing reports - an undamped equation
integrated with a quietly dissipative scheme produces a smooth, plausible answer
all the way down to zero.

Measured on `u_tt = -w^2 u`: a consistent but unsymmetric `(0.5, 1, -0.5)`
weighting converges at **first** order and retains 0.674 of its amplitude after
four periods at `dt = T/200`, where Newmark's `(0.25, 0.5, 0.25)` retains
0.999998. The decay over a run of length `T` goes like `exp(-w^2 dt T / 2)`, so
refining the grid in space - which raises the highest `w` the grid carries -
makes it worse. The Newmark family is symmetric by construction.

### History

`fdm_history` holds the two levels behind the step and the clock. The space side
is stored **as a residual rather than as derivative arrays**, so an old level's
`S` is evaluated once, when that level was new, instead of once per step that
reads it.

| Function | Result |
| --- | --- |
| `fdm_history_make(n, dt, t0)` | a history of `n` points, cleared |
| `fdm_start_older(u0, v0, s0, m2, m1, dt, ref older)` | the level before the initial one, to second order |
| `fdm_history_prime(ref h, u0, s0, older, s_older)` | load both levels before the first step |
| `fdm_advance(ref h, u, snew)` | rotate the levels, move the clock |

Fields are read as `h.dt`, `h.t`, `h.step`, `h.uprev`, `h.uprev2`, `h.sold`,
`h.solder`. Build one with `fdm_history_make` rather than a constructor call: a
record constructor **keyword** collides with an `expr` formal of the same name in
the caller's file, and `dt` is exactly the name a caller wants for
both. Member access is unaffected.

A parabolic problem has one level to give and passes the same pair twice; the
theta recipe never reads the older one.

### The start-up value is not a detail

A three-level scheme needs two starting levels and the problem supplies one.
`fdm_start_older` takes the second derivative from the equation itself:

    u(-dt) = u0 - dt v0 + (dt^2/2) (S(u0) - m1 v0)/m2

Dropping the quadratic term is the usual shortcut and it **costs a global
order**: the scheme stays second order, the run converges at first, and every
formula in it still looks right. Example 06 measures the observed order rather
than trusting it - configs 002 and 003 differ by four in `dt` and by sixteen in
error, at an end time where the exact solution crosses zero so the phase error
shows directly.

### The space side as a number, without writing the model twice

`fdm_advance` needs `S` at the accepted level as a value, and the row recipe
needs it as an expression. Both come from one definition, because **column 0 of
`fdm_model` is the residual itself**:

    expr space_terms(uu, du, d2u, c2) = fdm_model(space(uu, du, d2u, c2));

    def space_at(uu: float, du: float, d2u: float,
                 c2: float) -> vector[float]:
        var r: vector[float, 4] = space_terms(uu, du, d2u, c2);
        return r;
    ::

`r[0]` is `S` and `r[1..3]` are the partial derivatives. There is no value-level
copy of the model to drift out of step with the symbolic one.

### Energy

`fdm_wave_energy(order, grid, c2, m2, unew, uold, dt, beta)` is the discrete
energy of `m2 u_tt = (c2 u')'`,

    E = integral [ (m2/2) v^2 + (c2/2) (u_mid')^2 ] dx
        + (beta - 1/4) dt^2 integral (c2/2) (v')^2 dx

with `v` the mid-step velocity. The trailing term keeps it flat across the whole
Newmark family and vanishes at `beta = 1/4`. `c2` is per point, so a layered
material is the same call as a uniform one.

**Print it.** An undamped run must hold it constant, and a run that does not is
losing energy to its own time scheme - the failure that is otherwise invisible.
A model with its own potential adds that term itself: example 07 adds
`g u^4 / 4` to the module's linear part, which is the division the module keeps.

It is conserved to the accuracy of the **spatial** discretisation, not
algebraically, because the gradients come from the same stencils as the
solution. Within a period it rises and falls by about `4e-5` on a 161-point grid
and comes back. It is the absence of a trend that carries the information.

### An outgoing boundary

`fdm_outgoing_terms(SPEED, UU, UP, UPP, DT, DUU)` is the residual

    (3u^i - 4u^(i-1) + u^(i-2))/(2 dt) + SPEED u' = 0

so a wave leaves instead of reflecting. In one space dimension this condition is
**exact** for the constant-coefficient wave equation, not an approximation and
not an absorbing layer - the PML a two-dimensional model needs exists because no
such local condition is available there.

`SPEED` carries the sign of the outward direction: `+c` at the right end, `-c` at
the left. The wrong sign does not fail, it doubles the reflection.

It is a boundary row like any other, and it works for the same reason a Neumann
condition does: `u'` at an endpoint comes from the one-sided window
`fdm_derivatives` already produces there, accurate to the scheme's order. The
time derivative is one-sided over the two stored levels, second order for the
same reason. A system carrying such a row is genuinely nonsymmetric, so name
`fm_gmres` with a full restart or `fm_lsqr`, exactly as an internal interface
requires.

### The loop

    for s in range(nsteps):
        for iteration in range(newton_cap):
            fdm_derivatives(...)                 # u', u'' at the iterate
            fill terms: row_at(...) in the bulk,
                        fdm_dirichlet / fdm_outgoing_terms at the ends
            fdm_step(order, grid, terms, ref u, ctl)
            break when fdm_step_converged and fdm_residual_rms are both met
        ::
        evaluate S at the accepted level
        fdm_advance(ref hist, u, snew)
    ::

A linear problem sets the cap to 1: the residual is affine in the new level, so
one step lands on the answer and there is no inner loop at all.

## Choosing the linear solver

`fdm_control` carries `method` and `restart`, and the defaults - `fm_bicgstab`
and 30 - are what a bulk problem wants. **An interface row changes the answer.**
Mixing a one-sided row into an otherwise near-symmetric discretisation makes the
system genuinely nonsymmetric, and BiCGStab breaks down on it at every tolerance
rather than converging slowly. Name `fm_gmres` with `restart = 0`, which asks
for a subspace the size of the whole system and makes GMRES a direct method up
to rounding; `fm_lsqr` also solves it and needs no tolerance care.

`tolerance` is a **relative** residual, so a value below the attainable level -
roughly the norm of the assembled matrix times the machine epsilon, and a
`1/h^2` discretisation pushes that up as the grid refines - reports
`ns_iteration_limit` forever rather than converging. `1.e-10` is a working
choice where `1.e-14` is not. That is also why the interface example's error
settles at `1e-12` rather than `1e-16`: it is the linear solve's level, not the
stencil's.

The available methods are `fm_bicgstab`, `fm_gmres`, `fm_tfqmr`, `fm_cg`,
`fm_minres`, `fm_lsqr` and `fm_lsmr` - the unpreconditioned set `math.sparse`
offers, named rather than chosen, because no one of them serves every row shape
this module can assemble.

`fm_steepest` is in the same enumeration and is not one of them: it solves
nothing, it takes one steepest-descent step. See *When the iteration will not
start*.

## What varies at compile time and what at run time

This split is not a convention; it is forced by where the symbolic engine runs.

| Compile time | Run time |
| --- | --- |
| the equation and its derivatives | grid point count |
| the scheme order, and so every stencil weight | domain bounds |
| which quantities the equation mentions | parameter values |
| the boundary condition *kinds* | boundary condition *values* |
| | damping, iteration cap, tolerances |

The examples put the first column in a `config.bu` module beside `main.bu`,
imported with `import config;`, and the second in a settings file the program
reads with `fdm_settings`. A compile-time setting must be an `expr` constant, not
a `let` global: structural arguments reach `derive` recipes as literals, and a
`@select` comparing against a still-free symbol silently takes its default
rather than reporting anything.

`fdm_settings` seeds its file with the caller's defaults when there is none, so
a program works on a clean machine and leaves an editable file behind. `loadtxt`
skips `#` lines, so that file can carry a header naming each row.

**One build, many computations.** The settings file is named on the command
line, and `fdm_settings_path(fallback)` is the one line that reads it:

```buchar
let run_file: string = fdm_settings_path("fdm_run.txt");
let loaded: bool = fdm_settings(run_file, ref settings);
```

so a compiled solver behaves as

    solver.exe                 reads fdm_run.txt
    solver.exe coarse.txt      reads coarse.txt
    solver.exe stiff_case.txt  reads stiff_case.txt

and a file that does not exist yet is seeded with the defaults. Starting a new
case is therefore choosing a new name and editing what the run leaves behind - a
directory of settings files is a directory of computations from a single build,
so a family of parameter variations needs no program per parameter. An empty first argument falls back rather than opening
`""`, so a shell variable that expands to nothing does not quietly change which
file a run reads.

The four PDE examples ship a `configs/` directory of such files and a tracked
`results/` beside it, so what each parameter choice actually does is there to
read without building anything. Each example is run once per config, as
`main.exe configs/<name>.txt results/<name>.solution.txt`, from the example's own
directory. The second argument is a file the program fills with one row per grid
point; since a BUCHAR text file carries numbers only, the columns are named on
standard output, which the checker captures beside the solution.

The line the split still holds is the one above it: a different *equation*, a
different scheme order or a different number of fields is a `config.bu` edit and
a rebuild. Only the numbers move at run time.

## Function reference

### Compile-time recipes

| Recipe | Result |
| --- | --- |
| `fd_d1_3(o)`, `fd_d2_3(o)` | first and second derivative weights for a three-point window at offsets `o` |
| `fd_d1_5(o)`, `fd_d2_5(o)` | the same for a five-point window |
| `fdm_model(R)` | `{R, dR/du, dR/du', dR/du''}` from a residual written in `uu`, `du`, `d2u` |
| `fdm_model_system(R, U, D1, D2)` | four results: the `k` residuals and three `k` by `k` blocks |
| `fdm_model_interface(R, U, D1M, D2M, D1P, D2P)` | six results: the same, with a first- and second-derivative block for each of the two windows |
| `fdm_theta_residual(MASS, UU, UP, DT, SNEW, SOLD, TH)` | the theta-scheme residual of a first-order-in-time equation |
| `fdm_theta_terms(...)` | the same, through `fdm_model`: the four-column table |
| `fdm_newmark_residual(M2, M1, UU, UP, UPP, DT, SNEW, SOLD, SOLDER, BETA)` | the Newmark residual of a second-order-in-time equation |
| `fdm_newmark_terms(...)` | the same, through `fdm_model`: the four-column table |
| `fdm_outgoing_residual(SPEED, UU, UP, UPP, DT, DUU)` | `u_t + SPEED u' = 0`, an outgoing boundary |
| `fdm_outgoing_terms(...)` | the same, through `fdm_model` |
| `fdm_sbp_join(WM, DIVM, FLUXM, WP, DIVP, FLUXP)` | the space side of a summation-by-parts join or end row: both sides' equations weighted by their norms, with the flux mismatch as a penalty |

The offsets `o` must be a literal listing at the replay site. The two multi-result
recipes take a group binding at the call site.

### Run-time functions

| Function | Result |
| --- | --- |
| `fdm_grid(xmin, xmax, n)` | `n` equally spaced coordinates, endpoints included |
| `fdm_window_start(i, n, width)` | the window's start offset relative to point `i`, slid inside the grid |
| `fdm_window_start_sided(i, n, width, side)` | the same for a named side; a one-sided or near window that would run off the grid slides back inside |
| `fdm_sided_fits(i, n, order, side)` | whether that one-sided or near window fits without sliding |
| `fdm_stencil_d1(order)`, `fdm_stencil_d2(order)` | the weight table, one row per window position, row `v` starting at offset `-v` |
| `fdm_derivatives(order, grid, u, ref du, ref d2u)` | `u'` and `u''` at every point; `false` if the grid is smaller than the window |
| `fdm_derivatives_system(order, side, grid, uu, ref du, ref d2u)` | the same for `k` fields and a named side; the destinations are resized to `n` by `k` |
| `fdm_dirichlet`, `fdm_neumann`, `fdm_robin` | one table row for a standard boundary condition, one field |
| `fdm_clear_system(ref res, ref ju, ref jdu, ref jd2u, ref sides)` | zero every block and mark every channel unused |
| `fdm_set_point(i, r, block, ref res, ref ju)` | one point's `k` residuals and its value block |
| `fdm_set_channel(i, channel, side, first, second, ref jdu, ref jd2u, ref sides)` | one channel's window and its two derivative blocks |
| `fdm_clear_channel(i, channel, ref jdu, ref jd2u, ref sides)` | mark a channel unused and clear its blocks |
| `fdm_dirichlet_at(i, f, value, target, ref res, ref ju, ref jdu, ref jd2u)` | hold field `f` at a point, as an identity row |
| `fdm_absent(i, f, value, ref res, ref ju, ref jdu, ref jd2u)` | the trivial equation for a field that does not live there |
| `fdm_settings(path, ref values)` | load a settings file, seeding it when absent; `true` when it was read |
| `fdm_settings_path(fallback)` | the settings file named on the command line, or `fallback` when none was given |
| `fdm_step(order, grid, terms, ref u, ctl)` | one Newton step for one field, from the four-column table |
| `fdm_step_system(order, grid, res, ju, jdu, jd2u, sides, ref u, ctl)` | one Newton step for `k` coupled fields |
| `fdm_step_converged(report, ctl)` | whether the step met every armed test - a step test, and the residual test too when `max_residual` is set |
| `fdm_stabilize(ref s, report)` | advance the continuation schedule and return the `mu` the next residual should carry |
| `fdm_stabilized_converged(report, ctl, s)` | `fdm_step_converged`, and `mu` back at zero; what a caller holding a stabilizer calls instead |
| `fdm_residual_rms(terms)` | the root-mean-square residual of a one-field terms table; a `k`-field caller reads `report.residual_rms` |
| `fdm_history_make(n, dt, t0)` | a history of two levels and a clock, cleared |
| `fdm_start_older(u0, v0, s0, m2, m1, dt, ref older)` | the level before the initial one, to second order |
| `fdm_history_prime(ref h, u0, s0, older, s_older)` | load both levels before the first step |
| `fdm_advance(ref h, u, snew)` | rotate the levels and move the clock |
| `fdm_wave_energy(order, grid, c2, m2, unew, uold, dt, beta)` | the discrete energy of `m2 u_tt = (c2 u')'` |
| `fdm_sbp_layout(n, order, joins, ref op)` | a summation-by-parts layout of `n` points split at `joins`; `false`, and `op.order` 0, when refused |
| `fdm_sbp_least(order)` | the fewest points a region of a layout may hold: 8 at order 4, 3 at order 2 |
| `fdm_sbp_weight(op, grid, i, side)` | the norm weight `H_ii` of point `i` on a side, in units of `x`; 0 where the layout defines no such side |
| `fdm_derivatives_sbp(op, side, grid, uu, ref du, ref d2u)` | `fdm_derivatives_system` under a layout; zero where the side is not defined |
| `fdm_step_sbp(op, grid, res, ju, jdu, jd2u, sides, ref u, ctl)` | `fdm_step_system` under a layout, through the same assembler |
| `fdm_sbp_join_mass(wm, mm, wp, mp)` | the mass a join row carries: the two sides' masses weighted by their norms |
| `fdm_sbp_wave_energy(op, grid, c2, m2, unew, uold, dt, beta)` | the energy the layout conserves, with `c2` and `m2` one value per region |

The five writers return `false` on a shape or range mismatch and write nothing.

`fdm_control` carries `max_iterations`, `min_step`, `damping`, `tolerance`,
`solver_iterations`, `restart`, `method`, `step_relative`, `step_absolute` and
`max_residual`. `fdm_report` carries `status`, `iterations`, `step_norm`,
`step_test`, `residual_rms` and `oscillation`. `fdm_stabilizer` carries `mu`,
`mu_start`, `mu_min`, `mu_max`, `raise_factor`, `lower_factor`,
`oscillation_limit`, `residual_drop` and `last_residual`, and must be built with
`fdm_stabilizer()` rather than a bare `var`. Those three tolerances are zero by default,
which leaves `fdm_step_converged` on the plain mean-relative step test an
existing caller already had. `fdm_history` carries
`dt`, `t`, `step`, `uprev`, `uprev2`, `sold` and `solder`. `fdm_side` is `fs_none`, `fs_slid`, `fs_minus`,
`fs_plus`, `fs_minus_near`, `fs_plus_near`; `fdm_method` is `fm_bicgstab`, `fm_gmres`, `fm_tfqmr`, `fm_cg`,
`fm_minres`, `fm_lsqr`, `fm_lsmr`, `fm_steepest`. `fdm_channels` is 2, and the two channels are
`fdm_channel_a` and `fdm_channel_b`. `fdm_sbp` carries `order`, `n`, `ends`
and the resolved rows, and is built with `fdm_sbp_layout`; a layout with
`order` 0 is refused by every function that takes one.

**Orders 2 and 4 are the supported set, and any other order is refused** -
`fdm_derivatives` and `fdm_derivatives_system` return `false`, `fdm_step` and
`fdm_step_system` report `ns_invalid_input`. Each order is its own recipe rather
than a parameter, because `@d[s:k]` needs a literal derivative order and
`@table` a literal window size.

## Limits, stated plainly

* One space dimension. Several coupled fields are supported; a field may live on
  part of the domain.
* Uniform grids. The spacing is read as `grid[1] - grid[0]`, and the derived
  stencils assume it is constant. A non-uniform grid needs weights computed
  from actual node positions, which cannot be a compile-time derivation because
  the positions are not known then. A diffusion in conservative form on a
  graded mesh, with step-size control in time, is what `pde.fve` solves - see
  [Finite volume elements](finite_volume_elements.md).
* Time stepping is by Rothe's method: one theta scheme for a first-order-in-time
  equation and the Newmark family for a second-order one, both with a uniform
  step. There is no step-size control and no error estimator, so a run's step is
  chosen by the caller and checked by refining it.
* Two levels of history, which is what those schemes read. A multistep method
  wanting more would need the record widened.
* Derivatives up to second order, since `@d[s:k]` needs a literal `k` and the
  module provides `k` of 1 and 2.
* Two derivative channels per point, which is every side a node has in one
  dimension, and one window per channel shared by all `k` equations at that
  node.
* A node carrying a two-sided condition must sit at least `order` points from
  either end of the grid, so that both one-sided windows fit. `fdm_sided_fits`
  reports it; a window that does not fit slides inside and stops being
  one-sided.
* At order 4, a time-dependent problem across an internal interface is stable
  with the near windows beside the interface node by measurement, not by an
  energy proof. The summation-by-parts layout has the proof, for coefficients
  constant inside each region. A coefficient varying inside a region, a
  first-order term or a nonlinear flux still assembles under it, unproven; a
  variable-coefficient SBP operator, `(k(x) u')'` with `k` read at the
  neighbours, is not offered.
* The summation-by-parts layout has a `k`-field surface only, and no one-field
  `fdm_step` counterpart. Each of its regions needs at least
  `fdm_sbp_least(order)` points: 8 at order 4, 3 at order 2.
* The value at a node is single-valued, so a condition may read `u(x-)` and
  `u(x+)`, but they are the same number. A genuine jump in the field itself
  needs two fields on complementary subdomains rather than one node.

For more than one dimension, note that a stencil on a tensor-product grid is the
**outer product of the one-dimensional stencils** - the mixed weight for
`d2/dxdy` is `w1[a] * w1[b]` - so the derivation above extends to 2-D and 3-D at
the cost of the 1-D weights per axis, without ever solving a multivariate
system. That is the route a future 2-D module should take.
