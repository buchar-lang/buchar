<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# A laser pulse in a buried metal film

A femtosecond laser pulse is absorbed by the electrons of a titanium film
between two layers of silicon nitride. The electrons heat within a tenth of a
picosecond, hand their heat to the lattice over a few picoseconds, and the
lattice spreads it through the stack over nanoseconds. Two coupled, nonlinear
heat equations - one of them living in the film alone - are solved from 10 fs
to 30 ns, and the energy the stack gains is checked against the fluence.

## What it demonstrates

- Two coupled fields in `pde.fve`, with a source that couples them and a
  Jacobian block derived by `fve_model_node`.
- A field confined to some elements with `fve_set_present`: the electrons
  stop at the edge of the metal, and no boundary condition is written for it.
- A source that depends on time, the laser pulse.
- A step controller ranging over nine orders of magnitude, from 1e-5 ps to
  1e4 ps.
- An energy balance and an equilibrium temperature as checks.

## The problem

```text
two-temperature model (Te electrons, in Ti only; Tl lattice, everywhere)
  d/dt (gamma Te^2 / 2) = d/dx (ke0 Te/Tl dTe/dx) - g (Te - Tl) + p(x, t)
  d/dt (rho c Tl)       = d/dx (kl dTl/dx)        + g (Te - Tl)

stack     SiN 10 nm / Ti 12 nm / SiN 18 nm,   insulated ends,   300 K at t = 0
pulse     p = F exp(-s/delta) exp(-((t - 4 tau)/tau)^2) / norm
          s the depth into the film, F the absorbed fluence
```

The electron heat capacity `gamma Te` and the electron conductivity
`ke0 Te/Tl` depend on the temperatures, so both equations are nonlinear. The
pulse is normalised so that the energy it deposits per unit area is `F`.

## The program

The model is three listings over the two fields in `config.bu`, with the
material constants of titanium and silicon nitride:

```buchar
# The model, read while the program is compiled.
#
# THE PROBLEM. A titanium film between two layers of silicon nitride is hit by
# a femtosecond laser pulse. The light is absorbed by the metal's electrons,
# which heat far faster than the lattice can follow, so for a few picoseconds
# the film has two temperatures: the electrons' Te and the lattice's Tl. The
# two-temperature model gives each its own heat equation,
#
#     d/dt (gamma Te^2 / 2) = d/dx (ke0 Te/Tl dTe/dx) - g (Te - Tl) + p(x, t)
#     d/dt (rho c Tl)       = d/dx (kl dTl/dx)        + g (Te - Tl)
#
# with the electron heat capacity gamma Te growing with temperature, the
# electron conductivity ke0 Te/Tl, the coupling g that hands heat from the
# electrons to the lattice, and p the absorbed laser power. The electrons live
# only in the titanium; the nitride is an insulator and carries the lattice
# equation alone, without coupling or pulse.
#
# Both equations are in the conservative form `pde.fve` takes,
# d/dt e = d/dx(K du/dx) + S, so the model is three listings over the two
# fields {te, tl}: the densities e, the conductivities K and the sources S.

module config;

# Titanium [SI]: density, specific heat, lattice conductivity, the electron
# conductivity ke0 at Te = Tl, the electron heat-capacity coefficient gamma
# [J/(m^3 K^2)] and the electron-lattice coupling g [W/(m^3 K)].
expr ti_density              = 4506.;
expr ti_specific_heat        = 545.888;
expr ti_lattice_conductivity = 0.219;
expr ti_electron_conductivity = 21.9;
expr ti_gamma                = 329.;
expr ti_coupling             = 13.0e17;

# Silicon nitride [SI]: density, specific heat, conductivity.
expr sin_density             = 2850.;
expr sin_specific_heat       = 936.879;
expr sin_conductivity        = 2.9;

# The stack, top to bottom [m], and the starting temperature [K].
expr cap_thickness           = 10.e-9;
expr film_thickness          = 12.e-9;
expr substrate_thickness     = 18.e-9;
expr start_temperature       = 300.;

# The model over the electrons `te` and the lattice `tl`. `ke0`, `kl`, `gam`,
# `rhoc` and `g` are the element's material constants and `p` the absorbed
# power at the node, all handed in by the fill loop; in the nitride `ke0`,
# `gam`, `g` and `p` are zero and the electron field is absent anyway.
expr fields(te, tl)                     = {te, tl};
expr conduction(te, tl, ke0, kl)        = {ke0 * te / tl, kl};
expr content_density(te, tl, gam, rhoc) = {0.5 * gam * te * te, rhoc * tl};
expr exchange(te, tl, g, p)             = {p - g * (te - tl), g * (te - tl)};
```

