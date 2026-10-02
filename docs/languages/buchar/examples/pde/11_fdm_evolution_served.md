<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Watching a solve while it runs

The heat equation of [the film example](10_fdm_evolution_film.md) is solved once
more, with the same model. This time the program keeps nothing: it answers a
browser on the same machine while the arithmetic is still going, and the page
redraws the curve after every step. A film is a record of a run; a served run is
a window into one.

## What it demonstrates

- `io.plot.serve`, with `serve_poll`, `serve_linger` and `serve_finish`.
- A caller loop that polls the browser faster than it steps the solution.
- A program that adapts its own pace to whether anyone is looking.
- Command-line options read before anything is printed: `--wait` and
  `--launch-browser`.

## Why the page stays put

A page reloaded by a refresh is a new page every time, so its scroll position and
zoom go with it - exactly what a reader watching a boundary layer form cannot
afford to lose. Here the page stays put and only the drawing inside it is
replaced, so a reader who has zoomed into one boundary keeps that view for the
whole run.

The page draws nothing itself. What crosses the socket is the same SVG
`io.plot.listplot` writes to a file, and the script in the page only puts it in
place.

## One revision per step, many polls per step

`serve_poll` advances the revision, and the page fetches a new drawing when it
moves, so one step is one thing the reader sees. The browser also has to be
answered between steps, or it waits on a socket nobody is reading; `serve_linger`
answers without advancing anything. The run therefore plays at a pace the program
chooses rather than at whatever speed the arithmetic happens to take.

## Every wait is bounded

Nothing here may wait on a person who is not there. The program waits one second
for a first request. If none arrives it runs the solve flat out and exits; if one
does, it paces the run at about sixteen frames a second and holds the last frame
for half a minute afterwards. A reader who arrives late still gets a movie,
because the pacing is switched on by the first request wherever in the run it
turns up.

`--wait` raises the first wait to thirty seconds, long enough to copy the printed
address into a browser by hand, and changes nothing else. `--launch-browser`
opens the page itself through the Windows command processor, and implies the long
wait.

## Who can reach the port

The socket is bound to `127.0.0.1`, so nothing off the machine can reach it - but
every process on the machine can, including every browser tab already open. So
the port is chosen afresh on each run, every request must carry the token this
run minted, a request whose `Host` does not name this address is refused, and
only GET is answered. Nothing a browser can send changes anything in the program.

## The model and the program

```buchar
# The model, written once - and it is example 10's, unchanged. This example
# differs from that one in what it does with each level, never in the physics,
# so the equation is deliberately one a reader has already met twice.

module config;

# 2 is the three-point window. The stencil derived from it is compile-time
# work, so this value is too.
expr scheme_order = 2;

# The manufactured exact solution and the source it implies. Having an exact
# answer is what lets a run that nobody watched still be checked.
expr exact(x, t)      = exp(-t) * sin(pi*x);
expr source(x, t, a)  = exp(-t) * sin(pi*x) * (-1. + a*pi*pi);

# S, the space side. `uu`, `du` and `d2u` are the placeholder names `pde.fdm`
# recognises; the rest are ordinary parameters.
expr space(uu, du, d2u, x, t, a) = a*d2u + source(x, t, a);

# The mass in front of u_t.
expr mass = 1.;
```

