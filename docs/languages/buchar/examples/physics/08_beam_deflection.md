<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# How far a cantilever sags

A bar is fixed in a wall and loaded at its free end. How far does the tip sag,
and what shape does the bar bend into? Four different dimensions meet in the
answer, and the compiler checks that they reduce to a length. One mistake it
cannot catch is shown too, because the mistakes a compiler catches are not the
only ones there are.

## What it demonstrates

- Four dimensions in one expression: a force in newton, a length cubed, an
  elastic modulus in pascal - newton per square metre - and a second moment of
  area in meter^4.
- `quantity[meter^4]`, a unit expression with no name of its own. A quantity
  does not need a named unit to exist; the dimension algebra carries it.
- The beam's load, span, section and material read at run time from a settings
  file and given their units where they are read: `settings[2] in millimeter`.
- The dimension-checked deflection plotted against the same formula in plain
  floating point.

## The model, and the check that matters

```text
tip        delta = F L^3 / (3 E I)
along it   w(x)  = F x^2 (3 L - x) / (6 E I)
section    I     = b h^3 / 12,   h the depth, in the direction of bending
```

Multiplied and divided as written, the newtons cancel and meter^3 /
(meter^-2 meter^4) leaves one metre. No single exponent can be wrong without
the result ceasing to be a length. Write `span^2` for `span^3` and the metres
cancel away entirely:

```text
error: type mismatch: cannot initialize 'meter' from 'dimensionless'
```

The program computes that wrong expression with nothing annotated and prints
its dimension beside the right one, so the metre and the nothing the compiler
told apart are both in its output.

## The trap the compiler cannot see

For a rectangle the second moment is `b h^3 / 12`, and the cube is on the depth
- the dimension in the direction the beam bends. Turn the bar on its side and
the same steel sags further by `(h / b)^2`. The dimensions are identical either
way, so nothing is refused. The program computes both orientations.

## The program

```buchar
# How far the free end of a cantilever sags under a load at its tip, and the
# shape it sags into.
#
#     delta = F * L^3 / (3 * E * I)
#     w(x)  = F * x^2 * (3 * L - x) / (6 * E * I)
#
# Demonstrates: four different dimensions meeting in one expression, a second
# moment of area, which is the one of them a reader is most likely to get
# wrong, and the beam's dimensions read at run time from a settings file.
#
# THE FOUR DIMENSIONS. A force in newton, a length cubed in meter^3, an elastic
# modulus in pascal - which is newton per meter^2 - and a second moment of area
# in meter^4. Multiplied and divided as written, the newtons cancel, and
# meter^3 / (meter^-2 * meter^4) leaves one metre. That is where the answer
# comes from, and no single exponent in it can be wrong without the result
# ceasing to be a length. Write `span^2` for `span^3` and the metres cancel
# away entirely:
#
#     error: type mismatch: cannot initialize 'meter' from 'dimensionless'
#
# The program prints both reductions, so the metre and the nothing the compiler
# told apart are on the page.
#
# THE SECOND MOMENT IS THE TRAP. For a rectangle it is b*h^3/12, and the cube
# is on the DEPTH - the dimension in the direction the beam bends. Turn the bar
# on its side and the same steel sags further by a factor of (depth/breadth)^2,
# which the program shows by computing both. The dimensions are identical
# either way, so this is a mistake the compiler cannot catch; it is here
# because the ones it does catch are not the only ones there are.
#
# `meter^4` HAS NO NAME AND DOES NOT NEED ONE. It is written as a unit
# expression in the annotation, exactly as it is spoken. A quantity does not
# require a named unit to exist; the dimension algebra carries it.
#
# THE SETTINGS. The load, the span, the section and the modulus are read at
# run time from a text file named as the first argument, and given their units
# where they are read - `settings[2] in millimeter` - so one build serves every
# beam:
#
#     row 0   load F, newton          row 3   depth h, millimeter
#     row 1   span L, meter           row 4   modulus E, gigapascal
#     row 2   breadth b, millimeter
#
# THE CONFIG SET. `configs/` holds one settings file per beam worth seeing,
# each explaining itself in `#` lines that `loadtxt` skips.
# `tests/examples/check_examples.py` runs the built executable once per config,
# from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# and keeps what it printed and wrote under `results/`. `config_001_baseline`
# holds the defaults, so its console is the `# Output:` block below apart from
# the settings line and the `Files` section. The solution file is the curve at
# 31 stations: x, and the deflection upright and on its side, in metres.
#
# THE FIGURES, named from the prefix in the third argument:
# `<prefix>.deflection.svg` is the beam's shape - the dimension-checked
# deflection at 13 stations as markers against the closed form, dashed, for the
# bar upright and on its side, with the tip deflection marked - and
# `<prefix>.span.svg` the tip deflection against the span on decade axes,
# where the L^3 law is a line of slope 3.

