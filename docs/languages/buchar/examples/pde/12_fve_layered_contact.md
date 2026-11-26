<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Heat across the contact of two solids

Two solids at different temperatures are pressed together, and heat flows from
the warmer into the cooler across their contact. The finite-volume-element
library solves it on a mesh graded toward the contact, with a time step that
grows as the heat slows down. The answer is known in closed form, so the
printed error is the method's own, and five runs separate the error the mesh
makes from the error the time steps make.

## What it demonstrates

- `pde.fve`: the box method, in which a node on the contact is the whole
  interface condition.
- `fve_mesh_graded`: cells of a chosen size at the contact, growing away from
  it.
- The model written once as three listings, density, conductivity and source,
  and differentiated by `fve_model_element` and `fve_model_node`.
- Variable-step BDF2 with local-error control: `fve_step_for`, `fve_predict`
  and `fve_accept`, landing on chosen output times.
- The heat content, conserved to rounding by construction.

## The problem

```text
d/dt (C T) = d/dx (k dT/dx)     on 0 < x < 200 nm,   insulated ends
A, x < 100 nm:   k = 2.9 W/(m K),     C = 2.67e6 J/(m^3 K),   T = 400 K
B, x > 100 nm:   k = 1.366 W/(m K),   C = 1.64e6 J/(m^3 K),   T = 300 K

exact, while the ends feel nothing:
  T = Tc + (T_A - Tc) erf((a - x) / (2 sqrt(D_A t)))    for x < a
  T = Tc + (T_B - Tc) erf((x - a) / (2 sqrt(D_B t)))    for x > a
  Tc = (e_A T_A + e_B T_B) / (e_A + e_B),   e = sqrt(k C),   D = k / C
```

The contact temperature `Tc` is fixed by the two effusivities and does not
change in time: the solid with the larger effusivity holds the contact nearer
its own temperature. The run starts from the closed form at 10 ps and stops at
100 ps, before the heat reaches either end.

## The program

The model lives in `config.bu`, three listings over the one field `T`.
Replacing a listing changes the physics without changing `main.bu`:

```buchar
# The model, read while the program is compiled.
#
# THE PROBLEM. Two solids, A on the left at 400 K and B on the right at 300 K,
# are pressed together at x = a. Each conducts heat by Fourier's law with its
# own conductivity k and volumetric heat capacity C:
#
#     d/dt (C T) = d/dx (k dT/dx),    C, k those of A for x < a, of B for x > a.
#
# `pde.fve` takes this in conservative form, d/dt e = d/dx(K dT/dx) + S, so
# the model is three listings - the density e, the conductivity K and the
# source S - over the listing of fields, here one, T. A different heat problem
# is a different set of listings and nothing else: a temperature-dependent
# conductivity is `{k0 * tt / 300.}`, a heat source is `{q}`, and `main.bu`
# does not change.
#
# THE ANSWER IS KNOWN. While each solid is thick enough that its far end has
# not yet felt the contact, the temperature is two error functions meeting at
# the contact temperature
#
#     Tc = (eA TA + eB TB) / (eA + eB),    e = sqrt(k C), the effusivity,
#
# which stays constant in time: the side with the larger effusivity holds the
# interface nearer its own temperature. The program measures its error against
# this closed form.

module config;

# Solid A, left: conductivity [W/(m K)] and heat capacity [J/(m^3 K)].
expr conductivity_a = 2.9;
expr capacity_a     = 2850. * 936.879;
# Solid B, right.
expr conductivity_b = 1.36567;
expr capacity_b     = 2210. * 742.344;

# The two starting temperatures [K], and the thickness of each solid [m].
expr temperature_a = 400.;
expr temperature_b = 300.;
expr thickness     = 100.e-9;

# The model over one field, `tt`. `kap` and `cap` are the element's material
# constants, handed in by the fill loop for the element being filled. The
# source is written as `0 * tt` so that it is a listing over the field like
# the other two, and its derivative comes out as the zero it is.
expr fields(tt)                = {tt};
expr conduction(tt, kap)       = {kap};
expr content_density(tt, cap)  = {cap * tt};
expr heating(tt)               = {0. * tt};
```

