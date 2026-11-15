<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Resistor networks solved by the compiler

Two circuits are written as they are on paper: one equation per resistor, by
Ohm's law, and one per node, by the balance of currents. The compiler solves
both. A Wheatstone bridge with every resistance left a symbol gives its
detector current as a formula, whose numerator is the bridge's balance
condition. An R-2R ladder of 26 unknowns gives 26 exact numbers, which the
executable holds as constants. Both answers are then checked at run time by
arithmetic the compiler did not derive.

## What it demonstrates

- `@solve` over a linear system written as a circuit, not as a matrix: the
  equations in any order, every unknown named once.
- A symbolic answer that states a design rule. `@part` picks the detector
  current out of the seven unknowns, `@factor` and `@coefficient` split it for
  reading, and `@simplify` folds it to an exact 0 at the balance.
- A system of 26 unknowns whose answer initialises a run-time `array`, so the
  executable solves nothing.
- The derived formula called at run time with resistances the compiler never
  saw, and compared with nodal analysis.

## The circuits

```text
          a (u)
        /       \
      r1         r2
      /           \
    b ---- r5 ---- c
      \           /
      r3         r4
        \       /
         ground
```

```text
u --1k--+--1k--+-- ... --1k--+------+
        |      |             |      |
        2k     2k            2k     2k
        |      |             |      |
      ground ground        ground ground
```

The bridge has seven unknowns: the voltages at `b` and `c`, and the current in
each resistor, `i5` flowing from `b` to `c`. The ladder has 26: nine node
voltages, eight series currents, eight shunt currents and the current in the
terminating resistor.

## The numbers to check

```text
bridge   i5 = u (r1 r4 - r2 r3) / -(r5 (r1 + r3)(r2 + r4)
                                     + r1 r2 r3 + r1 r2 r4 + r1 r3 r4 + r2 r3 r4)
         u = 10 V, r1 = 100, r2 = 200, r3 = 300, r5 = 50 Ohm:
         balance at r4 = 600 Ohm;  at r4 = 400 Ohm,  i5 = 1/310 A = 3.2258 mA
ladder   v(k) = u / 2^k, and the source sees 2 kOhm
```

The detector reads zero exactly when `r1 r4 = r2 r3`, whatever `u` and `r5`
are. That is how a bridge measures an unknown resistance with no calibrated
meter: a known resistance is varied until the detector reads zero, and the
unknown follows from the other three.

## The program

