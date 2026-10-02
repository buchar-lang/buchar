<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Charging a capacitor through a resistor

A capacitor charges through a resistor from a fixed supply, and the program
samples the voltage and the current over five time constants. The circuit is a
textbook one; what the example shows is the dimension algebra of it done by the
compiler - an ohm times a farad is a second - and an exponent that is accepted
because its dimensions cancel.

## What it demonstrates

- Dimensioned quantities computed inside a loop.
- `exp` of `elapsed / tau`: a time over a time, dimensionless, and therefore a
  legal argument as it stands, with no cast.
- A unit the program declares for itself, `unit milliampere = milli * ampere;`,
  which is an ordinary unit from then on.
- Circuit values read at run time from a settings file and given their units
  where they are read: `settings[0] in kilohm`.
- Samples taken at fixed fractions of the time constant rather than at fixed
  seconds, so every run's table reads 0 to 5 time constants whatever R and C are.

## The model, and the checks that matter

```text
V(t) = V0 (1 - exp(-t / RC))
I(t) = (V0 - V(t)) / R
```

An ohm is a volt per ampere and a farad a coulomb per volt, so their product
reduces to a second. `let tau: time = load * store;` checks that reduction.
Divide instead of multiplying, and the annotation refuses the result:

```text
error: type mismatch: cannot initialize 'time' from
'quantity[ampere^-4*kilogram^2*meter^4*second^-7]'
```

An exponent has to be dimensionless. The requirement is on the dimension, not on
the spelling of the type: `elapsed / tau` is still a quantity, one whose
dimensions have cancelled. Pass `elapsed` itself and the call is refused:

```text
error: argument to 'exp' must be dimensionless; quantity [quantity[second]]
is not allowed
```

An exponent with a unit attached means the formula lost its time constant
somewhere, and that is the mistake worth catching.

## The program

```buchar
# Charging a capacitor through a resistor, sampled over five time constants.
#
#     V(t) = V0 * (1 - exp(-t / RC))
#
# Demonstrates: units surviving a loop, a call to `exp`, a dimension that
# cancels on its way into one, a `unit` the program declares for itself, and
# circuit values read at run time and given their units with `in`.
#
# RC IS A TIME, AND NOBODY SAYS SO. An ohm is a volt per ampere and a farad is
# a coulomb per volt, so their product reduces to a second. The declaration
# `let tau: time = load * store;` is a check on that reduction: divide instead
# of multiply, or declare either component with the wrong dimension, and the
# annotation refuses the result outright -
#
#     error: type mismatch: cannot initialize 'time' from
#     'quantity[ampere^-4*kilogram^2*meter^4*second^-7]'
#
# which is what `load / store` gives. Multiplication is commutative, so writing
# the two factors in the other order is the one variation that is not a
# mistake. The printed value is a second because the units say it is, not
# because the program formatted it so - and the program prints `.baseunit` of
# the unannotated product, so the reduction itself is on the page.
#
# AN EXPONENT MUST BE DIMENSIONLESS, AND `elapsed / tau` IS. A ratio of two
# times cancels, so it goes straight into `exp` with no cast and no ceremony.
# The requirement is on the dimension, not on the spelling of the type: the
# ratio is still a quantity, and a quantity whose dimensions have cancelled is
# exactly what a dimensionless argument is.
#
# A quantity that has NOT cancelled is refused, which is the check earning its
# keep. Passing `elapsed` itself gives
#
#     error: argument to 'exp' must be dimensionless; quantity [quantity[second]]
#     is not allowed
#
# and that is the mistake worth catching - an exponent with a unit attached
# means the formula lost its time constant somewhere.
#
# THE SETTINGS. R, C and the supply are read at run time from a text file
# named as the first argument, and given their units where they are read -
# `settings[0] in kilohm` - so one build serves every circuit:
#
#     row 0   R, kilohm
#     row 1   C, microfarad
#     row 2   V0, volt
#
# The samples are taken at fixed fractions of tau rather than fixed seconds, so
# every run's table reads 0, 0.5, ... 5 time constants whatever R and C are.
#
# THE CONFIG SET. `configs/` holds one settings file per circuit worth seeing,
# each explaining itself in `#` lines that `loadtxt` skips.
# `tests/examples/check_examples.py` runs the built executable once per config,
# from this directory, as
#
#     main.exe configs/<name>.txt results/<name>.solution.txt results/<name>
#
# and keeps what it printed and wrote under `results/`. `config_001_baseline`
# holds the defaults, so its console is the `# Output:` block below apart from
# the settings line and the `Files` section. The solution file samples the
# charge every tau/10: t, V, the current, and the fraction charged.
#
# THE FIGURES, named from the prefix in the third argument:
# `<prefix>.charging.svg` is V(t) - the table's samples as markers against the
# exact curve, dashed, with the time constants marked - and `<prefix>.gap.svg`
# is what is left to charge, (V0 - V) / V0, on a decade axis, where an
# exponential is a straight line falling one factor of e per time constant.