The main program builds the mesh, fills the model element by element, and
steps in time with Newton's method at each step:

```buchar
# Heat across the contact of two different solids, by the finite volume
# element method of `pde.fve`, on a mesh graded toward the contact and with a
# time step that grows as the heat slows down.
#
#     d/dt (C T) = d/dx (k dT/dx),   A at 400 K for x < a,  B at 300 K for x > a
#
# Demonstrates: `fve_mesh_graded`, the two model recipes `fve_model_element`
# and `fve_model_node`, the fill loop, `fve_newton` with
# `fve_newton_converged`, variable-step BDF2 through `fve_step_for`,
# `fve_predict` and `fve_accept`, the conserved content `fve_content`, and a
# closed-form check of the error.
#
# WHY A NODE SITS ON THE CONTACT. The mesh's breaks are nodes, and the contact
# is a break. The trial function is continuous there by construction, and the
# node's control volume is half in A and half in B, each half with its own
# material, so the flux leaving A is the flux entering B: the interface
# condition is the equation itself, not a row written for it.
#
# WHY THE MESH IS GRADED. The temperature bends sharply at the contact and
# hardly at all far from it. `fve_mesh_graded` puts cells of `hmin` at the
# contact and lets them grow by about `growth` per cell up to `hmax`, so the
# nodes go where the curvature is. The scheme stays second order on such a
# mesh because neighbouring cells differ by a factor near one.
#
# WHY THE STEP GROWS. Diffusion slows as t^(-1/2), so a step that resolves the
# first picoseconds is wasted later. The controller estimates each step's local
# error and sets the next step from it, at most doubling, so a run to 100 ps
# takes tens of steps rather than the hundred a fixed step of 1 ps needs.
#
#     row 0   hmin, the cell size at the contact [nm]
#     row 1   growth, the largest ratio of neighbouring cells
#     row 2   hmax, the largest cell [nm]
#     row 3   atol, the local-error tolerance [K]; 0 for a fixed step
#     row 4   the fixed step [ps], read when row 3 is 0
#     row 5   the end time [ps]; the run starts at 10 ps from the closed form
#
# THE CONFIG SET. `configs/` holds one settings file per thing this example
# shows. The example check runs the built executable once per config, from
# this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# and keeps what it wrote and printed under `results/`. The figures are
# `<name>.profiles.svg`, `<name>.steps.svg` and `<name>.mesh.svg`.

import pde.fve;
import math.sparse;
import io.plot.listplot;
import io.text.format;
import config;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# THE TWO RECIPES, replayed on the model in `config.bu` while compiling. Each
# gives the listing it was handed and its derivatives by every field, so the
# Newton Jacobian is never written by hand.
expr {kk(tt, kap), dkk(tt, kap)} = fve_model_element(conduction(tt, kap),
                                                     fields(tt));
expr {ee(tt, cap), dee(tt, cap), ss(tt), dss(tt)} =
    fve_model_node(content_density(tt, cap), heating(tt), fields(tt));

let k_a: float = conductivity_a;
let c_a: float = capacity_a;
let k_b: float = conductivity_b;
let c_b: float = capacity_b;
let t_a: float = temperature_a;
let t_b: float = temperature_b;
let width: float = thickness;
let t_start: float = 10.e-12;

# The closed form needs erf, which is Simpson's rule on 2/sqrt(pi) exp(-s^2)
# here, accurate to about 1e-14 at this many panels.
def erf_simpson(z: float) -> float:
    let m: int = 4000;
    let hs: float = z / float(m);
    var acc: float = 1. + exp(-(z * z));
    for j in range(1, m):
        let s: float = float(j) * hs;
        var wj: float = 2.;
        if j % 2 == 1:
            wj = 4.;
        ::
        acc += wj * exp(-(s * s));
    ::
    return 2. / sqrt(pi) * acc * hs / 3.;
::

def contact_temperature() -> float:
    let e_a: float = sqrt(k_a * c_a);
    let e_b: float = sqrt(k_b * c_b);
    return (e_a * t_a + e_b * t_b) / (e_a + e_b);
::

def exact(x: float, t: float) -> float:
    let tc: float = contact_temperature();
    if x < width:
        return tc + (t_a - tc)
                    * erf_simpson((width - x) / (2. * sqrt(k_a / c_a * t)));
    ::
    return tc + (t_b - tc)
                * erf_simpson((x - width) / (2. * sqrt(k_b / c_b * t)));
::

# THE FILL LOOP. Each element gets its conductivity at its mean state, and
# each of its two end nodes its density and source, all with the element's own
# material. A node on the contact is filled twice, once from each side, and
# that is what puts half of its control volume in each solid.
def fill(mesh: fve_mesh1d, u: matrix[float], ref m: fve_model1d) -> bool:
    var ok: bool = true;
    fve_clear(ref m);
    for el in range(fve_elements(mesh)):
        var kap: float = k_a;
        var cap: float = c_a;
        if mesh.material[el] == 1:
            kap = k_b;
            cap = c_b;
        ::
        let um: float = fve_mean(u, el, 0);
        var cv: vector[float, 1] = kk(um, kap);
        var cm: matrix[float, 1, 1] = dkk(um, kap);
        ok = ok and fve_set_element(ref m, el, cv, cm);
        for side in range(2):
            let ui: float = u[el + side, 0];
            var dv: vector[float, 1] = ee(ui, cap);
            var dm: matrix[float, 1, 1] = dee(ui, cap);
            var sv: vector[float, 1] = ss(ui);
            var sm: matrix[float, 1, 1] = dss(ui);
            ok = ok and fve_set_node(ref m, el, side, dv, dm, sv, sm);
        ::
    ::
    return ok;
::

# A settings file, seeded with the defaults when it is not there yet.
def settings(path: string, ref values: vector[float]) -> bool:
    let r := loadtxt(path, ref values);
    if r == io_success:
        return true;
    ::
    let w := savetxt(path, values);
    return false;
::

print("Example 12 - heat across the contact of two solids, finite volumes");
print(fmt_repeat("=", 72));
print("");

print("The problem  (e = density, K = conductivity, S = source)");
print("  d/dt e = d/dx (K dT/dx) + S,   0 < x < 2a,   a = "
      + fmt_fixed(width * 1.e9, 0) + " nm,   insulated ends");
print("  e = " + fmt_left(@text(content_density(T, rhoc)), 14) + "K = "
      + fmt_left(@text(conduction(T, k)), 20) + "S = "
      + @text(@simplify(heating(T))));
print("  A, x < a:  k = " + str(k_a) + " W/(m K),  rho c = "
      + fmt_sci(c_a, 3) + " J/(m^3 K),  T = " + str(t_a) + " K");
print("  B, x > a:  k = " + str(k_b) + " W/(m K),  rho c = "
      + fmt_sci(c_b, 3) + " J/(m^3 K),  T = " + str(t_b) + " K");
print("  contact temperature (eA TA + eB TB)/(eA + eB) = "
      + fmt_fixed(contact_temperature(), 4) + " K");
print("");

print("What the compiler derived");
print("  dK/dT = " + fmt_left(@text(dkk(T, k)), 12)
      + "de/dT = " + fmt_left(@text(dee(T, rhoc)), 12)
      + "dS/dT = " + @text(dss(T)));
print("");

# hmin, growth, hmax, atol, fixed step, end time
var values: vector[float, 6] = [0.4, 1.2, 5., 1.e-3, 1., 100.];
var run_file: string = "fve_run.txt";
if argc() >= 1:
    run_file = argv(1);
::
let loaded: bool = settings(run_file, ref values);
let hmin: float = values[0] * 1.e-9;
let growth: float = values[1];
let hmax: float = values[2] * 1.e-9;
let atol: float = values[3];
let fixed_step: float = values[4] * 1.e-12;
let t_end: float = values[5] * 1.e-12;
let adaptive: bool = atol > 0.;

print("Run settings");
if loaded:
    print("  read from      " + run_file);
else:
    print("  no settings file - wrote " + run_file + " with the defaults");
::
print("  mesh           " + str(values[0]) + " nm at the contact,"
      + " growth " + str(growth) + ", at most " + str(values[2]) + " nm");
if adaptive:
    print("  time step      variable BDF2, local error below "
          + fmt_sci(atol, 0) + " K");
else:
    print("  time step      fixed BDF2, " + str(values[4]) + " ps");
::
print("  time           " + fmt_fixed(t_start * 1.e12, 0) + " ps to "
      + fmt_fixed(t_end * 1.e12, 0) + " ps");
print("");

var breaks: vector[float, 3] = [0., width, 2. * width];
var mats: vector[int, 2] = [0, 1];
var caps: vector[float, 2] = [hmax, hmax];
var refine: vector[float, 1] = [width];
var mesh: fve_mesh1d;
var ok: bool = fve_mesh_graded(breaks, mats, caps, refine, hmin, growth,
                               ref mesh);
# A refused mesh - hmin not above zero, growth below one - falls back to the
# default one rather than stopping, and says so.
if not ok:
    print("  the mesh settings were refused (hmin > 0 and growth >= 1 are"
          + " needed); using 0.4 nm, 1.2, 5 nm");
    var fallback: vector[float, 2] = [5.e-9, 5.e-9];
    ok = fve_mesh_graded(breaks, mats, fallback, refine, 0.4e-9, 1.2,
                         ref mesh);
    print("");
::
let n: int = fve_nodes(mesh);
var smallest: float = 1.e300;
var largest: float = 0.;
for el in range(n - 1):
    smallest = min(smallest, mesh.x[el + 1] - mesh.x[el]);
    largest = max(largest, mesh.x[el + 1] - mesh.x[el]);
::
print("Mesh");
print("  " + str(n) + " nodes, cells " + fmt_fixed(smallest * 1.e9, 3)
      + " nm at the contact to " + fmt_fixed(largest * 1.e9, 3)
      + " nm at the ends");
print("");

var m: fve_model1d = fve_model_make(mesh, 1);
var work: fve_work1d = fve_work_make(mesh, 1);
let ctl: fve_control = fve_control(atol = 1.e-9, rtol = 1.e-13);
var u: matrix[float];
u.resize(n, 1);
for i in range(n):
    u[i, 0] = exact(mesh.x[i], t_start);
::
ok = fill(mesh, u, ref m);
let content0: float = fve_content(mesh, m, 0);

var stepper: fve_stepper = fve_stepper(h = 1.e-15, h_min = 1.e-18, rtol = 0.,
                                       atol = atol);
if not adaptive:
    stepper = fve_stepper(adaptive = false, h = fixed_step);
::

# THE TIME LOOP, run to each of four output times in turn. fve_step_for lands
# on each one; because the step may at most double, the steps just after a
# landing are short again, which is the price of an output time and why there
# are only four.
var outputs: vector[float, 5];
outputs[0] = t_start;
for o in range(1, 5):
    outputs[o] = t_start + (t_end - t_start) * float(o * o) / 16.;
::
var profiles: matrix[float, 5, n];
for i in range(n):
    profiles[0, i] = u[i, 0];
::
var hist: fve_history1d = fve_history_start(m, u, t_start);
var step_t: list[float] = [];
var step_h: list[float] = [];
var most_newton: int = 0;
var drift: float = 0.;
var failed: bool = false;
for o in range(1, 5):
    while hist.t < outputs[o] * (1. - 1.e-12):
        let h: float = fve_step_for(stepper, hist, outputs[o]);
        let bdf: fve_bdf = fve_bdf_make(hist, h, stepper.order);
        u = fve_predict(hist, h);
        var its: int = 0;
        var status: numerical_status = ns_success;
        for it in range(20):
            ok = ok and fill(mesh, u, ref m);
            let report: fve_report = fve_newton(mesh, m, hist, bdf, ref u,
                                                ref work, ctl);
            its += 1;
            status = report.status;
            if (status != ns_success) or fve_newton_converged(report, ctl):
                break;
            ::
        ::
        if status != ns_success:
            failed = true;
            break;
        ::
        most_newton = max(most_newton, its);
        # Refill at the converged state: the densities fve_accept keeps must
        # be those of the state it accepts.
        ok = ok and fill(mesh, u, ref m);
        if fve_accept(ref hist, ref stepper, m, u, h):
            step_t.append(hist.t);
            step_h.append(h);
            drift = max(drift, abs(fve_content(mesh, m, 0) / content0 - 1.));
        ::
    ::
    if failed:
        break;
    ::
    for i in range(n):
        profiles[o, i] = u[i, 0];
    ::
::

let taken: int = step_t.len;
var h_small: float = 1.e300;
var h_large: float = 0.;
for j in range(taken):
    h_small = min(h_small, step_h[j]);
    h_large = max(h_large, step_h[j]);
::
print("Time stepping");
if failed:
    print("  a Newton step FAILED at t = " + fmt_fixed(hist.t * 1.e12, 3)
          + " ps");
::
print("  " + str(stepper.accepted) + " steps accepted, " + str(stepper.rejected)
      + " rejected, at most " + str(most_newton)
      + " Newton steps per time step");
if taken > 0:
    print("  steps from " + fmt_sci(h_small * 1.e12, 2) + " ps to "
          + fmt_sci(h_large * 1.e12, 2) + " ps");
::
print("  heat content conserved to rounding, |E/E0 - 1| < 1e-12: "
      + str(drift < 1.e-12));
print("");

# THE ERROR, against the closed form at the end time.
var worst: float = 0.;
var worst_x: float = 0.;
for i in range(n):
    let err_i: float = abs(u[i, 0] - exact(mesh.x[i], hist.t));
    if err_i > worst:
        worst = err_i;
        worst_x = mesh.x[i];
    ::
::
var contact_node: int = 0;
for i in range(n):
    if mesh.x[i] == width:
        contact_node = i;
    ::
::
print("Solution  (t = " + fmt_fixed(hist.t * 1.e12, 1) + " ps)");
print("  " + fmt_right("x [nm]", 8) + fmt_right("computed [K]", 15)
      + fmt_right("exact [K]", 13) + fmt_right("error [K]", 12));
print("  " + fmt_repeat("-", 48));
var marks: vector[float, 5] = [0.5, 0.9, 1.0, 1.1, 1.5];
for q in range(5):
    let x: float = marks[q] * width;
    let tv: float = fve_value_at(mesh, u, 0, x);
    let want: float = exact(x, hist.t);
    print("  " + fmt_right(fmt_fixed(x * 1.e9, 1), 8)
          + fmt_right(fmt_fixed(tv, 4), 15)
          + fmt_right(fmt_fixed(want, 4), 13)
          + fmt_right(fmt_sci(tv - want, 2), 12));
::
print("  largest |error| at a node: " + fmt_sci(worst, 2) + " K, at x = "
      + fmt_fixed(worst_x * 1.e9, 2) + " nm");
print("  contact node: " + fmt_fixed(u[contact_node, 0], 4)
      + " K against Tc = " + fmt_fixed(contact_temperature(), 4) + " K");

if argc() >= 2:
    var solution: matrix[float, n, 4];
    for i in range(n):
        let want: float = exact(mesh.x[i], hist.t);
        solution[i, 0] = mesh.x[i];
        solution[i, 1] = u[i, 0];
        solution[i, 2] = want;
        solution[i, 3] = u[i, 0] - want;
    ::
    let written := savetxt(argv(2), solution, "whitespace", 12);
    print("");
    print("Files");
    if written == io_success:
        print("  " + fmt_left(argv(2), 53) + "x, computed, exact, error");
    else:
        print("  could not write " + argv(2));
    ::
::

# THE FIGURES: the profiles at the five output times against the closed form,
# the step size over time, and the mesh's cell sizes.
if argc() >= 3:
    let stem: string = argv(3);
    var xs_nm: vector[float, n];
    for i in range(n):
        xs_nm[i] = mesh.x[i] * 1.e9;
    ::
    let fine: int = 201;
    var xf: vector[float, fine];
    for j in range(fine):
        xf[j] = 2. * width * float(j) / float(fine - 1);
    ::
    var xf_nm: vector[float, fine];
    for j in range(fine):
        xf_nm[j] = xf[j] * 1.e9;
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "T(x) at five times, computed (markers) and exact (dashed)",
        xlabel = "x [nm]", ylabel = "T [K]", xmin = 0., xmax = 200.,
        ymin = 295., ymax = 405.,
        copyright = figure_copyright, licence = figure_licence));
    for o in range(5):
        var row: vector[float, n];
        for i in range(n):
            row[i] = profiles[o, i];
        ::
        var ex: vector[float, fine];
        for j in range(fine):
            ex[j] = exact(xf[j], outputs[o]);
        ::
        plot_add(ref p, xs_nm, row,
                 curve_style(colour = plot_colour(o), width = 0., marker = 2.5),
                 "t = " + fmt_fixed(outputs[o] * 1.e12, 1) + " ps");
        plot_add(ref p, xf_nm, ex,
                 curve_style(colour = plot_colour(o), width = 1.,
                             dash = "5,3"), "");
    ::
    plot_epilog_line(ref p, 100., 295., 100., 405., "#888888", 1.);
    plot_epilog_text(ref p, 50., 385., "A", "#444444", 14.);
    plot_epilog_text(ref p, 150., 315., "B", "#444444", 14.);
    let s1: canvas_status = plot_write_svg(p, stem + ".profiles.svg");

    var ts: vector[float, taken];
    var hs: vector[float, taken];
    for j in range(taken):
        ts[j] = step_t[j] * 1.e12;
        hs[j] = step_h[j] * 1.e12;
    ::
    var q: plot = plot_new(plot_options(
        width = 720., height = 400., title = "The accepted time steps",
        xlabel = "t [ps]", ylabel = "step [ps]", logx = true, logy = true,
        legend = false,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref q, ts, hs,
             curve_style(colour = "#3b6ea5", width = 1.2, marker = 2.5), "");
    let s2: canvas_status = plot_write_svg(q, stem + ".steps.svg");

    var mid: vector[float, n - 1];
    var size: vector[float, n - 1];
    for el in range(n - 1):
        mid[el] = 0.5 * (mesh.x[el] + mesh.x[el + 1]) * 1.e9;
        size[el] = (mesh.x[el + 1] - mesh.x[el]) * 1.e9;
    ::
    var r: plot = plot_new(plot_options(
        width = 720., height = 360., title = "Cell sizes of the graded mesh",
        xlabel = "x [nm]", ylabel = "cell [nm]", logy = true, legend = false,
        xmin = 0., xmax = 200.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref r, mid, size,
             curve_style(colour = "#3b6ea5", width = 1.2, marker = 2.5), "");
    let s3: canvas_status = plot_write_svg(r, stem + ".mesh.svg");
    if plot_ok(s1) and plot_ok(s2) and plot_ok(s3):
        print("  " + fmt_left(stem + ".profiles.svg", 53)
              + "T(x) at the output times");
        print("  " + fmt_left(stem + ".steps.svg", 53) + "the step size");
        print("  " + fmt_left(stem + ".mesh.svg", 53) + "the cell sizes");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 12 - heat across the contact of two solids, finite volumes
#   ========================================================================
#
#   The problem  (e = density, K = conductivity, S = source)
#     d/dt e = d/dx (K dT/dx) + S,   0 < x < 2a,   a = 100 nm,   insulated ends
#     e = {rhoc * T}    K = {k}                 S = {0}
#     A, x < a:  k = 2.9 W/(m K),  rho c = 2.670e+06 J/(m^3 K),  T = 400 K
#     B, x > a:  k = 1.36567 W/(m K),  rho c = 1.641e+06 J/(m^3 K),  T = 300 K
#     contact temperature (eA TA + eB TB)/(eA + eB) = 365.0234 K
#
#   What the compiler derived
#     dK/dT = {{0}}       de/dT = {{rhoc}}    dS/dT = {{0}}
#
#   Run settings
#     no settings file - wrote fve_run.txt with the defaults
#     mesh           0.4 nm at the contact, growth 1.2, at most 5 nm
#     time step      variable BDF2, local error below 1e-03 K
#     time           10 ps to 100 ps
#
#   Mesh
#     59 nodes, cells 0.427 nm at the contact to 4.833 nm at the ends
#
#   Time stepping
#     50 steps accepted, 0 rejected, at most 2 Newton steps per time step
#     steps from 1.00e-03 ps to 5.43e+00 ps
#     heat content conserved to rounding, |E/E0 - 1| < 1e-12: true
#
#   Solution  (t = 100.0 ps)
#       x [nm]   computed [K]    exact [K]   error [K]
#     ------------------------------------------------
#         50.0       399.9633     399.9758   -1.25e-02
#         90.0       382.6045     382.6007    3.77e-03
#        100.0       365.0238     365.0234    4.65e-04
#        110.0       328.4972     328.5017   -4.51e-03
#        150.0       300.0154     300.0069    8.48e-03
#     largest |error| at a node: 1.54e-01 K, at x = 114.77 nm
#     contact node: 365.0238 K against Tc = 365.0234 K
#
# READ THE CONTACT NODE FIRST. It sits on the interface, and it holds the
# contact temperature to 4e-4 K while the largest error, 0.15 K, is fifteen
# nanometres into B. That is where the profile bends hardest at 100 ps, and
# where the graded mesh has already grown to cells of a few nanometres: the
# error lives where the curvature is, and the curvature moves away from the
# contact as the heat spreads.
#
# THE STEPS GROW FROM 1 fs TO 5 ps, a factor of five thousand, and fifty of
# them cover 90 ps. Each new step is at most twice the last, so the first ten
# or so are spent climbing out of the femtoseconds the run was started in.
#
# THE CONFIG SET separates the two errors:
#
#     001  graded, 65 nodes                 error 0.15 K, contact 2e-4 K
#     002  every cell a quarter as large    error 1/15 of that: second order
#     003  uniform, the same 65 nodes       contact off by 0.06 K
#     004  a fixed 1 ps step                twice the steps, the same error
#     005  a tolerance 100 times tighter    three times the steps, same error
#
# 005 is the lesson 004 hides: once the time error is below the mesh error,
# no tolerance buys accuracy, and only a finer mesh does.
#
# THINGS WORTH CHANGING. Make the conductivity grow with temperature in
# `config.bu`, `{kap * tt / 300.}`: the model becomes nonlinear, Newton takes
# one step more per time step, and nothing in this file changes. Give the
# stack a heat source of 1e17 W/m^3, `{1.e17 + 0. * tt}`, and it warms: the
# content then grows by the source, and the conservation line says false.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_graded.txt results/config_001_graded.solution.txt results/config_001_graded
```