```buchar
# Two resistor networks, each written the way a circuit is written on paper -
# one equation per resistor and one per node - and solved by the compiler.
#
# Demonstrates: `@solve` over a linear system written as a circuit, not as a
# matrix; a symbolic answer that states a design rule, the balance condition of
# a Wheatstone bridge; `@part` picking one unknown out of a solution;
# `@simplify` folding a substitution to an exact zero; a 26-unknown system whose
# answer initialises a run-time `array`; and both answers checked at run time
# against arithmetic the compiler did not derive.
#
# WHAT IS COMPUTED WHEN. Both systems are solved in the compiler. The bridge's
# answer is a formula in six symbols, compiled into ordinary arithmetic and
# called at run time with resistances the compiler never saw. The ladder's
# answer is 26 numbers once the source voltage is given, so the executable holds
# them as constants and solves nothing.
#
# THE BRIDGE. Four resistors in a diamond, a source `u` across one diagonal and
# a detector `r5` across the other:
#
#            a (u)
#          /       \
#        r1         r2
#        /           \
#      b ---- r5 ---- c
#        \           /
#        r3         r4
#          \       /
#            ground
#
# Seven unknowns: the voltages `vb` and `vc`, and the current in each resistor,
# `i5` flowing from b to c. Five equations are Ohm's law, one per resistor; two
# are the current balance at b and at c. The detector current comes out as
#
#     i5 = u (r1 r4 - r2 r3) / (minus the sum of eight triple products)
#
# and its numerator is the bridge's whole use: the detector reads zero exactly
# when r1 r4 = r2 r3, whatever `u` and `r5` are. That is how an unknown
# resistance is measured with no calibrated meter - vary a known one until the
# detector reads zero, then read the unknown off the other three. The program
# substitutes r4 = r2 r3 / r1 and the compiler folds the current to 0.
#
# THE LADDER. An R-2R ladder of eight sections, 1 kOhm in series and 2 kOhm to
# ground at every node, terminated by a further 2 kOhm. Looking into any node
# from the one before, the rest of the ladder is 2 kOhm, so each node sits at
# half the voltage of the one before it - the property that makes the ladder the
# core of a digital-to-analogue converter. Written out it is 26 unknowns: nine
# node voltages, eight series currents, eight shunt currents and the terminating
# current. Every node is coupled to its neighbours, so behind the source the
# system is one coupled block of 25 unknowns, and the compiler solves it all the
# same, because most of its coefficients are zero.
#
# THE NUMBERS TO CHECK.
#
#     ladder     v(k) = u / 2^k exactly, and the source sees 2 kOhm
#     bridge     u = 10 V, r1 = 100, r2 = 200, r3 = 300, r5 = 50 Ohm:
#                balance at r4 = 600 Ohm; at r4 = 400 Ohm,
#                i5 = 10 (100*400 - 200*300) / -62000000 = 1/310 A = 3.2258 mA
#
# THE FIGURES. Given a prefix (`main.exe results/main`), the program draws
# `<prefix>.ladder.svg`, the node voltages on a logarithmic axis, and
# `<prefix>.bridge.svg`, the detector current as r4 sweeps through the balance.
# Without an argument it prints and draws nothing.

import io.plot.listplot;
import io.text.format;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# THE BRIDGE. One line per resistor, then one per node, in the order a reader
# would write them; `@solve` does not need them arranged as a matrix.
expr bridge(u, r1, r2, r3, r4, r5) = @solve[vb, vc, i1, i2, i3, i4, i5](
    u - vb - r1 * i1,
    u - vc - r2 * i2,
    vb - r3 * i3,
    vc - r4 * i4,
    vb - vc - r5 * i5,
    i1 - i3 - i5,
    i2 + i5 - i4);

# The detector current is the seventh unknown, index 6.
expr detector(u, r1, r2, r3, r4, r5) =
    @simplify(@part(bridge(u, r1, r2, r3, r4, r5), 6));

# The derived formula at run time: ordinary arithmetic, no solver.
def detector_current(u: float, r1: float, r2: float, r3: float, r4: float,
                     r5: float) -> float:
    return detector(u, r1, r2, r3, r4, r5);
::

# The check, by a different method: nodal analysis, the two node voltages from
# the two current balances written with conductances, solved by elimination.
def nodal_current(u: float, r1: float, r2: float, r3: float, r4: float,
                  r5: float) -> float:
    let g11: float = 1. / r1 + 1. / r3 + 1. / r5;
    let g22: float = 1. / r2 + 1. / r4 + 1. / r5;
    let g12: float = -1. / r5;
    let vc: float = (u / r2 - g12 / g11 * (u / r1)) / (g22 - g12 * g12 / g11);
    let vb: float = (u / r1 - g12 * vc) / g11;
    return (vb - vc) / r5;
::

# THE LADDER, in kOhm, so currents come out in mA. Per section k: the series
# resistor, the shunt resistor, and the current balance at node k.
expr ladder(u) = @solve[v0, v1, i1, j1, v2, i2, j2, v3, i3, j3, v4, i4, j4,
                        v5, i5, j5, v6, i6, j6, v7, i7, j7, v8, i8, j8, t](
    v0 - u,
    v0 - v1 - 1. * i1,  v1 - 2. * j1,  i1 - j1 - i2,
    v1 - v2 - 1. * i2,  v2 - 2. * j2,  i2 - j2 - i3,
    v2 - v3 - 1. * i3,  v3 - 2. * j3,  i3 - j3 - i4,
    v3 - v4 - 1. * i4,  v4 - 2. * j4,  i4 - j4 - i5,
    v4 - v5 - 1. * i5,  v5 - 2. * j5,  i5 - j5 - i6,
    v5 - v6 - 1. * i6,  v6 - 2. * j6,  i6 - j6 - i7,
    v6 - v7 - 1. * i7,  v7 - 2. * j7,  i7 - j7 - i8,
    v7 - v8 - 1. * i8,  v8 - 2. * j8,  i8 - j8 - t,
    v8 - 2. * t);

# A 5 V source. The 26 elements are constants the compiler worked out.
let source: float = 5.;
var solution: array[float, 26] = ladder(5.);

# Where node k's voltage and currents sit in the solution: v0 first, then
# (v, i, j) for each section, then the terminating current.
def voltage_at(k: int) -> int:
    if k == 0:
        return 0;
    ::
    return 3 * k - 2;
::

print("Example 09 - resistor networks solved by the compiler");
print(fmt_repeat("=", 72));
print("");

print("A Wheatstone bridge, every resistance a symbol");
print("  7 unknowns: vb, vc and the current in each of the five resistors");
# The detector current as the compiler derived it, split for reading: the
# numerator factored, and minus the denominator collected in the detector
# resistance r5.
print("  the detector current, as the compiler derived it:");
print("  i5 = numerator / -(r5 * a + b), where");
print("    numerator  "
      + @text(@factor(@numerator(@together(detector(u, r1, r2, r3, r4, r5))))));
print("    a          " + @text(@coefficient[r5](@expand(
      -@denominator(@together(detector(u, r1, r2, r3, r4, r5)))))));
print("    b          " + @text(@coefficient[r5:0](@expand(
      -@denominator(@together(detector(u, r1, r2, r3, r4, r5)))))));
print("  with r4 = r2 r3 / r1:  "
      + @text(@simplify(detector(u, r1, r2, r3, r2 * r3 / r1, r5))));
print("");

let u0: float = 10.;
let r1: float = 100.;
let r2: float = 200.;
let r3: float = 300.;
let r5: float = 50.;
let balance: float = r2 * r3 / r1;
print("The bridge at run time,  u = 10 V,  r1 = 100,  r2 = 200,  r3 = 300,"
      + "  r5 = 50 Ohm");
print("  " + fmt_right("r4", 6) + fmt_right("derived formula [A]", 26)
      + fmt_right("nodal analysis [A]", 26) + fmt_right("difference", 12));
print("  " + fmt_repeat("-", 70));
var worst: float = 0.;
for r4 in [400., 500., 600., 700., 800.]:
    let derived: float = detector_current(u0, r1, r2, r3, r4, r5);
    let nodal: float = nodal_current(u0, r1, r2, r3, r4, r5);
    worst = max(worst, abs(derived - nodal));
    print("  " + fmt_right(fmt_fixed(r4, 0), 6)
          + fmt_right(fmt_sci(derived, 16), 26)
          + fmt_right(fmt_sci(nodal, 16), 26)
          + fmt_right(fmt_sci(derived - nodal, 1), 12));
::
print("  balance at r4 = r2 r3 / r1 = " + fmt_fixed(balance, 0)
      + " Ohm; largest difference " + fmt_sci(worst, 1) + " A");
print("");

print("An R-2R ladder of eight sections, 1 kOhm and 2 kOhm");
print("  26 unknowns: 9 node voltages, 8 series and 8 shunt currents, and the");
print("  terminating current; solved for any source u:");
print("    v8 = " + @text(@part(ladder(u), 22))
      + ",  terminating current " + @text(@part(ladder(u), 25)) + " mA");
print("    the source sees u / i1 = "
      + @text(@simplify(u / @part(ladder(u), 2))) + " kOhm");
print("");

print("The ladder at run time,  u = 5 V");
print("  " + fmt_right("node", 4) + fmt_right("v [V]", 14)
      + fmt_right("v 2^k / u", 12) + fmt_right("series [mA]", 14)
      + fmt_right("shunt [mA]", 13));
print("  " + fmt_repeat("-", 57));
for k in range(9):
    let v: float = solution[voltage_at(k)];
    var line: string = "  " + fmt_right(str(k), 4)
        + fmt_right(fmt_fixed(v, 9), 14)
        + fmt_right(fmt_fixed(v * 2. ^ float(k) / source, 1), 12);
    if k > 0:
        line = line + fmt_right(fmt_fixed(solution[voltage_at(k) + 1], 9), 14)
            + fmt_right(fmt_fixed(solution[voltage_at(k) + 2], 9), 13);
    ::
    print(line);
::
# The current balance at every node, from the stored numbers alone.
var imbalance: float = 0.;
for k in range(1, 8):
    imbalance = max(imbalance, abs(solution[voltage_at(k) + 1]
        - solution[voltage_at(k) + 2] - solution[voltage_at(k + 1) + 1]));
::
imbalance = max(imbalance, abs(solution[23] - solution[24] - solution[25]));
print("  terminating current " + fmt_fixed(solution[25], 9)
      + " mA; largest current imbalance at a node " + fmt_sci(imbalance, 1));

# THE FIGURES, named from the prefix in the first argument.
if argc() >= 1:
    let stem: string = argv(1);

    var nodes: vector[float, 9];
    var volts: vector[float, 9];
    for k in range(9):
        nodes[k] = float(k);
        volts[k] = solution[voltage_at(k)];
    ::
    let fine: int = 81;
    var xs: vector[float, fine];
    var halving: vector[float, fine];
    for i in range(fine):
        xs[i] = 8. * float(i) / float(fine - 1);
        halving[i] = source / 2. ^ xs[i];
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "R-2R ladder: node voltages the compiler solved for",
        xlabel = "node k", ylabel = "v(k) [V]", xmin = -0.3, xmax = 8.3,
        logy = true, ymin = 0.01, ymax = 10.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, xs, halving,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "u / 2^k");
    plot_add(ref p, nodes, volts,
             curve_style(colour = "#3b6ea5", width = 0., marker = 5.),
             "the compiler's 26-unknown solution");
    let s1: canvas_status = plot_write_svg(p, stem + ".ladder.svg");

    let count: int = 121;
    var r4s: vector[float, count];
    var milli: vector[float, count];
    for i in range(count):
        r4s[i] = 300. + 600. * float(i) / float(count - 1);
        milli[i] = 1.e3 * detector_current(u0, r1, r2, r3, r4s[i], r5);
    ::
    var probes: vector[float, 7] = [300., 400., 500., 600., 700., 800., 900.];
    var probed: vector[float, 7];
    for i in range(7):
        probed[i] = 1.e3 * nodal_current(u0, r1, r2, r3, probes[i], r5);
    ::
    var q: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "Wheatstone bridge: detector current as r4 is varied",
        xlabel = "r4 [Ohm]", ylabel = "i5 [mA]",
        xmin = 300., xmax = 900.,
        copyright = figure_copyright, licence = figure_licence));
    plot_epilog_line(ref q, 300., 0., 900., 0., "#999999", 1.);
    plot_add(ref q, r4s, milli, curve_style(colour = "#3b6ea5", width = 1.6),
             "the derived formula");
    plot_add(ref q, probes, probed,
             curve_style(colour = "#cc6600", width = 0., marker = 4.),
             "nodal analysis at run time");
    plot_epilog_point(ref q, balance, 0., 5., "#2e8b57");
    plot_epilog_text(ref q, 685., 0.6, "balance: r1 r4 = r2 r3",
                     "#2e8b57", 12.);
    let s2: canvas_status = plot_write_svg(q, stem + ".bridge.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".ladder.svg", 54) + "node voltages");
        print("  " + fmt_left(stem + ".bridge.svg", 54)
              + "detector current");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 09 - resistor networks solved by the compiler
#   ========================================================================
#
#   A Wheatstone bridge, every resistance a symbol
#     7 unknowns: vb, vc and the current in each of the five resistors
#     the detector current, as the compiler derived it:
#     i5 = numerator / -(r5 * a + b), where
#       numerator  u * (-r2 * r3 + r1 * r4)
#       a          r1 * r2 + r1 * r4 + r2 * r3 + r3 * r4
#       b          r1 * r2 * r3 + r1 * r2 * r4 + r1 * r3 * r4 + r2 * r3 * r4
#     with r4 = r2 r3 / r1:  0
#
#   The bridge at run time,  u = 10 V,  r1 = 100,  r2 = 200,  r3 = 300,  r5 = 50 Ohm
#         r4       derived formula [A]        nodal analysis [A]  difference
#     ----------------------------------------------------------------------
#        400    3.2258064516129032e-03    3.2258064516129176e-03    -1.5e-17
#        500    1.3333333333333332e-03    1.3333333333333464e-03    -1.3e-17
#        600    0.0000000000000000e+00    1.7763568394002504e-17    -1.8e-17
#        700   -9.9009900990099008e-04   -9.9009900990097328e-04    -1.7e-17
#        800   -1.7543859649122806e-03   -1.7543859649122596e-03    -2.1e-17
#     balance at r4 = r2 r3 / r1 = 600 Ohm; largest difference 2.1e-17 A
#
#   An R-2R ladder of eight sections, 1 kOhm and 2 kOhm
#     26 unknowns: 9 node voltages, 8 series and 8 shunt currents, and the
#     terminating current; solved for any source u:
#       v8 = u / 256,  terminating current u / 512 mA
#       the source sees u / i1 = 2 kOhm
#
#   The ladder at run time,  u = 5 V
#     node         v [V]   v 2^k / u   series [mA]   shunt [mA]
#     ---------------------------------------------------------
#        0   5.000000000         1.0
#        1   2.500000000         1.0   2.500000000  1.250000000
#        2   1.250000000         1.0   1.250000000  0.625000000
#        3   0.625000000         1.0   0.625000000  0.312500000
#        4   0.312500000         1.0   0.312500000  0.156250000
#        5   0.156250000         1.0   0.156250000  0.078125000
#        6   0.078125000         1.0   0.078125000  0.039062500
#        7   0.039062500         1.0   0.039062500  0.019531250
#        8   0.019531250         1.0   0.019531250  0.009765625
#     terminating current 0.009765625 mA; largest current imbalance at a node 0.0e+00
#
# The bridge's numerator is the design rule: the detector reads zero exactly
# when r1 r4 = r2 r3, and that is why the substitution folds to 0 while
# compiling. `a` is (r1 + r3)(r2 + r4); `@factor` does not find it, because
# its scope is one variable, so the program prints it expanded.
#
# At the balance the derived formula gives exactly 0, because its numerator is
# 10 * (100 * 600 - 200 * 300), an exact zero in floating point. Nodal analysis
# reaches the same current through divisions, and their rounding leaves
# 1.8e-17 A behind. Away from the balance the two methods agree
# to a few units in the last place, which is all two different computations of
# one number can agree to.
#
# The ladder is exact: every node voltage is u / 2^k, so `v 2^k / u` is 1, and
# the stored currents balance at every node with nothing left over. The 26
# numbers are constants in the executable; nothing in it solves a system.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 09 - resistor networks solved by the compiler
========================================================================

A Wheatstone bridge, every resistance a symbol
  7 unknowns: vb, vc and the current in each of the five resistors
  the detector current, as the compiler derived it:
  i5 = numerator / -(r5 * a + b), where
    numerator  u * (-r2 * r3 + r1 * r4)
    a          r1 * r2 + r1 * r4 + r2 * r3 + r3 * r4
    b          r1 * r2 * r3 + r1 * r2 * r4 + r1 * r3 * r4 + r2 * r3 * r4
  with r4 = r2 r3 / r1:  0

The bridge at run time,  u = 10 V,  r1 = 100,  r2 = 200,  r3 = 300,  r5 = 50 Ohm
      r4       derived formula [A]        nodal analysis [A]  difference
  ----------------------------------------------------------------------
     400    3.2258064516129032e-03    3.2258064516129180e-03    -1.5e-17
     500    1.3333333333333333e-03    1.3333333333333463e-03    -1.3e-17
     600    0.0000000000000000e+00    1.7763568394002505e-17    -1.8e-17
     700   -9.9009900990099011e-04   -9.9009900990097320e-04    -1.7e-17
     800   -1.7543859649122807e-03   -1.7543859649122595e-03    -2.1e-17
  balance at r4 = r2 r3 / r1 = 600 Ohm; largest difference 2.1e-17 A

An R-2R ladder of eight sections, 1 kOhm and 2 kOhm
  26 unknowns: 9 node voltages, 8 series and 8 shunt currents, and the
  terminating current; solved for any source u:
    v8 = u / 256,  terminating current u / 512 mA
    the source sees u / i1 = 2 kOhm

The ladder at run time,  u = 5 V
  node         v [V]   v 2^k / u   series [mA]   shunt [mA]
  ---------------------------------------------------------
     0   5.000000000         1.0
     1   2.500000000         1.0   2.500000000  1.250000000
     2   1.250000000         1.0   1.250000000  0.625000000
     3   0.625000000         1.0   0.625000000  0.312500000
     4   0.312500000         1.0   0.312500000  0.156250000
     5   0.156250000         1.0   0.156250000  0.078125000
     6   0.078125000         1.0   0.078125000  0.039062500
     7   0.039062500         1.0   0.039062500  0.019531250
     8   0.019531250         1.0   0.019531250  0.009765625
  terminating current 0.009765625 mA; largest current imbalance at a node 0.0e+00

Files
  results/main.ladder.svg                               node voltages
  results/main.bridge.svg                               detector current
```

