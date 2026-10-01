<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Plotting computed data

A damped oscillator, `u(t) = exp(-a t) cos(w t)`, is sampled by the program and
drawn with the plotting library: in a window the program chooses and in one the
library chooses, on a logarithmic axis, and as an SVG drawing, a web page, a PDF,
and a page that reloads itself while a computation runs.

## What it demonstrates

- `io.plot.listplot`: the caller fills two vectors of samples and hands them
  over.
- Plot settings as a record with defaults, constructed with `plot_options(...)`
  naming only the fields that differ, and curve settings likewise with
  `curve_style(...)`.
- An explicit plot range against autoscaling.
- A legend, and epilog graphics placed in data coordinates.
- A logarithmic axis.
- The three documents a plot can be written as, and a page that reloads itself -
  every file named from a prefix given on the command line.

## Why the caller samples

The library has no `plot(f, a, b)`, because a function value does not cross a
module boundary. The program samples the function itself and passes the samples.
That is also how a plot of a computed solution works: the solver produced the
samples, and nobody wants them computed twice.

Construct an options record - `plot_options(...)` - rather than declaring one
with `var o: plot_options;`. The declaration zeroes the storage instead of
applying the defaults, which draws the curves at zero width.

## The program

```buchar
# Plotting computed data.
#
# Demonstrates: `io.plot.listplot`, the option and style records, an explicit
# plot range against autoscaling, a legend, epilog graphics in data
# coordinates, a logarithmic axis, the three documents a plot can be written as,
# and a page that reloads itself - every file named from a prefix given on the
# command line.
#
# WHY THE CALLER SAMPLES. There is no `plot(f, a, b)` in this library, because a
# function type does not cross a module boundary in BUCHAR. The program below
# fills two vectors and hands them over, which is what makes this ListPlot
# rather than Plot - and which is also how a plot of a solve works, since the
# solver produced the samples and nobody wants them computed twice.
#
# WHY THE OPTIONS ARE A RECORD. BUCHAR has no keyword arguments, so a setting is
# a field with a default and a caller names only the fields it wants. Construct
# the record - `plot_options(...)` - and never declare one with `var o:
# plot_options;`, which zeroes the storage instead of defaulting it and quietly
# gives you a plot whose curves are drawn at zero width.
#
# The model is the damped oscillator u(t) = exp(-a t) cos(w t), whose envelope
# exp(-a t) is plotted beside it so the epilog has something to point at.
#
# WHERE THE FILES GO. A plot is written to a path the caller names, so this
# program draws only when it is given a prefix - `main.exe results/main`, which
# is how `tests/examples/check_examples.py` runs it - and names every file from
# it: `results/main.damped.svg` and so on. Without one it prints what it would
# draw and writes nothing, which is what keeps a run from scattering files
# into whatever directory it was started in.
#
# THE NUMBERS TO CHECK. The console prints the samples the plots are made of,
# the window autoscaling chose - asked of `plot_make_frame`, the same function
# the drawing uses - and the slope of the envelope on the logarithmic axis,
# which must be -a / ln 10 for the straight line that figure shows.

import io.plot.listplot;
import io.text.format;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

let steps: int = 200;
let damping: float = 0.35;
let omega: float = 3.;
let dt: float = 0.05;

var t: vector[float, 200];
var u: vector[float, 200];
var envelope: vector[float, 200];

for i in range(steps):
    let time: float = float(i) * dt;
    t[i] = time;
    u[i] = exp(-damping * time) * cos(omega * time);
    envelope[i] = exp(-damping * time);
::

print("Example 05 - plotting computed data with io.plot.listplot");
print(fmt_repeat("=", 72));
print("");
print("The model  (a damped oscillator, sampled by the program)");
print("  u(t) = exp(-a t) cos(w t),  envelope exp(-a t),  a = "
      + fmt_fixed(damping, 2) + ",  w = " + fmt_fixed(omega, 1));
print("  " + str(steps) + " samples at dt = " + fmt_fixed(dt, 2) + ", t = "
      + fmt_fixed(t[0], 2) + " .. " + fmt_fixed(t[steps - 1], 2));
print("");

