<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/16_status_values/03_solver_status.md"} -->
# Solver status

The standard library's iterative solvers report through a returned
`numerical_status`: the solution goes into a vector the caller owns, and the
status says whether it can be used.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_16_solver_status/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_16_solver_status/main.bu"} -->

## How it works

- `import math.sparse;` brings in the solvers, the enumeration
  `numerical_status` and the record `solver_options`.
- The matrix is assembled in a `sparsearray`, one `add` per entry, and
  converted to a `sparsematrix` for computing. It has 2 on the diagonal and
  -1 beside it.
- Every sparse iterative solver takes its arguments in one order: the matrix,
  the right-hand side, `ref solution`, and the options. It writes the solution
  into the caller's vector and returns the status.
- `solver_options(max_iterations=2)` names the one field it changes; the
  others keep their defaults. `solver_options()` changes none, and its default
  of 100 iterations is enough here.
- `ns_success`, `ns_iteration_limit` and `ns_invalid_input` are values of
  `numerical_status`; `ns_success` is the one whose ordinal is zero. A
  tolerance of `0.` is invalid input, and the solver says so.
- `describe` matches three values and sends the rest to `else`, where
  `ord(status)` gives the value's number. The program prints `solution` only
  after `full_run == ns_success`.

## Activity

Replace every `linsolve_cg` with `linsolve_jacobi`. The run with
`solver_options()` now ends with `ran out of iterations`. Give that run
`solver_options(max_iterations=1000)` and it converges to the same five values.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_16_solver_status_activity/main.bu"} -->
<!-- activity {"source":"tests/buchar/cases/compile/rbe_16_solver_status_activity_jacobi/main.bu"} -->

## See also

- [Returning a status](01_returning_a_status.md)
- [Linear algebra](../../reference/linear_algebra.md)
- [BUCHAR style contract](../../buchar_style_contract.md) - the numerical
  solver interface.
- [Formatted output](../01_hello_world/02_formatted_output.md) - `fmt_fixed`.