The main program confines the electron field to the titanium, fills both
fields element by element, and steps in time to five output times:

```buchar
# A laser pulse heats the electrons of a titanium film buried in silicon
# nitride; the electrons hand the heat to the lattice within picoseconds, and
# the lattice spreads it through the stack over nanoseconds. Two coupled,
# nonlinear heat equations, one of them living in the film alone, solved by
# the finite volume element method of `pde.fve` from 10 fs to 30 ns.
#
# Demonstrates: two coupled fields, `fve_set_present` confining a field to
# some elements, a source that depends on time, a Jacobian with off-diagonal
# coupling derived by `fve_model_node`, a step controller ranging over six
# orders of magnitude, and an energy balance that the method keeps by
# construction.
#
# WHY THE ELECTRONS NEED NO BOUNDARY CONDITION. The electron field is marked
# absent from every nitride element. A node on the titanium's edge then has an
# electron unknown whose control volume lies wholly in the film, and no flux
# crosses the element it does not have: the zero electron flux at the
# interface is what the box method does with a field that stops, without a row
# written for it. The lattice field is present everywhere, so its temperature
# and flux are continuous through both interfaces.
#
# WHY ENERGY IS A CHECK AND NOT A HOPE. The fluxes telescope and the coupling
# moves heat from one field to the other, so the content of the stack, both
# fields together, changes only by what the pulse puts in. The program
# compares that change with the absorbed fluence, and the final temperature
# with the equilibrium that the conserved energy fixes.
#
#     row 0   absorbed fluence [J/m^2]
#     row 1   pulse duration tau [fs]: intensity exp(-((t - 4 tau)/tau)^2)
#     row 2   optical penetration depth into the titanium [nm]
#     row 3   hmin, the cell size at the two interfaces [nm]
#     row 4   growth, the largest ratio of neighbouring cells
#     row 5   atol, the local-error tolerance [K]
#     row 6   the end time [ps]
#
# THE CONFIG SET. The example check runs the built executable once per config,
# from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# and keeps what it wrote and printed under `results/`. The figures are
# `<name>.temperatures.svg`, `<name>.profiles.svg` and `<name>.steps.svg`.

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

# THE TWO RECIPES, replayed on the model in `config.bu` while compiling. The
# coupling g (Te - Tl) is in both sources, so dS/du is a full 2 x 2 block and
# Newton's Jacobian couples the fields at every node.
expr {kk(te, tl, ke0, kl), dkk(te, tl, ke0, kl)} =
    fve_model_element(conduction(te, tl, ke0, kl), fields(te, tl));
expr {ee(te, tl, gam, rhoc, g, p), dee(te, tl, gam, rhoc, g, p),
      ss(te, tl, gam, rhoc, g, p), dss(te, tl, gam, rhoc, g, p)} =
    fve_model_node(content_density(te, tl, gam, rhoc), exchange(te, tl, g, p),
                   fields(te, tl));

let rhoc_ti: float = ti_density * ti_specific_heat;
let rhoc_sin: float = sin_density * sin_specific_heat;
let x_top: float = cap_thickness;
let x_bottom: float = cap_thickness + film_thickness;
let x_end: float = x_bottom + substrate_thickness;
let t0: float = start_temperature;

# A settings file, seeded with the defaults when it is not there yet.
def settings(path: string, ref values: vector[float]) -> bool:
    let r := loadtxt(path, ref values);
    if r == io_success:
        return true;
    ::
    let w := savetxt(path, values);
    return false;
::

# fluence, tau, depth, hmin, growth, atol, end time
var values: vector[float, 7] = [1., 100., 15., 0.05, 1.15, 1.e-2, 30000.];
var run_file: string = "fve_run.txt";
if argc() >= 1:
    run_file = argv(1);
::
let loaded: bool = settings(run_file, ref values);
let fluence: float = values[0];
let tau: float = values[1] * 1.e-15;
let depth: float = values[2] * 1.e-9;
let hmin: float = values[3] * 1.e-9;
let growth: float = values[4];
let atol: float = values[5];
let t_end: float = values[6] * 1.e-12;
let t_peak: float = 4. * tau;

# The absorbed power density [W/m^3] at depth x and time t: the fluence,
# spread over the film by Beer's law and over time by the pulse, normalised so
# that its integral over the film and over all time is the fluence.
def pulse(x: float, t: float) -> float:
    let s: float = x - x_top;
    let spread: float = exp(-s / depth)
                        / (depth * (1. - exp(-film_thickness / depth)));
    let shape: float = exp(-((t - t_peak) / tau) * ((t - t_peak) / tau))
                       / (tau * sqrt(pi));
    return fluence * spread * shape;
::

# THE FILL LOOP at time t. Each element takes its material's constants; the
# nitride has none of the electron ones, so its sources and electron density
# vanish there, and the electron field is absent from it anyway.
def fill(mesh: fve_mesh1d, u: matrix[float], t: float,
         ref m: fve_model1d) -> bool:
    var ok: bool = true;
    fve_clear(ref m);
    for el in range(fve_elements(mesh)):
        let film: bool = mesh.material[el] == 1;
        var ke0: float = 0.;
        var gam: float = 0.;
        var g: float = 0.;
        var kl: float = sin_conductivity;
        var rhoc: float = rhoc_sin;
        if film:
            ke0 = ti_electron_conductivity;
            gam = ti_gamma;
            g = ti_coupling;
            kl = ti_lattice_conductivity;
            rhoc = rhoc_ti;
        ::
        let tem: float = fve_mean(u, el, 0);
        let tlm: float = fve_mean(u, el, 1);
        var cv: vector[float, 2] = kk(tem, tlm, ke0, kl);
        var cm: matrix[float, 2, 2] = dkk(tem, tlm, ke0, kl);
        ok = ok and fve_set_element(ref m, el, cv, cm);
        for side in range(2):
            let te: float = u[el + side, 0];
            let tl: float = u[el + side, 1];
            var p: float = 0.;
            if film:
                p = pulse(mesh.x[el + side], t);
            ::
            var dv: vector[float, 2] = ee(te, tl, gam, rhoc, g, p);
            var dm: matrix[float, 2, 2] = dee(te, tl, gam, rhoc, g, p);
            var sv: vector[float, 2] = ss(te, tl, gam, rhoc, g, p);
            var sm: matrix[float, 2, 2] = dss(te, tl, gam, rhoc, g, p);
            ok = ok and fve_set_node(ref m, el, side, dv, dm, sv, sm);
        ::
    ::
    return ok;
::

print("Example 13 - a laser pulse in a buried metal film, two temperatures");
print(fmt_repeat("=", 72));
print("");

print("The problem  (u = {Te, Tl}: electrons, lattice)");
print("  d/dt e = d/dx (K du/dx) + S,   insulated ends");
print("  SiN " + fmt_fixed(x_top * 1.e9, 0) + " nm / Ti "
      + fmt_fixed(film_thickness * 1.e9, 0) + " nm / SiN "
      + fmt_fixed(substrate_thickness * 1.e9, 0) + " nm");
print("  e = " + @text(content_density(Te, Tl, gamma, rhoc)));
print("  K = " + @text(conduction(Te, Tl, ke0, kl)));
print("  S = " + @text(exchange(Te, Tl, g, p)));
print("  Te lives in Ti only; p is the absorbed pulse, Te = Tl = "
      + str(t0) + " K at t = 0");
print("");

print("What the compiler derived");
print("  dK/du = " + @text(dkk(Te, Tl, ke0, kl)));
print("  de/du = " + @text(dee(Te, Tl, gamma, rhoc, g, p)));
print("  dS/du = " + @text(dss(Te, Tl, gamma, rhoc, g, p)));
print("");

print("Run settings");
if loaded:
    print("  read from      " + run_file);
else:
    print("  no settings file - wrote " + run_file + " with the defaults");
::
print("  pulse          " + str(fluence) + " J/m^2, tau = "
      + str(values[1]) + " fs, peak at " + fmt_fixed(t_peak * 1.e12, 2)
      + " ps, depth " + str(values[2]) + " nm");
print("  mesh           " + str(values[3]) + " nm at the interfaces, growth "
      + str(growth));
print("  time step      variable BDF2, local error below " + fmt_sci(atol, 0)
      + " K, to " + fmt_fixed(t_end * 1.e12, 0) + " ps");
print("");

var breaks: vector[float, 4] = [0., x_top, x_bottom, x_end];
var mats: vector[int, 3] = [0, 1, 0];
var caps: vector[float, 3] = [1.e-9, 0.5e-9, 1.e-9];
var refine: vector[float, 2] = [x_top, x_bottom];
var mesh: fve_mesh1d;
var ok: bool = fve_mesh_graded(breaks, mats, caps, refine, hmin, growth,
                               ref mesh);
# A refused mesh - hmin not above zero, growth below one - falls back to the
# default one rather than stopping, and says so.
if not ok:
    print("  the mesh settings were refused (hmin > 0 and growth >= 1 are"
          + " needed); using 0.05 nm, 1.15");
    ok = fve_mesh_graded(breaks, mats, caps, refine, 0.05e-9, 1.15,
                         ref mesh);
    print("");
::
let n: int = fve_nodes(mesh);
var m: fve_model1d = fve_model_make(mesh, 2);
for el in range(fve_elements(mesh)):
    ok = ok and fve_set_present(ref m, el, 0, mesh.material[el] == 1);
::
var top: int = 0;
var bottom: int = 0;
var electrons: int = 0;
for i in range(n):
    if mesh.x[i] == x_top:
        top = i;
    ::
    if mesh.x[i] == x_bottom:
        bottom = i;
    ::
    if fve_active(m, i, 0):
        electrons += 1;
    ::
::
print("Mesh");
print("  " + str(n) + " nodes, " + str(electrons)
      + " with an electron unknown (the film and its two edges)");
print("");

var work: fve_work1d = fve_work_make(mesh, 2);
let ctl: fve_control = fve_control(atol = 1.e-10, rtol = 1.e-13);
var u: matrix[float];
u.resize(n, 2);
for i in range(n):
    u[i, 0] = t0;
    u[i, 1] = t0;
::
ok = ok and fill(mesh, u, 0., ref m);
let energy0: float = fve_content(mesh, m, 0) + fve_content(mesh, m, 1);

var stepper: fve_stepper = fve_stepper(h = 1.e-17, h_min = 1.e-21,
                                       rtol = 1.e-6, atol = atol);

# THE TIME LOOP, run to five output times in turn: the peak of the pulse,
# then each decade from 2 ps, and the end.
var outputs: vector[float, 5] = [t_peak, 2.e-12, 20.e-12, 200.e-12, t_end];
var profile_te: matrix[float, 5, n];
var profile_tl: matrix[float, 5, n];
var hist: fve_history1d = fve_history_start(m, u, 0.);
var series_t: list[float] = [];
var series_te: list[float] = [];
var series_tl: list[float] = [];
var step_h: list[float] = [];
var most_newton: int = 0;
var failed: bool = false;
var reached: int = 0;
for o in range(5):
    while (not failed) and (hist.t < outputs[o] * (1. - 1.e-12)):
        let h: float = fve_step_for(stepper, hist, outputs[o]);
        let bdf: fve_bdf = fve_bdf_make(hist, h, stepper.order);
        let tn: float = hist.t + h;
        u = fve_predict(hist, h);
        var its: int = 0;
        var status: numerical_status = ns_success;
        for it in range(30):
            ok = ok and fill(mesh, u, tn, ref m);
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
        else:
            most_newton = max(most_newton, its);
            # Refill at the converged state: the densities fve_accept keeps
            # must be those of the state it accepts.
            ok = ok and fill(mesh, u, tn, ref m);
            if fve_accept(ref hist, ref stepper, m, u, h):
                series_t.append(hist.t);
                series_te.append(u[top, 0]);
                series_tl.append(u[top, 1]);
                step_h.append(h);
            ::
        ::
    ::
    if not failed:
        for i in range(n):
            profile_te[o, i] = u[i, 0];
            profile_tl[o, i] = u[i, 1];
        ::
        reached = o + 1;
    ::
::

let taken: int = series_t.len;
var te_max: float = t0;
var te_max_t: float = 0.;
var tl_max: float = t0;
var tl_max_t: float = 0.;
var h_small: float = 1.e300;
var h_large: float = 0.;
for j in range(taken):
    if series_te[j] > te_max:
        te_max = series_te[j];
        te_max_t = series_t[j];
    ::
    if series_tl[j] > tl_max:
        tl_max = series_tl[j];
        tl_max_t = series_t[j];
    ::
    h_small = min(h_small, step_h[j]);
    h_large = max(h_large, step_h[j]);
::
print("Time stepping");
if failed:
    print("  a Newton step FAILED at t = " + fmt_sci(hist.t * 1.e12, 3)
          + " ps");
::
print("  " + str(stepper.accepted) + " steps accepted, " + str(stepper.rejected)
      + " rejected, at most " + str(most_newton)
      + " Newton steps per time step");
if taken > 0:
    print("  steps from " + fmt_sci(h_small * 1.e12, 1) + " ps to "
          + fmt_sci(h_large * 1.e12, 1) + " ps");
::
print("");

print("At the top of the film  (x = " + fmt_fixed(x_top * 1.e9, 0) + " nm)");
print("  electrons peak at " + fmt_fixed(te_max, 1) + " K, t = "
      + fmt_fixed(te_max_t * 1.e12, 3) + " ps");
print("  lattice peaks at  " + fmt_fixed(tl_max, 2) + " K, t = "
      + fmt_fixed(tl_max_t * 1.e12, 2) + " ps");
print("  " + fmt_right("t [ps]", 10) + fmt_right("Te top [K]", 13)
      + fmt_right("Tl top [K]", 13) + fmt_right("Tl bottom end [K]", 19));
print("  " + fmt_repeat("-", 55));
for o in range(reached):
    print("  " + fmt_right(fmt_fixed(outputs[o] * 1.e12, 1), 10)
          + fmt_right(fmt_fixed(profile_te[o, top], 3), 13)
          + fmt_right(fmt_fixed(profile_tl[o, top], 3), 13)
          + fmt_right(fmt_fixed(profile_tl[o, n - 1], 3), 19));
::
print("");

# THE ENERGY. What the stack gained is what the pulse put in, to the accuracy
# with which the time steps integrate the pulse; and at the end the stack is
# at the one temperature T_eq that holds that energy:
#
#     gamma L_Ti T^2 / 2 + (sum of rho c L over the layers) T = E.
let energy: float = fve_content(mesh, m, 0) + fve_content(mesh, m, 1);
let gained: float = energy - energy0;
let qa: float = 0.5 * ti_gamma * film_thickness;
let qb: float = rhoc_ti * film_thickness
                + rhoc_sin * (cap_thickness + substrate_thickness);
let t_eq: float = (-qb + sqrt(qb * qb + 4. * qa * energy)) / (2. * qa);
var dev: float = 0.;
for i in range(n):
    dev = max(dev, abs(u[i, 1] - t_eq));
    if fve_active(m, i, 0):
        dev = max(dev, abs(u[i, 0] - t_eq));
    ::
::
print("Energy");
print("  absorbed fluence          " + fmt_fixed(fluence, 6) + " J/m^2");
print("  gained by the stack       " + fmt_fixed(gained, 6) + " J/m^2");
print("  equilibrium it implies    T_eq = " + fmt_fixed(t_eq, 4) + " K");
print("  every temperature within 1e-6 K of it at "
      + fmt_fixed(hist.t * 1.e12, 0) + " ps: " + str(dev < 1.e-6));

if argc() >= 2:
    var solution: matrix[float, n, 3];
    for i in range(n):
        solution[i, 0] = mesh.x[i];
        solution[i, 1] = u[i, 0];
        solution[i, 2] = u[i, 1];
    ::
    let written := savetxt(argv(2), solution, "whitespace", 12);
    print("");
    print("Files");
    if written == io_success:
        print("  " + fmt_left(argv(2), 53) + "x, Te, Tl at the end");
    else:
        print("  could not write " + argv(2));
    ::
::

# THE FIGURES: the two temperatures at the top of the film over time, the
# profiles at the output times, and the accepted steps.
if (argc() >= 3) and (taken > 0):
    let stem: string = argv(3);
    var ts: vector[float, taken];
    var tes: vector[float, taken];
    var tls: vector[float, taken];
    var hs: vector[float, taken];
    for j in range(taken):
        ts[j] = series_t[j] * 1.e12;
        tes[j] = series_te[j];
        tls[j] = series_tl[j];
        hs[j] = step_h[j] * 1.e12;
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "Electrons and lattice at the top of the titanium film",
        xlabel = "t [ps]", ylabel = "T [K]", logx = true,
        xmin = 0.01, xmax = t_end * 1.e12,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, ts, tes, curve_style(colour = "#c0392b", width = 1.6),
             "electrons Te");
    plot_add(ref p, ts, tls, curve_style(colour = "#3b6ea5", width = 1.6),
             "lattice Tl");
    let s1: canvas_status = plot_write_svg(p, stem + ".temperatures.svg");

    var xs: vector[float, n];
    for i in range(n):
        xs[i] = mesh.x[i] * 1.e9;
    ::
    let ne: int = bottom - top + 1;
    var xf: vector[float, ne];
    for i in range(ne):
        xf[i] = mesh.x[top + i] * 1.e9;
    ::
    var lo: float = t0;
    var hi: float = t0;
    for o in range(reached):
        for i in range(n):
            hi = max(hi, profile_tl[o, i]);
        ::
    ::
    var q: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "Lattice temperature across the stack at the output times",
        xlabel = "x [nm]", ylabel = "Tl [K]", xmin = 0., xmax = x_end * 1.e9,
        ymin = lo - 0.05 * (hi - lo), ymax = hi + 0.1 * (hi - lo),
        copyright = figure_copyright, licence = figure_licence));
    for o in range(reached):
        var row: vector[float, n];
        for i in range(n):
            row[i] = profile_tl[o, i];
        ::
        plot_add(ref q, xs, row,
                 curve_style(colour = plot_colour(o), width = 1.4,
                             marker = 2.),
                 "t = " + fmt_fixed(outputs[o] * 1.e12, 1) + " ps");
    ::
    plot_epilog_line(ref q, x_top * 1.e9, lo - 0.05 * (hi - lo), x_top * 1.e9,
                     hi + 0.1 * (hi - lo), "#888888", 1.);
    plot_epilog_line(ref q, x_bottom * 1.e9, lo - 0.05 * (hi - lo),
                     x_bottom * 1.e9, hi + 0.1 * (hi - lo), "#888888", 1.);
    plot_epilog_text(ref q, 0.5 * (x_top + x_bottom) * 1.e9,
                     hi + 0.05 * (hi - lo), "Ti", "#444444", 13.);
    let s2: canvas_status = plot_write_svg(q, stem + ".profiles.svg");

    var r: plot = plot_new(plot_options(
        width = 720., height = 400., title = "The accepted time steps",
        xlabel = "t [ps]", ylabel = "step [ps]", logx = true, logy = true,
        legend = false,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref r, ts, hs,
             curve_style(colour = "#3b6ea5", width = 1.2, marker = 2.), "");
    let s3: canvas_status = plot_write_svg(r, stem + ".steps.svg");
    if plot_ok(s1) and plot_ok(s2) and plot_ok(s3):
        print("  " + fmt_left(stem + ".temperatures.svg", 53)
              + "Te, Tl over time");
        print("  " + fmt_left(stem + ".profiles.svg", 53)
              + "Tl(x) at the output times");
        print("  " + fmt_left(stem + ".steps.svg", 53) + "the step size");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 13 - a laser pulse in a buried metal film, two temperatures
#   ========================================================================
#
#   The problem  (u = {Te, Tl}: electrons, lattice)
#     d/dt e = d/dx (K du/dx) + S,   insulated ends
#     SiN 10 nm / Ti 12 nm / SiN 18 nm
#     e = {0.5 * gamma * Te * Te, rhoc * Tl}
#     K = {ke0 * Te / Tl, kl}
#     S = {p - g * (Te - Tl), g * (Te - Tl)}
#     Te lives in Ti only; p is the absorbed pulse, Te = Tl = 300 K at t = 0
#
#   What the compiler derived
#     dK/du = {{ke0 / Tl, -ke0 * Te / Tl^2}, {0, 0}}
#     de/du = {{gamma * Te, 0}, {0, rhoc}}
#     dS/du = {{-g, g}, {g, -g}}
#
#   Run settings
#     no settings file - wrote fve_run.txt with the defaults
#     pulse          1 J/m^2, tau = 100 fs, peak at 0.40 ps, depth 15 nm
#     mesh           0.05 nm at the interfaces, growth 1.15
#     time step      variable BDF2, local error below 1e-02 K, to 30000 ps
#
#   Mesh
#     100 nodes, 44 with an electron unknown (the film and its two edges)
#
#   Time stepping
#     174 steps accepted, 12 rejected, at most 4 Newton steps per time step
#     steps from 1.0e-05 ps to 1.3e+04 ps
#
#   At the top of the film  (x = 10 nm)
#     electrons peak at 575.8 K, t = 0.462 ps
#     lattice peaks at  312.81 K, t = 23.01 ps
#         t [ps]   Te top [K]   Tl top [K]  Tl bottom end [K]
#     -------------------------------------------------------
#            0.4      526.262      301.781            300.000
#            2.0      330.875      309.158            300.000
#           20.0      321.493      312.794            300.106
#          200.0      310.226      310.633            307.695
#        30000.0      309.488      309.488            309.488
#
#   Energy
#     absorbed fluence          1.000000 J/m^2
#     gained by the stack       1.000866 J/m^2
#     equilibrium it implies    T_eq = 309.4884 K
#     every temperature within 1e-6 K of it at 30000 ps: true
#
# READ THE TWO PEAKS TOGETHER. The electrons reach about 576 K within a tenth
# of a picosecond of the pulse's peak, because their heat capacity gamma Te is
# under a tenth of the lattice's. The lattice at the same node peaks near
# 313 K twenty picoseconds later, and never comes near the electrons: by then
# the coupling has made them nearly one temperature, and the heat is leaving
# into the nitride.
#
# THE ELECTRONS STAY ABOVE THE LATTICE AT THE TOP OF THE FILM for tens of
# picoseconds, although the coupling evens them out in a tenth of one. That is
# the interface, not the time: the nitride cools the lattice there, the
# electrons cannot follow the heat out of the metal, and within a few
# nanometres of the edge, sqrt(ke0 / g), the two stay apart while heat flows.
#
# THE STEPS RANGE FROM 1e-5 ps TO 1e4 ps. The controller follows the pulse in
# femtoseconds and the spreading in nanoseconds, and 174 steps cover both.
#
# THE ENERGY GAINED EXCEEDS THE FLUENCE BY 9e-4 OF IT, and that is the time
# integration of the pulse, not a leak. The fluxes conserve the content to
# rounding; what the steps cannot do exactly is integrate a pulse 0.1 ps wide.
# Config 002, at a tolerance a hundred times tighter, comes six times closer,
# with two and a half times the steps.
#
#     001  nominal                 Te peak 576 K, gained 1.00087 J/m^2
#     002  tolerance 1e-4 K        gained 1.00014 J/m^2, 424 steps
#     003  ten times the fluence   Te peak 1888 K, T_eq 394.7 K
#     004  absorbed over 100 nm    Te peak 548 K at the top
#     005  55 nodes, not 100       the same peaks to a fraction of a kelvin
#
# THINGS WORTH CHANGING. Give the lattice a conductivity falling as 1/T, as
# a crystal's does, by writing `kl * 300. / tl` for `kl` in `conduction` in
# `config.bu`: the derived block gains its -300 kl / Tl^2, and not a line of
# this file changes.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_nominal.txt results/config_001_nominal.solution.txt results/config_001_nominal
```