import physics.units.si_units;
import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

def rectangular_second_moment(breadth: quantity[meter],
                              depth: quantity[meter]) -> quantity[meter^4]:
    return breadth * depth^3 / 12.0;
::

def tip_deflection(load: quantity[newton],
                   span: quantity[meter],
                   modulus: quantity[pascal],
                   second_moment: quantity[meter^4]) -> quantity[meter]:
    return load * span^3 / (3.0 * modulus * second_moment);
::

# The deflection at a distance x from the wall. At x = L it is the tip
# deflection above; the compiler checks this one separately, and it reduces
# to a metre for the same reason.
def deflection_at(load: quantity[newton],
                  x: quantity[meter],
                  span: quantity[meter],
                  modulus: quantity[pascal],
                  second_moment: quantity[meter^4]) -> quantity[meter]:
    return load * x^2 * (3.0 * span - x) / (6.0 * modulus * second_moment);
::

# One row of the "derived" table.
def derived_row(expression: string, base: string, meaning: string) -> void:
    print("  " + fmt_left(expression, 35) + fmt_left(base, 28) + meaning);
::

# The run-time settings: the compiled-in defaults, replaced by a settings file
# when one is named.
var settings: vector[float, 5] = [800., 1.5, 40., 60., 200.];
var loaded: bool = false;
if argc() >= 1:
    let r := loadtxt(argv(1), ref settings);
    loaded = r == io_success;
::

print("Example 08 - how far a cantilever sags under a load at its tip");
print(fmt_repeat("=", 72));
print("");

print("The model  (fixed at x = 0, loaded at the free end x = L)");
print("  tip       delta = F L^3 / (3 E I)");
print("  along it  w(x)  = F x^2 (3 L - x) / (6 E I)");
print("  section   I     = b h^3 / 12,   h the depth, in the direction of"
      + " bending");
print("");

