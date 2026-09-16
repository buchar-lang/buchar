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
assembler and one chain rule rather than two that could drift - and
`tests/buchar/cases/compile/t1090` demands the two paths agree bit for bit, not
to a tolerance. Read the one-field sections first: everything in them is true of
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

Two cautions at an interface, both physics rather than language, and both
answered by the general surface:

* **Put a grid point on the interface**, and keep every bulk window off the
  join. A discontinuity inside a window is what destroys the order of accuracy,
  because the polynomial the stencil fits cannot follow a kink. A node on the
  interface is not enough on its own at order 4: the node next to it has a
  five-point centred window that reaches across. Give that node the one-sided
  window on its own side instead - two lines in the fill loop, and the
  difference between an error of `1.4e-12` and one of `0.18` in
  `examples/buchar/pde/04_fdm_internal_interface`.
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
fifteen without, and nothing else in its output differs.
`tests/buchar/cases/compile/t1084` pins that difference.

## Internal interfaces and one-sided conditions

Each point has two derivative **channels**, and each channel names the window
its sensitivities refer to:

| Side | Window | Meaning |
| --- | --- | --- |
| `fs_none` | - | the channel is unused and is skipped entirely |
| `fs_slid` | centred, slid inside the grid | the usual choice |
| `fs_minus` | fully backward, ending at the point | `u'(x-)` |
| `fs_plus` | fully forward, starting at the point | `u'(x+)` |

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
the matching node - and read each result where that side applies.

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
only where the field lives; where it does not it is exactly `0.`, which
`tests/buchar/cases/compile/t1088` checks with `==` rather than a tolerance.

The alternative - renumbering the unknowns so absent fields take no space -
saves memory, complicates every index, and moves a mapping table into the
caller. That is not the trade this module makes first.

`fdm_dirichlet_at` is the same writer with a target, and is how a field's value
is held at a point on the `k`-field surface.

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
which is how the Wolfram demo corpus's parameter families are reproduced without
a demo per parameter. An empty first argument falls back rather than opening
`""`, so a shell variable that expands to nothing does not quietly change which
file a run reads.

The four PDE examples ship a `configs/` directory of such files and a tracked
`results/` beside it, so what each parameter choice actually does is there to
read without building anything. `tests/examples/check_examples.py` runs the
built executable once per config as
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

The offsets `o` must be a literal listing at the replay site. The two multi-result
recipes take a group binding at the call site.

### Run-time functions

| Function | Result |
| --- | --- |
| `fdm_grid(xmin, xmax, n)` | `n` equally spaced coordinates, endpoints included |
| `fdm_window_start(i, n, width)` | the window's start offset relative to point `i`, slid inside the grid |
| `fdm_window_start_sided(i, n, width, side)` | the same for a named side; a one-sided window that would run off the grid slides back inside |
| `fdm_sided_fits(i, n, order, side)` | whether that one-sided window fits without sliding |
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

The five writers return `false` on a shape or range mismatch and write nothing.

`fdm_control` carries `max_iterations`, `min_step`, `damping`, `tolerance`,
`solver_iterations`, `restart` and `method`. `fdm_report` carries `status`,
`iterations` and `step_norm`. `fdm_side` is `fs_none`, `fs_slid`, `fs_minus`,
`fs_plus`; `fdm_method` is `fm_bicgstab`, `fm_gmres`, `fm_tfqmr`, `fm_cg`,
`fm_minres`, `fm_lsqr`, `fm_lsmr`. `fdm_channels` is 2, and the two channels are
`fdm_channel_a` and `fdm_channel_b`.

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
  the positions are not known then.
* Steady problems. There is no time stepping.
* Derivatives up to second order, since `@d[s:k]` needs a literal `k` and the
  module provides `k` of 1 and 2.
* Two derivative channels per point, which is every side a node has in one
  dimension, and one window per channel shared by all `k` equations at that
  node.
* A node carrying a two-sided condition must sit at least `order` points from
  either end of the grid, so that both one-sided windows fit. `fdm_sided_fits`
  reports it; a window that does not fit slides inside and stops being
  one-sided.
* The value at a node is single-valued, so a condition may read `u(x-)` and
  `u(x+)`, but they are the same number. A genuine jump in the field itself
  needs two fields on complementary subdomains rather than one node.

For more than one dimension, note that a stencil on a tensor-product grid is the
**outer product of the one-dimensional stencils** - the mixed weight for
`d2/dxdy` is `w1[a] * w1[b]` - so the derivation above extends to 2-D and 3-D at
the cost of the 1-D weights per axis, without ever solving a multivariate
system. That is the route a future 2-D module should take.