import physics.units.si_units;
import io.text.format;
import io.plot.listplot;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

# The library has no milliampere, so the program declares one. `milli` comes
# from the SI prefixes the unit library imports, and a declared unit is an
# ordinary unit from here on: `.mag[milliampere]` reads a current in it.
unit milliampere = milli * ampere;

# One row of the "derived" table.
def derived_row(expression: string, base: string, meaning: string) -> void:
    print("  " + fmt_left(expression, 17) + fmt_left(base, 15) + meaning);
::

# The run-time settings: the compiled-in defaults, replaced by a settings file
# when one is named.
var settings: vector[float, 3] = [10., 100., 5.];
var loaded: bool = false;
if argc() >= 1:
    let r := loadtxt(argv(1), ref settings);
    loaded = r == io_success;
::

print("Example 06 - charging a capacitor through a resistor");
print(fmt_repeat("=", 72));
print("");

print("The circuit");
print("  V(t) = V0 (1 - exp(-t / (R C))),   I(t) = (V0 - V(t)) / R");
print("");

using SI:
    let load:   resistance  = settings[0] in kilohm;
    let store:  capacitance = settings[1] in microfarad;
    let supply: voltage     = settings[2] in volt;

    print("Run settings");
    if loaded:
        print("  read from   " + argv(1));
    else:
        if argc() >= 1:
            print("  could not read " + argv(1) + " - using the defaults");
        else:
            print("  no settings file - using the compiled-in defaults");
        ::
    ::
    print("  R    " + fmt_fixed(load.mag[kilohm], 3) + " kilohm");
    print("  C    " + fmt_fixed(store.mag[microfarad], 3) + " microfarad");
    print("  V0   " + fmt_fixed(supply.mag[volt], 3) + " volt");
    print("");

    # ohm * farad reduces to second. The annotation is what checks it.
    let tau: time = load * store;

    # The same reductions with nothing annotated: `.baseunit` is the
    # compiler's own answer for each.
    let product := load * store;
    let sample: time = 0.5 in second;
    let ratio := sample / tau;
    let start := supply / load;
    let full := store * supply;
    print("What the compiler derived  (.baseunit, nothing annotated)");
    derived_row(@text(load * store), product.baseunit,
                "the time constant tau");
    derived_row(@text(sample / tau), ratio.baseunit,
                "a time over a time: exp accepts it");
    derived_row(@text(supply / load), start.baseunit,
                "the current at t = 0");
    derived_row(@text(store * supply), full.baseunit,
                "the charge when full: a coulomb");
    print("  tau = " + fmt_fixed(tau.mag[second], 4) + " second");
    print("");

    print("Charging, sampled every half time constant");
    print("  " + fmt_right("t/tau", 6) + fmt_right("t (s)", 10)
          + fmt_right("V (volt)", 11) + fmt_right("I (mA)", 10)
          + fmt_right("charged", 10));
    print("  " + fmt_repeat("-", 47));
    let samples: int = 11;
    var ts: vector[float, samples];
    var vs: vector[float, samples];
    var gaps: vector[float, samples];
    for step in range(samples):
        let elapsed: time = tau * (0.5 * float(step));

        # `elapsed / tau` is a second over a second: dimensionless, and
        # therefore a legal argument as it stands.
        let decay: float = exp(-(elapsed / tau));
        let across: voltage = supply * (1.0 - decay);
        let flowing: current = (supply - across) / load;
        ts[step] = elapsed.mag[second];
        vs[step] = across.mag[volt];
        gaps[step] = decay;

        print("  " + fmt_right(fmt_fixed(0.5 * float(step), 1), 6)
              + fmt_right(fmt_fixed(elapsed.mag[second], 3), 10)
              + fmt_right(fmt_fixed(across.mag[volt], 5), 11)
              + fmt_right(fmt_fixed(flowing.mag[milliampere], 5), 10)
              + fmt_right(fmt_fixed(100.0 * (1.0 - decay), 2) + "%", 10));
    ::
    print("  at 1 tau 63.21% = 1 - 1/e; at 3 tau 95.02%; at 5 tau 99.33%");
    print("");

    # The charge stored at the end, which needs the capacitance back again:
    # Q = C * V, a farad times a volt, and the compiler makes that a coulomb.
    let settled: voltage = supply * (1.0 - exp(-5.0));
    let stored: charge = store * settled;
    print("After 5 tau");
    print("  V = " + fmt_fixed(settled.mag[volt], 5) + " volt,   Q = C V = "
          + fmt_fixed(stored.mag[millicoulomb], 5) + " millicoulomb");

    # THE SOLUTION FILE: every tau/10 over five time constants.
    let rows: int = 51;
    if argc() >= 2:
        var table: matrix[float, rows, 4];
        for k in range(rows):
            let elapsed: time = tau * (0.1 * float(k));
            let decay: float = exp(-(elapsed / tau));
            let across: voltage = supply * (1.0 - decay);
            let flowing: current = (supply - across) / load;
            table[k, 0] = elapsed.basemag;
            table[k, 1] = across.basemag;
            table[k, 2] = flowing.basemag;
            table[k, 3] = 1.0 - decay;
        ::
        let written := savetxt(argv(2), table, "whitespace", 12);
        print("");
        print("Files");
        if written == io_success:
            print("  " + fmt_left(argv(2), 54) + "t, V, I, charged");
        else:
            print("  could not write " + argv(2));
        ::
    ::

    # THE FIGURES. The markers are the table's samples, computed in quantity
    # arithmetic; the dashed curve is the closed form in bare floats on 200
    # points. They agree, which is the point: the units cost nothing.
    if argc() >= 3:
        let stem: string = argv(3);
        let t_tau: float = tau.mag[second];
        let v0: float = supply.mag[volt];
        let fine: int = 200;
        var fx: vector[float, fine];
        var fy: vector[float, fine];
        var fg: vector[float, fine];
        for i in range(fine):
            fx[i] = 5.25 * t_tau * float(i) / float(fine - 1);
            fg[i] = exp(-fx[i] / t_tau);
            fy[i] = v0 * (1. - fg[i]);
        ::
        var p: plot = plot_new(plot_options(
            width = 720., height = 440.,
            title = "V(t) = V0 (1 - exp(-t / RC)),   tau = RC = "
                    + fmt_fixed(t_tau, 3) + " s",
            xlabel = "time t  (second)", ylabel = "V  (volt)",
            xmin = 0., xmax = 5.25 * t_tau, ymin = 0., ymax = 1.5 * v0,
            copyright = figure_copyright, licence = figure_licence));
        var hx: vector[float, 2] = [0., 5.25 * t_tau];
        var hy: vector[float, 2] = [v0, v0];
        plot_add(ref p, hx, hy,
                 curve_style(colour = "#999999", width = 1., dash = "3,3"),
                 "supply V0");
        for j in range(5):
            let at_tau: float = float(j + 1) * t_tau;
            var gx: vector[float, 2] = [at_tau, at_tau];
            var gy: vector[float, 2] = [0., 1.5 * v0];
            plot_add(ref p, gx, gy,
                     curve_style(colour = "#bbbbbb", width = 1.,
                                 dash = "1,3"), "");
            plot_epilog_text(ref p, at_tau, 1.07 * v0,
                             str(j + 1) + " tau", "#555555", 11.);
        ::
        plot_add(ref p, ts, vs,
                 curve_style(colour = "#3b6ea5", width = 1.5, marker = 4.),
                 "sampled, quantity arithmetic");
        plot_add(ref p, fx, fy,
                 curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
                 "exact, V0 (1 - e^(-t/tau))");
        plot_epilog_point(ref p, t_tau, v0 * (1. - exp(-1.)), 6., "#c0392b");
        plot_epilog_text(ref p, 1.55 * t_tau, 0.56 * v0,
                         "63.2% at t = tau", "#222222", 12.);
        let s1: canvas_status = plot_write_svg(p, stem + ".charging.svg");

        var xs: vector[float, samples];
        var fr: vector[float, fine];
        for k in range(samples):
            xs[k] = ts[k] / t_tau;
        ::
        for i in range(fine):
            fr[i] = fx[i] / t_tau;
        ::
        var q: plot = plot_new(plot_options(
            width = 720., height = 340.,
            title = "left to charge:  (V0 - V) / V0 = exp(-t / tau)",
            xlabel = "t / tau", ylabel = "(V0 - V) / V0", logy = true,
            xmin = 0., xmax = 5.25, ymin = 1.e-3, ymax = 2.,
            copyright = figure_copyright, licence = figure_licence));
        plot_add(ref q, xs, gaps,
                 curve_style(colour = "#3b6ea5", width = 1.5, marker = 4.),
                 "sampled");
        plot_add(ref q, fr, fg,
                 curve_style(colour = "#c0392b", width = 1.5, dash = "7,4"),
                 "exact: one factor of e per tau");
        let s2: canvas_status = plot_write_svg(q, stem + ".gap.svg");

        if plot_ok(s1) and plot_ok(s2):
            print("  " + fmt_left(stem + ".charging.svg", 54)
                  + "V(t), sampled and exact");
            print("  " + fmt_left(stem + ".gap.svg", 54)
                  + "what is left, log axis");
        else:
            print("  could not write the figures under " + stem);
        ::
    ::