using SI:
    let load:    force    = settings[0] in newton;
    let span:    length   = settings[1] in meter;
    let breadth: length   = settings[2] in millimeter;
    let depth:   length   = settings[3] in millimeter;
    let steel:   pressure = settings[4] in gigapascal;

    print("Run settings");
    if loaded:
        print("  read from    " + argv(1));
    else:
        if argc() >= 1:
            print("  could not read " + argv(1) + " - using the defaults");
        else:
            print("  no settings file - using the compiled-in defaults");
        ::
    ::
    print("  load F       " + fmt_fixed(load.mag[newton], 1) + " newton");
    print("  span L       " + fmt_fixed(span.mag[meter], 3) + " meter");
    print("  section b h  " + fmt_fixed(breadth.mag[millimeter], 1) + " x "
          + fmt_fixed(depth.mag[millimeter], 1) + " millimeter");
    print("  modulus E    " + fmt_fixed(steel.mag[gigapascal], 1)
          + " gigapascal");
    print("");

    let upright: meter^4 = rectangular_second_moment(breadth, depth);
    let sag: length = tip_deflection(load, span, steel, upright);

    # The pieces of the formula with nothing annotated, so `.baseunit` is the
    # compiler's own reduction - the last row is the header's compile error,
    # computed instead of refused.
    let moment := breadth * depth^3 / 12.0;
    let rigidity := steel * upright;
    let cubed := load * span^3 / (steel * upright);
    let squared := load * span^2 / (steel * upright);
    print("What the compiler derived  (.baseunit, nothing annotated)");
    derived_row(@text(breadth * depth^3 / 12), moment.baseunit, "I");
    derived_row(@text(steel * upright), rigidity.baseunit, "E I, N m^2");
    derived_row(@text(load * span^3 / (steel * upright)), cubed.baseunit,
                "a length");
    derived_row(@text(load * span^2 / (steel * upright)), squared.baseunit,
                "refused");
    print("  with span^2 the metres cancel entirely: no length, a compile"
          + " error");
    print("");

    # The same bar laid on its side: breadth and depth exchanged, nothing else
    # touched.
    let flat: meter^4 = rectangular_second_moment(depth, breadth);
    let flat_sag: length = tip_deflection(load, span, steel, flat);

    print("The tip deflection");
    print("  " + fmt_left("orientation", 24) + fmt_right("I (m^4)", 12)
          + fmt_right("delta (mm)", 14));
    print("  " + fmt_repeat("-", 50));
    print("  " + fmt_left("upright, b x h", 24)
          + fmt_right(fmt_sci(upright.basemag, 4), 12)
          + fmt_right(fmt_fixed(sag.mag[millimeter], 4), 14));
    print("  " + fmt_left("on its side, h x b", 24)
          + fmt_right(fmt_sci(flat.basemag, 4), 12)
          + fmt_right(fmt_fixed(flat_sag.mag[millimeter], 4), 14));
    print("  ratio " + fmt_fixed(flat_sag.basemag / sag.basemag, 4)
          + ", and (h / b)^2 = "
          + fmt_fixed((depth.basemag / breadth.basemag) ^ 2, 4)
          + ": equal dimensions, nothing to refuse");
    print("");

    # The shape of the bent bar. w / delta depends on x / L alone, which is
    # why the last column is the same for every beam: 5/16 at half the span.
    print("Along the beam  (upright)");
    print("  " + fmt_right("x (m)", 8) + fmt_right("w (mm)", 12)
          + fmt_right("w / delta", 12));
    print("  " + fmt_repeat("-", 32));
    for k in range(7):
        let x: length = span * (float(k) / 6.0);
        let w: length = deflection_at(load, x, span, steel, upright);
        print("  " + fmt_right(fmt_fixed(x.mag[meter], 3), 8)
              + fmt_right(fmt_fixed(w.mag[millimeter], 4), 12)
              + fmt_right(fmt_fixed(w.basemag / sag.basemag, 5), 12));
    ::
    print("");

    # Stiffness goes as the cube of the span, so a beam twice as long sags
    # eight times as far under the same load.
    print("The span study  (the same bar and load, spans L/3 to 4L/3)");
    print("  " + fmt_right("span (m)", 9) + fmt_right("delta (mm)", 13)
          + fmt_right("ratio", 10));
    print("  " + fmt_repeat("-", 32));
    let shortest: length = span / 3.0;
    let base_sag: length = tip_deflection(load, shortest, steel, upright);
    for step in range(4):
        let trial: length = span * (float(step + 1) / 3.0);
        let bend: length = tip_deflection(load, trial, steel, upright);
        print("  " + fmt_right(fmt_fixed(trial.mag[meter], 2), 9)
              + fmt_right(fmt_fixed(bend.mag[millimeter], 5), 13)
              + fmt_right(fmt_fixed(bend.basemag / base_sag.basemag, 3), 10));
    ::
    print("  doubling the span multiplies the sag by 2^3 = 8;"
          + " ratio = (L / L1)^3");

    # THE SOLUTION FILE: the curve at 31 stations, upright and on its side.
    let stations: int = 31;
    if argc() >= 2:
        var table: matrix[float, stations, 3];
        for k in range(stations):
            let x: length = span * (float(k) / float(stations - 1));
            let w: length = deflection_at(load, x, span, steel, upright);
            let wf: length = deflection_at(load, x, span, steel, flat);
            table[k, 0] = x.basemag;
            table[k, 1] = w.basemag;
            table[k, 2] = wf.basemag;
        ::
        let written := savetxt(argv(2), table, "whitespace", 12);
        print("");
        print("Files");
        if written == io_success:
            print("  " + fmt_left(argv(2), 54) + "x, w upright, w on side");
        else:
            print("  could not write " + argv(2));
        ::
    ::

    # THE FIGURES. The beam hangs downward, so the deflection is drawn
    # negative, in millimetres, against the distance from the wall. The
    # markers are `deflection_at`, dimension-checked; the dashed curves are
    # the same formula in bare floats on 200 points.
    if argc() >= 3:
        let stem: string = argv(3);
        let marks: int = 13;
        var mx: vector[float, marks];
        var mu: vector[float, marks];
        var mf: vector[float, marks];
        for k in range(marks):
            let x: length = span * (float(k) / float(marks - 1));
            let w: length = deflection_at(load, x, span, steel, upright);
            let wf: length = deflection_at(load, x, span, steel, flat);
            mx[k] = x.mag[meter];
            mu[k] = -w.mag[millimeter];
            mf[k] = -wf.mag[millimeter];
        ::
        let fine: int = 200;
        let l: float = span.basemag;
        let ei_up: float = steel.basemag * upright.basemag;
        let ei_flat: float = steel.basemag * flat.basemag;
        let f: float = load.basemag;
        var fx: vector[float, fine];
        var fu: vector[float, fine];
        var ff: vector[float, fine];
        for i in range(fine):
            fx[i] = l * float(i) / float(fine - 1);
            let shape: float = fx[i] * fx[i] * (3. * l - fx[i]) / 6.;
            fu[i] = -1000. * f * shape / ei_up;
            ff[i] = -1000. * f * shape / ei_flat;
        ::
        let deepest: float = flat_sag.mag[millimeter];
        var p: plot = plot_new(plot_options(
            width = 720., height = 440.,
            title = "cantilever under a tip load:  F = "
                    + fmt_fixed(f, 0) + " N,  L = " + fmt_fixed(l, 2)
                    + " m,  E = " + fmt_fixed(steel.mag[gigapascal], 0)
                    + " GPa",
            xlabel = "distance from the wall x  (meter)",
            ylabel = "deflection w  (millimetre, downward)",
            xmin = -0.04 * l, xmax = 1.08 * l,
            ymin = -1.2 * deepest, ymax = 0.35 * deepest,
            copyright = figure_copyright, licence = figure_licence));
        plot_epilog_line(ref p, -0.02 * l, -1.2 * deepest, -0.02 * l,
                         0.35 * deepest, "#777777", 6.);
        var zx: vector[float, 2] = [0., 1.08 * l];
        var zy: vector[float, 2] = [0., 0.];
        plot_add(ref p, zx, zy,
                 curve_style(colour = "#bbbbbb", width = 1., dash = "1,3"),
                 "");
        plot_add(ref p, mx, mu,
                 curve_style(colour = "#3b6ea5", width = 1.5, marker = 3.5),
                 "upright, " + fmt_fixed(breadth.mag[millimeter], 0) + " x "
                 + fmt_fixed(depth.mag[millimeter], 0) + " mm");
        plot_add(ref p, mx, mf,
                 curve_style(colour = "#2e8b57", width = 1.5, marker = 3.5),
                 "on its side, " + fmt_fixed(depth.mag[millimeter], 0)
                 + " x " + fmt_fixed(breadth.mag[millimeter], 0) + " mm");
        plot_add(ref p, fx, fu,
                 curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
                 "closed form, float arithmetic");
        plot_add(ref p, fx, ff,
                 curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
                 "");
        plot_epilog_point(ref p, l, -sag.mag[millimeter], 5.5, "#c0392b");
        plot_epilog_text(ref p, 0.87 * l, -sag.mag[millimeter] - 0.12 * deepest,
                         "tip: " + fmt_fixed(sag.mag[millimeter], 3) + " mm",
                         "#222222", 12.);
        plot_epilog_point(ref p, l, -deepest, 5.5, "#c0392b");
        plot_epilog_text(ref p, 0.87 * l, -deepest - 0.08 * deepest,
                         "tip: " + fmt_fixed(deepest, 3) + " mm",
                         "#222222", 12.);
        let s1: canvas_status = plot_write_svg(p, stem + ".deflection.svg");

        # The span law on decade axes: markers at eight spans from a quarter
        # of L to four times it, and the slope-3 line through L itself.
        let spans: int = 9;
        var sx: vector[float, spans];
        var sy: vector[float, spans];
        for k in range(spans):
            let trial: length = span * (2. ^ (0.5 * float(k) - 2.));
            let bend: length = tip_deflection(load, trial, steel, upright);
            sx[k] = trial.mag[meter];
            sy[k] = bend.mag[millimeter];
        ::
        var gx: vector[float, 2] = [0.2 * l, 5. * l];
        var gy: vector[float, 2] = [sag.mag[millimeter] * 0.2 ^ 3,
                                    sag.mag[millimeter] * 5. ^ 3];
        var q: plot = plot_new(plot_options(
            width = 720., height = 360.,
            title = "tip deflection against span: delta goes as L^3",
            xlabel = "span L  (meter)", ylabel = "delta  (millimetre)",
            logx = true, logy = true,
            xmin = 0.2 * l, xmax = 5. * l,
            ymin = sag.mag[millimeter] * 0.004,
            ymax = sag.mag[millimeter] * 2.e4,
            copyright = figure_copyright, licence = figure_licence));
        plot_add(ref q, gx, gy,
                 curve_style(colour = "#999999", width = 1., dash = "3,3"),
                 "slope 3");
        plot_add(ref q, sx, sy,
                 curve_style(colour = "#3b6ea5", width = 0., marker = 4.5),
                 "tip_deflection, upright bar");
        let s2: canvas_status = plot_write_svg(q, stem + ".span.svg");

        if plot_ok(s1) and plot_ok(s2):
            print("  " + fmt_left(stem + ".deflection.svg", 54)
                  + "the bent beam");
            print("  " + fmt_left(stem + ".span.svg", 54) + "the L^3 law");
        else:
            print("  could not write the figures under " + stem);
        ::
    ::