# The samples, which are the whole of what the plots are given.
var inside: bool = true;
for i in range(steps):
    inside = inside and (abs(u[i]) <= envelope[i]);
::
print("The samples handed to plot_add");
print("  " + fmt_right("i", 5) + fmt_right("t", 8) + fmt_right("u(t)", 12)
      + fmt_right("exp(-a t)", 12));
print("  " + fmt_repeat("-", 37));
for i in range(steps):
    if i % 25 == 0:
        print("  " + fmt_right(str(i), 5) + fmt_right(fmt_fixed(t[i], 2), 8)
              + fmt_right(fmt_fixed(u[i], 6), 12)
              + fmt_right(fmt_fixed(envelope[i], 6), 12));
    ::
::
print("  (every 25th of " + str(steps) + ")  |u| <= envelope at every sample: "
      + str(inside));
print("");

# The options record carries everything about the plot as a whole. Anything not
# named here keeps its default: a legend, a grid, and a range taken from the
# data - the size is named because the default is 800 by 500 pixels.
var p: plot = plot_new(plot_options(
    width = 720.,
    height = 440.,
    title = "damped oscillator",
    xlabel = "t",
    ylabel = "u(t)",
    xmin = 0.,
    xmax = 10.,
    ymin = -1.1,
    ymax = 1.1,
    copyright = figure_copyright, licence = figure_licence));

# A style record carries everything about one curve. An empty colour takes the
# next palette entry, so two curves differ without either naming a colour.
plot_add(ref p, t, u, curve_style(width = 2.), "u(t)");
plot_add(ref p, t, envelope, curve_style(dash = "7,4"), "envelope");

# The epilog is drawn over the data, in DATA coordinates, so an annotation
# stays on the feature it annotates whatever the range is. These are the same
# primitives the plotter draws itself with.
plot_epilog_line(ref p, 0., 0., 10., 0., "#999999", 1.);
plot_epilog_point(ref p, 0., 1., 4., "#c0392b");
plot_epilog_text(ref p, 1.4, 0.82, "u(0) = 1", "#c0392b", 12.);

# A plot with no range given takes one from the data, padded so the extremes do
# not sit on the frame. Autoscaling is what the default 0 and 0 mean - not a
# range from zero to zero, which no data has.
var scaled: plot = plot_new(plot_options(
    width = 720.,
    height = 340.,
    title = "the same data, autoscaled",
    xlabel = "t",
    ylabel = "u(t)",
    copyright = figure_copyright, licence = figure_licence));
plot_add(ref scaled, t, u, curve_style(), "u(t)");

# A logarithmic axis suits the envelope, which is a straight line under one.
# A value a log axis cannot represent breaks the curve rather than being drawn
# somewhere it is not, so a decay that reaches zero stops instead of diving.
var decay: plot = plot_new(plot_options(
    width = 720.,
    height = 340.,
    title = "envelope on a logarithmic axis",
    xlabel = "t",
    ylabel = "exp(-a t)",
    logy = true,
    copyright = figure_copyright, licence = figure_licence));
plot_add(ref decay, t, envelope, curve_style(colour = "#2e8b57"), "envelope");

# The window each plot will be drawn in, asked of the function that draws it.
# On a logarithmic axis the frame holds log10 of the range.
let fixed_frame: plot_frame = plot_make_frame(p);
let auto_frame: plot_frame = plot_make_frame(scaled);
let log_frame: plot_frame = plot_make_frame(decay);
let slope: float = (log10(envelope[steps - 1]) - log10(envelope[0]))
                   / (t[steps - 1] - t[0]);

print("The three plots  (the window each is drawn in)");
print("  " + fmt_left("damped", 14)
      + fmt_left("t " + fmt_fixed(fixed_frame.xmin, 2) + " .. "
                 + fmt_fixed(fixed_frame.xmax, 2) + ",  u "
                 + fmt_fixed(fixed_frame.ymin, 2) + " .. "
                 + fmt_fixed(fixed_frame.ymax, 2), 36)
      + "named in the options");
