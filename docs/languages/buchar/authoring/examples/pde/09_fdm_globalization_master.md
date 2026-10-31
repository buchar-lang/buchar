<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/09_fdm_globalization.md","example":"examples/buchar/pde/09_fdm_globalization"} -->
# Globalization: a checkerboard detector, continuation, and descent

The finite-difference library offers two strategies for a Newton iteration that
cannot be trusted, and a detector for the failure they are meant for. This
example exercises all three on a convection-dominated nonlinear model and gives
an honest account of what they were worth. The detector fires exactly as built.
Newton converges through what it detects anyway, and one strategy helps or harms
depending on a single settings row.

## What it demonstrates

- `report.oscillation`, the checkerboard detector.
- The continuation loop driven by `fdm_stabilizer` and `fdm_stabilize`, and
  `fdm_stabilized_converged`, which refuses to call a run converged until the
  stabilizing term is back to zero.
- `fm_steepest`, a single steepest-descent step standing in for a Newton step
  that is not trustworthy.
- `@select` choosing between four compiled models.
- Figures of the iterates, the convergence, the detector per step and the
  continuation coefficient, and a film of the iteration.

## What goes wrong, and why it is not a small step

The earlier Newton examples ask whether the iteration has stopped moving and
whether the equation is satisfied. Both are about the size of things. A
nonlinearity in `u'` can fail in a way neither sees: the difference operator for
`u'` is antisymmetric and so nearly blind to a sawtooth that alternates sign from
node to node, and Newton's step can come back carrying that mode with a perfectly
ordinary norm. Damping cannot help, because a shorter checkerboard is still one.

So the library reports a number about shape. `report.oscillation` is the
alternating sum of the step's own differences over their total variation: 0 on a
smooth step, exactly 1 on a pure checkerboard, and a pure ratio, so one threshold
means the same thing on every problem and at every refinement.

## The two strategies

Continuation adds a stabilizing term to the residual and drives its coefficient
`mu` back to zero. A `-mu u` term damps the grid mode and a `+mu u''` term
smooths it; both strengthen the matrix diagonal. `@d` differentiates the extra
term like any other, so the model writes it and the library only owns the
schedule: raise `mu` when a step goes checkerboard, lower it when the residual
falls, snap it to zero once it is small. At `mu > 0` the program is solving a
different equation, which is why convergence also requires `mu = 0`.

`fm_steepest` replaces the Newton step with one steepest-descent step on
`||J dx + R||^2`: downhill unconditionally, with the exact minimising length. It
cannot overshoot - and on a system conditioned like a `1/h^2` discretisation it
barely moves, so it is a safeguard rather than a method.

## The model and the program

`model_kind` in `config.bu` picks one of four models. The exponential family is
unbounded, so an overshooting step can overflow `exp(b u')` and leave a Jacobian
that is not a matrix of numbers; the rational family saturates, so the same
overshoot produces a bad iterate instead. The model shipped is the rational one
in `u'`. Changing it is a rebuild, because the compiler differentiates the
residual before there is a program.

<!-- example-source {"file":"config.bu"} -->

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds eleven rows: the grid points, the parameters `a` and
`b`, the damping, the iteration cap, the step threshold, the residual tolerance,
the stabilization (0 none, 1 the `-mu u` term, 2 the `+mu u''` term, 3 both), the
number of leading steepest-descent steps, the linear solver's tolerance, and the
amplitude of a sawtooth starting iterate. The second argument names the solution
table, the third the prefix the figures and film are named from. Plain Newton
with no strategy armed prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

Read the oscillation column. It climbs to 0.93 in the middle of the run - the
Newton step really is carrying most of the grid's highest mode - and the run
converges through it to 1.0e-10 regardless. A checkerboard step and a stalled
iteration are two different things. The mean relative step of 79.8 in the second
row is what an early step from a zero iterate does to a convection-dominated
model: it overshoots enormously, and the iteration walks back.

The linear solver's tolerance matters here. It is relative to a right-hand side
that, far from the answer, is in the thousands; asking 1e-10 of it then asks for
more reduction than the matrix's conditioning allows, and the solver reports an
iteration limit forever.

## Results

<!-- example-figure {"file":"results/config_001_baseline.oscillation.svg","caption":"The checkerboard detector for each Newton step of the baseline run, peaking at 0.93."} -->

<!-- example-figure {"file":"results/config_001_baseline.convergence.svg","caption":"The step, the residual and the error against the iteration on a decade axis."} -->

<!-- example-figure {"file":"results/config_001_baseline.film.html","caption":"The iteration as a film, one frame per iterate."} -->

## What the strategies were worth

| Run | Iterations | Worst oscillation | Final error |
| --- | --- | --- | --- |
| plain Newton from zero | 11 | 0.929 | 1.0e-10 |
| from a sawtooth of amplitude 2 | 11 | 1.000 | 1.0e-10 |
| fifty leading descent steps | 59 | 0.916 | 4.7e-11 |
| stabilized, from zero | 200, the cap | 0.704 | 1.0e-3 |
| stabilized, from the sawtooth | 13 | 1.000 | 2.0e-13 |

Started from the grid's own highest mode, the detector reads exactly 1 - a pure
checkerboard, the mode it was built to see - and Newton converges through it in
the same eleven steps.

<!-- example-figure {"file":"results/config_002_checkerboard_steps.oscillation.svg","caption":"From a sawtooth start the detector reaches exactly 1, and the run still converges in eleven steps."} -->

Fifty descent steps are each safe and each move the iterate by about a part in
ten thousand; they cost fifty iterations and leave Newton the same work.

The continuation term cuts both ways. Armed against a run that was already
working, it raises `mu` on a step whose residual did not fall and never earns it
back: from about step 11 every step oscillates near 0.63, above the threshold, so
`mu` is lowered one step and raised the next for two hundred iterations and never
snaps to zero.

<!-- example-figure {"file":"results/config_004_stabilized_unneeded.globalization.svg","caption":"The continuation coefficient mu in the stabilized run from zero: lowered and raised in alternation, never reaching zero."} -->

Armed where the steps really are checkerboards, the same term costs two extra
iterations and leaves an answer three orders of magnitude better, walking `mu`
back to zero on the way. One settings row separates those two runs, and which
side a problem falls on is not something the library can decide for its caller.

<!-- example-figure {"file":"results/config_005_stabilized_from_sawtooth.globalization.svg","caption":"The continuation coefficient from the sawtooth start: driven up while the steps are checkerboards, then back to exactly zero."} -->

These runs show that the mechanisms behave exactly as specified, and that this
model family does not need them. Where Newton did fail on the exponential models,
it failed arithmetically, by overflow - which no strategy that still evaluates
the model can rescue, and which damping controls.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