The bridge's numerator is the balance condition, and substituting
`r4 = r2 r3 / r1` folds the current to 0 while compiling. The coefficient `a`
is `(r1 + r3)(r2 + r4)`; `@factor` works in one variable, so the program
prints it expanded.

At the balance the derived formula gives exactly 0, because its numerator is an
exact zero in floating point. Nodal analysis reaches the same current through
divisions, and their rounding leaves `1.8e-17` A. Away from the balance the two
methods agree to a few units in the last place.

The ladder is exact: every node voltage is `u / 2^k`, and the stored currents
balance at every node with nothing left over. The ladder couples every node to
its neighbours, so behind the source it is one block of 25 unknowns, which
`@solve` handles because most of its coefficients are zero. The same ladder
with every resistance a symbol is refused with an error while compiling: a
symbolic answer grows with each coupled unknown, and 25 of them exceed the work
`@solve` spends on a formula.

## Results

![The R-2R ladder's nine node voltages, from the compiler's 26-unknown solution, on a logarithmic axis: each one half the one before, on the dashed line u / 2^k.](../../../../../examples/buchar/symbolic/09_resistor_networks/results/main.ladder.svg)

*Figure 1.* The R-2R ladder's nine node voltages, from the compiler's 26-unknown solution, on a logarithmic axis: each one half the one before, on the dashed line u / 2^k.

![The bridge's detector current as r4 sweeps from 300 to 900 Ohm: the derived formula as a curve, nodal analysis at run time as points, crossing zero at the balance r4 = r2 r3 / r1 = 600 Ohm.](../../../../../examples/buchar/symbolic/09_resistor_networks/results/main.bridge.svg)

*Figure 2.* The bridge's detector current as r4 sweeps from 300 to 900 Ohm: the derived formula as a curve, nodal analysis at run time as points, crossing zero at the balance r4 = r2 r3 / r1 = 600 Ohm.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