```buchar
# Watching a solve while it is still running.
#
# Demonstrates: `io.plot.serve`, `serve_poll`, `serve_linger`, `serve_finish`,
# a caller loop that polls faster than it steps, and a program that adapts its
# own pace to whether anyone is looking.
#
# THE PROBLEM IS EXAMPLE 10's, UNCHANGED - the same heat equation, the same
# manufactured solution, the same `config.bu`. What differs is where the run
# goes. Example 10 keeps every level and writes one page you can send to
# somebody; this one keeps nothing at all and answers a browser on this machine
# while the arithmetic is still going. A film is a record of a run; a served
# run is a window into one.
#
# WHY NOT WRITE A PAGE PER STEP. A page reloaded by `<meta refresh>` is a NEW
# page every time, so the scroll position and the zoom go with it - which is
# exactly the thing a reader watching a boundary layer form cannot afford to
# lose. Here the page stays put and only the DRAWING inside it is replaced, so
# a reader who has zoomed into the left boundary keeps that view for the whole
# run. That difference is the entire reason `io.plot.serve` exists.
#
# THE PAGE DRAWS NOTHING. What crosses the socket is the same SVG
# `io.plot.listplot` writes to a file. The script in the page assigns it into
# an element and has no scale, no tick rule and no path builder of its own, so
# nothing appears on screen that this program did not compute.
#
# ONE REVISION PER STEP, MANY POLLS PER STEP. `serve_poll` advances the
# revision and the page fetches a new drawing when it moves, so one step is one
# thing the reader sees. But the browser has to be ANSWERED between steps as
# well, or it sits waiting on a socket nobody is reading; `serve_linger`
# answers without advancing anything, and that is what `pace` below is. The
# movie therefore runs at a speed this program chooses rather than at whatever
# speed the arithmetic happens to take - and a solve whose steps were slow
# would simply poll inside its own step instead.
#
# EVERY WAIT IS BOUNDED, AND THE TWO LONG ONES HAPPEN ONLY IF SOMEBODY CAME.
# `tests/examples/check_examples.py` runs this file unattended, with no browser
# anywhere on the machine, so nothing here may wait on a human. It waits one
# second for a first request; if none arrives it runs the solve flat out and
# exits, and if one does it paces the run and holds the last frame afterwards.
# A reader who arrives late still gets a movie, because the pace is switched on
# by the first request wherever in the run it turns up.
#
# ONE SECOND IS FOR THE CHECKER, `--wait` IS FOR A PERSON. Those two want
# opposite things from the same number: a human has to read a URL off the
# console and get it into a browser, and an unattended checker pays that whole
# wait for nothing, on every run, forever. So the default is the shortest wait a
# request can plausibly win and `--wait` raises it to thirty seconds. The option
# changes how long this program is prepared to wait and NOTHING else - a run
# that is watched behaves identically either way, because the pace is switched
# on by the arrival of a request rather than by the option that made room for
# it. A reader who already has the tab open needs no flag at all.
#
# `--launch-browser` OPENS THE PAGE ITSELF, and implies the long wait rather
# than needing it beside: starting a browser cold is the case thirty seconds
# was chosen for. BUCHAR cannot hand a URL to the desktop, so it starts the
# command processor and lets `start` do the association lookup - and `run`
# names a FILE and searches for nothing, so the command processor is named by
# its full path and probed for before it is started. The checker never passes
# this flag; a machine that keeps Windows elsewhere is told so and still has
# the URL it printed a moment earlier.
#
# WHAT GUARDS THE PORT. The socket is bound to 127.0.0.1 by construction, so
# nothing off this machine can reach it whatever the firewall says - but every
# process on the machine can, including every browser tab already open. So the
# port is ephemeral, every request must carry the token this run minted, a
# request whose `Host` does not name this address is refused, and only GET is
# answered. Nothing a browser can send changes anything here.

import pde.fdm;
import math.sparse;
import io.plot.listplot;
import io.plot.canvas;
import io.plot.serve;
import config;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# The row: the theta-scheme residual and its three partial derivatives.
expr row_terms(uu, du, d2u, uold, sold, dtv, th, x, t, a) =
    fdm_theta_terms(mass, uu, uold, dtv,
                    space(uu, du, d2u, x, t, a), sold, th);

# S at one point as a NUMBER, out of column 0 of the same recipe.
expr space_terms(uu, du, d2u, x, t, a) = fdm_model(space(uu, du, d2u, x, t, a));

def row_at(uu: float, du: float, d2u: float, uold: float, sold: float,
           dtv: float, th: float, x: float, t: float,
           a: float) -> vector[float, 1]:
    var r: vector[float, 4] =
        row_terms(uu, du, d2u, uold, sold, dtv, th, x, t, a);
    return r;
::

def space_at(uu: float, du: float, d2u: float, x: float, t: float,
             a: float) -> vector[float, 1]:
    var r: vector[float, 4] = space_terms(uu, du, d2u, x, t, a);
    return r;
::

# The options one frame is drawn through. They are rebuilt per frame for one
# reason only - the title carries the clock, which is the one thing a still
# picture of a running solve cannot say for itself. Everything else is fixed,
# and the y range especially: this solution DECAYS, and an autoscaled frame
# would renormalise the peak at every step and show a pulse that never shrinks.
def style_at(t: float) -> plot_options:
    return plot_options(
        width = 860., height = 520.,
        title = "u_t = u_xx, watched live   -   t = " + canvas_num(t, 3),
        xlabel = "x", ylabel = "u(x, t)",
        xmin = 0., xmax = 1., ymin = -0.05, ymax = 1.05,
        copyright = figure_copyright, licence = figure_licence);
::

# Ask this machine to open a URL in whatever browser is registered for it.
#
# NOTHING SEARCHES. `run` starts the file AT A PATH, so a program wanting the
# command processor names it in full - and BUCHAR cannot read an environment
# variable, so `%SystemRoot%` cannot be consulted and the one place it almost
# always is has to be probed instead. That probe is the whole of this
# function's portability story, and it is stated rather than hidden: a machine
# that keeps Windows elsewhere gets a line saying so, and the run continues.
#
# `run` WAITS, SO WHAT IS STARTED MUST NOT. `cmd /c start` returns as soon as
# the browser EXISTS rather than when it exits, which is the only reason the
# command processor is in this call at all. Naming a browser directly would
# park this program inside `run` until the reader closed the tab, and the
# solve the tab is meant to be watching would never begin.
#
# THE EMPTY ARGUMENT IS NOT PADDING. `start` reads a QUOTED first argument as
# the title of the window it opens rather than as the thing to open, and this
# program does not decide whether the URL arrives quoted - the runtime quotes
# an operand only when it contains a separator. `serve_url` never mints one
# that does, so the empty title is what makes this call right for any URL
# instead of right for the shape today's happens to have. An empty operand is
# the one thing the runtime always quotes, which is the empty title `start`
# wants.
def open_in_browser(url: string) -> bool:
    let shell: string = "C:\Windows\System32\cmd.exe";
    if not exists(shell):
        print("  no browser started -", shell, "is not on this machine");
        return false;
    ::
    let code: int = run(shell, "/c", "start", "", url);
    if code != 0:
        print("  no browser started - the command processor answered", code);
        return false;
    ::
    return true;
::

# Wait for the first request, and give up on a deadline.
#
# It LINGERS rather than polls. The run has not begun, so the revision must not
# move: a page that arrives during this wait would otherwise be told there was
# something new before there was anything at all.
def await_viewer(ref sv: server, p: plot, seconds: float) -> bool:
    let deadline: float = now() + seconds;
    while now() < deadline:
        let answered: int = serve_linger(ref sv, p);
        if serve_served(sv) > 0:
            return true;
        ::
    ::
    return false;
::

# Hold one frame on screen for a while, still answering.
#
# The pause IS the serving loop, and that is the whole trick. A plain busy wait
# would pace the movie exactly as well and would leave the browser unanswered
# for the whole of it, so the page would stutter at precisely the moments this
# is trying to make smooth. BUCHAR has no `sleep`, so this spins - at a
# browser's polling rate that is a few thousand `accept` calls per frame, all
# of which answer `net_would_block` and cost one syscall each.
def pace(ref sv: server, p: plot, seconds: float) -> void:
    let deadline: float = now() + seconds;
    while now() < deadline:
        let answered: int = serve_linger(ref sv, p);
    ::
::

let n: int = 61;
let diffusivity: float = 1.0;
let dt: float = 0.01;
let nsteps: int = 200;
let theta: float = 0.5;
let order: int = scheme_order;

# How long this program is prepared to spend on a human. The first is the only
# cost an unattended run pays; the other two are paid only once somebody has
# actually asked for the page.
let brief_seconds: float = 1.;
let patient_seconds: float = 30.;
let frame_seconds: float = 0.06;
let hold_seconds: float = 30.;

# The two options this program takes, read before anything is printed so a
# mistyped invocation is reported at the top rather than discovered at the
# bottom. An unrecognised argument is named rather than ignored: silence would
# hand an operator who typed `--waitt` the unattended run and no way to tell.
var patient: bool = false;
var launching: bool = false;
var argi: int = 1;
while argi <= argc():
    let opt: string = argv(argi);
    if opt == "--wait":
        patient = true;
    else:
        if opt == "--launch-browser":
            launching = true;
        else:
            print("  ignoring unknown option: " + opt);
        ::
    ::
    argi = argi + 1;
::

# One fact, derived once, and derived AFTER the loop so neither option depends
# on the order the two were typed in. A program that opens the page itself has
# put a browser between the console and the first request, which is precisely
# the delay the long deadline exists to cover, so `--launch-browser` implies
# `--wait` rather than having to be passed beside it.
if launching:
    patient = true;
::

var watch_seconds: float = brief_seconds;
if patient:
    watch_seconds = patient_seconds;
::

let ctl: fdm_control = fdm_control(max_iterations=1, min_step=1.e-12,
                                   damping=1.0, tolerance=1.e-10,
                                   solver_iterations=5000, restart=0,
                                   method=fm_gmres);

print("a served heat equation");
print("  grid points  ", n);
print("  time step    ", dt);
print("  steps        ", nsteps);
print("  theta        ", theta);
print("");
let grid: vector[float, 1] = fdm_grid(0., 1., n);
var u: vector[float, n];
var slope: vector[float, n];
var curv: vector[float, n];
var snew: vector[float, n];
var truth: vector[float, n];
var terms: matrix[float, n, 4];

for i in range(n):
    u[i] = sin(pi*grid[i]);
::
let d0: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
for i in range(n):
    var s0: vector[float, 4] =
        space_at(u[i], slope[i], curv[i], grid[i], 0., diffusivity);
    snew[i] = s0[0];
::
var hist: fdm_history = fdm_history_make(n, dt, 0.);
let primed: bool = fdm_history_prime(ref hist, u, snew, u, snew);

# The initial level, which is also what a reader sees while deciding whether to
# watch: `await_viewer` serves this frame and nothing else.
var opening: plot = plot_new(style_at(0.));
for i in range(n):
    truth[i] = sin(pi*grid[i]);
::
plot_add(ref opening, grid, u, curve_style(width = 2.), "computed");
plot_add(ref opening, grid, truth, curve_style(dash = "6,4"), "exact");

# DG-7-15-C: there is no silent fallback. If the port does not open, this
# program says so and runs the solve anyway - it does not quietly start writing
# files instead, because the loop that serves and the loop that rewrites a file
# are not the same loop and a substitution made behind the caller's back leaves
# whichever one it did not get.
var watch: server = serve_start(serve_options(
    title = "u_t = u_xx, watched live", interval_ms = 120));
let serving: bool = serve_ok(watch);
var watched: bool = false;

if serving:
    print("  open this in a browser:");
    print("    ", serve_url(watch));
    print("");
    # The URL is printed first and unconditionally, so a reader whose default
    # browser never appears still has the one thing they need - and so the
    # line below reads as a report about the URL above rather than replacing
    # it. A launch that failed says so from inside `open_in_browser`.
    if launching:
        let opened: bool = open_in_browser(serve_url(watch));
        if opened:
            print("  a browser was asked for that page");
        ::
        print("");
    ::
    print("  waiting up to", watch_seconds, "s for the first request");
    if not patient:
        print("  pass --wait for", patient_seconds,
              "s, long enough to open the page by hand,");
        print("  or --launch-browser to have this program open it for you");
    ::
    watched = await_viewer(ref watch, opening, watch_seconds);
    if watched:
        print("  a reader is watching - pacing the run for them");
    else:
        print("  nobody came - running flat out, and exiting when done");
    ::
else:
    print("  the port could not be opened -", serve_why(watch));
    print("  the solve runs anyway, with nothing watching it");
::
print("");

var failed: bool = false;
for s in range(nsteps):
    let tnew: float = hist.t + hist.dt;
    let d1: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
    for i in range(n):
        var t4: vector[float, 4];
        if (i == 0) or (i == n - 1):
            t4 = fdm_dirichlet(u[i], 0.);
        else:
            t4 = row_at(u[i], slope[i], curv[i], hist.uprev[i],
                        hist.sold[i], hist.dt, theta, grid[i], tnew,
                        diffusivity);
        ::
        terms[i, 0] = t4[0];
        terms[i, 1] = t4[1];
        terms[i, 2] = t4[2];
        terms[i, 3] = t4[3];
    ::
    let report: fdm_report = fdm_step(order, grid, terms, ref u, ctl);
    if report.status != ns_success:
        print("  the linear solve failed at step", s + 1);
        failed = true;
        break;
    ::
    let d2: bool = fdm_derivatives(order, grid, u, ref slope, ref curv);
    for i in range(n):
        var sn: vector[float, 4] =
            space_at(u[i], slope[i], curv[i], grid[i], tnew, diffusivity);
        snew[i] = sn[0];
    ::
    let advanced: bool = fdm_advance(ref hist, u, snew);

    # ONE FRAME PER STEP, built whether or not anybody is looking - it costs a
    # few hundred points and keeps this loop the same loop in both cases.
    var frame: plot = plot_new(style_at(hist.t));
    for i in range(n):
        truth[i] = exp(-hist.t) * sin(pi*grid[i]);
    ::
    plot_add(ref frame, grid, u, curve_style(width = 2.), "computed");
    plot_add(ref frame, grid, truth, curve_style(dash = "6,4"), "exact");

    if serving:
        let answered: int = serve_poll(ref watch, frame);
        if not watched:
            watched = serve_served(watch) > 0;
        ::
        if watched:
            pace(ref watch, frame, frame_seconds);
        ::
    ::
::

var worst: float = 0.;
for i in range(n):
    worst = max(worst, abs(u[i] - exp(-hist.t) * sin(pi*grid[i])));
::

if failed:
    print("  the run stopped after", hist.step, "of", nsteps, "steps");
else:
    print("  reached t =", hist.t, "in", hist.step, "steps");
::
print("  worst error  ", worst);

# The run is over. `serve_finish` tells the page, which says so and stops
# asking for new drawings; the server keeps answering, so the last state of a
# finished solve stays on screen instead of the page going blank.
if serving:
    serve_finish(ref watch);
::

if watched:
    print("");
    print("  holding the last frame for", hold_seconds, "s - close the tab, or wait");
    var last: plot = plot_new(style_at(hist.t));
    plot_add(ref last, grid, u, curve_style(width = 2.), "computed");
    plot_add(ref last, grid, truth, curve_style(dash = "6,4"), "exact");
    pace(ref watch, last, hold_seconds);
::

if serving:
    print("");
    print("  requests answered", serve_served(watch));
    print("  requests refused ", serve_refused(watch));
    print("  revisions        ", serve_revision(watch));
    let closed: bool = serve_stop(ref watch);
    print("  port closed      ", closed);
::

# Output:
#
# From a run nobody watched - which is what you get if you start this and walk
# away, and what the example checker sees. The port and the token are minted
# afresh every time, so those two lines never repeat.
#
# a served heat equation
#   grid points   61
#   time step     0.01
#   steps         200
#   theta         0.5
#
#   open this in a browser:
#      http://127.0.0.1:<port>/?t=<token>
#
#   waiting up to 1 s for the first request
#   pass --wait for 30 s, long enough to open the page by hand,
#   or --launch-browser to have this program open it for you
#   nobody came - running flat out, and exiting when done
#
#   reached t = 2 in 200 steps
#   worst error   3.42835e-05
#
#   requests answered 0
#   requests refused  0
#   revisions         200
#   port closed       true
#
# Start it as `main.exe --wait` and open the printed URL while it is waiting,
# and you get the other run: the same 200 steps at about sixteen frames a
# second, the curve sinking towards zero with the exact solution dashed
# underneath it, and the last frame held for half a minute after the arithmetic
# has finished. One second is enough without the flag if the tab is already
# open and you only have to paste.
#
# `main.exe --launch-browser` does the opening as well, and puts one line
# where the hint was:
#
#   a browser was asked for that page
#
#   waiting up to 30 s for the first request
#   a reader is watching - pacing the run for them
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- --launch-browser
```

The program prints the problem settings and then the address to open, in the
form `http://127.0.0.1:<port>/?t=<token>`, and the page plays the 200 steps to
`t = 2` with the exact solution dashed underneath. Run with no option, it waits
one second, finds nobody watching, runs flat out and reports a worst error of
3.4e-5 against the manufactured solution, the number of requests it answered and
refused, and 200 revisions.

Because every run serves on a different port behind a different token, no two
consoles are the same, and this example keeps no recorded console or figure: a
kept one would be an address nobody can open. [The film
example](10_fdm_evolution_film.md) is the same computation written to a file,
with its results kept.