The settings file holds the cell size at the contact, the growth factor, the
largest cell, the local-error tolerance (0 for a fixed step), the fixed step
and the end time. The second argument names the solution table and the third
the prefix of the figures. The graded mesh of 65 nodes prints:

```text
Example 12 - heat across the contact of two solids, finite volumes
========================================================================

The problem  (e = density, K = conductivity, S = source)
  d/dt e = d/dx (K dT/dx) + S,   0 < x < 2a,   a = 100 nm,   insulated ends
  e = {rhoc * T}    K = {k}                 S = {0}
  A, x < a:  k = 2.9 W/(m K),  rho c = 2.670e+06 J/(m^3 K),  T = 400 K
  B, x > a:  k = 1.36567 W/(m K),  rho c = 1.641e+06 J/(m^3 K),  T = 300 K
  contact temperature (eA TA + eB TB)/(eA + eB) = 365.0234 K

What the compiler derived
  dK/dT = {{0}}       de/dT = {{rhoc}}    dS/dT = {{0}}

Run settings
  read from      configs/config_001_graded.txt
  mesh           0.2 nm at the contact, growth 1.2, at most 5 nm
  time step      variable BDF2, local error below 1e-03 K
  time           10 ps to 100 ps

Mesh
  65 nodes, cells 0.216 nm at the contact to 4.890 nm at the ends

Time stepping
  51 steps accepted, 0 rejected, at most 2 Newton steps per time step
  steps from 1.00e-03 ps to 5.39e+00 ps
  heat content conserved to rounding, |E/E0 - 1| < 1e-12: true

Solution  (t = 100.0 ps)
    x [nm]   computed [K]    exact [K]   error [K]
  ------------------------------------------------
      50.0       399.9640     399.9758   -1.17e-02
      90.0       382.6089     382.6007    8.15e-03
     100.0       365.0232     365.0234   -1.70e-04
     110.0       328.4867     328.5017   -1.50e-02
     150.0       300.0150     300.0069    8.05e-03
  largest |error| at a node: 1.51e-01 K, at x = 117.80 nm
  contact node: 365.0232 K against Tc = 365.0234 K

Files
  results/config_001_graded.solution.txt               x, computed, exact, error
  results/config_001_graded.profiles.svg               T(x) at the output times
  results/config_001_graded.steps.svg                  the step size
  results/config_001_graded.mesh.svg                   the cell sizes
```

