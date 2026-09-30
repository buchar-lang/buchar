<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR examples

Each directory contains a complete `main.bu`. Read the opening comments first:
they state the question, the language mechanisms involved, and the expected
output.

## Basic programs

- `01_hello` - the smallest program and `print`.
- `02_read_and_answer` - typed input, conversions, and conditionals.
- `03_machin_pi` - loops, tuple results, and numerical error.
- `04_records_and_enums` - records, defaults, enums, and naming.
- `05_collections_tour` - arrays, dynamic arrays, lists, sets, and associations.
- `06_match_and_variants` - value/type matching over a variant.
- `07_functions_and_refs` - function values, mutation, and `ref`.
- `08_modules` - a program importing its neighboring module.

## Physics

- `01_units_tour` - quantities, unit metadata, and derived dimensions.
- `02_dimension_safety` - inferred dimensions of symbolic expressions.
- `03_si_to_cgs` - conversion rules, `show`, and `rebase`.
- `04_projectile` - a dimensioned function and an angle as a scalar.
- `05_orbital_period` - fractional powers and dimensional checking.
- `06_rc_circuit` - a dimensionless exponential in a sampled model.
- `07_blackbody` - a fourth-power physical law.
- `08_beam_deflection` - several dimensions in one engineering formula.

## Mathematics

- `01_newton_raphson` - a reusable root finder taking function values.
- `02_quadrature_compare` - measured order of three integration rules.
- `03_dense_solve` - Cholesky factorization and residual checking.
- `04_sparse_laplacian_cg` - sparse assembly and iterative solution.
- `05_direct_factor_reuse` - one analysis, repeated factors and solves.

## Symbolic computation

- `01_differentiate` - differentiation and simplification.
- `02_taylor_series` - finite series generation.
- `03_legendre_recurrence` - recursive expression generation.
- `04_solve_and_substitute` - supported solving followed by substitution.
- `05_integrate` - supported antiderivatives.
- `06_compile_time_table` - a generated runtime table.
- `07_newton_raphson_symbolic` - derivative generation for a runtime solver.
- `08_quadrature_compare_symbolic` - generated quadrature formulas.

## Data

- `01_text_table` - save and load a numeric table.
- `02_binary_roundtrip` - typed binary serialization.
- `03_record_stream` - repeated typed records.
- `04_text_rows` - row-oriented text streaming.
- `05_plot_a_solution` - plotting computed data as SVG, as PDF, and as a page.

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

The first four are steady problems, the next four step through time, and the
last one is about how a Newton iteration behaves rather than about a new
equation. Each of the second group is the one before it with one thing added, so
they are best read in order.

The PDE examples include configuration and result files beside the program.
Run them from their own directory so relative paths name those files. Each of
01-09 prints its equation and what the compiler derived from it - the partial
derivatives that build the matrix and the stencil weights, as exact fractions -
and every config leaves its figures under `results/`: the solution against the
exact one as SVG, and for an iteration or a time evolution an HTML film to step
through, with the convergence of every Newton iteration drawn beside it.