::

# Output:
#
#   Example 08 - how far a cantilever sags under a load at its tip
#   ========================================================================
#
#   The model  (fixed at x = 0, loaded at the free end x = L)
#     tip       delta = F L^3 / (3 E I)
#     along it  w(x)  = F x^2 (3 L - x) / (6 E I)
#     section   I     = b h^3 / 12,   h the depth, in the direction of bending
#
#   Run settings
#     no settings file - using the compiled-in defaults
#     load F       800.0 newton
#     span L       1.500 meter
#     section b h  40.0 x 60.0 millimeter
#     modulus E    200.0 gigapascal
#
#   What the compiler derived  (.baseunit, nothing annotated)
#     breadth * depth^3 / 12             meter^4                     I
#     steel * upright                    kilogram meter^3 second^-2  E I, N m^2
#     load * span^3 / (steel * upright)  meter                       a length
#     load * span^2 / (steel * upright)  dimensionless               refused
#     with span^2 the metres cancel entirely: no length, a compile error
#
#   The tip deflection
#     orientation                  I (m^4)    delta (mm)
#     --------------------------------------------------
#     upright, b x h            7.2000e-07        6.2500
#     on its side, h x b        3.2000e-07       14.0625
#     ratio 2.2500, and (h / b)^2 = 2.2500: equal dimensions, nothing to refuse
#
#   Along the beam  (upright)
#        x (m)      w (mm)   w / delta
#     --------------------------------
#        0.000      0.0000     0.00000
#        0.250      0.2459     0.03935
#        0.500      0.9259     0.14815
#        0.750      1.9531     0.31250
#        1.000      3.2407     0.51852
#        1.250      4.7020     0.75231
#        1.500      6.2500     1.00000
#
#   The span study  (the same bar and load, spans L/3 to 4L/3)
#      span (m)   delta (mm)     ratio
#     --------------------------------
#          0.50      0.23148     1.000
#          1.00      1.85185     8.000
#          1.50      6.25000    27.000
#          2.00     14.81481    64.000
#     doubling the span multiplies the sag by 2^3 = 8; ratio = (L / L1)^3
#
# I for the upright bar is 0.04 * 0.06^3 / 12 = 7.2e-7 m^4, and the deflection
# is 800 * 3.375 / (3 * 200e9 * 7.2e-7) = 6.25 mm. On its side I is
# 0.06 * 0.04^3 / 12 = 3.2e-7 m^4, giving 14.06 mm - the ratio is (60/40)^2 =
# 2.25, because b*h^3 against h*b^3 differs by (h/b)^2. The span table doubles
# 0.5 m to 1.0 m and the sag goes from 0.231 mm to 1.85 mm, a factor of eight.
#
# The derived rows are the header's argument done by the compiler: the section
# is a meter^4, E I is a kilogram meter^3 second^-2 - a newton metre squared,
# the flexural rigidity - and F L^3 / (E I) is a metre while F L^2 / (E I) is
# nothing at all, which is why `span^2` cannot be returned as a length.
#
# THE SHAPE. w / delta depends on x / L alone - 0.3125 = 5/16 at half the
# span, for any load, section or material - so the bent beam has one shape and
# the settings only scale it. Half the tip deflection is reached at about
# 0.65 L: most of the sag is made near the wall, where the bending moment is
# largest.
#
# THE CONFIGS. `config_002_aluminium` is the same bar in aluminium, E = 69 GPa:
# every deflection grows by 200 / 69 = 2.90 and nothing else changes.
# `config_003_long_span` doubles the span to 3 m, and the tip sags 2^3 = 8
# times as far, 50 mm - the cube the compiler would not let a transcription
# drop.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds the load in newton, the span in metres, the breadth and
depth in millimetres and the modulus in gigapascal. The second argument names
the table to write - the bent shape at 31 stations, upright and on its side -
and the third the prefix the figures are named from. With no arguments the
program uses its compiled-in defaults and writes no files. The baseline, a
40 by 60 mm steel bar projecting 1.5 m with 800 N on its end, prints:

```text
Example 08 - how far a cantilever sags under a load at its tip
========================================================================

The model  (fixed at x = 0, loaded at the free end x = L)
  tip       delta = F L^3 / (3 E I)
  along it  w(x)  = F x^2 (3 L - x) / (6 E I)
  section   I     = b h^3 / 12,   h the depth, in the direction of bending

Run settings
  read from    configs/config_001_baseline.txt
  load F       800.0 newton
  span L       1.500 meter
  section b h  40.0 x 60.0 millimeter
  modulus E    200.0 gigapascal

What the compiler derived  (.baseunit, nothing annotated)
  breadth * depth^3 / 12             meter^4                     I
  steel * upright                    kilogram meter^3 second^-2  E I, N m^2
  load * span^3 / (steel * upright)  meter                       a length
  load * span^2 / (steel * upright)  dimensionless               refused
  with span^2 the metres cancel entirely: no length, a compile error

The tip deflection
  orientation                  I (m^4)    delta (mm)
  --------------------------------------------------
  upright, b x h            7.2000e-07        6.2500
  on its side, h x b        3.2000e-07       14.0625
  ratio 2.2500, and (h / b)^2 = 2.2500: equal dimensions, nothing to refuse

Along the beam  (upright)
     x (m)      w (mm)   w / delta
  --------------------------------
     0.000      0.0000     0.00000
     0.250      0.2459     0.03935
     0.500      0.9259     0.14815
     0.750      1.9531     0.31250
     1.000      3.2407     0.51852
     1.250      4.7020     0.75231
     1.500      6.2500     1.00000

The span study  (the same bar and load, spans L/3 to 4L/3)
   span (m)   delta (mm)     ratio
  --------------------------------
       0.50      0.23148     1.000
       1.00      1.85185     8.000
       1.50      6.25000    27.000
       2.00     14.81481    64.000
  doubling the span multiplies the sag by 2^3 = 8; ratio = (L / L1)^3

Files
  results/config_001_baseline.solution.txt              x, w upright, w on side
  results/config_001_baseline.deflection.svg            the bent beam
  results/config_001_baseline.span.svg                  the L^3 law
```

