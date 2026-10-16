<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/13_linear_systems/03_iterative_solvers.md"} -->
# Iterative solvers

The standard module `math.sparse` solves a sparse system with an iterative
method such as conjugate gradients, and reports how it went as a
`numerical_status` rather than as a special number in the answer.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_13_iterative_solvers/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_13_iterative_solvers/main.bu"} -->

## How it works

- `import math.sparse;` brings in the solvers and the two types they use,
  `solver_options` and `numerical_status`.
- The matrix is the second-difference matrix, 2 on the diagonal and -1 on
  each side of it. It is symmetric and positive definite, which is what
  `linsolve_cg` requires.
- `fill_into(1., ref b)` sets every element of the right-hand side to 1.
- `solver_options(max_iterations=50, tolerance=1.e-12)` names the arguments
  it sets; `restart`, which conjugate gradients does not use, keeps its
  default.
- `linsolve_cg(a, b, ref x, options)` overwrites `x`, which the caller owns,
  and returns a `numerical_status`. `ns_success` is its first value, so
  `ord(status)` is 0.
- The loop compares `x` with the exact solution of this system and prints
  whether the largest difference is below `1.e-10`.
- Two iterations are not enough for this system, and the second call says so:
  it returns `ns_iteration_limit`.

## Activity

Replace the first `linsolve_cg` with `linsolve_gmres`, then with
`linsolve_bicgstab`. Both solve general systems; check whether the output
changes.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_13_iterative_solvers_activity_bicgstab/main.bu"} -->
<!-- activity {"source":"tests/buchar/cases/compile/rbe_13_iterative_solvers_activity_gmres/main.bu"} -->

## See also

- [Sparse matrices](02_sparse_matrices.md)
- [Linear algebra](../../reference/linear_algebra.md) - every solver, what it
  requires of the matrix, and every status value.
- [A boundary-value problem](../14_finite_differences/01_boundary_value_problem.md) -
  where a system like this one comes from.