::

# Output:
#
#   Example 06 - charging a capacitor through a resistor
#   ========================================================================
#
#   The circuit
#     V(t) = V0 (1 - exp(-t / (R C))),   I(t) = (V0 - V(t)) / R
#
#   Run settings
#     no settings file - using the compiled-in defaults
#     R    10.000 kilohm
#     C    100.000 microfarad
#     V0   5.000 volt
#
#   What the compiler derived  (.baseunit, nothing annotated)
#     load * store     second         the time constant tau
#     sample / tau     dimensionless  a time over a time: exp accepts it
#     supply / load    ampere         the current at t = 0
#     store * supply   ampere second  the charge when full: a coulomb
#     tau = 1.0000 second
#
#   Charging, sampled every half time constant
#      t/tau     t (s)   V (volt)    I (mA)   charged
#     -----------------------------------------------
#        0.0     0.000    0.00000   0.50000     0.00%
#        0.5     0.500    1.96735   0.30327    39.35%
#        1.0     1.000    3.16060   0.18394    63.21%
#        1.5     1.500    3.88435   0.11157    77.69%
#        2.0     2.000    4.32332   0.06767    86.47%
#        2.5     2.500    4.58958   0.04104    91.79%
#        3.0     3.000    4.75106   0.02489    95.02%
#        3.5     3.500    4.84901   0.01510    96.98%
#        4.0     4.000    4.90842   0.00916    98.17%
#        4.5     4.500    4.94446   0.00555    98.89%
#        5.0     5.000    4.96631   0.00337    99.33%
#     at 1 tau 63.21% = 1 - 1/e; at 3 tau 95.02%; at 5 tau 99.33%
#
#   After 5 tau
#     V = 4.96631 volt,   Q = C V = 0.49663 millicoulomb
#
# 10 kilohm times 100 microfarad is 1 second exactly, so the t/tau column and
# the seconds column read the same. After one time constant the capacitor is at
# 1 - 1/e = 63.2% of the supply, after three at 95.0%, and after five at 99.3% -
# the numbers a reader will recognise without checking. The current falls by
# the same factor as the voltage gap, from V0 / R = 0.5 mA, because it is the
# gap divided by R. 100 uF at 4.966 V holds 497 microcoulomb.
#
# The four derived rows are the dimension algebra of the circuit, done by the
# compiler: an ohm times a farad is a second, a time over a time has no
# dimension left, a volt over an ohm is an ampere, and a farad times a volt is
# an ampere second - which is what a coulomb is.
#
# THE CONFIGS. `config_002_small_capacitor` swaps in 22 uF, so tau is 0.22 s and
# every time in the table shrinks by that factor while the voltage and charged
# columns do not move: they depend on t/tau alone. `config_003_slow_12v` is
# 47 kilohm and 100 uF on a 12 V supply - tau = 4.7 s, the voltages scale by
# 12/5, and the starting current is 12 V / 47 kilohm = 0.255 mA.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds R in kilohm, C in microfarad and the supply in volt. The
second argument names the table to write - time, voltage, current and fraction
charged every tenth of a time constant - and the third the prefix the figures
are named from. With no arguments the program uses its compiled-in defaults and
writes no files. The baseline run, 10 kilohm and 100 microfarad on 5 V, prints:

