<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/pde/10_fdm_evolution_film.md","example":"examples/buchar/pde/10_fdm_evolution_film"} -->
# A whole run in one page you can step through

The heat equation of [the parabolic example](05_fdm_parabolic_evolution.md) is
solved again, unchanged. What differs is what the program does with each time
level once it has it: it keeps every one and writes a single page that plays the
run, with a slider to step through it. The page needs no server and no network
and opens by double-click, which makes it the thing you can send to someone.

## What it demonstrates

- `io.plot.film`, with `film_plot` and `film_frame`.
- The frame budget: `film_options` caps both the frame count and the total point
  count, and `film_dropped` reports what did not fit.
- One self-contained page carrying a whole run.

## Why a film rather than a plot per step

Fifty steps would be fifty files, and the reader of a run wants to scrub through
it rather than open fifty windows. A film holds every frame's geometry in one
file. Its axes, grid, ticks and legend are drawn once for the whole film and
every frame is mapped through that one frame of reference, so a frame costs only
its own data - and axes that do not rescale every step keep the decay readable
instead of sliding about under the curve.

A page a browser cannot open is not a result, so the budget is not optional. A
solve that runs past either cap keeps what it had, counts the rest, and says so
on the page.

Every line, tick and curve in the page was drawn by `io.plot.listplot`. The
script in it only shows one group of frames at a time; it has no scales, ticks
or path builder of its own, so what opens is the geometry the program computed.

## The model and the program

<!-- example-source {"file":"config.bu"} -->

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the film is named from; without it the program writes
`heat.html` in the working directory. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

Crank-Nicolson on 61 points takes 50 steps of 0.004 to `t = 0.2`, with a worst
error against the manufactured solution of 1.7e-4. The film holds all 51 levels,
6,222 points, and dropped none: the page carries the whole run rather than as
much of it as fitted.

## Results

<!-- example-figure {"file":"results/main.heat.html","caption":"The heat equation as a film of all 51 time levels: press play, or drag the slider to a step."} -->

Watching the same computation while it is still running, in a browser that stays
put while only the drawing inside it changes, is
[the served example](11_fdm_evolution_served.md).

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