## Results

![The temperature at the five output times, computed at the nodes (markers) and in closed form (dashed). The contact is at 100 nm.](../../../../../examples/buchar/pde/12_fve_layered_contact/results/config_001_graded.profiles.svg)

*Figure 1.* The temperature at the five output times, computed at the nodes (markers) and in closed form (dashed). The contact is at 100 nm.

![The cell sizes of the graded mesh: 0.2 nm at the contact, growing by 1.2 per cell up to 5 nm.](../../../../../examples/buchar/pde/12_fve_layered_contact/results/config_001_graded.mesh.svg)

*Figure 2.* The cell sizes of the graded mesh: 0.2 nm at the contact, growing by 1.2 per cell up to 5 nm.

![The accepted time steps: from 1 fs to about 5 ps. The dips follow each landing on an output time.](../../../../../examples/buchar/pde/12_fve_layered_contact/results/config_001_graded.steps.svg)

*Figure 3.* The accepted time steps: from 1 fs to about 5 ps. The dips follow each landing on an output time.

## The error in space and the error in time

Five runs to 100 ps:

| Config | Nodes | Steps | Largest error | Contact node |
| --- | --- | --- | --- | --- |
| 001 graded | 65 | 51 | 0.15 K | 2e-4 K |
| 002 every cell a quarter | 253 | 181 | 0.0099 K | below 1e-4 K |
| 003 uniform | 65 | 43 | 0.11 K | 0.056 K |
| 004 a fixed 1 ps step | 65 | 91 | 0.15 K | 2e-4 K |
| 005 a tolerance 100 times tighter | 65 | 181 | 0.15 K | 2e-4 K |

Quartering every cell divides the error by 15, which is second order in the
cell size. The uniform mesh of config 003 has the same nodes as the graded one
and a largest error no worse, but it misses the contact temperature by 0.06 K:
the grading spends its nodes where the profile bends at the contact. The
largest error of the graded mesh sits about 15 nm into the cooler solid,
where the profile still bends and the cells have already grown.

Configs 004 and 005 change only the time steps. A fixed step of 1 ps needs
about twice as many steps as the controller for the same answer. A tolerance a
hundred times tighter takes more than three times the steps and changes
nothing, because the error left is the mesh's: once the time error is below
it, only a finer mesh helps.

![The same run on a uniform mesh of 65 nodes.](../../../../../examples/buchar/pde/12_fve_layered_contact/results/config_003_uniform.profiles.svg)

*Figure 4.* The same run on a uniform mesh of 65 nodes.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
