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
a variable of the same name elsewhere in the file (BUCHAR/3-14), which is why
the examples call their derivative vectors `slope` and `curvature`.

## The assembly loop

The caller owns the loop. The module cannot own it, because a function type
cannot cross a module boundary in BUCHAR today, so there is no way to hand the
module your equation. That turned out to be the better shape anyway: the Newton
iteration is visible in your own file, where you can change it.

```buchar
let grid: vector[float, 1] = fdm_grid(0., 1., n);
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
the same three statements in a loop until `report.step_norm` is small.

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

This is why `fdm_derivatives` computes `u'` and `u''` at **every** point,
endpoints included: `fdm_window_start` slides the window inside the grid, so the
first point gets the fully forward window `{0, 1, 2, ...}` and the last the
fully backward one. A Neumann condition is therefore imposed to the scheme's own
order - fourth order if you asked for fourth - rather than to the first order a
naive one-sided difference would give. That accuracy is the usual defect of a
hand-written Neumann boundary, and `tests/buchar/cases/compile/t1080` is the
case that would catch it: wrong one-sided weights still converge, just at second
order, and only a refinement study reveals it.

A boundary condition the three helpers do not cover needs no new machinery.
Write it as a residual and put it through `fdm_model`, exactly like the interior
equation - including a nonlinear one, such as a radiation condition
`u' + c u^4 - g`, whose Jacobian entry `4 c u^3` the compiler will produce.

## Subdomains: different equations in different regions

The loop above already shows the mechanism, and it is the one the Wolfram
original spells as a list of `{predicate, equations}` rules: **each point is
asked which equation it carries.** Nothing in the module privileges the interior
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

Two cautions at an interface, both physics rather than language:

* **Put a grid point on the interface.** A discontinuity inside a window is
  what destroys the order of accuracy, because the polynomial the stencil fits
  cannot follow a kink. With a node on the interface, each side's window sees
  only its own material.
* **Give the interface its own equation.** A point where two materials meet
  usually carries a matching condition - continuity of the flux, say,
  `k_left u'(x-) = k_right u'(x+)` - rather than either bulk equation. Today the
  module offers one derivative per point, computed from the point's own window,
  so a genuine two-sided flux match needs both one-sided derivatives at that
  node. That is a real limitation and is noted below.

## A quantity that exists only on part of the domain

This is the case the module does **not** cover today, and it is worth being
precise about why.

The unknown is one vector `u` with one value per grid point, and `fdm_step`
builds one equation per point. A second quantity living on only part of the
domain - a concentration in one layer, a temperature in the solid but not the
fluid - needs two things the module lacks: several unknowns per point, and a
per-region decision about which of them exist.

The shape it will take is already visible. With `k` fields, the unknown vector
becomes `k` values per node and the table gains a block of `k` by `k` partial
derivatives per point, since each equation may depend on every field. The
assembler's chain rule is unchanged; only the indexing widens. A field absent in
a region is then handled the way every finite-difference code handles it: the
node still carries a row, and that row is the trivial equation `u_absent = 0`,
which keeps the matrix square and costs one diagonal entry. The alternative -
renumbering the unknowns so absent fields take no space - saves memory and
makes the assembly much harder to read, which is not the trade this module
should make first.

Multi-field support is planned as BUCHAR/7-10. Until then, a two-field problem
is written by hand against `math.sparse`, the way
`examples/buchar/math/04_sparse_laplacian_cg` does.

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
imported with `import config;`, and the second in a `fdm_run.txt` the program
reads with `fdm_settings`. A compile-time setting must be an `expr` constant, not
a `let` global: structural arguments reach `derive` recipes as literals, and a
`@select` comparing against a still-free symbol silently takes its default
rather than reporting anything.

`fdm_settings` seeds its file with the caller's defaults when there is none, so
a program works on a clean machine and leaves an editable file behind. `loadtxt`
skips `#` lines, so that file can carry a header naming each row.

## Function reference

### Compile-time recipes

| Recipe | Result |
| --- | --- |
| `fd_d1_3(o)`, `fd_d2_3(o)` | first and second derivative weights for a three-point window at offsets `o` |
| `fd_d1_5(o)`, `fd_d2_5(o)` | the same for a five-point window |
| `fdm_model(R)` | `{R, dR/du, dR/du', dR/du''}` from a residual written in `uu`, `du`, `d2u` |

The offsets `o` must be a literal listing at the replay site.

### Run-time functions

| Function | Result |
| --- | --- |
| `fdm_grid(xmin, xmax, n)` | `n` equally spaced coordinates, endpoints included |
| `fdm_window_start(i, n, width)` | the window's start offset relative to point `i`, slid inside the grid |
| `fdm_stencil_d1(order)`, `fdm_stencil_d2(order)` | the weight table, one row per window position, row `v` starting at offset `-v` |
| `fdm_derivatives(order, grid, u, ref du, ref d2u)` | `u'` and `u''` at every point; `false` if the grid is smaller than the window |
| `fdm_dirichlet`, `fdm_neumann`, `fdm_robin` | one table row for a standard boundary condition |
| `fdm_settings(path, ref values)` | load a settings file, seeding it when absent; `true` when it was read |
| `fdm_step(order, grid, terms, ref u, ctl)` | one Newton step: assemble, solve, apply the damped update |

`fdm_control` carries `max_iterations`, `min_step`, `damping`, `tolerance` and
`solver_iterations`. `fdm_report` carries `status`, `iterations` and
`step_norm`.

**Orders 2 and 4 are the supported set, and any other order is refused** -
`fdm_derivatives` returns `false`, `fdm_step` reports `ns_invalid_input`. Each
order is its own recipe rather than a parameter, because `@d[s:k]` needs a
literal derivative order and `@table` a literal window size.

## Limits, stated plainly

* One space dimension, one unknown field. Multi-field is BUCHAR/7-10.
* Uniform grids. The spacing is read as `grid[1] - grid[0]`, and the derived
  stencils assume it is constant. A non-uniform grid needs weights computed
  from actual node positions, which cannot be a compile-time derivation because
  the positions are not known then.
* Steady problems. There is no time stepping.
* Derivatives up to second order, since `@d[s:k]` needs a literal `k` and the
  module provides `k` of 1 and 2.
* One derivative per point, computed from that point's own window, so a
  two-sided interface matching condition cannot yet be expressed.

For more than one dimension, note that a stencil on a tensor-product grid is the
**outer product of the one-dimensional stencils** - the mixed weight for
`d2/dxdy` is `w1[a] * w1[b]` - so the derivation above extends to 2-D and 3-D at
the cost of the 1-D weights per axis, without ever solving a multivariate
system. That is the route a future 2-D module should take.