```text
Example 06 - charging a capacitor through a resistor
========================================================================

The circuit
  V(t) = V0 (1 - exp(-t / (R C))),   I(t) = (V0 - V(t)) / R

Run settings
  read from   configs/config_001_baseline.txt
  R    10.000 kilohm
  C    100.000 microfarad
  V0   5.000 volt

What the compiler derived  (.baseunit, nothing annotated)
  load * store     second         the time constant tau
  sample / tau     dimensionless  a time over a time: exp accepts it
  supply / load    ampere         the current at t = 0
  store * supply   ampere second  the charge when full: a coulomb
  tau = 1.0000 second

Charging, sampled every half time constant
   t/tau     t (s)   V (volt)    I (mA)   charged
  -----------------------------------------------
     0.0     0.000    0.00000   0.50000     0.00%
     0.5     0.500    1.96735   0.30327    39.35%
     1.0     1.000    3.16060   0.18394    63.21%
     1.5     1.500    3.88435   0.11157    77.69%
     2.0     2.000    4.32332   0.06767    86.47%
     2.5     2.500    4.58958   0.04104    91.79%
     3.0     3.000    4.75106   0.02489    95.02%
     3.5     3.500    4.84901   0.01510    96.98%
     4.0     4.000    4.90842   0.00916    98.17%
     4.5     4.500    4.94446   0.00555    98.89%
     5.0     5.000    4.96631   0.00337    99.33%
  at 1 tau 63.21% = 1 - 1/e; at 3 tau 95.02%; at 5 tau 99.33%

After 5 tau
  V = 4.96631 volt,   Q = C V = 0.49663 millicoulomb

Files
  results/config_001_baseline.solution.txt              t, V, I, charged
  results/config_001_baseline.charging.svg              V(t), sampled and exact
  results/config_001_baseline.gap.svg                   what is left, log axis
```

