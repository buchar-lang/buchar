<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR examples

Each directory contains a complete `main.bu`. Read the opening comments first:
they state the question, the language mechanisms involved, and the expected
output.

Every example also keeps what it printed and what it drew under `results/`, so
it can be read without building anything:

- an example with a `configs/` directory runs once per settings file, and
  `results/<config>.console.txt`, `results/<config>.solution.txt` and
  `results/<config>.<figure>.svg` are that run's console, numbers and figures;
- every other example runs once as `main.exe results/main`, and leaves
  `results/main.console.txt` and `results/main.<figure>.svg`, plus any data file
  it demonstrates as `results/main.<name>.<ext>`.

Run with no arguments, an example prints the same console and draws nothing;
the trailing `# Output:` comment in `main.bu` is that console.

Everything under `results/` is licensed CC-BY-4.0, so a figure may be reused
with attribution. The programs and their configs are Apache-2.0 WITH
LLVM-exception, as COPYRIGHT states. Each SVG, HTML page and PDF carries the
two SPDX tags itself, because every example sets `copyright` and `licence` in
the `plot_options` it draws with.

## Basic programs

- `01_hello` - the smallest program and `print`.
- `02_read_and_answer` - typed input, conversions, and conditionals.
- `03_machin_pi` - loops, tuple results, and numerical error.
- `04_records_and_enums` - records, defaults, enums, and naming.
- `05_collections_tour` - arrays, dynamic arrays, lists, sets, and associations.
- `06_match_and_variants` - value/type matching over a variant.
- `07_functions_and_refs` - function values, mutation, and `ref`.
- `08_modules` - a program importing its neighboring module.

The figures stay inside what each program teaches: the error of both pi
series against the number of terms, with one run per required accuracy in
`03`; records drawn as bars by their enum; a filter and a resize drawn
element by element; the arms of a `match` over a day of codes; the functions
passed as values; and the module's mean and spread over its readings.

## Physics

- `01_units_tour` - quantities, unit metadata, and derived dimensions.
- `02_dimension_safety` - inferred dimensions of symbolic expressions.
- `03_si_to_cgs` - conversion rules, `show`, and `rebase`.
- `04_projectile` - a dimensioned function and an angle as a scalar.
- `05_orbital_period` - a fractional power in an `expr`, dimensional checking,
  and the law's exponents derived with `@d`.
- `06_rc_circuit` - a dimensionless exponential in a sampled model.
- `07_blackbody` - a fourth-power physical law.
- `08_beam_deflection` - several dimensions in one engineering formula.
- `09_mars_climate_orbiter` - two modules in two unit systems, `rebase` at
  the file between them, and the arrival differentiated with `@d`.

Each console opens with what the type checker derived - the dimension a
product reduced to, such as ohm times farad to second - before the numbers.
`04`, `06` and `08` run once per config: launch speed and gravity, the circuit
values, the load and section. The figures are the trajectories and the range
against the angle, Kepler's third law on decade axes, the charging curve
against its closed form, the blackbody spectra with Wien's peak, and the bent
beam. `09` reproduces the 1999 loss of Mars Climate Orbiter from a file of
impulses written in pound-force seconds and read as newton seconds, and draws
the arrival altitude day by day and the two approaches past Mars.

## Mathematics

- `01_newton_raphson` - a reusable root finder taking function values.
- `02_quadrature_compare` - measured order of three integration rules.
- `03_dense_solve` - Cholesky factorization and residual checking.
- `04_sparse_laplacian_cg` - sparse assembly and iterative solution.
- `05_direct_factor_reuse` - one analysis, repeated factors and solves.

These are about accuracy and its rate. The figures are the error decrease
and the speed of convergence of Newton's method, with a wrong derivative made
measurable in one config; the error of each quadrature rule against the work
spent, with slope guides; the solution, error and residual of a dense solve at
three sizes; the CG residual history and step count against the grid; and a
film of the time steps a reused factorisation drives.

## Symbolic computation

- `01_differentiate` - differentiation and simplification.
- `02_taylor_series` - finite series generation.
- `03_legendre_recurrence` - recursive expression generation.
- `04_solve_and_substitute` - supported solving followed by substitution.
- `05_integrate` - supported antiderivatives.
- `06_compile_time_table` - a generated runtime table.
- `07_newton_raphson_symbolic` - derivative generation for a runtime solver.
- `08_quadrature_compare_symbolic` - generated quadrature formulas.
- `09_resistor_networks` - circuit equations solved as linear systems.

Each console prints what the compiler derived, as `@text` rendered it, and
then checks it at run time: a derivative against finite differences, Taylor
polynomials against the function, the Legendre Gram matrix as exact
fractions, roots substituted back, antiderivatives against a trapezoid sum,
quadrature errors against their derived prediction, and circuit currents
against nodal analysis. `07` draws quadratic and linear convergence side by
side.

## Data

- `01_text_table` - save and load a numeric table.
- `02_binary_roundtrip` - typed binary serialization.
- `03_record_stream` - repeated typed records.
- `04_text_rows` - row-oriented text streaming.
- `05_plot_a_solution` - plotting computed data as SVG, as PDF, and as a page.

Each console shows the round trip - what was written, what was read back and
the difference - and the files themselves are kept under `results/`: the text
tables and the binary `.bud` files, beside figures of the data, of the digits a
text file needs, and of the size of a binary file against a text one.

## Partial differential equations

- `01_fdm_linear_static_solver` - a generated linear finite-difference model.
- `02_fdm_nonlinear_static_solver` - Newton iteration with a generated Jacobian.
- `03_fdm_coupled_fields` - two coupled fields.
- `04_fdm_internal_interface` - one-sided internal conditions and regional fields.
- `05_fdm_parabolic_evolution` - time stepping: the heat equation by Rothe's method.
- `06_fdm_wave_energy` - the wave equation by Newmark, watched by its own energy.
- `07_fdm_nonlinear_wave` - a nonlinear wave: Newton inside the time loop.
- `08_fdm_absorbing_layers` - a driven pulse crossing a layer and leaving through open ends.
- `09_fdm_globalization` - the checkerboard detector, the continuation loop and a steepest-descent step.
- `10_fdm_evolution_film` - every time level of a run in one page you can step through.
- `12_fve_layered_contact` - finite volume elements: heat across the contact of two solids, on a graded mesh with a controlled time step.
- `13_fve_two_temperature` - two coupled heat equations, one confined to a metal film, after a laser pulse.

The first four are steady problems, the next four step through time, and the
last one is about how a Newton iteration behaves rather than about a new
equation. Each of the second group is the one before it with one thing added, so
they are best read in order. 12 and 13 use `pde.fve` instead, the
finite-volume-element solver for diffusion in layered materials.

The PDE examples include configuration and result files beside the program.
Run them from their own directory so relative paths name those files. Each of
01-09 prints its equation and what the compiler derived from it - the partial
derivatives that build the matrix and the stencil weights, as exact fractions -
and every config leaves its figures under `results/`: the solution against the
exact one as SVG, and for an iteration or a time evolution an HTML film to step
through, with the convergence of every Newton iteration drawn beside it.