The settings file holds the absorbed fluence, the pulse duration, the optical
penetration depth, the cell size at the interfaces, the growth factor, the
local-error tolerance and the end time. A pulse of 100 fs depositing 1 J/m^2
prints:

```text
Example 13 - a laser pulse in a buried metal film, two temperatures
========================================================================

The problem  (u = {Te, Tl}: electrons, lattice)
  d/dt e = d/dx (K du/dx) + S,   insulated ends
  SiN 10 nm / Ti 12 nm / SiN 18 nm
  e = {0.5 * gamma * Te * Te, rhoc * Tl}
  K = {ke0 * Te / Tl, kl}
  S = {p - g * (Te - Tl), g * (Te - Tl)}
  Te lives in Ti only; p is the absorbed pulse, Te = Tl = 300 K at t = 0

What the compiler derived
  dK/du = {{ke0 / Tl, -ke0 * Te / Tl^2}, {0, 0}}
  de/du = {{gamma * Te, 0}, {0, rhoc}}
  dS/du = {{-g, g}, {g, -g}}

Run settings
  read from      configs/config_001_nominal.txt
  pulse          1 J/m^2, tau = 100 fs, peak at 0.40 ps, depth 15 nm
  mesh           0.05 nm at the interfaces, growth 1.15
  time step      variable BDF2, local error below 1e-02 K, to 30000 ps

Mesh
  100 nodes, 44 with an electron unknown (the film and its two edges)

Time stepping
  174 steps accepted, 12 rejected, at most 4 Newton steps per time step
  steps from 1.0e-05 ps to 1.3e+04 ps

At the top of the film  (x = 10 nm)
  electrons peak at 575.8 K, t = 0.462 ps
  lattice peaks at  312.81 K, t = 23.01 ps
      t [ps]   Te top [K]   Tl top [K]  Tl bottom end [K]
  -------------------------------------------------------
         0.4      526.262      301.781            300.000
         2.0      330.875      309.158            300.000
        20.0      321.493      312.794            300.106
       200.0      310.226      310.633            307.695
     30000.0      309.488      309.488            309.488

Energy
  absorbed fluence          1.000000 J/m^2
  gained by the stack       1.000866 J/m^2
  equilibrium it implies    T_eq = 309.4884 K
  every temperature within 1e-6 K of it at 30000 ps: true

Files
  results/config_001_nominal.solution.txt              x, Te, Tl at the end
  results/config_001_nominal.temperatures.svg          Te, Tl over time
  results/config_001_nominal.profiles.svg              Tl(x) at the output times
  results/config_001_nominal.steps.svg                 the step size
```