10 kilohm times 100 microfarad is exactly 1 second, so the `t/tau` and seconds
columns read the same. After one time constant the capacitor is at
1 - 1/e = 63.2% of the supply, after three at 95.0%, after five at 99.3%. The
current falls by the same factor as the voltage gap, from V0 / R = 0.5 mA,
because it is that gap divided by R.

## Results

![V(t) for the baseline circuit: the table's samples, computed in quantity arithmetic, as markers against the exact curve in plain floating point, dashed, with the time constants marked.](../../../../../examples/buchar/physics/06_rc_circuit/results/config_001_baseline.charging.svg)

*Figure 1.* V(t) for the baseline circuit: the table's samples, computed in quantity arithmetic, as markers against the exact curve in plain floating point, dashed, with the time constants marked.

![What is left to charge, (V0 - V) / V0, on a decade axis: a straight line falling one factor of e per time constant.](../../../../../examples/buchar/physics/06_rc_circuit/results/config_001_baseline.gap.svg)

*Figure 2.* What is left to charge, (V0 - V) / V0, on a decade axis: a straight line falling one factor of e per time constant.

## Two more circuits

A 22 microfarad capacitor makes the time constant 0.22 s. Every time in the
table shrinks by that factor and nothing else moves: the voltage and percentage
columns depend on `t/tau` alone, which is why the samples are taken at fractions
of it.

47 kilohm and 100 microfarad on a 12 V supply give a time constant of 4.7 s. The
voltages scale by 12/5 and the starting current is 12 V / 47 kilohm = 0.255 mA,
while the fraction charged after each time constant is the same as in every
other run:

![V(t) for 47 kilohm and 100 microfarad on 12 V: tau = 4.7 s.](../../../../../examples/buchar/physics/06_rc_circuit/results/config_003_slow_12v.charging.svg)

*Figure 3.* V(t) for 47 kilohm and 100 microfarad on 12 V: tau = 4.7 s.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
