<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Newton's method with the derivative taken by the compiler

Newton's method needs a function and its derivative, and when the caller writes
both, nothing checks that the second is the derivative of the first -
[Newton's method, one solver for two equations](../math/01_newton_raphson.md)
is such a program. Here the caller writes only the function, and `@d` writes the
derivative. The solver is unchanged. A derivative computed
from the function immediately above it cannot disagree with it - and the program
measures what a hand-typed derivative with one wrong digit would have cost.

## What it demonstrates

- `@d[x](f)` replacing a hand-written derivative, and `@d[x:2]` predicting the
  rate of convergence before the iteration runs.
- An `expr` wrapped in a one-line `def`, so it can be passed as a
  `def(float) -> float` value. `expr` is not a type and a symbolic name cannot be
  passed as a value; the wrapper can. It costs nothing at run time, because an
  `expr` is expanded at its call site.
- A derivative of a factored form, `(x^2 + 1)(x - 3)(x + 2)`, that nobody
  expanded by hand, and `@expand` to check it.
- What a wrong derivative costs, measured.

## Why every equation here is a polynomial

A symbolic formal cannot be handed to a function call at run time, so an `expr`
whose body applies a function such as `cos` to its formal cannot be called from
the solver. `cos(x) - x` differentiates correctly to `-sin(x) - 1`, and the
program prints that, but neither can run. A polynomial has no such call in it,
which is why the three equations solved here are polynomials.
[A derivative taken by the compiler](01_differentiate.md) takes the other route,
folding such a derivative to constants with `@init`.

## The numbers to check

```text
x^3 - 2x - 5              2.0945514815423265, Newton's own example
x^2 - x - 1               1.618033988749895, the golden ratio
(x^2 + 1)(x - 3)(x + 2)   3 exactly
```

With the exact derivative the error is squared each step, `e_k+1 ~ C e_k^2`
with `C = f''(r) / 2 f'(r)` = 0.5630 for the cubic, `f''` being `@d[x:2]` of the
same `expr`. With the derivative mistyped as `g'(x) = 3x^2 - 3` - one digit
changed - the error shrinks by a constant factor `|1 - f'(r)/g'(r)|` = 0.0984 per
step.

## The program

```buchar
# `math/01_newton_raphson` with the derivative taken away from the caller: you
# write the function, and `@d` writes f'. The solver is unchanged.
#
# Demonstrates: `@d` replacing a hand-written derivative, `@d[x:2]` predicting
# the rate of convergence, an `expr` reached from a `def` so it can still be
# passed as a `def(float) -> float` value, and what a wrong derivative actually
# costs - measured, not asserted.
#
#     x_next = x - f(x) / f'(x)
#
# WHAT THIS FIXES. `math/01` says of itself: "It does not check that the
# derivative supplied is the derivative of the function supplied; nothing can,
# short of the symbolic machinery `examples/buchar/symbolic/` uses." This is
# that machinery. There is no second function to get wrong, because `df_cubic`
# below is not written down - it is `@d[x](f_cubic)`, computed by the compiler
# from the function immediately above it, and it cannot disagree with it.
#
# HOW AN `expr` BECOMES A FUNCTION VALUE. `newton` takes two `float_fn`s, and
# `expr` is not a type - `let g: expr = ...` is an error, and a symbolic name
# cannot be passed as a value. So each `expr` gets a one-line `def` wrapper,
# and the wrapper is what is passed. The wrapper costs nothing at run time: an
# `expr` is expanded into its call site, so `df_cubic(x)` compiles to the
# polynomial, not to a call into a symbolic library.
#
# THE ONE RESTRICTION, AND WHY EVERY EQUATION HERE IS A POLYNOMIAL. A symbolic
# formal cannot be handed to a call, so an `expr` whose body applies a function
# to its formal cannot be evaluated at run time. `math/01`'s second equation is
# cos(x) = x, and `expr(x) = cos(x) - x` differentiates correctly to
# `-sin(x) - 1` - printed below - but neither it nor its derivative can be
# called from the solver. A polynomial has no such call in it, which is why the
# three equations solved here are polynomials and the transcendental one is
# shown symbolically and left there. `01_differentiate` takes the other route,
# folding such a derivative to a constant at compile time with `@init`.
#
# THE NUMBERS TO CHECK.
#
#     x^3 - 2x - 5              2.0945514815423265, Newton's own example
#     x^2 - x - 1               1.618033988749895, the golden ratio
#     (x^2 + 1)(x - 3)(x + 2)   3 exactly - the factored form is the input,
#                               and nobody expanded it to differentiate it
#
# and two rates, both predicted before the iteration runs. With the exact
# derivative the error is squared each step, e_k+1 ~ C e_k^2 with
# C = f''(r) / 2 f'(r) = 0.5630 for the cubic - f'' being `@d[x:2]` of the same
# `expr`. With the derivative mistyped as g', the error shrinks by a constant
# factor |1 - f'(r)/g'(r)| = 0.0984 per step. The step table measures both.
#
# THE FIGURES. Given a prefix (`main.exe results/main`), the program draws
# `<prefix>.convergence.svg` - the error of each iterate against the step on a
# decade axis, derived against mistyped - and `<prefix>.rate.svg`, the speed of
# convergence as the error after a step against the error before it, on decade
# axes. There a quadratic method lies along a slope-2 line and a linear one
# along a slope-1 line; both lines are drawn with the constants predicted above
# rather than fitted. Without an argument it prints and draws nothing.

import io.plot.listplot;
import io.text.format;

# The terms every figure this program writes states. An example's results
# are CC-BY-4.0 (see COPYRIGHT), and `plot_options` carries the two SPDX
# tags into each file it writes.
let figure_copyright: string = "2025-2026 Pavel Mokry";
let figure_licence: string = "CC-BY-4.0";

type float_fn = def(float) -> float;

# Three functions, each written the way it is most readable. Not one derivative
# is written anywhere in this file.
expr f_cubic(x)    = x^3. - 2. * x - 5.;
expr f_golden(x)   = x^2. - x - 1.;
expr f_factored(x) = (x^2. + 1.) * (x - 3.) * (x + 2.);

expr df_cubic(x)    = @d[x](f_cubic);
expr df_golden(x)   = @d[x](f_golden);
expr df_factored(x) = @d[x](f_factored);
expr d2f_cubic(x)   = @d[x:2](f_cubic);

def cubic(x: float) -> float:
    return f_cubic(x);
::
def cubic_derivative(x: float) -> float:
    return df_cubic(x);
::
def golden(x: float) -> float:
    return f_golden(x);
::
def golden_derivative(x: float) -> float:
    return df_golden(x);
::
def factored(x: float) -> float:
    return f_factored(x);
::
def factored_derivative(x: float) -> float:
    return df_factored(x);
::

# The derivative of the cubic with one digit changed, which is the mistake
# `math/01` warns about and this file can finally show the cost of. `@d` cannot
# produce this; a person writing the same line by hand can.
def cubic_derivative_typo(x: float) -> float:
    return 3.0 * x^2 - 3.0;
::

# Unchanged from `math/01`: the solver does not know or care where its
# derivative came from.
def newton(fn: float_fn, derivative: float_fn, start: float,
           tolerance: float, step_limit: int) -> tuple[float, int]:
    var x: float = start;
    var steps: int = 0;

    while steps < step_limit:
        let slope: float = derivative(x);
        if slope == 0.0:
            return x, steps;
        ::

        let moved: float = x - fn(x) / slope;
        steps = steps + 1;
        if abs(moved - x) < tolerance:
            return moved, steps;
        ::
        x = moved;
    ::

    return x, steps;
::

# One line of the "derived" block: which function, then the text the compiler
# rendered with `@text` while compiling.
def derived(name: string, value: string) -> void:
    print("  " + fmt_left(name, 5) + value);
::

print("Example 07 - Newton's method with the derivative taken by the compiler");
print(fmt_repeat("=", 72));
print("");

print("The problem");
print("  solve f(x) = 0 by  x_next = x - f(x) / f'(x),  with f' left to @d");
print("");

print("What the compiler derived  (f is written, f' = @d[x](f))");
derived("f  =", @text(f_cubic(x)));
derived("f' =", @text(df_cubic(x)));
derived("f  =", @text(f_golden(x)));
derived("f' =", @text(df_golden(x)));
derived("f  =", @text(f_factored(x)));
derived("f' =", @text(df_factored(x)));
derived("", "expanded: " + @text(@expand(df_factored(x))));
# The transcendental case, which differentiates correctly and cannot be run.
expr f_cosine(x) = cos(x) - x;
derived("f  =", @text(f_cosine(x)));
derived("f' =", @text(@d[x](f_cosine))
        + "     derived, but f and f' cannot run: see below");
print("");

let cubic_root: float = 2.0945514815423265;
let golden_root: float = 1.618033988749895;

let (root_a, steps_a) := newton(cubic, cubic_derivative, 2.0, 1.e-14, 50);
let (root_b, steps_b) := newton(golden, golden_derivative, 1.0, 1.e-14, 50);
let (root_c, steps_c) := newton(factored, factored_derivative, 4.0, 1.e-14, 50);

print("Newton with the derived f', step tolerance 1e-14");
print("  " + fmt_left("equation", 20) + fmt_right("start", 6)
      + fmt_right("root", 21) + fmt_right("steps", 7)
      + fmt_right("f(root)", 11) + fmt_right("error", 10));
print("  " + fmt_repeat("-", 75));
print("  " + fmt_left("x^3 - 2x - 5", 20) + fmt_right("2.0", 6)
      + fmt_right(fmt_fixed(root_a, 15), 21) + fmt_right(str(steps_a), 7)
      + fmt_right(fmt_sci(cubic(root_a), 2), 11)
      + fmt_right(fmt_sci(root_a - cubic_root, 2), 10));
print("  " + fmt_left("x^2 - x - 1", 20) + fmt_right("1.0", 6)
      + fmt_right(fmt_fixed(root_b, 15), 21) + fmt_right(str(steps_b), 7)
      + fmt_right(fmt_sci(golden(root_b), 2), 11)
      + fmt_right(fmt_sci(root_b - golden_root, 2), 10));
print("  " + fmt_left("(x^2+1)(x-3)(x+2)", 20) + fmt_right("4.0", 6)
      + fmt_right(fmt_fixed(root_c, 15), 21) + fmt_right(str(steps_c), 7)
      + fmt_right(fmt_sci(factored(root_c), 2), 11)
      + fmt_right(fmt_sci(root_c - 3.0, 2), 10));
print("  errors against 2.0945514815423265, 1.618033988749895 and 3");
print("");

# What the typo costs. Both columns solve the same equation from the same
# starting point; only the derivative differs, and the derived one is the one
# that cannot be wrong. Each run keeps its iterates so the figures can use them.
let history: int = 16;
var exact_x: vector[float, history];
var typo_x: vector[float, history];
var exact_e: vector[float, history];
var typo_e: vector[float, history];
exact_x[0] = 2.0;
typo_x[0] = 2.0;
for k in range(history):
    if k > 0:
        exact_x[k] = exact_x[k - 1]
                     - cubic(exact_x[k - 1]) / cubic_derivative(exact_x[k - 1]);
        typo_x[k] = typo_x[k - 1]
                    - cubic(typo_x[k - 1])
                      / cubic_derivative_typo(typo_x[k - 1]);
    ::
    exact_e[k] = abs(exact_x[k] - cubic_root);
    typo_e[k] = abs(typo_x[k] - cubic_root);
::

# The two predicted constants. f'' is `@d[x:2]` of the same expr, evaluated at
# the root at run time because it is a polynomial.
let quadratic_c: float = d2f_cubic(cubic_root)
                         / (2. * cubic_derivative(cubic_root));
let linear_c: float = abs(1. - cubic_derivative(cubic_root)
                               / cubic_derivative_typo(cubic_root));

print("The same cubic from x = 2, two derivatives:  error e_k = |x_k - r|");
print("  " + fmt_right("k", 4) + fmt_right("derived by @d", 16)
      + fmt_right("e_k / e_k-1^2", 16) + fmt_right("one digit mistyped", 21)
      + fmt_right("e_k / e_k-1", 14));
print("  " + fmt_repeat("-", 71));
# The first nine steps; past them the mistyped run goes on at the same ratio
# until its error is a few units of rounding, where a ratio means nothing.
for k in range(1, 10):
    var quad: string = "";
    if (exact_e[k] > 0.) and (exact_e[k - 1] > 0.):
        quad = fmt_fixed(exact_e[k] / (exact_e[k - 1] * exact_e[k - 1]), 4);
    ::
    print("  " + fmt_right(str(k), 4)
          + fmt_right(fmt_sci(exact_e[k], 2), 16) + fmt_right(quad, 16)
          + fmt_right(fmt_sci(typo_e[k], 2), 21)
          + fmt_right(fmt_fixed(typo_e[k] / typo_e[k - 1], 4), 14));
::
print("  predicted:  f''(r) / 2 f'(r) = " + fmt_fixed(quadratic_c, 4)
      + ",   |1 - f'(r) / g'(r)| = " + fmt_fixed(linear_c, 4));

let (typo_root, typo_steps) := newton(cubic, cubic_derivative_typo, 2.0,
                                      1.e-14, 200);
print("  to the same tolerance: @d took " + str(steps_a)
      + " steps, the typo took " + str(typo_steps));
print("  both reach the root: " + str(abs(typo_root - cubic_root) < 1.e-13)
      + " - a wrong derivative costs steps, not the answer");
print("");

print("Why cos(x) = x is not solved here");
print("  a symbolic formal cannot be passed to `cos` at run time. `math/01`");
print("  solves it with a hand-written derivative; `01_differentiate` folds");
print("  such a derivative to constants with @init");

# THE FIGURES, named from the prefix in the first argument.
if argc() >= 1:
    let stem: string = argv(1);
    var ks: vector[float, history];
    for k in range(history):
        ks[k] = float(k);
    ::
    # The error decrease. An error of exactly 0 - the derived run lands on the
    # double nearest the root after four steps - has no place on a decade axis,
    # so its curve ends there. The dashed line is the predicted linear rate,
    # e_0 times 0.0984^k, for the mistyped run.
    var predicted: vector[float, history];
    for k in range(history):
        predicted[k] = typo_e[0] * linear_c ^ float(k);
    ::
    var p: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "Newton on x^3 - 2x - 5 from x = 2:  error per step",
        xlabel = "step k", ylabel = "|x_k - r|", logy = true,
        xmin = 0., xmax = 15., ymin = 1.e-17, ymax = 1.,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref p, ks, predicted,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "e_0 x 0.0984^k, the predicted linear rate");
    plot_add(ref p, ks, exact_e,
             curve_style(colour = "#3b6ea5", width = 1.5, marker = 4.),
             "f' derived by @d");
    plot_add(ref p, ks, typo_e,
             curve_style(colour = "#2e8b57", width = 1.5, marker = 4.),
             "f' with one digit mistyped");
    let s1: canvas_status = plot_write_svg(p, stem + ".convergence.svg");

    # THE SPEED OF CONVERGENCE, as a picture. Each point is one step, plotted
    # as the error after it against the error before it. An iteration of order
    # p puts its points on a line of slope p. The two guides are the predicted
    # asymptotes, C e^2 and c e, with the constants printed in the table.
    var before_d: list[float];
    var after_d: list[float];
    var before_t: list[float];
    var after_t: list[float];
    for k in range(history - 1):
        if (exact_e[k] > 0.) and (exact_e[k + 1] > 0.):
            before_d.append(exact_e[k]);
            after_d.append(exact_e[k + 1]);
        ::
        if (typo_e[k] > 0.) and (typo_e[k + 1] > 0.):
            before_t.append(typo_e[k]);
            after_t.append(typo_e[k + 1]);
        ::
    ::
    var bd: vector[float, before_d.len];
    var ad: vector[float, before_d.len];
    for j in range(before_d.len):
        bd[j] = before_d[j];
        ad[j] = after_d[j];
    ::
    var bt: vector[float, before_t.len];
    var at_: vector[float, before_t.len];
    for j in range(before_t.len):
        bt[j] = before_t[j];
        at_[j] = after_t[j];
    ::
    let lo: float = 1.e-16;
    let hi: float = 1.;
    var gx: vector[float, 2] = [lo, hi];
    var g2: vector[float, 2] = [quadratic_c * lo * lo, quadratic_c * hi * hi];
    var g1: vector[float, 2] = [linear_c * lo, linear_c * hi];
    var o: plot = plot_new(plot_options(
        width = 720., height = 440.,
        title = "speed of convergence:  e_k+1 against e_k",
        xlabel = "e_k", ylabel = "e_k+1", logx = true, logy = true,
        xmin = 1.e-16, xmax = 1., ymin = 1.e-18, ymax = 1.e5,
        copyright = figure_copyright, licence = figure_licence));
    plot_add(ref o, gx, g2,
             curve_style(colour = "#999999", width = 1., dash = "3,3"),
             "slope 2:  0.5630 e_k^2, predicted");
    plot_add(ref o, gx, g1,
             curve_style(colour = "#bbbbbb", width = 1., dash = "1,3"),
             "slope 1:  0.0984 e_k, predicted");
    plot_add(ref o, bd, ad,
             curve_style(colour = "#3b6ea5", width = 1.3, marker = 4.),
             "f' derived by @d");
    plot_add(ref o, bt, at_,
             curve_style(colour = "#2e8b57", width = 1.3, marker = 4.),
             "f' with one digit mistyped");
    let s2: canvas_status = plot_write_svg(o, stem + ".rate.svg");

    print("");
    print("Files");
    if plot_ok(s1) and plot_ok(s2):
        print("  " + fmt_left(stem + ".convergence.svg", 54)
              + "the error decrease");
        print("  " + fmt_left(stem + ".rate.svg", 54)
              + "the speed of convergence");
    else:
        print("  could not write the figures under " + stem);
    ::
::

# Output:
#
#   Example 07 - Newton's method with the derivative taken by the compiler
#   ========================================================================
#
#   The problem
#     solve f(x) = 0 by  x_next = x - f(x) / f'(x),  with f' left to @d
#
#   What the compiler derived  (f is written, f' = @d[x](f))
#     f  = x^3 - 2 * x - 5
#     f' = 3 * x^2 - 2
#     f  = x^2 - x - 1
#     f' = 2 * x - 1
#     f  = (x^2 + 1) * (x - 3) * (x + 2)
#     f' = (2 * (x - 3) * x + x^2 + 1) * (x + 2) + (x^2 + 1) * (x - 3)
#          expanded: -10 * x - 3 * x^2 + 4 * x^3 - 1
#     f  = cos(x) - x
#     f' = -sin(x) - 1     derived, but f and f' cannot run: see below
#
#   Newton with the derived f', step tolerance 1e-14
#     equation             start                 root  steps    f(root)     error
#     ---------------------------------------------------------------------------
#     x^3 - 2x - 5           2.0    2.094551481542327      5  -8.88e-16  0.00e+00
#     x^2 - x - 1            1.0    1.618033988749895      7   0.00e+00  0.00e+00
#     (x^2+1)(x-3)(x+2)      4.0    3.000000000000000      7   0.00e+00  0.00e+00
#     errors against 2.0945514815423265, 1.618033988749895 and 3
#
#   The same cubic from x = 2, two derivatives:  error e_k = |x_k - r|
#        k   derived by @d   e_k / e_k-1^2   one digit mistyped   e_k / e_k-1
#     -----------------------------------------------------------------------
#        1        5.45e-03          0.6095             1.66e-02        0.1751
#        2        1.66e-05          0.5605             1.43e-03        0.0863
#        3        1.56e-10          0.5630             1.42e-04        0.0995
#        4        0.00e+00                             1.40e-05        0.0983
#        5        0.00e+00                             1.38e-06        0.0984
#        6        0.00e+00                             1.35e-07        0.0984
#        7        0.00e+00                             1.33e-08        0.0984
#        8        0.00e+00                             1.31e-09        0.0984
#        9        0.00e+00                             1.29e-10        0.0984
#     predicted:  f''(r) / 2 f'(r) = 0.5630,   |1 - f'(r) / g'(r)| = 0.0984
#     to the same tolerance: @d took 5 steps, the typo took 15
#     both reach the root: true - a wrong derivative costs steps, not the answer
#
#   Why cos(x) = x is not solved here
#     a symbolic formal cannot be passed to `cos` at run time. `math/01`
#     solves it with a hand-written derivative; `01_differentiate` folds
#     such a derivative to constants with @init
#
# The third equation is the one to read twice. `(x^2+1)(x-3)(x+2)` was never
# expanded by hand, and its derivative came out in product-rule form -
# `(2(x-3)x + x^2 + 1)(x+2) + (x^2+1)(x-3)` - which is exactly what the chain of
# rules produces and exactly what nobody wants to write. `@expand` flattens it
# to `4x^3 - 3x^2 - 10x - 1` when a reader wants to check it. The root comes out
# as 3 with error 0, because 3 is a root of the factored form by inspection.
#
# All three errors are 0 against references carrying sixteen digits, so the
# derived derivatives are not merely plausible - they land the iteration on the
# exact double nearest each root.
#
# THE STEP TABLE IS THE ARGUMENT FOR THIS FILE. Both runs solve the same cubic
# from the same start; only the derivative differs, by one digit. The left
# column squares its error every step - 5.4e-3, 1.7e-5, 1.6e-10, then nothing
# left to correct - and e_k / e_k-1^2 settles on 0.5630, the constant
# f''(r) / 2 f'(r) that `@d[x:2]` predicted. That is quadratic convergence. The
# right column divides its error by about 10.2 every step, all the way down, and
# e_k / e_k-1 settles on 0.0984 - exactly
#
#     |1 - f'(r)/g'(r)| = |1 - 11.161/10.161| = 0.0984
#
# at the root, where g' is the mistyped derivative. That is LINEAR convergence.
# A wrong derivative does not make Newton's method fail; it quietly demotes it
# to a first-order method, and the answer is still right. That is what makes the
# mistake expensive to find by reading output - 5 steps against 15 to the same
# tolerance is a cost, not an error - and it is the entire reason for deriving
# f' rather than typing it. The rate figure shows the demotion as geometry: the
# derived steps climb the slope-2 line, the mistyped ones lie on the slope-1
# line, and both lines were drawn from the predicted constants before a single
# point was placed on them.
```

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures are named from; without it the program
prints its tables and draws nothing. It prints:

```text
Example 07 - Newton's method with the derivative taken by the compiler
========================================================================

The problem
  solve f(x) = 0 by  x_next = x - f(x) / f'(x),  with f' left to @d

What the compiler derived  (f is written, f' = @d[x](f))
  f  = x^3 - 2 * x - 5
  f' = 3 * x^2 - 2
  f  = x^2 - x - 1
  f' = 2 * x - 1
  f  = (x^2 + 1) * (x - 3) * (x + 2)
  f' = (2 * (x - 3) * x + x^2 + 1) * (x + 2) + (x^2 + 1) * (x - 3)
       expanded: -10 * x - 3 * x^2 + 4 * x^3 - 1
  f  = cos(x) - x
  f' = -sin(x) - 1     derived, but f and f' cannot run: see below

Newton with the derived f', step tolerance 1e-14
  equation             start                 root  steps    f(root)     error
  ---------------------------------------------------------------------------
  x^3 - 2x - 5           2.0    2.094551481542327      5  -8.88e-16  0.00e+00
  x^2 - x - 1            1.0    1.618033988749895      7   0.00e+00  0.00e+00
  (x^2+1)(x-3)(x+2)      4.0    3.000000000000000      7   0.00e+00  0.00e+00
  errors against 2.0945514815423265, 1.618033988749895 and 3

The same cubic from x = 2, two derivatives:  error e_k = |x_k - r|
     k   derived by @d   e_k / e_k-1^2   one digit mistyped   e_k / e_k-1
  -----------------------------------------------------------------------
     1        5.45e-03          0.6095             1.66e-02        0.1751
     2        1.66e-05          0.5605             1.43e-03        0.0863
     3        1.56e-10          0.5630             1.42e-04        0.0995
     4        0.00e+00                             1.40e-05        0.0983
     5        0.00e+00                             1.38e-06        0.0984
     6        0.00e+00                             1.35e-07        0.0984
     7        0.00e+00                             1.33e-08        0.0984
     8        0.00e+00                             1.31e-09        0.0984
     9        0.00e+00                             1.29e-10        0.0984
  predicted:  f''(r) / 2 f'(r) = 0.5630,   |1 - f'(r) / g'(r)| = 0.0984
  to the same tolerance: @d took 5 steps, the typo took 15
  both reach the root: true - a wrong derivative costs steps, not the answer

Why cos(x) = x is not solved here
  a symbolic formal cannot be passed to `cos` at run time. `math/01`
  solves it with a hand-written derivative; `01_differentiate` folds
  such a derivative to constants with @init

Files
  results/main.convergence.svg                          the error decrease
  results/main.rate.svg                                 the speed of convergence
```

The factored equation's derivative came out in product-rule form, exactly what
the chain of rules produces and exactly what nobody wants to write; `@expand`
flattens it to `4x^3 - 3x^2 - 10x - 1`. All three errors are 0 against sixteen-
digit references: the derived derivatives land the iteration on the double
nearest each root.

The step table is the argument for deriving `f'`. Both runs solve the same cubic
from the same start; only the derivative differs, by one digit. The left column
squares its error every step and `e_k / e_k-1^2` settles on 0.5630, the
constant `@d[x:2]` predicted: quadratic convergence. The right column divides its
error by about 10.2 every step, and `e_k / e_k-1` settles on 0.0984: linear
convergence. A wrong derivative does not make Newton's method fail. It quietly
demotes it to first order, the answer is still right, and 5 steps against 15 is a
cost rather than an error - which is what makes the mistake expensive to find by
reading output.

## Results

![The error of each iterate against the step on a decade axis, with the derived derivative and with the one-digit typo.](../../../../../examples/buchar/symbolic/07_newton_raphson_symbolic/results/main.convergence.svg)

*Figure 1.* The error of each iterate against the step on a decade axis, with the derived derivative and with the one-digit typo.

![The error after a step against the error before it on decade axes: the derived steps climb the slope-2 line, the mistyped ones lie on the slope-1 line, both lines drawn from the predicted constants.](../../../../../examples/buchar/symbolic/07_newton_raphson_symbolic/results/main.rate.svg)

*Figure 2.* The error after a step against the error before it on decade axes: the derived steps climb the slope-2 line, the mistyped ones lie on the slope-1 line, both lines drawn from the predicted constants.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