## Results

![The electron and lattice temperatures at the top of the titanium film, on a logarithmic time axis.](../../../../../examples/buchar/pde/13_fve_two_temperature/results/config_001_nominal.temperatures.svg)

*Figure 1.* The electron and lattice temperatures at the top of the titanium film, on a logarithmic time axis.

![The lattice temperature across the stack at the five output times. The grey lines are the titanium's two interfaces.](../../../../../examples/buchar/pde/13_fve_two_temperature/results/config_001_nominal.profiles.svg)

*Figure 2.* The lattice temperature across the stack at the five output times. The grey lines are the titanium's two interfaces.

![The accepted time steps, from 1e-5 ps during the pulse to 1e4 ps at the end.](../../../../../examples/buchar/pde/13_fve_two_temperature/results/config_001_nominal.steps.svg)

*Figure 3.* The accepted time steps, from 1e-5 ps during the pulse to 1e4 ps at the end.

The electrons stay above the lattice at the top of the film for tens of
picoseconds, although the coupling evens the two out within a tenth of one in
the middle of the film. The nitride cools the lattice at the interface, and
the electrons cannot follow the heat out of the metal, so within a few
nanometres of the edge, `sqrt(ke0 / g)`, the two temperatures stay apart while
the heat flows.

## Energy

The fluxes telescope and the coupling only moves heat between the fields, so
the stack gains exactly what the pulse puts in, up to how precisely the time
steps integrate a pulse 0.1 ps wide. At the end the whole stack sits at the
one temperature that holds that energy.

| Config | Steps | Electron peak | Energy gained | Equilibrium |
| --- | --- | --- | --- | --- |
| 001 nominal | 174 | 575.8 K | 1.00087 J/m^2 | 309.488 K |
| 002 tolerance 1e-4 K | 424 | 576.0 K | 1.00014 J/m^2 | 309.482 K |
| 003 ten times the fluence | 281 | 1888.3 K | 10.0029 J/m^2 | 394.678 K |
| 004 absorbed over 100 nm | 173 | 547.8 K | 1.00085 J/m^2 | 309.488 K |
| 005 55 nodes, not 100 | 173 | 575.7 K | 1.00090 J/m^2 | 309.489 K |

The excess over the fluence is the time integration of the pulse: at a
tolerance a hundred times tighter it falls six-fold, from 9e-4 to 1.4e-4 of
the fluence, for two and a half times the steps. A coarser mesh moves the
peaks by a fraction of a kelvin.

![Ten times the fluence: the electrons pass 1800 K, and their heat capacity grows with them.](../../../../../examples/buchar/pde/13_fve_two_temperature/results/config_003_strong_pulse.temperatures.svg)

*Figure 4.* Ten times the fluence: the electrons pass 1800 K, and their heat capacity grows with them.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