print("  " + fmt_left("autoscaled", 14)
      + fmt_left("t " + fmt_fixed(auto_frame.xmin, 2) + " .. "
                 + fmt_fixed(auto_frame.xmax, 2) + ",  u "
                 + fmt_fixed(auto_frame.ymin, 2) + " .. "
                 + fmt_fixed(auto_frame.ymax, 2), 36)
      + "the data's, padded");
print("  " + fmt_left("envelope_log", 14) + "log10 of exp(-a t) "
      + fmt_fixed(log_frame.ymin, 3) + " .. " + fmt_fixed(log_frame.ymax, 3));
print("  on that axis the envelope is a line of slope " + fmt_fixed(slope, 6)
      + " per unit t,");
print("  and -a / ln 10 = " + fmt_fixed(-damping / ln(10.), 6)
      + " - the straight line the figure shows");

if argc() >= 1:
    let base: string = argv(1);

    # Three documents from one drawing. The `.svg` is a vector file that opens
    # in a browser and in a drawing program; the `.html` is a page that a
    # double-click opens; the `.pdf` is what a journal asks for, and it is
    # written here rather than converted, so no other tool has to be installed
    # for it to exist.
    let vector_file: canvas_status = plot_write_svg(p, base + ".damped.svg");
    let page: canvas_status = plot_write_html(p, base + ".damped.html");
    let print_file: canvas_status = plot_write_pdf(p, base + ".damped.pdf");
    let auto_file: canvas_status = plot_write_svg(scaled,
                                                  base + ".autoscaled.svg");
    let log_file: canvas_status = plot_write_svg(decay,
                                                 base + ".envelope_log.svg");

    # WATCHING A RUN. `plot_write_html_refresh` adds a reload interval to the
    # page, so a solve that rewrites the same file every few steps is watched
    # in a browser while it proceeds. The whole document goes out in one write,
    # which is what keeps a reader from catching a half-written file.
    let live: canvas_status = plot_write_html_refresh(p, base + ".live.html",
                                                      2);

    print("");
    print("Files");
    if plot_ok(vector_file) and plot_ok(page) and plot_ok(print_file)
       and plot_ok(auto_file) and plot_ok(log_file) and plot_ok(live):
        print("  " + fmt_left(base + ".damped.svg", 54) + "vector document");
        print("  " + fmt_left(base + ".damped.html", 54) + "the same, a page");
        print("  " + fmt_left(base + ".damped.pdf", 54) + "the same, a PDF");
        print("  " + fmt_left(base + ".autoscaled.svg", 54) + "no range given");
        print("  " + fmt_left(base + ".envelope_log.svg", 54) + "logy = true");
        print("  " + fmt_left(base + ".live.html", 54) + "reloads every 2 s");
    else:
        print("  could not write the figures under " + base);
    ::
else:
    print("");
    print("Figures");
    print("  none without a prefix; main.exe results/main writes six files,");
    print("  results/main.damped.svg, .html and .pdf and three more beside them");
::

# Output:
#
#   Example 05 - plotting computed data with io.plot.listplot
#   ========================================================================
#
#   The model  (a damped oscillator, sampled by the program)
#     u(t) = exp(-a t) cos(w t),  envelope exp(-a t),  a = 0.35,  w = 3.0
#     200 samples at dt = 0.05, t = 0.00 .. 9.95
#
#   The samples handed to plot_add
#         i       t        u(t)   exp(-a t)
#     -------------------------------------
#         0    0.00    1.000000    1.000000
#        25    1.25   -0.529793    0.645649
#        50    2.50    0.144499    0.416862
#        75    3.75    0.067741    0.269146
#       100    5.00   -0.132014    0.173774
#       125    6.25    0.111641    0.112197
#       150    7.50   -0.063262    0.072440
#       175    8.75    0.020492    0.046771
#     (every 25th of 200)  |u| <= envelope at every sample: true
#
#   The three plots  (the window each is drawn in)
#     damped        t 0.00 .. 10.00,  u -1.10 .. 1.10   named in the options
#     autoscaled    t -0.50 .. 10.45,  u -0.78 .. 1.08  the data's, padded
#     envelope_log  log10 of exp(-a t) -1.588 .. 0.076
#     on that axis the envelope is a line of slope -0.152003 per unit t,
#     and -a / ln 10 = -0.152003 - the straight line the figure shows
#
#   Figures
#     none without a prefix; main.exe results/main writes six files,
#     results/main.damped.svg, .html and .pdf and three more beside them
#
# The two curves of the first plot name no colour, and they come out blue and
# red: an empty `colour` takes the palette entry of the curve's position, so the
# first curve of every plot is the same blue and a second curve never matches
# it. The log plot names its green explicitly, which is the other way to do it.
#
# The autoscaled window is t -0.50 .. 10.45 and u -0.78 .. 1.08, which is the
# data's own range - t 0 .. 9.95 and the first trough at -0.70 - widened by a
# twentieth of its span each way, so no sample sits on the frame. It is printed
# from `plot_make_frame`, the function the drawing itself calls, so the console
# and the figure cannot disagree about it.
#
# The envelope's slope on the logarithmic axis is measured from its first and
# last samples and agrees with -a / ln 10 to all six printed places. That is why
# the third figure is a straight line, and it is how a log axis is read: a decay
# rate is a slope, and a slope does not need the curve to be fitted to be seen.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix every file is named from; without it the program
prints what it would draw and writes nothing. It prints the samples the plots
are made of, the window each plot is drawn in, and the slope of the envelope on
the logarithmic axis, which must be `-a / ln 10`:

```text
Example 05 - plotting computed data with io.plot.listplot
========================================================================

The model  (a damped oscillator, sampled by the program)
  u(t) = exp(-a t) cos(w t),  envelope exp(-a t),  a = 0.35,  w = 3.0
  200 samples at dt = 0.05, t = 0.00 .. 9.95

The samples handed to plot_add
      i       t        u(t)   exp(-a t)
  -------------------------------------
      0    0.00    1.000000    1.000000
     25    1.25   -0.529793    0.645649
     50    2.50    0.144499    0.416862
     75    3.75    0.067741    0.269146
    100    5.00   -0.132014    0.173774
    125    6.25    0.111641    0.112197
    150    7.50   -0.063262    0.072440
    175    8.75    0.020492    0.046771
  (every 25th of 200)  |u| <= envelope at every sample: true

The three plots  (the window each is drawn in)
  damped        t 0.00 .. 10.00,  u -1.10 .. 1.10   named in the options
  autoscaled    t -0.50 .. 10.45,  u -0.78 .. 1.08  the data's, padded
  envelope_log  log10 of exp(-a t) -1.588 .. 0.076
  on that axis the envelope is a line of slope -0.152003 per unit t,
  and -a / ln 10 = -0.152003 - the straight line the figure shows

Files
  results/main.damped.svg                               vector document
  results/main.damped.html                              the same, a page
  results/main.damped.pdf                               the same, a PDF
  results/main.autoscaled.svg                           no range given
  results/main.envelope_log.svg                         logy = true
  results/main.live.html                                reloads every 2 s
```

## Results

![The damped oscillator in a window named in the options, with its envelope and an epilog marker at u(0) = 1.](../../../../../examples/buchar/data/05_plot_a_solution/results/main.damped.svg)

*Figure 1.* The damped oscillator in a window named in the options, with its envelope and an epilog marker at u(0) = 1.

![The same samples with no range given: the window is the data's own, padded.](../../../../../examples/buchar/data/05_plot_a_solution/results/main.autoscaled.svg)

*Figure 2.* The same samples with no range given: the window is the data's own, padded.

![The envelope on a logarithmic axis: a straight line of slope -a / ln 10.](../../../../../examples/buchar/data/05_plot_a_solution/results/main.envelope_log.svg)

*Figure 3.* The envelope on a logarithmic axis: a straight line of slope -a / ln 10.

The first plot is also written as a web page and as a PDF, and a fourth file is
a page that reloads itself every two seconds - for watching a figure that a
running computation keeps rewriting.

*Figure 4.* The damped oscillator written as a PDF. [Open the PDF](../../../../../examples/buchar/data/05_plot_a_solution/results/main.damped.pdf).

*Figure 5.* A page that reloads itself every two seconds. [Open the page](../../../../../examples/buchar/data/05_plot_a_solution/results/main.live.html).

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
