<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/math/01_newton_raphson.md","example":"examples/buchar/math/01_newton_raphson"} -->
# Newton's method, one solver for two equations

Newton's method solves `f(x) = 0` by following tangents. This example writes the
solver once and hands it the function and its derivative as values, then uses it
on two unrelated equations: Newton's own cubic from *De analysi* (1669), and
`cos(x) = x`. The error column shows the method's defining property - near the
root, each error is about the square of the one before.

## What it demonstrates

- A function type, named once: `type float_fn = def(float) -> float;`.
- A `def` name used as a value: `newton(cubic, cubic_derivative, ...)` passes the
  two functions, not their results, and a function-typed `var` can be chosen at
  run time.
- A tuple return, and a `ref` list the solver records its iterates into.
- Quadratic convergence made visible: as a table of errors and measured orders,
  and as figures.

## The method

```text
x_next = x - f(x) / f'(x)

x^3 - 2x - 5 = 0    Newton started from 2 and reached 2.09455148
cos(x) = x          the Dottie number, 0.7390851332151607
```

With `e_k = |x_k - root|`, an iteration of order `p` has `e_k+1 ~ C e_k^p`, so
three consecutive errors measure `p`:

```text
p_k = log(e_k / e_k-1) / log(e_k-1 / e_k-2)
```

Newton's method with the exact derivative has `p = 2`. A derivative that is off
by a constant factor still converges, but with `p = 1`.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds the two starting points and a scale on the derivative,
1 meaning the exact derivative. The second argument names the iteration history
to write and the third the prefix the figures are named from. The baseline run
prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

Both equations converge in five steps. The cubic's errors run 9.5e-2, 5.4e-3,
1.7e-5, 1.6e-10, then nothing a double can still represent, and the order column
reads 2.

## Results

<!-- example-figure {"file":"results/config_001_baseline.convergence.svg","caption":"The error of both equations against the step, on a decade axis."} -->

<!-- example-figure {"file":"results/config_001_baseline.rate.svg","caption":"Each error against the one before, on decade axes: points along a slope-2 line are quadratic convergence."} -->

<!-- example-figure {"file":"results/config_001_baseline.tangents_cubic.svg","caption":"Newton's steps on x^3 - 2x - 5 = 0 from x = 2: each step runs down the tangent from (x_k, f(x_k)) to the axis."} -->

## When convergence is not quadratic

Quadratic convergence is a promise about the neighbourhood of the root, not about
the whole iteration. Started from 10, the cubic first creeps in - far away `x^3`
dominates, and Newton's method on `x^3` only divides `x` by 3/2 per step - and
turns quadratic only in its last few steps, ten in all. `cos(x) = x` started from
3 is thrown back and forth across the root before it closes in, in seven steps.

<!-- example-figure {"file":"results/config_002_far_start.convergence.svg","caption":"The error of both equations started far from their roots: a slow approach, then the quadratic plunge."} -->

The third settings file multiplies both derivatives by 1.5 - the kind of mistake
a hand-written derivative makes. The method still converges to the same roots,
but each step now leaves a third of the error behind, so the order column reads 1
and the solver needs 28 and 29 steps instead of five. Nothing but the error column
reveals the mistake.

<!-- example-figure {"file":"results/config_003_wrong_slope.rate.svg","caption":"Each error against the one before with a derivative wrong by a factor of 1.5: the points lie on a slope-1 line, linear convergence."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