The upright bar's second moment is 0.04 times 0.06^3 / 12 = 7.2e-7 m^4, and its
tip sags 6.25 mm. On its side the second moment is 3.2e-7 m^4 and the sag
14.06 mm: a ratio of `(60/40)^2` = 2.25. The derived rows are the dimension
argument done by the compiler, `E I` being a newton metre squared, the flexural
rigidity.

`w / delta` depends on `x / L` alone - 5/16 at half the span, for any load,
section or material - so the bent beam has one shape and the settings only
scale it. Half the tip deflection is reached at about 0.65 L: most of the sag is
made near the wall, where the bending moment is largest.

## Results

![The bent beam upright and on its side: the dimension-checked deflection at 13 stations as markers against the closed form in plain floating point, dashed, with each tip deflection marked.](../../../../../examples/buchar/physics/08_beam_deflection/results/config_001_baseline.deflection.svg)

*Figure 1.* The bent beam upright and on its side: the dimension-checked deflection at 13 stations as markers against the closed form in plain floating point, dashed, with each tip deflection marked.

![The tip deflection against the span on decade axes: the L^3 law is a line of slope 3.](../../../../../examples/buchar/physics/08_beam_deflection/results/config_001_baseline.span.svg)

*Figure 2.* The tip deflection against the span on decade axes: the L^3 law is a line of slope 3.

## Two more beams

The same bar in aluminium, with a modulus of 69 GPa, sags 200 / 69 = 2.90 times
as far everywhere, while the shape along the beam is untouched.

The steel bar at twice the span, 3 m, sags eight times as far, 50 mm - the cube
the compiler would not let a transcription drop:

![The steel bar at a 3 m span: the tip sags 50 mm upright.](../../../../../examples/buchar/physics/08_beam_deflection/results/config_003_long_span.deflection.svg)

*Figure 3.* The steel bar at a 3 m span: the tip sags 50 mm upright.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
